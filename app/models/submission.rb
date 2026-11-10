class Submission < ApplicationRecord
  belongs_to :bar
  has_many_attached :images

  validates :value, presence: true, numericality: { greater_than: 0 }
  validate :validate_images

  private
  def validate_images
    unless images.attached?
      errors.add(:images, "Upload a photo as proof")
      return
    end

    images.each do |image|
      unless image.content_type.in?(%w[image/jpeg image/png])
        errors.add(:images, "Photos must be jpg or png")
      end

      if image.byte_size > 100.megabytes
        errors.add(:images, "File too large! (max: 100 MB)")
      end
    end
  end
end
