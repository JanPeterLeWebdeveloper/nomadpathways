require "test_helper"

class NomadcoachingControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get nomadcoaching_index_url
    assert_response :success
  end
end
