class Api::V1::CinemaSessionsController < ApiController
  before_action :set_cinema_session, only: %i[ show update destroy ]

  # GET /cinema_sessions
  def index
    @cinema_sessions = CinemaSession.all

    render json: @cinema_sessions
  end

  # GET /cinema_sessions/1
  def show
    render json: @cinema_session
  end

  # POST /cinema_sessions
  def create
    @cinema_session = CinemaSession.new(cinema_session_params)

    if @cinema_session.save
      render json: @cinema_session, status: :created, location: api_v1_cinema_session_path(@cinema_session)
    else
      render json: @cinema_session.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /cinema_sessions/1
  def update
    if @cinema_session.update(cinema_session_params)
      render json: @cinema_session
    else
      render json: @cinema_session.errors, status: :unprocessable_entity
    end
  end

  # DELETE /cinema_sessions/1
  def destroy
    @cinema_session.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_cinema_session
      @cinema_session = CinemaSession.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def cinema_session_params
      params.require(:cinema_session).permit(:date, :time, :hall, :price, :movie_id)
    end
end
