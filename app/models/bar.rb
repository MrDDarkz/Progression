class Bar < ApplicationRecord
  has_many :submissions

  validates :name, presence: true
  validates :progress, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :goal, presence: true, numericality: { greater_than: 0 }

  def total_progress
    progress + submissions.where(is_invalid: false).sum(:value)
  end
end
