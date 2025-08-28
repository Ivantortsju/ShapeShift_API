class Api::V1::ChallengesController < ApplicationController
    before_action :require_admin, only: [:update, :destroy]

    def index
        @challenges = Challenge.all
        render json: @challenges, except: [:created_at, :updated_at, :challengeable_id, :group_started_at]
    end
    
    def show
        @challenge = Challenge.find(params[:id])
        render json: @challenge, include: :users, except: [:created_at, :updated_at, :challengeable_id, :group_started_at]
    end
    
    def create
        @challenge = Challenge.new(challenge_params)
        if @challenge.save
            render json: @challenge, status: :created
        else
            render json: @challenge.errors, status: :unprocessable_entity
        end
    end
    
    def destroy
        @challenge = Challenge.find(params[:id])
        @challenge.destroy
        head :no_content
    end
    
    def update
        @challenge = Challenge.find(params[:id])
        if @challenge.update(challenge_params)
            render json: @challenge, status: :ok
        else
            render json: @challenge.errors, status: :unprocessable_entity
        end
    end
    
    private
    
    def require_admin
        unless current_user&.admin?
            render json: { error: 'Forbidden: Admins only.' }, status: :forbidden
        end
    end

    def challenge_params
        params.require(:challenge).permit(:name, :description, :duration, :duration_type, :value, :unit, :challengeable_type, :challengeable_id)
    end
end
