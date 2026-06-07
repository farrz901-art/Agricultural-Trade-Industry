export class ExpertItem<T> {
  endRow: number = 0
  hasNextPage: boolean = true
  hasPreviousPage: boolean = true
  isFirstPage: boolean = true
  isLastPage: boolean = true
  list: T[] = []
}