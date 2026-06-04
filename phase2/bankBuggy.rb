class bankaccount
  attr_reader :balance, :owner

  def initialize(owner, balance)
    @owner = owner
    @balance = balance
    @rate = 0.05
  end

  def deposit(money)
    if money > 0
      @balance += money
      puts "new balance: $#{"%.2f" % @balance}"
    else
      puts "invalid amount"
    end
  end

  def withdraw(money)
    if money > 0 && money <= @balance
      @balance -= money
      puts "new balance: $#{"%.2f" % @balance}"
    else
      puts "insufficient funds"
    end
  end

  def interest
    @balance += @balance * @rate
    puts "new balance: $#{"%.2f" % @balance}"
  end

  def info
    puts "owner: #{@owner}"
    puts "balance: $#{"%.2f" % @balance}"
  end
end

a = bankaccount.new("alice", 1000)

puts "account info"
a.info

puts
puts "deposit 500"
a.deposit(500)

puts
puts "withdraw 200"
a.withdraw(200)

puts
puts "add interest"
a.interest

puts
puts "withdraw 2000"
a.withdraw(2000)

puts
a.info