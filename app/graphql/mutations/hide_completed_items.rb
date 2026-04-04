# frozen_string_literal: true

module Mutations
  class HideCompletedItems < Mutations::BaseMutation
    description "完了済みアイテムをまとめて非表示にする"

    field :count, Integer, null: false

    def resolve
      count = context[:current_user].items.where(status: %w[bought archived]).update_all(hidden: true)
      { count: count }
    end
  end
end
