# Connect – Social Media Application

## Project Description
This project is a Flutter-based social media application called Connect. It displays a newsfeed with sample posts, user profile pictures, post content, images, likes, comments, and notifications. It also includes Home, Notifications, and Profile navigation tabs.

## Implemented Enhancements

### 1. Dynamic Post Image
I created a separate widget called `PostImage` in `post_image.dart` to handle the display of post images.

In `newsfeed_card.dart`, I integrated the `PostImage` widget using the `hasImage` condition. When `hasImage` is true, the application displays the specified image. When it is false or null, no image is displayed.

This makes the newsfeed dynamic because each post can either contain an image or display only its text content.

### 2. Custom Profile Avatar
I created a reusable `ProfileAvatar` widget in `profile_avatar.dart`. Instead of using the default person icon, I used an image named `avatar.jpg` stored inside the `assets/images/` folder.

The avatar is displayed beside the post owner's information and in the comment section.

### 3. Widget-Based Like and Comment Buttons
I created separate reusable widgets for the Like and Comment buttons.

- `LikeButton` – Displays the Like icon and the number of likes.
- `CommentButton` – Displays the Comment icon and label.

These widgets help organize the code and make the buttons reusable.

## How the Image Was Integrated into newsfeed_card.dart

The image was integrated by creating a separate `PostImage` widget. This widget accepts an image path as a parameter and uses `Image.asset()` to display the image.

The `hasImage` property in `NewsfeedCard` determines whether the image should appear. If the value is true, the `PostImage` widget is displayed with the specified image path. Otherwise, the image widget is not included in the layout.

This approach allows different posts to have images or remain text-only without requiring separate newsfeed card designs.

## Lab Activity 2A: Discussion

### 1. How did you manage to do the posts and notifications efficiently?

I managed the posts by creating reusable widgets and organizing the post information properly. I added 10 sample posts with different users, post contents, dates, likes, and image conditions. For the notifications, I created a separate `NotificationWidget` and used `ListView.builder` to display 20 notifications. This made the code more organized and easier to manage because I did not need to create each notification manually.

### 2. How did you accomplish the enhancements? What challenges did you encounter, and how did you address them?

I accomplished the enhancements by updating the color palette in `constants.dart`, making the AppBar title change depending on the selected navigation tab, adding a Profile tab, and connecting the Notifications tab to its own screen. I also changed the application name to Connect.

One challenge I encountered was making sure that the different screens worked properly with the bottom navigation bar. I addressed this by using `PageView` and `PageController` to connect the pages with their corresponding navigation items. I also encountered some analyzer warnings, such as deprecated imports and unnecessary `const` keywords. I fixed them by updating the imports and adjusting the code. After making the changes, I used `flutter analyze` to check the project and make sure there were no remaining issues.

## Project Assets

- `assets/images/` – Contains the post image and profile avatar.
- `assets/icons/` – Contains icon assets.
- `assets/fonts/` – Contains custom font files.

## Technologies Used

- Flutter
- Dart
- Material UI
- Flutter ScreenUtil

## Developer
Nate Hidalgo