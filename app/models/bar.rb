class Bar < ApplicationRecord
  has_many :submissions

  validates :name, presence: true
  validates :goal, presence: true, numericality: { greater_than: 0 }

  def total_progress
    bonus_progress + submissions.where(verified: true).sum(:value)
  end
end
