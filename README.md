## Lab Activity 2: Discussion

### Managing the Posts and Notifications

For the posts, I managed them by creating a list of `NewsFeedCard` widgets inside the `newsfeed_screen.dart` file. Each post has its own username, post content, number of likes, date, and optional image. This made it easier to organize and display multiple posts without creating a separate screen or layout for every post.

I also used the `notification.dart` file to create a model for the notifications. It contains the user's name, notification message, time, optional profile picture, and read status. In `notification_screen.dart`, I used `ListView.builder` to display the 20 sample notifications in a scrollable list. This helped organize the notifications and made the screen easier to manage.

### Accomplishing the Enhancements

**Enhancement 1: Dynamic Posts**

I added more posts to the newsfeed and assigned different values to each one, including the username, content, likes, and date. I also implemented an optional image feature so that a post can display an image when one is available or show only its text when there is no image.

**Enhancement 2: Dynamic AppBar Title**

I used a list of page titles and the selected navigation index to change the AppBar title depending on the currently displayed screen. This allows the title to update whenever the user switches between pages.

**Enhancement 3: Additional Bottom Navigation Items**

I added Friends and Profile to the existing Home and Notifications navigation items. I also used `PageView` so users can switch between the screens by tapping the navigation icons or swiping across the pages.

**Enhancement 4: Application Name**

I changed the application title to TorresConnect by creating an `APP_NAME` constant in the `constants.dart` file and using it in the `MaterialApp` configuration.

**Enhancement 5: Color Palette**

I updated the color palette in `constants.dart` using different shades of blue. By keeping the colors in one file, I can easily change the application's theme without manually updating the colors in every screen and widget.

### Challenges Encountered and Solutions

One of the challenges I encountered was organizing multiple posts and notifications without repeating too much code. I addressed this by using reusable widgets and a notification model, allowing me to provide different information for each item.

Another challenge was displaying images only when they were available. I solved this by using conditional statements in the `NewsFeedCard` widget. This allowed the application to display posts with images and posts without images.

I also encountered issues with some syntax errors in the existing widgets, particularly in the post action buttons and comment section. I addressed these by checking the code and correcting the missing widget structures and parameters.

Another challenge was making the AppBar title and bottom navigation work together. I used a selected index and `PageController` to keep track of the current screen and update the title whenever the user changes pages.

Lastly, I encountered a Gradle timeout while running the application on my Android device. I also tested the application using Google Chrome to avoid depending on the Android build process while checking the interface and functionality.

### Conclusion

Through this activity, I learned how to organize posts and notifications using reusable widgets, lists, and data models. I also gained experience in implementing navigation, conditional image display, and dynamic AppBar titles. Overall, this activity helped me improve my understanding of Flutter and how different widgets can work together to create a functional mobile application.
