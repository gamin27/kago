# frozen_string_literal: true

module Types
  class ItemType < Types::BaseObject
    field :id, ID, null: false
    field :status, String, null: false
    field :hidden, Boolean, null: false
    field :product, Types::ProductType, null: false
  end
end
