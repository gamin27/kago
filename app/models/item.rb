class Item < ApplicationRecord
  belongs_to :user
  belongs_to :product

  include AASM

  aasm column: :status do
    state :pending, initial: true
    state :bought
    state :archived

    event :buy do
      transitions from: :pending, to: :bought
    end

    event :archive do
      transitions from: :bought, to: :archived
    end
  end
end
