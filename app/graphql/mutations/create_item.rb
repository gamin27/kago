# frozen_string_literal: true

module Mutations
  class CreateItem < Mutations::BaseMutation
    description "アイテムを追加する（商品が未登録なら自動で Product を作成）"

    argument :product_name, String, required: true

    field :item, Types::ItemType, null: true
    field :errors, [String], null: false

    def resolve(product_name:)
      user = context[:current_user]
      product = user.products.find_or_create_by!(name: product_name)
      item = user.items.create(product: product)

      if item.persisted?
        { item: item, errors: [] }
      else
        { item: nil, errors: item.errors.full_messages }
      end
    end
  end
end
