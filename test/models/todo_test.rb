require "test_helper"

class TodoTest < ActiveSupport::TestCase
  test "should not save todo without title" do
    todo = Todo.new(is_complete: false)
    assert_not todo.save
  end

  test "should save todo with title" do
    todo = Todo.new(title: "My Todo", is_complete: false)
    assert todo.save
  end
end
