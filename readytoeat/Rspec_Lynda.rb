Rspec
  Given,When,Then

  * Uses DSL -Domain Specification Language
  * Addresses Code smells

  * USER STORIES
	* Description of the experience of a user of your software
	* Excellent planning & communication tool with clients/developers
	* defines a single step as - Given, When, Then

	* ADVANTAGES
	 * Defines feature scope and edge cases
	 * Defines perfectly-sized portions of code for testing
	 * No "sphagetti code"
	 * 1:1 ratio of story to spec

RSPEC PAGE
  https://github.com/rspec/rspec

===============================
describe
   class methods - put a dot - for eg. ".colors"
   instance methods - put a hash - for eg. "#full_name"

context - gives the pre-requisite scenario

expect().to eq()
expect().not_to
	*	expect(@name).to eq('kevin')
	*	expect(@name).to match(/K.v.n/)
	*	expect(@visible).to be(true)
	*	expect(@numbers).to match_array([4,5,2,7,8])

expect(actual).to match(expected)
================================
xit
xdescribe
skip
pending ---------------> it "allows testing of wheels"
===============================
MATCHERS
========

Equivalence matchers
===============
loose equality ==
value equality eql
identity equality equal

loose equality ==
	*	expect(x).to eq(1)
	*	expect(x).to be == 1

value equality eql
	*	expect(x).to eql(1)

identity equality equal
	*	expect(x).to equal(1)
	*	expect(x).to be(1)
=========================================================
Truthiness matchers
===================
	*	expect(1<2).to be true
	*	expect(1<2).to be(true)

	*	expect(1>2).to be false
	*	expect(1>2).to be(false)

	*	expect(1 < 2).to be_truthy
	*	expect(1 > 2).to be_falsey

	expect('some string').to be_truthy
	expect(nil).to be_falsey

	*	expect(nil).to be_nil
	*	expect(nil).to be nil
	*	expect(false).not_to be_nil

=========================================================
Numeric comparison matchers
===================
	*	expect(100).to eq(100)
	*	expect(100).to be == 100
	*	expect(100).to be > 99
	*	expect(100).to be < 101
	*	expect(100).to be >=100
	*	expect(100).to be <=100

	*	expect(5).to be_between(3,5).inclusive
	*	expect(5).not_to be_between(3,5).exclusive

	*	expect(100).to be_within(5).of(105)
	*	expect(1..10).to cover(3)
=========================================================
Collection matchers
===================
array = [1,2,3]

expect(array).to include(3)
expect(array).to include(2,3)

expect(array).to start_with(1)
expect(array).to end_with(3)

expect(array).to match_array([3,2,1])
expect(array).to match_array([1,2])

expect(array).to contain_exactly(3,2,1)
expect(array).not_to contain_exactly(1,2)

string = 'Lynda'
expect(string).to include('Ly')
expect(string).to include('Ly','da')

expect(string).to start_with('Ly')
expect(string).to end_with('da')

hash = {:city => 'Dallas', :state => 'TX'}

expect(hash).to include(:city)
expect(hash).to include(:city,:state)

expect(hash).to include(:city => 'Dallas')
expect(hash).to include(:state => 'TX', :city => 'Dallas')


=========================================================
Regular expression matchers
===================
string = 'Lynda'
expect(string).to match(/^L.+a$/)

#works only for string

expect('123').to match(/\d{3}/)


=========================================================
Object type matchers
===================
expect(@bob).to be_instance_of(Subscriber)
expect(@bob).to be_an_instance_of(Subscriber)
expect(@bob).to be_kind_of(Customer)
expect(@bob).to be_a_kind_of(Customer)
expect(@bob).to be_a(Customer)

expect([1,2,3]).to be_an(Array)
=========================================================
Respond to matchers
===================
expect(@bob).to respond_to(:first_name)
=========================================================
Attribute matchers
===================
expect(@bob).to have_attributes(:first_name => 'Bob')
expect(@bob).to have_attributes(:first_name => 'Bob', :last_name => 'Smith')

=========================================================
Satisfy matchers
===================
satisfy takes a block - expects false or true

expect(5).to satisfy{|v| v < 9 && v.odd? }
expect(@newest_order).to satisfy do |order|
	order.placed? && order.email_sent?
end
=========================================================
Predicate matchers
===================
value.nil?
value.odd?
value.even?
value.zero?
value.nonzero?
value.integer?
array.empty?

