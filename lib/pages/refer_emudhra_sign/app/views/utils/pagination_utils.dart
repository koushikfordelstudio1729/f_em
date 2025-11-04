class PaginationUtils {
  static List<int> getVisiblePages(int currentPage, int totalPages) {
    if (totalPages <= 6) {
      return List.generate(totalPages, (index) => index + 1);
    }

    List<int> pages = [];

    if (currentPage <= 3) {
      pages.addAll([1, 2, 3, 4, 5]);
      if (totalPages > 5) {
        pages.add(-1);
      }
    } else if (currentPage >= totalPages - 2) {
      pages.add(1);
      pages.add(-1);
      for (int i = totalPages - 4; i <= totalPages; i++) {
        pages.add(i);
      }
    } else {
      pages.add(1);
      pages.add(-1);
      pages.addAll([
        currentPage - 1,
        currentPage,
        currentPage + 1,
      ]);
      pages.add(-1);
      pages.add(totalPages);
    }

    return pages;
  }
}
