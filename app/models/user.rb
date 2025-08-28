class User < ApplicationRecord
    has_many :participations
    has_many :challenges, through: :participations

    def admin?  
        self.admin
    end
end