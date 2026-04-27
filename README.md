# minROM

## Warning

- these lists may cause bootloops or data loss. please use at your own risk. you have been warned, i am not responsible for data loss

## info

- samsung minimum-ROM is just debloat list, not an actual ROM image. however it will get most samsung devices from being slow to very few processes and better performance then stock ROM.

## known removed features (max list)

- hotspot - parttially works, starts, but menu is gone

- most phone apps - you can recieve calls but most replacement dialer apps like lineageOS phone will not function. messaging app replacements work, but all messages sent when you dont have a mesaging app wont appear in some cases

- all contacts are lost if you dont use the keep data option

- SAF storage - /sdcaard and /storage/emulated/0 dont work, this means apps like cameras fail to save photos, needs a deep custom workaround to fix

- all apps except google play stuff and settings - you have to debloat them systemlessly to install miroG else worst case bootloop

- quick share

- wifi calling

- OTA system updates

- "Connections" menu in settings

- samsung cloud

- bluetooth

- camera will be removed, som third party aps might have worse quality. recommended to use 'Open Camera' from fdroid

- **critical** - samsung honeyboard keyboard - will need to adb install a custom keboard like heliboard in most cases

- **critical** all emergency calling apps are removed, to call emergency services you will need a seperate app or just reinstall one of them

## notes

- especially the max debloat will break most apps - snapchat crashes when i login and try to open it

- to remove all apps on the list, you may need root / adb with root, should also work if you do adb root before running th script in adb mode

- the theme store will be removed and may cause custom icons via good lock to stay until factory reset or manually replacing them

- on android 13 and over, play integrity and safetynet will likely never work again - i use tricky store, play integrity fix inject and rezygisk, i do not pass safetynet, neither playintegrity BASIC, DEVICE, or STRONG. do not expect banking apps to work
