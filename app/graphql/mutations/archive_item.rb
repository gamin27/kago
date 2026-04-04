# frozen_string_literal: true

module Mutations
  class ArchiveItem < Mutations::BaseMutation
    description "アイテムをアーカイブする"

    argument :id, ID, required: true

    field :item, Types::ItemType, null: true
    field :errors, [String], null: false

    def resolve(id:)
      item = context[:current_user].items.find(id)
      item.archive!
      { item: item, errors: [] }
    rescue AASM::InvalidTransition => e
      { item: nil, errors: [e.message] }
    end
  end
end
