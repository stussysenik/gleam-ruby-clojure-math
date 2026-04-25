require "test_helper"

class WorkspaceControllerTest < ActionDispatch::IntegrationTest
  test "shows the math stream workspace" do
    get root_url

    assert_response :success
    assert_select "h1", "xdtb math stream workspace"
    assert_select "[data-chat-root]", 1
    assert_select ".math-message", minimum: 3
  end
end
