require "test_helper"

class PostsFlowTest < ActionDispatch::IntegrationTest
  test "guest cannot GET /posts/new" do
    get new_post_path
    assert_redirected_to new_user_session_path
  end

  test "guest cannot POST /posts" do
    assert_no_difference "Post.count" do
      post posts_path, params: { post: { title: "Sneaky", body: "Body" } }
    end
    assert_redirected_to new_user_session_path
  end

  test "signed in user can GET /posts/new" do
    sign_in users(:alice)
    get new_post_path
    assert_response :success
  end

  test "signed in user can create a post and is redirected to index" do
    sign_in users(:alice)
    assert_difference "Post.count", 1 do
      post posts_path, params: { post: { title: "New", body: "Body" } }
    end
    assert_redirected_to posts_path
    follow_redirect!
    assert_match "New", response.body
  end

  test "guest GET /posts hides author email" do
    get posts_path
    assert_response :success
    assert_no_match "alice@example.com", response.body
    assert_no_match "bob@example.com", response.body
    assert_match "神祕會員", response.body
  end

  test "signed in user GET /posts shows author email" do
    sign_in users(:alice)
    get posts_path
    assert_response :success
    assert_match "alice@example.com", response.body
    assert_match "bob@example.com", response.body
  end
end
