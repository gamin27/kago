# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    field :create_item, mutation: Mutations::CreateItem
    field :buy_item, mutation: Mutations::BuyItem
    field :archive_item, mutation: Mutations::ArchiveItem
    field :delete_item, mutation: Mutations::DeleteItem
    field :hide_completed_items, mutation: Mutations::HideCompletedItems
  end
end
