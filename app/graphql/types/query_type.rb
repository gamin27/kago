# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :items, [Types::ItemType], null: false,
      description: "ログインユーザーのアイテム一覧"

    def items
      context[:current_user].items.includes(:product)
    end

    field :products, [Types::ProductType], null: false,
      description: "ログインユーザーの商品候補一覧（サジェスト用）" do
      argument :query, String, required: false
    end

    def products(query: nil)
      scope = context[:current_user].products
      query.present? ? scope.where("name LIKE :q OR reading LIKE :q", q: "%#{query}%") : scope
    end
  end
end
