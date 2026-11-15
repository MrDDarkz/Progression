class Submission < ApplicationRecord
  belongs_to :bar
  has_many_attached :images

  before_create :auto_verify

  validates :value, numericality: {
    greater_than: 0,
    message: ": Invalid"
 }
  validates :student_id, numericality: {
    # greater_than_or_equal_to: 39000,
    less_than_or_equal_to: 50000,
    message: "ID: Invalid"
  }
  validate :validate_images

  private
  def validate_images
    unless images.attached?
      errors.add(:images, "must have the following: selfie, map(if required), and distance")
      return
    end

    images.each do |image|
      unless image.content_type.in?(%w[image/jpeg image/png])
        errors.add(:images, ": Invalid format, must be png or jpg")
      end

      if image.byte_size > 100.megabytes
        errors.add(:images, ": Too large (max: 100 MB)")
      end
    end
  end

  def auto_verify
    if self.value <= 10
      self.verified = true
    end
  end
end
