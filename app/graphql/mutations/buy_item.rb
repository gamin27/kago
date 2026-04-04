# frozen_string_literal: true

module Mutations
  class BuyItem < Mutations::BaseMutation
    description "アイテムを購入済みにする"

    argument :id, ID, required: true

    field :item, Types::ItemType, null: true
    field :errors, [String], null: false

    def resolve(id:)
      item = context[:current_user].items.find(id)
      item.buy!
      { item: item, errors: [] }
    rescue AASM::InvalidTransition => e
      { item: nil, errors: [e.message] }
    end
  end
end
