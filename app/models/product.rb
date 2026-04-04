class Product < ApplicationRecord
  acts_as_paranoid

  belongs_to :user
  has_many :items, dependent: :destroy

  validates :name, presence: true

  before_save :set_reading, if: :name_changed?

  private

  def set_reading
    self.reading = YahooReadingService.call(name)
  end
end
