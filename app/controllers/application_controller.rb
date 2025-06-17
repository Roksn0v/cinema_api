class ApplicationController < ActionController::Base
  include ActionController::Helpers
  protect_from_forgery with: :null_session
end
