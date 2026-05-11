import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_management_model.freezed.dart';
part 'listing_management_model.g.dart';

enum ListingFilter {
  all,
  approved,
  pending,
  paused,
  sold,
  rejected,
  flagged;
  
  String get displayName {
    switch (this) {
      case ListingFilter.all:
        return 'All';
      case ListingFilter.approved:
        return 'Approved';
      case ListingFilter.pending:
        return 'Pending';
      case ListingFilter.paused:
        return 'Paused';
      case ListingFilter.sold:
        return 'Sold';
      case ListingFilter.rejected:
        return 'Rejected';
      case ListingFilter.flagged:
        return 'Flagged';
    }
  }
}

enum ListingSort {
  newest,
  oldest,
  priceHigh,
  priceLow;
  
  String get displayName {
    switch (this) {
      case ListingSort.newest:
        return 'Newest First';
      case ListingSort.oldest:
        return 'Oldest First';
      case ListingSort.priceHigh:
        return 'Highest Price';
      case ListingSort.priceLow:
        return 'Lowest Price';
    }
  }
}

@freezed
class ListingManagementState with _$ListingManagementState {
  const factory ListingManagementState({
    @Default(ListingFilter.all) ListingFilter filter,
    @Default(ListingSort.newest) ListingSort sort,
    @Default('') String searchQuery,
  }) = _ListingManagementState;

  factory ListingManagementState.fromJson(Map<String, dynamic> json) =>
      _$ListingManagementStateFromJson(json);
}
