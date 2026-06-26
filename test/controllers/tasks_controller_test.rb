require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get tasks_url
    assert_response :success
  end

  test "should get show" do
    get task_url(tasks(:one))
    assert_response :success
  end

  test "should get new" do
    get new_task_url
    assert_response :success
  end

  test "should create task" do
    assert_difference("Task.count") do
      post tasks_url, params: { task: { title: "新しいタスク", description: "説明文", done: false } }
    end

    assert_redirected_to task_url(Task.last)
  end

  test "should not create task without title" do
    assert_no_difference("Task.count") do
      post tasks_url, params: { task: { title: "", description: "説明文" } }
    end

    assert_response :unprocessable_entity
  end

  test "should get edit" do
    get edit_task_url(tasks(:one))
    assert_response :success
  end

  test "should update task" do
    patch task_url(tasks(:one)), params: { task: { title: "更新後のタイトル" } }
    assert_redirected_to task_url(tasks(:one))
    tasks(:one).reload
    assert_equal "更新後のタイトル", tasks(:one).title
  end

  test "should not update task without title" do
    patch task_url(tasks(:one)), params: { task: { title: "" } }
    assert_response :unprocessable_entity
    tasks(:one).reload
    assert_equal "MyString", tasks(:one).title
  end

  test "should destroy task" do
    assert_difference("Task.count", -1) do
      delete task_url(tasks(:one))
    end

    assert_redirected_to tasks_url
  end
end