expect(value).to be_nil
expect(value).to be_odd
expect(value).to be_even
expect(value).to be_zero
expect(value).to be_nonzero
expect(value).to be_integer
expect(array).to be_empty

expect(product).to be_visible
expect(product.visible?).to be true

hash.has_key?
hash.has_value

customer.has_overdue_invoice?

expect(hash).to have_key(:city)
expect(hash).to have_value('Dallas')

expect(customer).to have_overdue_invoice
=========================================================
Observation matchers
=====================
	*	Observe Object Attributes

		array = []
		expect{ array << 1 }.to change(array, :empty?).from(true).to(false)

		expect do
			bob.first_name = 'Robert'
			bob.last_name = 'Smith'

		end.to change(bob, :full_name).from('Bob Smith').to('Robert Smith')

	*	Observe values

		x = 10
		expect { x += 1}.to change{x}.from(10).to(11)
		expect { x += 1}.to change{x % 3}.from(2).to(0)
		expect { x += 1}.to change{x}.by(1)
		expect { x += 1}.to change{x}.by_at_least(1)
		expect { x += 1}.to change{x}.by_at_most(1)

	*	Observe Errors
		expect { customer.delete}.to raise_error
		expect { customer.delete}.to raise_exception

		expect { 1/0 }.to raise_error(ZeroDivisionError)
		expect { 1/0 }.to raise_error.with_message("divided by 0")
		expect { 1/0 }.to raise_error.with_message(/divided/)

	*	Observe Output
		expect {print 'hello'}.to output.to_stdout
		expect {print 'hello'}.to output('hello').to_stdout
		expect {print 'hello'}.to output(/ll/).to_stdout
		expect {warn 'problem'}.to output(/problem/).to_stderr
==================================================
COMPLEX EXPECTATIONS
=====================
Compound expectations
	* and,or, &,|
	s = 'Lynda'
	expect(s).to start_with('L').and end_with('a')
	expect(s.length).to be_even.or be < 6

	expect(s).to start_with('L') & end_with('a')
	expect(s.length).to be_even | be < 6

Composing matchers

	array = [1,2,3]
	expect(array).to all(be < 5)
	expect(@items).to all(be_visible & be_in_stock)

	all(matcher)
	include(matcher, matcher)
	start_with(matcher)
	end_with(matcher)
	contain_exactly(matcher, matcher, matcher)
	match(matcher)

	change { }.from(matcher).to(matcher)
	change { }by(matcher)
	output(matcher).to_stdout
	raise_error.with_message(matcher)

	fruits = ['apple', 'banana', 'cherry']
	expect(fruits).to start_with('apple')
	expect(fruits).to start_with(start_with('a'))
	expect(fruits).to start_with(a_string_starting_with('a'))

Noun-Phrase Aliases for Matchers

	start_with	a_string_starting_with
	end_with	a_string_ending_with
	match		a_string_matching
	be < 2		a_value < 2
	be_within	a_value_within
	contain_exactly	a_collection_containing_exactly
	be_an_instance_of	an_instance_of
========================================================
Helper methods
================
spec_helper.rb

def no_output(&block)
  original_stdout = $stdout.dup
  $stdout.reopen('/dev/null')
  $stdout.sync = true
  begin
	yield
  ensure
	$stdout.reopen(original_stdout)
  end
 end

 def capture_output(&block)
	original_stdout = $stdout.dup
	output_catcher = StringIO.new
	$stdout = output_catcher
	begin
	  yield
	ensure
	  $stdout = original_stdout
	end
	output_catcher.string
end

