require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "has many posts" do
    assert_equal 2, users(:alice).posts.count
    assert_equal 1, users(:bob).posts.count
  end

  test "destroying user destroys their posts" do
    alice = users(:alice)
    assert_difference "Post.count", -2 do
      alice.destroy
    end
  end
end
