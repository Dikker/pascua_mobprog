# pascua_mobprog

## Lab Activity 3: discussion

**How widgets were integrated across screens:**
Custom reusable widgets such as `PostCard` (formerly `NewsfeedCard`), `CustomInfo` (formerly `NotificationWidget`), `CustomButton`, and `CustomText` were imported into `ProfileScreen`, `NewsfeedScreen`, and `NotificationScreen`. By passing parameters like `userName`, `postContent`, `avatarImage`, and `isNetworkImage`, the same widget layouts were reused across the Newsfeed, Notifications, and Profile tabs without duplicating UI code.

**Challenges encountered and how they were addressed:**
1. **Scrolling inside `TabBarView`:** Placing a `TabBarView` inside a `SingleChildScrollView` requires giving the `TabBarView` a bounded height using a `SizedBox` and setting `primary: false` on `GridView.count` to prevent unbounded height and scroll conflicts.
2. **Handling empty vs. asset/network images:** Added conditional checks in the avatar helper method so that when `avatarImage` is empty, it safely falls back to a default `Icon(Icons.person)` instead of throwing an image loading error.