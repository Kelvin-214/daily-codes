# Video Notes VLC Extension

Video Notes is a custom VLC extension that allows you to add, save, and revisit notes at specific points in your videos. 
Think of it like highlighting parts of a book, but for videos—perfect for long tutorials, lectures, or reference videos.

## Features
- Add notes at any timestamp in a video.
- Notes are saved to a file, so they persist across sessions.
- Hover over or click timeline dots to see notes.
- Easy to install and use on VLC (Linux, Windows).

## Installation
### For Linux
1. Copy `video_notes.lua` into VLC's Lua extensions folder:
2. Restart VLC.
3. Play a video and go to **View → Extensions → Video Notes**.

### For Windows
1. Copy `video_notes.lua` into VLC's Lua extensions folder:
   C:\Users\<YourUsername>\AppData\Roaming\vlc\lua\extensions\
   - If the folder doesn’t exist, create it.
2. Restart VLC.
3. Open a video and go to View → Extensions → Video Notes.

## Usage
1. Click **Add Note** to create a note at the current video timestamp.
2. Notes appear in the panel and are saved automatically.
3. Click or hover timeline markers to see the notes.

## Notes
- Tested on VLC 3.x for Linux.
- Works best on videos where precise timestamps are useful.
- Contributions and improvements are welcome!

## License
This project is open source and can be freely used and modified. Feel free to contribute any changes you see fit.

