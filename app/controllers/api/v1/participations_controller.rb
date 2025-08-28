class Api::V1::ParticipationsController < ApplicationController
    def index
        @participations = Participation.includes(:challenge, :user).all
        render json: @participations.map { |p|
          p.as_json(except: [:status, :created_at, :joined_at, :updated_at, :times_completed])
           .merge(
             challenge_type: p.challenge&.challengeable_type,
             user_name: p.user&.name
           )
        }
    end
    
    def show
        @participation = Participation.find(params[:id])
        render json: @participation.as_json(except: [:status, :created_at, :joined_at, :updated_at, :times_completed]), include: :challenge
    end
    
    def create
        @participation = Participation.new(participation_params)
        @participation.joined_at = Time.current
        if @participation.save
            render json: @participation, status: :created
        else
            render json: @participation.errors, status: :unprocessable_entity
        end
    end

    def destroy
        @participation = Participation.find(params[:id])
        @participation.destroy
        head :no_content
    end
    
    private
    
    def participation_params
        params.require(:participation).permit(:user_id, :challenge_id)
    end
end
