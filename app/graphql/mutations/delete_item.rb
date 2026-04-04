# frozen_string_literal: true

module Mutations
  class DeleteItem < Mutations::BaseMutation
    description "アイテムを削除する"

    argument :id, ID, required: true

    field :errors, [String], null: false

    def resolve(id:)
      item = context[:current_user].items.find(id)
      item.destroy!
      { errors: [] }
    end
  end
end
