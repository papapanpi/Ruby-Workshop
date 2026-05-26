require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "comment requires a post" do
    user = User.create!(email: "test@test.com", password: "password")
    comment = Comment.new(body: "test", user: user, post: nil)
    assert_not comment.valid?
  end
end
