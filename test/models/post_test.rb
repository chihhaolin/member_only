require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "valid with title, body, user" do
    post = Post.new(title: "T", body: "B", user: users(:alice))
    assert post.valid?
  end

  test "invalid without title" do
    post = Post.new(body: "B", user: users(:alice))
    assert_not post.valid?
    assert_includes post.errors[:title], "can't be blank"
  end

  test "invalid without body" do
    post = Post.new(title: "T", user: users(:alice))
    assert_not post.valid?
    assert_includes post.errors[:body], "can't be blank"
  end

  test "invalid without user" do
    post = Post.new(title: "T", body: "B")
    assert_not post.valid?
    assert_includes post.errors[:user], "must exist"
  end
end
