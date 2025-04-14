FLUTTER=fvm flutter

dev_ipa:
	$(FLUTTER) build ipa --dart-define-from-file=env/dev.json

pro_ipa:
	$(FLUTTER) build ipa --dart-define-from-file=env/pro.json

dev_apk:
	$(FLUTTER) build apk --dart-define-from-file=env/dev.json

pro_apk:
	$(FLUTTER) build apk --dart-define-from-file=env/pro.json

aab:
	$(FLUTTER) build appbundle --dart-define-from-file=env/pro.json

pub_get:
	$(FLUTTER) pub get

pod_install:
	cd ios && pod install && cd ..

clean:
	$(FLUTTER) clean && rm -rf pubspec.lock
	cd ios && pod deintegrate && rm -rf ~/Library/Developer/Xcode/DerivedData
	rm -rf Podfile.lock && rm -rf .symlinks
