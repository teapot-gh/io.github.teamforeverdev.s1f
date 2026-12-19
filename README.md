Unofficial manifest to build and install RSDKv4+ and download the Forever mod for it. 

Put Data.rsdk in ~/.var/io.github.teamforeverdev.s1f/ in order to run the game. 

Again, this is unofficial and has nothing to do with Team Forever or the developers of RSDKv4+. I primarily made it for personal use.

# Questionable stuff so far:
-> This runs on x11 video driver and refuses to run on wayland, I am not sure why but hopefully I can do something. I thought that RSDK would support wayland (I could be wrong).

-> There is a build flag added which is needed for the video player in the game to not crash. The 26.08 runtime uses sdl3 with sdl2-compat so this is not expected.

-> The launch script is pretty small and minimal, maybe there could at least be a small TUI or something for dynamic paths of Data.rsdk

-> metainfo and icon and stuff is missing
