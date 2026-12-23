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

## Flashing the microSD card

You will need at least a 64 GB microSD card and a card writer
on a Windows, MacOS or Linux computer. Use the [Raspberry Pi
Imager](https://www.raspberrypi.com/software/).

On the "Select your Raspberry Pi device" page, select the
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
`hostname` is `egret`.

The first time you do this, you will see something like this:

```
The authenticity of host 'egret.local (192.168.1.16)' can't be established.
ED25519 key fingerprint is: SHA256:gk4P1VQpw4YOQd8TeMYjde+qoGtkcCJcvwpnXmAvD38
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])?
```

Enter "yes" to proceed. You will see something like this:

```
Warning: Permanently added 'egret.local' (ED25519) to the list of known hosts.
znmeb@egret.local's password:
```

Enter the password you set when you flashed the microSD card.

### Upgrade and `git`

Raspberry Pi OS (PiOS) Lite does not have `git` installed. So
you will need to type:

```
sudo apt update -qq && sudo apt install -qqy git
```

### Locale settings

Raspberry Pi OS sets the default locale to "Great Britain
UTF-8". If that's not what you want, do `sudo raspi-config`
and change the settings in the `Localisation Options` menu.

### Reboot

Finally, reboot - the optional localisation change requires it.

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
cd ChucK-in-the-Box/pios-lite
./1-install-all.sh
```

This takes about 18 minutes on a Raspberry Pi Zero 2 W. You should see
something like this:

```
* Install All *
LOGFILE: /home/znmeb/Logfiles/1-install-all.log

..Binary installs

** Upgrade System **
LOGFILE: /home/znmeb/Logfiles/upgrade-system.log
[sudo] password for znmeb:
** Finished Upgrade System **

real    0m57.416s
user    0m0.636s
sys     0m0.324s

** Base Packages **
LOGFILE: /home/znmeb/Logfiles/base-packages.log
** Finished Base Packages **

real    4m30.893s
user    0m0.032s
sys     0m0.101s

** Terminal Setup **
Creating $HOME/.local/bin
Setting base configuration files
Setting starship activation
** Finished Terminal Setup **

real    0m0.160s
user    0m0.019s
sys     0m0.032s

..Source installs

** Default ChuGins **
LOGFILE: /home/znmeb/Logfiles/default-chugins.log
CHUGINS_VERSION: 1.5.5.0
Cloning https://github.com/ccrma/chugins.git
Building default ChuGins
Installing default ChuGins
** Finished Default ChuGins **

real    4m34.626s
user    4m29.000s
sys     0m23.511s

** Faust ChuGin **
LOGFILE: /home/znmeb/Logfiles/faust-chugin.log
Setting LLVM PATH
Building Faust ChuGin
Installing Faust ChuGin
** Finished Faust ChuGin **

real    0m26.341s
user    0m21.034s
sys     0m2.249s

** Python AMY module **
LOGFILE: /home/znmeb/Logfiles/python-amy-module.log
Cloning https://github.com/shorepine/amy.git

Creating Python virtual environment /home/znmeb/amy_venv
'source /home/znmeb/amy_venv/bin/activate' to activate it and use AMY

Activating /home/znmeb/amy_venv
Installing Python AMY module
Deactivating /home/znmeb/amy_venv
** Finished Python AMY module **

real    5m12.998s
user    5m13.061s
sys     0m19.777s

Copying status query scripts to /home/znmeb/.local/bin
Updating apt-file database
Updating locate database


Install completed - reboot

* Finished Install All *
```

If you don't see that, an error has occurred; please open an issue at
<https://github.com/AlgoCompSynth/ChucK-in-the-Box/issues/new>.

## Next steps

The system should be ready to use after a reboot. If you're
new to ChucK, the book [Programming for Musicians and
Digital Artists: Creating music with
ChucK](https://www.manning.com/books/programming-for-musicians-and-digital-artists)
and the YouTube playlist [Creating Electronic Music with
ChucK](https://youtube.com/playlist?list=PL-9SSIBe1phI_r3JsylOZXZyAXuEKRJOS&si=48f53yc_keycYWE0)
will get you going.
