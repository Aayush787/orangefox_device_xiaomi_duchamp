OrangeFox Recovery for Xiaomi Duchamp
Device tree for POCO X6 Pro 5G and Redmi K70E (duchamp).
OrangeFox R12.0 · Android 16 · MediaTek MT6897
Compatibility
This unofficial recovery is currently built and tested for AOSP-based ROMs using the `6.1.134-android14-11` kernel and compatible vendor modules. Compatibility with other kernels or module sets is not guaranteed.
Scenario	Status
Recovery on AOSP (LineageOS and InfinityX)	Tested and working
AOSP → AOSP ROM installation	Tested and working
AOSP → HyperOS ROM installation	Tested and working with stock HyperOS boot images
Normal HyperOS boot with this OrangeFox installed	Not supported (bootloop observed)
HyperOS data decryption	Not verified
> [!WARNING]
> This build is intended for compatible AOSP ROMs. Although HyperOS can be installed from this recovery, reinstalling the current OrangeFox build on HyperOS caused a system bootloop during testing. Restoring the matching stock HyperOS `vendor_boot` and booting the correct slot restored normal system boot. The exact cause is still under investigation.
>
> Do not install this OrangeFox image on an existing HyperOS installation. After flashing HyperOS from AOSP, retain the stock HyperOS boot images; do not reinstall this recovery.
HyperOS compatibility is under investigation. Successful ROM installation does not imply that the recovery can remain installed on the destination ROM.
