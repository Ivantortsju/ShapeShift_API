class AddTimesCompletedToParticipations < ActiveRecord::Migration[7.2]
  def change
    add_column :participations, :times_completed, :integer, default: 0, null: false
  end
end
