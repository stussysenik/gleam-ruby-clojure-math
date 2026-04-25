require "test_helper"

class StreamsControllerTest < ActionDispatch::IntegrationTest
  test "streams assistant deltas" do
    get chat_stream_url, params: { prompt: "Differentiate x^3 * sin(x)" }

    assert_response :success
    assert_equal "text/event-stream", response.media_type
    assert_includes response.body, "event: delta"
    assert_includes response.body, "event: done"
    assert_includes response.body, "3x^2 sin(x)"
  end
end
