class Users::SessionsController < Devise::SessionsController
  respond_to :json
  skip_before_action :verify_authenticity_token

  private

  def respond_with(resource, _opts = {})
    token = request.env["warden-jwt_auth.token"]
    cookies.signed[:jwt] = {
      value: token,
      httponly: true,
      secure: Rails.env.production?,
      same_site: Rails.env.production? ? :none : :lax
    }
    render json: { message: "ログインしました", user: { id: resource.id, email: resource.email } }
  end

  def respond_to_on_destroy
    cookies.delete(:jwt)
    render json: { message: "ログアウトしました" }
  end
end
