require "test_helper"

class TodoTest < ActiveSupport::TestCase
  setup do
    @todo1 = todos(:one)
    @todo2 = todos(:two)
  end

  test "should not save todo without title" do
    todo = Todo.new(is_complete: false)
    assert_not todo.save
  end

  test "should save todo with title" do
    todo = Todo.new(title: "My Todo", is_complete: false)
    assert todo.save
  end
  # [TODO] : แก้เทส
  test "should order by quest id" do
    top = [  @todo1.id,  @todo2.id ].min
    bottom = [  @todo1.id,  @todo2.id ].max
    assert_equal [ Todo.find_by(id: top), Todo.find_by(id: bottom) ], Todo.all.to_a
  end
end
