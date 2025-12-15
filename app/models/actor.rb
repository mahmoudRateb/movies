class Actor < ApplicationRecord
  has_many :jobs
  has_many :movies, through: :jobs

  #This is a comment
  def self.search(search)
    if search
      Actor.where('name LIKE ?', "%#{search}%")
    else
      Actor.all
    end
  end
end
