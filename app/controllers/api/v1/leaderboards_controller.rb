class Api::V1::LeaderboardsController < ApplicationController
  def show
    challenge = Challenge.find(params[:challenge_id])
    render json: { leaderboard: challenge.leaderboard }
  end
end
