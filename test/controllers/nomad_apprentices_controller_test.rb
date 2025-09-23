require "test_helper"

class NomadApprenticesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get nomad_apprentices_index_url
    assert_response :success
  end

  test "should get show" do
    get nomad_apprentices_show_url
    assert_response :success
  end

  test "should get new" do
    get nomad_apprentices_new_url
    assert_response :success
  end

  test "should get edit" do
    get nomad_apprentices_edit_url
    assert_response :success
  end
end
