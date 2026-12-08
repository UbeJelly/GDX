# GDX

My personalized music player. Simple, light, and extensible.

![GDX_preview.png](.github/GDX_preview.png)

It reads the music files on the Music folder only, then loads every metadata to the menu. It supports shuffling and looping tracks.

It's designed to start playing once you opened it, and keep playing the tracks until you close the program.


## Controls

| Keyboard/Mouse | Actions |
|-|-|
| Up key, Left key, Scroll up | Move up to previous track |
| Down key, Right key, Scroll down | Move down to next track |
| Page Up key | Jump up to previous 4th track |
| Page Down key | Jump down to next 4th track |

Buttons:
- Play - plays and pauses the music tracks
- Loop - toggles between 'all' and 'single' loop track
- Shuffle - toggles on and off queue shuffling


## Libraries/Addons
- godot-carousel-container - https://github.com/QiNuoTu/godot-carousel-container
- Godot-MusicMetadata - https://github.com/NovaDC/Godot-MusicMetadata

> [!NOTE]  
> I adjusted the carousel class here, so using the same from their repository will need some adjustments too.


### Assets
- Free icons from https://icons8.com/
- Mister Firley font, CC0 License https://creativecommons.org/publicdomain/zero/1.0/
- Massive Retaliation font, CC0 License
- Zero Cool font, SIL Open Font License http://scripts.sil.org/OFL
- Scratch Speed.wav sfx by Rache, https://freesound.org/people/Racche/sounds/160909/, CC BY 3.0 License https://creativecommons.org/licenses/by/3.0/


## Disclaimer

This project doesn't contain any copyrighted material in it. It just basically reads whatever the users have saved copies of tracks in their Music folder, that's all.


## License
Uses MIT license. See [LICENSE.md](LICENSE.md).