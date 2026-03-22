# This is some notes that I commonly need when using Linux

## Better touchpad
(touchpad, swipe)

Usually touchpad is kinda sucks in Linux (especially in X11). Here's some command
to change it 
```console
# To look at input devices
$ xinput list

# This is to set scrolling by swiping inversed. Basically you swipe down it will scroll up
$ xinput set-prop "YOUR_TOUCHPAD_NAME" "libinput Natural Scrolling Enabled" 1

# tap to click
$ xinput set-prop "YOUR_TOUCHPAD_NAME" "libinput Tapping Enabled" 1

# better acceleration feel
$ xinput set-prop "YOUR_TOUCHPAD_NAME" "libinput Accel Profile Enabled" 0, 1
```
