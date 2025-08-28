class Participation < ApplicationRecord
  belongs_to :user
  belongs_to :challenge

  # Calculates progress as a float between 0.0 and 1.0 based on elapsed time since joined_at
  def progress
    return 0 unless joined_at && challenge&.duration && challenge&.duration_type
    elapsed_seconds = (Time.current - joined_at).to_f
    duration_seconds =
      case challenge.duration_type
      when 'seconds'
        challenge.duration
      when 'minutes'
        challenge.duration * 60
      when 'hours'
        challenge.duration * 3600
      else
        challenge.duration * 60 # default to minutes
      end
    progress = elapsed_seconds / duration_seconds
    [(progress * 100).round, 100].min
  end

  def as_json(options = {})
    super(options).merge(
      progress: progress,
      challenge_name: challenge&.name,
      user_name: user&.name
    )
  end
end