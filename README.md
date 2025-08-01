
# Audio Keys and Mute-Light Contoller for the Elitebook 2570p

## Made for use in the Hyprland WM with the Wireplumber Audio Manager Package

### Features

- Increment and Decrement Audio output level with function keys
- Manages colour of audio mute light
- Allows audio keys to be interacted with while system is muted

### Requires

- HP EliteBook 2570p (May work on similiar devices)
- Wireplumber

### Usage

Add the following lines to your hyprland config and copy the bash script to the specified directory:
 
# Audio Keys and Mute-Light Contoller for the Elitebook 2570p

## Made for use in the Hyprland WM with the Wireplumber Audio Manager Package

### Features

- Increment and Decrement Audio output level with function keys
- Manages colour of audio mute light
- Allows audio keys to be interacted with while system is muted

### Requires

- HP EliteBook 2570p (May work on similiar devices)
- Wireplumber

### Usage

Add the following lines to your hyprland config and copy the bash script to the specified directory:
```
bindel = ,XF86AudioRaiseVolume, exec, $XDG_CONFIG_HOME/hypr/scripts/audio_keys/audio_keys.sh up 
bindel = ,XF86AudioLowerVolume, exec,  $XDG_CONFIG_HOME/hypr/scripts/audio_keys/audio_keys.sh down
bindel = ,XF86AudioMute, exec,  $XDG_CONFIG_HOME/hypr/scripts/audio_keys/audio_keys.sh toggleMute    
``` 
### To-Do

- Add adjustable audio output incremental and decremental step values
 
### License

- MIT License


       
    
    

### To-Do

- Add adjustable audio output incremental and decremental step values
 
### License

- MIT License


