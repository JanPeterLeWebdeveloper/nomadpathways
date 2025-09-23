require "test_helper"

class NomadCoachesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get nomad_coaches_index_url
    assert_response :success
  end

  test "should get show" do
    get nomad_coaches_show_url
    assert_response :success
  end

  test "should get new" do
    get nomad_coaches_new_url
    assert_response :success
  end

  test "should get edit" do
    get nomad_coaches_edit_url
    assert_response :success
  end
end
