# Lab Activity 3: Discussion

I added the profile screen as the third page of the app. The home screen already had a PageView and a bottom navigation bar, and the Profile page was only a text saying My Profile, so I replaced it with ProfileScreen(). The app bar title also changes now, Kwentuhan on Home, Notifications on the second page, and my name "Mau Quizon" on the Profile page.

Most of the profile screen is made of widgets I already had. CustomText is used for the name and the followers count, and the Follow and Message buttons use the new CustomButton. For the Posts tab I reused PostCard (the old newsfeed_card), and the About tab reuses CustomInformation (the old notification widget). The only new thing is the Photos tab, which is a GridView.count with two columns. I used NestedScrollView and TabBarView for the tabs, so there is no fixed height and no big empty space under the content.

The part that gave me the most trouble was the images. My posts and profile use both asset images and links, so I made two helpers in constants.dart, buildAvatar() and buildImage(). They check if the path starts with http. If it does, they use NetworkImage, and if not, AssetImage. When the path is empty, an avatar shows a person icon and a picture shows a placeholder box. The placeholder also shows up when an image fails to load, so the app does not crash.

At first I thought my code was wrong, because some of my Pinterest links would not show while the asset images worked fine. So I asked AI for help, and it explained the problem to me. Pinterest blocks requests that come from apps, and Chrome blocks them too because of CORS. On Android I added a browser-style User-Agent to NetworkImage. On Chrome I sent the links through the wsrv.nl image proxy. For the ones that still did not load, I saved the pictures into assets/images/ and used the asset path instead.

I also got 404 errors for asset images like profile.jpg. Some files were missing or had a different name than in my code. I checked the names, made sure the folder is listed in pubspec.yaml, and restarted the app, because hot reload does not pick up newly added assets.
