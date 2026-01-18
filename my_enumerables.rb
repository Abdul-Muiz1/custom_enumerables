module Enumerable
  def my_each
    for element in self
      yield(element)
    end
    self
  end

  def my_each_with_index
    index = 0
    self.my_each do |element|
      yield(element, index)
      index += 1
    end
    self
  end

  def my_select
    result = []
    self.my_each do |element|
      if yield(element)
        result << element
      end
    end
    result
  end

  def my_all?
    self.my_each do |element|
      unless yield(element)
        return false
      end
    end
    true
  end

  def my_any?
    self.my_each do |element|
      if yield(element)
        return true
      end
    end
    false
  end
  def my_none?
    self.my_each do |element|
      # If the block returns true, we found a match! 
      # That means 'none' is false.
      if yield(element)
        return false
      end
    end
    
    # If we finish the loop without finding any matches, return true
    true
  end
  def my_count
    # Start counting from 0
    count = 0
    
    self.my_each do |element|
      # If the block returns true, add 1 to the count
      if yield(element)
        count += 1
      end
    end
    
    # Return the final count
    count
  end
  def my_map
    result = []
    
    self.my_each do |element|
      # Apply the block to the element and add the result to our new array
      result << yield(element)
    end
    
    result
  end
  def my_inject(initial_value)
    accumulator = initial_value
    
    self.my_each do |element|
      # Update the accumulator with the result of the block
      accumulator = yield(accumulator, element)
    end
    
    accumulator
  end
end