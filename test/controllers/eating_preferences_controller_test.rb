require "test_helper"

class EatingPreferencesControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get eating_preferences_new_url
    assert_response :success
  end

  test "should get create" do
    get eating_preferences_create_url
    assert_response :success
  end
end
