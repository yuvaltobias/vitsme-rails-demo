class SessionsController < ApplicationController
  def create
    auth = request.env["omniauth.auth"]
    person = Person.find_or_create_from_omniauth(auth)

    session[:person_id] = person.id
    redirect_to root_path, notice: "Signed in as #{person.name || person.solid}"
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "Signed out"
  end

  def failure
    redirect_to root_path, alert: "Authentication failed: #{params[:message].humanize}"
  end
end
