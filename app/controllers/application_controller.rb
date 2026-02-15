class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  helper_method :current_person, :logged_in?

  private

  def current_person
    @current_person ||= Person.find_by(id: session[:person_id]) if session[:person_id]
  end

  def logged_in?
    current_person.present?
  end

  def require_authentication
    redirect_to root_path, alert: "Please sign in first" unless logged_in?
  end
end
