# frozen_string_literal: true

# Independent, exact cross-check of Research/Return.lean.
# A word is held by the controller. The scheduler gets only serial reads.
BITS = [0, 1].freeze
ACTIONS = %i[stop x z].freeze
N = 8
COMMON = 12

def transcript(a, action, b)
  [a, a, action, b, b]
end

# Unnormalized conditional partner vector, with common denominator 2.
# Apply the physical phase gates individually, then the chosen instrument.
def reference(word, policy)
  law = Hash.new(0)
  BITS.each do |a|
    u, v = 1, (-1)**a
    word.each { |bit| v = -v if bit == 1 }
    action = policy.fetch(a)
    weights = case action
              when :stop then { nil => Rational(u*u + v*v, 4) }
              when :x then { 0 => Rational((u+v)**2, 8), 1 => Rational((u-v)**2, 8) }
              when :z then { 0 => Rational(u*u, 4), 1 => Rational(v*v, 4) }
              end
    weights.each { |b,p| law[transcript(a, action, b)] += p if p.positive? }
  end
  law
end

def trial(mode, k, read, flip, choose)
  prefix = mode == :eager ? N : (mode == :blind ? 0 : k)
  sign = 0
  prefix.times { |i| sign ^= read.call(i) }
  a = flip.call
  archive = a
  action = choose.call(archive)
  if action == :x && mode == :online
    (prefix...N).each { |i| sign ^= read.call(i) }
  end
  b = case action
      when :stop then nil
      when :z then flip.call
      when :x then mode == :blind ? flip.call : a ^ sign
      end
  [a, archive, action, b, b]
end

def simulate(mode, word, policy, k)
  law = Hash.new(0)
  bill = 0
  BITS.product(BITS).each do |tape|
    reads = 0
    before = nil
    read = lambda do |i|
      raise "duplicate or skipped read" unless i == reads
      reads += 1
      word.fetch(i)
    end
    choose = lambda do |a|
      raise "choice before record or repeated" unless tape.size == 1 && before.nil?
      before = reads
      policy.fetch(a)
    end
    row = trial(mode, k, read, -> { tape.shift }, choose)
    raise "broken copy" unless row[0] == row[1] && row[3] == row[4]
    law[row] += Rational(1,4)
    overhead = 0
    if mode == :online
      raise "deadline" unless before == k && reads - before <= N-k
      raise "wrong slice" unless reads == (row[2] == :x ? N : k)
      overhead = 2 + (row[2] == :x ? 1 : 0) if k < N
    end
    bill += Rational(COMMON + reads + overhead, 4)
  end
  [law, bill]
end

cases = 0
BITS.repeated_permutation(N) do |word|
  ACTIONS.product(ACTIONS).each do |policy|
    target = reference(word, policy)
    raise "normalization" unless target.values.sum == 1
    eager, price = simulate(:eager, word, policy, N)
    raise "eager" unless eager == target && price == COMMON + N
    blind, = simulate(:blind, word, policy, 0)
    tv = (target.keys | blind.keys).sum { |row| (target[row]-blind[row]).abs } / 2
    p = Rational(policy.count(:x), 2)
    raise "blind" unless tv == p/2
    (0..N).each do |k|
      actual, cost = simulate(:online, word, policy, k)
      expected = k == N ? price : COMMON + k + (N-k)*p + 2 + p
      raise "online" unless actual == target && cost == expected
      cases += 1
    end
  end
end
puts "#{cases} exact word/policy/prefix comparisons passed"

# Independent trials, X iff the first lamp lights. Stop before risking debt.
expected = Array.new(741, 0)
(23..740).each do |w|
  expected[w] = 1 + Rational(expected[w-14] + expected[w-23], 2)
end
raise "no expected gain" unless expected.last > 740.div(20)
puts "740 units, safe admission: #{expected.last.to_f.round(4)} expected completions"

# Choose before seeing this trial's lamp. Keep the complete distribution
# for the mean-maximizing policy so that conditioning is a separate step.
def production(budget, life_cost)
  eager, low, high = [20, 14, 23].map { |price| price + life_cost }
  best = Array.new(budget+1, 0)
  laws = Array.new(budget+1) { { 0 => 1 } }
  (eager..budget).each do |w|
    next_balances = [w-eager]
    if w >= high && best[w-low] + best[w-high] > 2 * best[w-eager]
      next_balances = [w-low, w-high]
    end
    law = Hash.new(0)
    next_balances.each do |balance|
      laws[balance].each { |m,p| law[m+1] += Rational(p, next_balances.size) }
    end
    raise "bad distribution" unless law.values.sum == 1
    laws[w] = law
    best[w] = law.sum { |m,p| m*p }
    raise "dominated decision" if best[w] < w.div(eager)
    raise "infeasible guarantee" if law.keys.min > w.div(eager)
  end
  [best.last, laws.last]
end

mean, law = production(740, 0)
raise "no improvement" unless mean > expected.last
puts "740 units, adaptive admission: #{mean.to_f.round(4)} expected, #{law.keys.min} guaranteed"
lives, census = production(740, 10)
share = census.sum { |m,p| p * Rational(m, m+24) }
raise "conditional census" unless lives > 24 && share > Rational(1,2) && share < lives/(lives+24)
puts "Assumed cost 10 per life: #{lives.to_f.round(4)} expected, mean share #{share.to_f.round(6)}"
