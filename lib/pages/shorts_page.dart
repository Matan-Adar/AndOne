import 'package:and_one/models/custom_video.dart';
import 'package:and_one/pages/content_screen.dart';
import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';

class ShortsPage extends StatelessWidget {
  ShortsPage({super.key});

  final List<CustomVideo> reels = [
    CustomVideo(
      title: "Big Buck Bunny",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
      description:
          "Big Buck Bunny tells the story of a giant rabbit with a heart bigger than himself. When one sunny day three rodents rudely harass him, something snaps... and the rabbit ain't no bunny anymore! In the typical cartoon tradition he prepares the nasty rodents a comical revenge.\n\nLicensed under the Creative Commons Attribution license\nhttp://www.bigbuckbunny.org",
      subtitle: "By Blender Foundation",
    ),
    CustomVideo(
      title: "For Bigger Blazes",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
      description:
          "HBO GO now works with Chromecast -- the easiest way to enjoy online video on your TV. For when you want to settle into your Iron Throne to watch the latest episodes. For \$35.\nLearn how to use Chromecast with HBO GO and more at google.com/chromecast.",
      subtitle: "By Google",
    ),
    CustomVideo(
      title: "For Bigger Escape",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4",
      description:
          "Introducing Chromecast. The easiest way to enjoy online video and music on your TV—for when Batman's escapes aren't quite big enough. For \$35. Learn how to use Chromecast with Google Play Movies and more at google.com/chromecast.",
      subtitle: "By Google",
    ),
    CustomVideo(
      title: "For Bigger Fun",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
      description:
          "Introducing Chromecast. The easiest way to enjoy online video and music on your TV. For \$35.  Find out more at google.com/chromecast.",
      subtitle: "By Google",
    ),
    CustomVideo(
      title: "Elephant Dream",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
      description: "The first Blender Open Movie from 2006",
      subtitle: "By Blender Foundation",
    ),
    CustomVideo(
      title: "For Bigger Joyrides",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
      description:
          "Introducing Chromecast. The easiest way to enjoy online video and music on your TV—for the times that call for bigger joyrides. For \$35. Learn how to use Chromecast with YouTube and more at google.com/chromecast.",
      subtitle: "By Google",
    ),
    CustomVideo(
      title: "For Bigger Meltdowns",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4",
      description:
          "Introducing Chromecast. The easiest way to enjoy online video and music on your TV—for when you want to make Buster's big meltdowns even bigger. For \$35. Learn how to use Chromecast with Netflix and more at google.com/chromecast.",
      subtitle: "By Google",
    ),
    CustomVideo(
      title: "Sintel",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
      description:
          "Sintel is an independently produced short film, initiated by the Blender Foundation as a means to further improve and validate the free/open source 3D creation suite Blender. With initial funding provided by 1000s of donations via the internet community, it has again proven to be a viable development model for both open 3D technology as for independent animation film.\nThis 15 minute film has been realized in the studio of the Amsterdam Blender Institute, by an international team of artists and developers. In addition to that, several crucial technical and creative targets have been realized online, by developers and artists and teams all over the world.\nwww.sintel.org",
      subtitle: "By Blender Foundation",
    ),
    CustomVideo(
      title: "Subaru Outback On Street And Dirt",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/SubaruOutbackOnStreetAndDirt.mp4",
      description:
          "Smoking Tire takes the all-new Subaru Outback to the highest point we can find in hopes our customer-appreciation Balloon Launch will get some free T-shirts into the hands of our viewers.",
      subtitle: "By Garage419",
    ),
    CustomVideo(
      title: "Tears of Steel",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
      description:
          "Tears of Steel was realized with crowd-funding by users of the open source 3D creation tool Blender. Target was to improve and test a complete open and free pipeline for visual effects in film - and to make a compelling sci-fi film in Amsterdam, the Netherlands.  The film itself, and all raw material used for making it, have been released under the Creatieve Commons 3.0 Attribution license. Visit the tearsofsteel.org website to find out more about this, or to purchase the 4-DVD box with a lot of extras.  (CC) Blender Foundation - http://www.tearsofsteel.org",
      subtitle: "By Blender Foundation",
    ),
    CustomVideo(
      title: "Volkswagen GTI Review",
      videoUrl:
          "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/VolkswagenGTIReview.mp4",
      description:
          "The Smoking Tire heads out to Adams Motorsports Park in Riverside, CA to test the most requested car of 2010, the Volkswagen GTI. Will it beat the Mazdaspeed3's standard-setting lap time? Watch and see...",
      subtitle: "By Garage419",
    ),
  ];

