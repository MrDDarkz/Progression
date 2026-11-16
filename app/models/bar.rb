class Bar < ApplicationRecord
  has_many :submissions

  validates :name, presence: true
  validates :goal, numericality: { greater_than: 0 }

  def total_progress
    bonus_progress + submissions.where(verified: true).sum(:value)
  end

  enum :theme, {
    default: "default",
    red: "red",
    green: "green",
    blue: "blue",
    orange: "orange"
  }, prefix: true
end
