FLUTTER=fvm flutter

build_ios:
	$(FLUTTER) build ios --no-codesign

build_ipa:
	$(FLUTTER) build ipa

build_apk:
	$(FLUTTER) build --release apk

build_aab:
	$(FLUTTER) build --release appbundle

pub_get:
	$(FLUTTER) pub get

pod_install:
	cd ios && pod install && cd ..

clean:
	$(FLUTTER) clean && rm -rf pubspec.lock
	cd ios && pod deintegrate && rm -rf ~/Library/Developer/Xcode/DerivedData
	rm -rf Podfile.lock && rm -rf .symlinks
