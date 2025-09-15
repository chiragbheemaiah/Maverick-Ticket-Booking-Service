class ApplicationController < ActionController::Base
  # authorize_resource class: false
  helper :all

  rescue_from CanCan::AccessDenied do |_exception|
    redirect_to root_url, alert: "Access Denied"
  end

end
