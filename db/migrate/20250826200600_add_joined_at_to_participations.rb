class AddJoinedAtToParticipations < ActiveRecord::Migration[7.2]
  def change
    add_column :participations, :joined_at, :datetime
  end
end
