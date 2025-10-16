class TodoItem < ApplicationRecord
  STATUSES = %i[pending finished]

  belongs_to :user

  enum :status, STATUSES

  validates :title, presence: true
  validate :expiration_date_cannot_be_in_the_past

  before_save :set_finished_at, if: :status_changed?

  def expiration_date_cannot_be_in_the_past
    if finished_at.present? && finished_at < Date.today
      errors.add(:finished_at, "can't be in the past")
    end
  end

  def set_finished_at
    self.finished_at = Date.today if finished?
  end
end
