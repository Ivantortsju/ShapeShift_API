class Challenge < ApplicationRecord
  belongs_to :challengeable, polymorphic: true, optional: true
  has_many :participations, dependent: :destroy
  has_many :invitations, dependent: :destroy
  has_many :users, through: :participations

  # Returns leaderboard: array of {user_id, times_completed} sorted descending
  def leaderboard
    if challengeable_type == 'GroupConfig'
      # If any participation has progress 100, group completed
      group_completed = participations.any? { |p| p.progress == 100 }
      users = challengeable.users
      users.map do |user|
        {
          user_id: user.id,
          name: user.name,
          times_completed: group_completed ? 1 : 0
        }
      end
    else
      participations
        .group_by(&:user_id)
        .map do |user_id, parts|
          user = User.find_by(id: user_id)
          {
            user_id: user_id,
            name: user&.name,
            times_completed: parts.count { |p| p.progress == 100 }
          }
        end
        .sort_by { |h| -h[:times_completed] }
    end
  end

  # Returns percentage of group members whose participations are at 100% (integer, 0-100)
  def group_progress
    return nil unless challengeable_type == 'GroupConfig'
    group_users = challengeable.users
    return 0 if group_users.empty?
    participations_by_user = participations.index_by(&:user_id)
    completed_count = group_users.count do |user|
      part = participations_by_user[user.id]
      part && part.progress == 100
    end
    ((completed_count.to_f / group_users.size) * 100).round
  end
end