HOOKS
=======
DRY(Don\'t Repeat Yourself)
Before hooks
=============
	config.before(:suite) do

	end

	before(:context) do

	end

	before(:example) do

	end
After hooks
============
Around hooks
============
around(:example) do |example|
  puts "Code to execute before example"
  example.run
  puts "Code to execute after example"
end

HOOKS
=======
	* Use instance variables to make objects available to examples
	* customer is local variable and will not be available
	* @customer is an instance variable and will be available

before disadvantages
	* before is called irrespective of usage by the examples
	* overrides the each instance everytime
	* conversion of local variables to instance variables in the rspec files

  before(:context) do
    def car
	  @car ||= Car.new
	end
  end

  it "allows reading for :wheels" do
	expect(car.wheels).to eq(4)
  end

  describe 'Car' do
	subject { Car.new }

	it "allows reading for :wheels" do
	  expect(subject.wheels).to eq(4)
	end
  end

Implicitly defined subjects

  describe Car do

	it "allows reading for :wheels" do
	  expect(subject.wheels).to eq(4)
	end
  end

Shared Examples
===============

describe Product do
  it 'has a position attribute' do
    expect(subject).to respond_to(:position)
  end

  it 'sorts position lowest first by default'
  it 'assigns positions to new items'
 end

shared_examples_for('a sortable') do
  it 'has a position attribute' do
    expect(subject).to respond_to(:position)
  end

  it 'sorts position lowest first by default'
  it 'assigns positions to new items'
end

support/a_sortable.rb

  describe Product do
    it_behaves_like 'a sortable'
  end

  describe ProductImage do
    it_behaves_like 'a sortable'
  end

Test doubles
=============
	* An object that stands in for another object
	* Similar to a stand-in or body double for an actor/actress
	* Doubles, mocks, stubs, fakes, spies, dummies

why use Test Doubles ?
	* real object is difficult or expensive
	* simpler version will serve our purpose just as well
	* Responses are unpredictable
	* Having fixed, expected responses makes testing easier

what do Test Doubles do ?
	* Set known values
	* Fake method implementations
	* Set expectations about calls to an object


Double/mock:
	* a simple object preprogrammed with expectations and responses as preparation for the 	calls it will receive

Stub
    * an instruction to an object to return a specific response to a method call

Using Mocks & stubs
	*
	it "allows stubbing methods" do
	  dbl = double("Chant")
	  allow(dbl).to receive(:hey!)
	  expect(dbl).to respond_to(:hey!)
	end

	* Simplest mock returns response using a block

	it "allows setting responses" do
	  dbl = double("Chant")
	  allow(dbl).to receive(:hey!){"Ho!"}
	  expect(dbl.hey!).to eq("Ho!")
	end

	Better syntax
	=============
	it "allows setting of responses" do
		dbl = double("Chant")
		allow(dbl).to receive(:hey!).and_return("Ho!")
		expect(dbl.hey!).to eq("Ho!")

	end

	it "allows setting responses" do
	  dbl = double("Person")
	  allow(dbl).to receive_messages(
					  :full_name => "Mary Smith",
					  :initials => "MTS"
					)
	  expect(dbl.full_name).to eq("Mary Smith")
	  expect(dbl.initials).to eq("MTS")
	end

	it "allows setting responses" do
	  dbl = double("Person",:full_name => "Mary Smith", :initials => "MTS")
	  expect(dbl.full_name).to eq("Mary Smith")
	  expect(dbl.initials).to eq("MTS")
	end

	it "allows setting multiple responses" do
	  die = double("Die")
	  allow(die).to receive(:roll).and_return(1,5,2,6)
	  expect(die.roll).to eq(1)
	  expect(die.roll).to eq(5)
	  expect(die.roll).to eq(2)
	  expect(die.roll).to eq(6)
	  expect(die.roll).to eq(6)
	end
==================================================
Partial Test Doubles
====================
it "stubs instance methods on real objects" do
  time = Time.new(2010,1,1,12,0,0)
  allow(time).to receive(:year).and_return(1975)

  expect(time.to_s).to eq('2010-01-01 12:00:00 -0500')
  expect(time.year).to eq(1975)
end

it "stubs instance methods on real objects" do
  hero = SuperHero.new
  hero.name = 'Superman'
  expect(hero.name).to eq('Superman')
  allow(hero).to receive(:name).and_return('Clark Kent')

  expect(hero.name).to eq('Clark Kent')
end

it "stubs class methods on real objects" do
  fixed = Time.new(2010,1,1,12,0,0)
  allow(Time).to receive(:now).and_return(fixed)
  expect(Time.now).to eq(fixed)
  expect(Time.now.year).to eq(2010)
end

it "can stub database calls " do
  dbl = double('Mock Customer')
  allow(dbl).to receive(:name).and_return('Bob')
  allow(Customer).to receive(:find).and_return(dbl)

  customer = Customer.find
  expect(customer.name).to eq('Bob')
end

it "can stub database calls" do
  c1 = double('First Customer', :name => 'Bob')
  c2 = double('Second Customer', :name => 'Mary')

  allow(Customer).to
    receive(:all).and_return([c1,c2])
  customers = Customer.all
  expect(customer[1].name).to eq('Mary')
end

MESSAGE EXPECTATIONS
====================
	* Ruby sends "messages" to objects to call methods
	* RSpec can set expectations about those messages
	* Not related to text or error messages to the user

	it "allows setting responses" do
	  dbl = double("Chant")
	  #allow(dbl).to receive(:hey!).and_return("Ho!")
	  expect(dbl).to receive(:hey!).and_return("Ho!")
	  dbl.hey!
	end

	it "does not matter which order" do
	  dbl = double("Multi-step Process")
	  expect(dbl).to receive(:step1)
	  expect(dbl).to receive(:step2)

	  dbl.step2
	  dbl.step1
	end

	it "works with #ordered when order matters" do
	  dbl = double("Multi-step Process")

	  expect(dbl).to receive(:step_1).ordered
	  expect(dbl).to receive(:step_2).ordered

	  dbl.step_1
	  dbl.step_2
	end

MESSAGE ARGUMENT CONSTRAINTS
============================
    it "allows constraints on arguments" do
      dbl = double("Customer List")
      expect(dbl).to receive(:sort).with('name')
      dbl.sort('name')
    end

    it "allows constraints on arguments" do
      dbl = double("Customer List")
      expect(dbl).to receive(:sort).with(any_args)
      dbl.sort('name')
    end

	with(any_args)
	with(no_args)
	with('RSpec')
	with('RSpec', 1234, true, [:a, :b, :c])
	with('RSpec', anything)
	with(boolean)
	with(hash_including(:verbose => true))
	with(array_including('blue'))
	with(a_multiple_of(3))
	with( << any matcher >> )
==================================================
MESSAGE COUNT CONSTRAINTS
=========================

it "allows constraints on message count" do
  post = double('BlogPost')
  expect(post).to receive(:like).exactly(3).times
  post.like(:user => 'Bob')
  post.like(:user => 'Mary')
  post.like(:user => 'Ted')
end

it "allows constraints on message count" do
  cart = Cart.new
  cart.add_item(35)
  cart.add_item(178)
  expect(cart).to receive(:restock_item).twice
  cart.empty
end

once
twice
exactly(n).times

at_least(:once)
at_least(:twice)
at_least(n).times

at_most(:once)
at_most(:twice)
at_most(n).times

it "expects a call after it is received" do
  dbl = spy("Chant")
  allow(dbl).to receive(:hey!).and_return("Ho!")
  dbl.hey!
  expected(dbl).to have_received(:hey!)
end

it "expects a call after it is received" do
  dbl = spy("Chant")
  allow(dbl).to receive(:hey!).and_return("Ho!")
  dbl.hey!
  dbl.hey!
  expected(dbl).to have_received(:hey!).twice
end

it "expects a call after it is received" do
  customer = spy("Customer")
  customer.send_invoice
  expect(customer).to have_received(:send_invoice)
end

it "expects a call after it is received" do
  customer = Customer.new
  allow(customer).to receive(:send_invoice)
  customer.send_invoice
  expect(customer).to have_received(:send_invoice)
end

let(:order) do
  spy('Order',
      :process_line_items => nil,
      :charge_credit_card => true,
	  :send_email => true
	 )
end

before(:example) do
  order.process_line_items
  order.charge_credit_card
  order.send_email
end

it 'calls #process_line_items on the order do
  expect(order).to have_received(:process_line_items)
end

it 'calls #charge_credit_card on the order' do
  expect(order).to have_received(:charge_credit_card)
end

it 'calls #send_email on the order' do
  expect(order).to have_received(:send_email)
end


==================================================
what is monkey patching ?
It is a process of attaching every object in ruby with a support
for a deprecated item and is considered a bad practice.
=========================================================================================

Core library
Expectations library
Mocks library

Rspec contains
	* rspec-core			- Runner and syntax
	* rspec-expectations	- Express desired outcomes
	* rspec-mocks           - Test doubles

	is installed using gem & bundler
Advantages
	* Automatically verify correctness
	* Document desired behaviour
=============================================
	* TEST FOR DESIRED BEHAVIOUR AND NOT IMPLEMENTATION
	* TEST FOR CONFIDENCE AND NOT PROOF
	* one branch/method per spec
