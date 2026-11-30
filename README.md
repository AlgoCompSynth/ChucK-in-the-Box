# ChucK-in-the-Box - Computer music development on the Raspberry Pi Zero 2 W

## What is this?
ChucK-in-the-Box is a command-line based toolset for making computer
music on the Raspberry Pi Zero 2 W. ChucK-in-the-Box is built on the
64-bit version of Raspberry Pi OS Lite and contains

1. the [ChucK](https://chuck.stanford.edu/) audio programming language,
2. the [Faust](https://faust.grame.fr/) audio programming language,
3. the default and Faust [ChuGins](https://github.com/ccrma/chugins),
and
4. audio tools:
    - [PipeWire](https://docs.pipewire.org/),
    - [WirePlumber](https://pipewire.pages.freedesktop.org/wireplumber/),
    - [rtkit](https://venam.net/blog/unix/2025/03/24/rtkit.html), and
    - [ALSA](https://www.alsa-project.org/wiki/Main_Page).

## Audio Hardware Notes
 
All Raspberry Pi boards have HDMI output. So if you're hooked up to an
HDMI monitor with audio, you don't need to buy anything for audio
output. If you're running headless, you can use an HDMI audio extractor
or HDMI capture card that has audio outputs. However, there's no audio
_input_ by default on a Raspberry Pi - if you need audio input, you'll
need additional hardware.

Another option is a plug-and-play USB audio device. There are expensive
ones and inexpensive ones. Most of the inexpensive ones only do 16 bit
/ 48 kilohertz audio, so check the specifications carefully. I have had
good results with USB gaming headsets, although you'll have to use great
caution to protect your ears as you would with any headset.

Finally, ChucK-in-the-Box supports Bluetooth audio, including
microphones, speakers, headphones and headsets. There are latency and
connection issues with Bluetooth audio, but for development it's a
convenient option.
 
## [Enclosures for the Pi Zero 2 W.md](docs/Enclosures-for-the-Pi-Zero-2-W.md)

## [Raspberry Pi Zero 2 W Setup](docs/Raspberry-Pi-Zero-2-W-Setup.md)

## [Audio Example Walkthrough.md](docs/Audio-Example-Walkthrough.md)
