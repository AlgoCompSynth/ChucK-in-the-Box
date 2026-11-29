# Raspberry Pi Zero 2 W Setup

## Introduction

The Raspberry Pi Zero 2 W was the initial target configuration
for ChucK-in-the-Box. When compared with other small boards
for embedded audio - for example, the Electro-Smith Daisy or a
Teensy 4.1 - the Pi Zero 2 W has a lot going for it:

- $15US purchase price,
- Four 1 GHz 64-bit Arm cores,
- 512 MiB of RAM,
- Full 32-bit or 64-bit Linux OS and audio: ALSA, JACK,
  PulseAudio, PipeWire, and
- It will run ChucK!

The only major downsides are that it uses more electrical
power than a Daisy or Teensy, and 512 MB isn't enough RAM to
support multi-job GCC compiles or a graphical desktop. But
it's plenty for many audio applications, even two-dimensional
physical models and retro gaming.

Because of the RAM limitation, ChucK-in-the-Box on the
Raspberry Pi Zero 2 W differs from the Raspberry Pi 4 and 5
versions:

- The Zero 2 W is based on the PiOS Lite version - there is
no desktop, and
- only ALSA and PulseAudio are supported - JACK, PipeWire and
WirePlumber are not installed.

## Flashing the microSD card

You will need at least a 64 GB microSD card and a card writer
on a Windows, MacOS or Linux computer. Use the [Raspberry Pi
Imager](https://www.raspberrypi.com/software/).

On the "Select your Raspberry Pi device" page, selct the
Raspberry Pi Zero 2 W. Then press the "Next" button.

On the "Choose operating system" page, select "Raspberry Pi OS
(other)". On the next page, select "Raspberry Pi OS Lite
(64-bit)" and press "Next".

On the "Select your storage device" page, select the microSD
card. ***If you don't see your microSD card, you will need
to make sure one is present before continuing!*** Once the
card is selected, press "Next".

On the "Customisation: Choose hostname" page, enter your
desired name and press "Next". Fill in the "Customisation:
Localisation" form and press "Next". Fill in the
"Customisation: Choose username" form and press "Next".

On the "Customisation: Choose Wi-Fi" page, fill in your Wi-Fi
credentials and press "Next". ***Note that the Raspberry Pi
Zero 2 W can only connect to 2.4 GHz Wi-Fi local area
networks. It won't recognize faster ones!***

On the "Customisation: SSH authentication" page, enable SSH
and select "Use password authentication". Then press "Next".
"Use public key authentication" is an advanced technique;
don't choose it unless you know what you're doing.

On the "Customisation: Raspberry Pi Connect", don't enable
Raspberry Pi Connect. Doing so will disrupt the setup
process! If you want to use Raspberry Pi Connect, read the
documentation at
<https://www.raspberrypi.com/documentation/services/connect.html#introduction>
and then set it up after you have logged in to the Zero 2 W.

After all the "Customisation" pages, you will be on the "Write
image" page. Press the "Write" button. You will land on a
confirmation page to make sure you want to write the image.
If you're sure you entered everything correctly, go ahead and
press the red button. If not, you can "Cancel" and page back
through all the settings with the "Back" button, fix any
errors, and page forward with "Next" to the "Write image"
page.

Once the image is written and verified, you'll see a "Write
finished!" page. Press the "Finish" button, remove the
microSD card and insert it into the microSD card holder in the
Raspberry Pi Zero 2 W.

## First boot

### Power up and SSH

Power the Raspberry Pi Zero 2 W on and wait. The first boot
takes some time. When it's done, the Pi will appear on your
Wi-Fi network as `hostname.local`, where `hostname` is the
hostname you set up.

Once the system appears, do `ssh username@hostname.local`. In
the following examples, the `username` is `znmeb` and the
`hostname` is `albatross`.

The first time you do this, you will see something like this:

```
The authenticity of host 'albatross.local (192.168.1.16)' can't be established.
ED25519 key fingerprint is: SHA256:gk4P1VQpw4YOQd8TeMYjde+qoGtkcCJcvwpnXmAvD38
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])?
```

Enter "yes" to proceed. You will see something like this:

```
Warning: Permanently added 'albatross.local' (ED25519) to the list of known hosts.
znmeb@albatross.local's password:
```

Enter the password you set when you flashed the microSD card.

### Upgrade and `git`

Raspberry Pi OS (PiOS) Lite does not have `git` installed. So
you will need to type:

```
sudo apt update
sudo apt dist-upgrade -y
sudo apt install -y git
```

### Locale settings

Raspberry Pi OS sets the default locale to "Great Britain
UTF-8". If that's not what you want, do `sudo raspi-config`
and change the settings in the `Localisation Options` menu.

### Reboot

Finally, reboot - both the upgrade and optional localisation
change require it.

```
sudo reboot
```

## Installing ChucK-in-the-Box

Clone the ChucK-in-the-Box repository:

```
mkdir -p ~/Projects
cd ~/Projects
git clone https://github.com/AlgoCompSynth/ChucK-in-the-Box.git
```

Run the install script:

```
cd ChucK-in-the-Box
./1-chuck-from-source.sh
```

This takes about 45 minutes, because the 512 MB of RAM in the
Pi Zero 2 W only allows one GCC compile at a time, instead of
one compile in each of the four cores in the processor.

You should see something like this:

```
* ChucK from Source *
LOGFILE: /home/znmeb/Logfiles/1-chuck-from-source.log
Testing for installed PulseAudio support

PulseAudio is not installed. You will need it only
if you want to use Bluetooth audio. However, if you
don't intend to use Bluetooth audio, you can still
install PulseAudio.


Do you want to install PulseAudio (y/n)?
```

As the message states, you only need PulseAudio if you want to
use Bluetooth audio.


* ChucK from Source *
LOGFILE: /home/znmeb/Logfiles/1-chuck-from-source.log
Testing for installed PulseAudio support
Do you want to install PulseAudio (y/n)?n
PulseAudio won't be installed.
CHUCK_DRIVERS: linux-alsa


This takes about 40 minutes. When it is done you will see

```
Copying status query scripts to /home/znmeb/.local/bin
Updating apt-file database
Updating locate database

* Finished ChucK from Source *
```

If you don't see that, an error has occurred. You can open an issue by
typing

```
./scripts/open-issue.sh
```

and filling out the form at
<https://github.com/AlgoCompSynth/ChucK-in-the-Box/issues/new>.

## If you change your mind about PulseAudio

If you decide you want PulseAudio, you can install it by
typing

```
❯ ./scripts/pulseaudio.sh

*** PulseAudio ***
LOGFILE: /home/znmeb/Logfiles/pulseaudio.log
*** Finished PulseAudio ***
```

## Next steps

The system should be ready to use after a reboot. If you're
new to ChucK, the book [Programming for Musicians and
Digital Artists: Creating music with
ChucK](https://www.manning.com/books/programming-for-musicians-and-digital-artists)
and the YouTube playlist [Creating Electronic Music with
ChucK](https://youtube.com/playlist?list=PL-9SSIBe1phI_r3JsylOZXZyAXuEKRJOS&si=48f53yc_keycYWE0)
will get you going.

USB audio devices and HDMI audio devices should just just work
in either ALSA (`chuck --driver:alsa`, which is the default),
or PulseAudio (`chuck --driver:pulse`) mode, if you've
installed PulseAudio.
