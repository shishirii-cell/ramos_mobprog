Lab Activity 3A: Discussion

1. How did you integrate the widgets to another screen?

I integrated the existing reusable widgets into the Profile Screen to maintain consistency and avoid writing the same code again. I reused the PostCard widget from the Newsfeed Screen to display posts under the Posts tab of the Profile Screen. This allowed the profile page to have the same post layout, including the user's name, post content, images, likes, comments, and share buttons.

I also created separate sections for the About and Photos tabs. The About tab displays basic personal information, while the Photos tab uses GridView to organize the uploaded photos into a grid layout.

2. What challenges did you encounter and how did you address them?

One of the challenges I encountered was integrating the existing widgets into another screen without affecting their original functionality. I addressed this by reusing the PostCard widget and providing the required values, such as the username, post content, date, number of likes, and image paths.

Another challenge was handling images from different sources, such as local assets and network URLs. I addressed this by using image-loading conditions and fallback widgets to prevent errors when an image is unavailable or empty.

I also encountered issues with screen navigation and layout adjustments. I resolved these by adding the Profile Screen to the existing PageView and connecting it to the bottom navigation bar. I used Flutter's layout widgets to organize the profile information, tabs, posts, and photo grid properly.

3. What did you learn from this activity?

Through this activity, I learned how reusable widgets make application development more organized and efficient. Instead of creating the same post layout again, I was able to use an existing widget on another screen. I also learned how to manage image sources, organize screen layouts, and connect multiple screens using navigation.