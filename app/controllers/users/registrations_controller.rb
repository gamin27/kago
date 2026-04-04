class Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json
  skip_before_action :verify_authenticity_token

  private

  def sign_up_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: { message: "登録しました", user: { id: resource.id, email: resource.email } }
    else
      render json: { errors: resource.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
