## Lab Activity 3: Discussion

### Integrating the Profile Widgets

I added `ProfileScreen` to the existing `PageView`, so it works with the app's Profile navigation item and keeps the same bottom navigation and app bar. The profile is divided into Posts, About, and Photos tabs with Flutter's `DefaultTabController`, `TabBar`, and `TabBarView`. The Posts tab reuses the `PostCard` widget from the newsfeed, while `CustomButton` keeps the profile action button reusable. The Photos tab uses `GridView.builder` to arrange images in a three-column grid.

### Enhancements and Challenges

The profile shows the account name and sample follower and following counts, which can be changed in `profile_screen.dart`. About information is grouped into simple list tiles. To support both local assets and network URLs, I added the reusable `ProfileImage` widget and used it for avatars, post photos, and the profile gallery. It shows a person icon when a value is empty or the image cannot load. The notification data model is now in `custom_info.dart`, and the reusable post widget is in `widgets/post_card.dart`.

A challenge was connecting a new tabbed screen to the existing page navigation without replacing the app structure. I solved this by placing the profile screen directly in the fourth `PageView` slot. Another challenge was handling different image sources consistently; a shared image widget checks whether the source is a URL or asset path and provides a fallback for blank or invalid images. Reusing `PostCard` also kept the profile posts visually consistent with the newsfeed.

### Conclusion

This activity helped me practice composing Flutter screens from reusable widgets, adding tab navigation, and using a grid layout. It also showed how a shared image component and post card can be used across more than one screen.