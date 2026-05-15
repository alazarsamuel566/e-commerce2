class SellerSessionsController < ApplicationController
  def create
    seller = Seller.find_by(email: params[:email])

    if seller&.authenticate(params[:password])
      render json: seller, status: :ok
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end
end