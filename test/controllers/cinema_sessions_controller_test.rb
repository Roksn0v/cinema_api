require "test_helper"

class CinemaSessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @cinema_session = cinema_sessions(:one)
  end

  test "should get index" do
    get cinema_sessions_url, as: :json
    assert_response :success
  end

  test "should create cinema_session" do
    assert_difference("CinemaSession.count") do
      post cinema_sessions_url, params: { cinema_session: { date: @cinema_session.date, hall: @cinema_session.hall, movie_id: @cinema_session.movie_id, price: @cinema_session.price, time: @cinema_session.time } }, as: :json
    end

    assert_response :created
  end

  test "should show cinema_session" do
    get cinema_session_url(@cinema_session), as: :json
    assert_response :success
  end

  test "should update cinema_session" do
    patch cinema_session_url(@cinema_session), params: { cinema_session: { date: @cinema_session.date, hall: @cinema_session.hall, movie_id: @cinema_session.movie_id, price: @cinema_session.price, time: @cinema_session.time } }, as: :json
    assert_response :success
  end

  test "should destroy cinema_session" do
    assert_difference("CinemaSession.count", -1) do
      delete cinema_session_url(@cinema_session), as: :json
    end

    assert_response :no_content
  end
end
