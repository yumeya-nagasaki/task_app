require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "should be valid with a title" do
    task = Task.new(title: "買い物")
    assert task.valid?
  end

  test "should be invalid without a title" do
    task = Task.new(title: nil)
    assert_not task.valid?
    assert_includes task.errors[:title], "can't be blank"
  end

  test "should be invalid with a blank title" do
    task = Task.new(title: "")
    assert_not task.valid?
    assert_includes task.errors[:title], "can't be blank"
  end
end