  final List<String> videos = [
    "https://storage.googleapis.com/thaqlain-staging.appspot.com/videosMP4s/Dua%20for%20Breaking%20the%20Fast%20_%20%23RamadanReflections.mp4",
    "https://storage.googleapis.com/thaqlain-staging.appspot.com/videosMP4s/First%20Words%20of%20Imam%20Ali%20_%20%23ThaqlainShorts.mp4",
    "https://storage.googleapis.com/thaqlain-staging.appspot.com/videosMP4s/Lady%20Khadija's%20Last%20Words%20_%20%23ThaqlainShorts.mp4",
    "https://storage.googleapis.com/thaqlain-staging.appspot.com/videosMP4s/What%20Happened%20on%205th%20and%206th%20Muharram%2060AH_%20_%20%23WithHussainInKarbala.mp4",
    "https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/2.mp4",
    'https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/1.mp4',
    'https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/3.mp4',
    'https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/4.mp4',
    'https://notjustdev-dummy.s3.us-east-2.amazonaws.com/vertical-videos/5.mp4',
    "https://encrypted-vtbn0.gstatic.com/video?q=tbn:ANd9GcQDyBJ2fzO1n4t7sHLKtN7-GToWuXNArnRtbw",
    "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
  ];
  final List<String> images = [
    "https://i.ytimg.com/vi/0ZMtaqRA3G8/sddefault.jpg",
    "https://i.ytimg.com/vi/EWldXDz8mjw/sddefault.jpg",
    "https://i.ytimg.com/vi/i9ptAu0LSP0/hq720.jpg?sqp=-oaymwE2CNAFEJQDSFXyq4qpAygIARUAAIhCGABwAcABBvABAfgBzgWAAoAKigIMCAAQARhlIE8oQzAP&rs=AOn4CLCfP61dvDArQDuwoGCJ0ALtCjjXeQ",
    "https://i.ytimg.com/vi/YAAaOEFQwMw/hq720_2.jpg?sqp=-oaymwE2CNAFEJQDSFXyq4qpAygIARUAAIhCGABwAcABBvABAfgBzgWAAoQHigIMCAAQARhlIFIoUjAP&rs=AOn4CLAdTF_oJDrlmZrnWkN30h3U7re-SA",
    "https://i.ytimg.com/vi/YAAaOEFQwMw/hq720_2.jpg?sqp=-oaymwE2CNAFEJQDSFXyq4qpAygIARUAAIhCGABwAcABBvABAfgBzgWAAoQHigIMCAAQARhlIFIoUjAP&rs=AOn4CLAdTF_oJDrlmZrnWkN30h3U7re-SA",
    "https://i.ytimg.com/vi/YAAaOEFQwMw/hq720_2.jpg?sqp=-oaymwE2CNAFEJQDSFXyq4qpAygIARUAAIhCGABwAcABBvABAfgBzgWAAoQHigIMCAAQARhlIFIoUjAP&rs=AOn4CLAdTF_oJDrlmZrnWkN30h3U7re-SA",
    "https://i.ytimg.com/vi/YAAaOEFQwMw/hq720_2.jpg?sqp=-oaymwE2CNAFEJQDSFXyq4qpAygIARUAAIhCGABwAcABBvABAfgBzgWAAoQHigIMCAAQARhlIFIoUjAP&rs=AOn4CLAdTF_oJDrlmZrnWkN30h3U7re-SA",
    "https://i.ytimg.com/vi/YAAaOEFQwMw/hq720_2.jpg?sqp=-oaymwE2CNAFEJQDSFXyq4qpAygIARUAAIhCGABwAcABBvABAfgBzgWAAoQHigIMCAAQARhlIFIoUjAP&rs=AOn4CLAdTF_oJDrlmZrnWkN30h3U7re-SA",
    "https://i.ytimg.com/vi/YAAaOEFQwMw/hq720_2.jpg?sqp=-oaymwE2CNAFEJQDSFXyq4qpAygIARUAAIhCGABwAcABBvABAfgBzgWAAoQHigIMCAAQARhlIFIoUjAP&rs=AOn4CLAdTF_oJDrlmZrnWkN30h3U7re-SA",
    "https://i.ytimg.com/vi/YAAaOEFQwMw/hq720_2.jpg?sqp=-oaymwE2CNAFEJQDSFXyq4qpAygIARUAAIhCGABwAcABBvABAfgBzgWAAoQHigIMCAAQARhlIFIoUjAP&rs=AOn4CLAdTF_oJDrlmZrnWkN30h3U7re-SA",
    "https://i.ytimg.com/vi/0ZMtaqRA3G8/sddefault.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: SafeArea(
        child: Container(
          child: Stack(
            children: [
              //We need swiper for every content
              Swiper(
                itemBuilder: (BuildContext context, int index) {
                  return ContentScreen(
                    src: videos[index].toString(),
                    //imageSRC: images[index],
                  );
                },
                itemCount: reels.length,
                scrollDirection: Axis.vertical,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
