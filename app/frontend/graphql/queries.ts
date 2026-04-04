import { gql } from '@apollo/client/core'

export const ITEMS_QUERY = gql`
  query Items {
    items {
      id
      status
      hidden
      product {
        id
        name
      }
    }
  }
`

export const HIDE_COMPLETED_ITEMS_MUTATION = gql`
  mutation HideCompletedItems {
    hideCompletedItems(input: {}) {
      count
    }
  }
`

export const PRODUCTS_QUERY = gql`
  query Products($query: String) {
    products(query: $query) {
      id
      name
    }
  }
`

export const BUY_ITEM_MUTATION = gql`
  mutation BuyItem($id: ID!) {
    buyItem(input: { id: $id }) {
      item {
        id
        status
      }
      errors
    }
  }
`

export const ARCHIVE_ITEM_MUTATION = gql`
  mutation ArchiveItem($id: ID!) {
    archiveItem(input: { id: $id }) {
      item {
        id
        status
      }
      errors
    }
  }
`

export const CREATE_ITEM_MUTATION = gql`
  mutation CreateItem($productName: String!) {
    createItem(input: { productName: $productName }) {
      item {
        id
        status
        product {
          id
          name
        }
      }
      errors
    }
  }
`
