require_relative 'node'

class Tree
  attr_accessor :array, :root
  def initialize(array = Array.new)
    sorted_array = array.uniq.sort
    @root = build_tree(sorted_array)
  end

  # discord user visualisation

  def pretty_print(node = @root, prefix = '', is_left: true)
    return unless node

    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", is_left: false)
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", is_left: true)
  end

  # Recursive approach
  def include?(value = nil, current = @root)
    return false if current.nil?
    if current.data == value
      return true
    elsif value > current.data
      self.include?(value, current.right)
    else
      self.include?(value, current.left)
    end
  end

  # Iterative approach
  def insert(value)
    return @root = Node.new(value) if @root.nil?
    current = @root
    while current
      if value == current.data
        puts "Value already inside the tree!"
        return
      elsif value > current.data
        if current.right.nil?
          return current.right = Node.new(value)
        else
          current = current.right
        end
      else
        if current.left.nil?
          return current.left = Node.new(value)
        else
          current = current.left
        end
      end
    end
  end

  def smallest(node)
    return node if node.left.nil?
    smallest(node.left)
  end

  def delete(value = nil, current = @root)
    return if current.nil?
    if value > current.data
      current.right = delete(value, current.right)
    elsif value < current.data
      current.left = delete(value, current.left)
    else
      return current.right if current.left.nil?
      return current.left if current.right.nil?
      replacement = smallest(current.right)
      current.data = replacement.data
      current.right = delete(replacement.data, current.right)
    end

    current
  end

  def level_order
    return enum_for(:level_order) unless block_given?
    return self if @root.nil

    queue = [@root]

    until queue.empty?
      current = queue.shift

      yield current.data

      queue << current.left if current.left
      queue << current.right if curent.right
    end

    self
  end

  def level_order_recursive(queue = nil, &block)
      return enum_for(:level_order_recursive) unless block_given?
      
      queue ||= [@root].compact

      return self if queue.empty?

      current = queue.shift
      yield current

      queue << current.left if current.left
      queue << current.right if current.right

      level_order_recursive(queue, &block)

      self
  end

  def preorder(current = @root, &block)
    return enum_for(:preorder) unless block_given?

    return self if current.nil?

    yield current.data
    preorder(current.left, &block)
    preorder(current.right, &block)
  end

  def inorder(current = @root, &block)
    return enum_for(:inorder) unless block_given?

    return self if current.nil?

    inorder(current.left, &block)
    yield current.data
    inorder(current.right, &block)
  end

  def postorder(current = @root, &block)
    return enum_for(:postorder) unless block_given?

    return self if current.nil?

    postorder(current.left, &block)
    postorder(current.right, &block)
    yield current.data
  end

  def height(value = nil, current = @root)
    current = value.nil? ? current : find(value)
    return -1 if current.nil?

    left_height = height(nil, current.left)
    right_height = height(nil, current.right)

    current_height = [left_height, right_height].max + 1
  end

  def depth(value = nil, current = @root, depth = 0)
    return nil if current.nil? || value.nil?

    return depth if current.data == value

    if value < current.data
      depth(value, current.left, depth + 1)
    else
      depth(value, current.right, depth + 1)
    end
  end

  def balanced?(current = @root)
    return true if current.nil?
    balanced?(current.left) && balanced?(current.right) &&
    (height(nil, current.left) - height(nil, current.right)).abs <= 1
  end

  def rebalance
    if balanced?
      puts "Tree already balanced!"
    else
      array = []
    inorder { |val| array << val }
    @root = build_tree(array)
    end
  end

  private

  def find(value, current = @root)
    return nil if current.nil?
    return current if current.data == value

    if value < current.data
      find(value, current.left)
    else
      find(value, current.right)
    end
  end

  # example array: [12, 7, 23, 54, 3, 5, 1, 13]
  # Recursive approach
  def build_tree(arr = [], start = 0, ending = arr.length - 1)
    return nil if start > ending
    mid = (start + ending) / 2
    root = Node.new(arr[mid])
    root.left = build_tree(arr.slice!(start, mid))
    root.right = build_tree(arr.slice!(1, arr.length - 1))
    root
  end
end

tree = Tree.new([12, 7, 23, 54, 3, 5, 1, 13])
p tree.include?(4)

# tree.pretty_print

# tree.delete(7)

tree.pretty_print
tree.level_order_recursive { |val| puts val.data }
puts "Preorder NEXT"
tree.preorder { |val| puts val }
puts "Inorder NEXT"
tree.inorder { |val| puts val }
puts "Postorder NEXT"
tree.postorder { |val| puts val }
puts "Height"
p tree.height(1)
p tree.height
p tree.depth(6)