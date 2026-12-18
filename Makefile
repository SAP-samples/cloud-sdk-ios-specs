copy_specs: # e.g. make copy_specs OLD_VERSION=6.0.2 NEW_VERSION=6.1.0
	cp -r ./SAPCommon/$(OLD_VERSION) ./SAPCommon/$(NEW_VERSION)
	cp -r ./SAPFoundation/$(OLD_VERSION) ./SAPFoundation/$(NEW_VERSION)
	cp -r ./SAPFiori/$(OLD_VERSION) ./SAPFiori/$(NEW_VERSION)
	cp -r ./SAPFioriFlows/$(OLD_VERSION) ./SAPFioriFlows/$(NEW_VERSION)
	cp -r ./SAPML/$(OLD_VERSION) ./SAPML/$(NEW_VERSION)
	cp -r ./SAPOData/$(OLD_VERSION) ./SAPOData/$(NEW_VERSION)
	cp -r ./SAPOfflineOData/$(OLD_VERSION) ./SAPOfflineOData/$(NEW_VERSION)
replace_in_specs: # e.g. make replace_in_specs OLD=13.0 NEW=14.0 IN_VERSION=6.1.0
	sed -i '' 's/$(OLD)/$(NEW)/' SAPCommon/$(IN_VERSION)/SAPCommon.podspec
	sed -i '' 's/$(OLD)/$(NEW)/' SAPFoundation/$(IN_VERSION)/SAPFoundation.podspec
	sed -i '' 's/$(OLD)/$(NEW)/' SAPFiori/$(IN_VERSION)/SAPFiori.podspec
	sed -i '' 's/$(OLD)/$(NEW)/' SAPFioriFlows/$(IN_VERSION)/SAPFioriFlows.podspec
	sed -i '' 's/$(OLD)/$(NEW)/' SAPML/$(IN_VERSION)/SAPML.podspec
	sed -i '' 's/$(OLD)/$(NEW)/' SAPOData/$(IN_VERSION)/SAPOData.podspec
	sed -i '' 's/$(OLD)/$(NEW)/' SAPOfflineOData/$(IN_VERSION)/SAPOfflineOData.podspec
replace_pattern_in_specs: # e.g. make replace_pattern_in_specs PATTERN=spec.source OLD=13.0 NEW=14.0 IN_VERSION=6.1.0
	sed -i '' '/$(PATTERN)/ s/$(OLD)/$(NEW)/g' SAPCommon/$(IN_VERSION)/SAPCommon.podspec
	sed -i '' '/$(PATTERN)/ s/$(OLD)/$(NEW)/g' SAPFoundation/$(IN_VERSION)/SAPFoundation.podspec
	sed -i '' '/$(PATTERN)/ s/$(OLD)/$(NEW)/g' SAPFiori/$(IN_VERSION)/SAPFiori.podspec
	sed -i '' '/$(PATTERN)/ s/$(OLD)/$(NEW)/g' SAPFioriFlows/$(IN_VERSION)/SAPFioriFlows.podspec
	sed -i '' '/$(PATTERN)/ s/$(OLD)/$(NEW)/g' SAPML/$(IN_VERSION)/SAPML.podspec
	sed -i '' '/$(PATTERN)/ s/$(OLD)/$(NEW)/g' SAPOData/$(IN_VERSION)/SAPOData.podspec
	sed -i '' '/$(PATTERN)/ s/$(OLD)/$(NEW)/g' SAPOfflineOData/$(IN_VERSION)/SAPOfflineOData.podspec
add_sha256: # e.g. make add_sha256 VERSION=26.8.4 ROOT_URL=https://rbsc.repositories.cloud.sap/nexus3/repository/maven73554900100900010451/ios
	$(eval TMPDIR := $(shell mktemp -d))
	curl -n -L -f $(ROOT_URL)/SAPCommon/$(VERSION)/SAPCommon-$(VERSION)-Release.xcframework.zip -o $(TMPDIR)/SAPCommon.zip
	$(eval SHA := $(shell shasum -a 256 $(TMPDIR)/SAPCommon.zip | awk '{print $$1}'))
	sed -i '' "s|{ :http => '\(.*SAPCommon.*\)' }|{ :http => '\1', :sha256 => '$(SHA)' }|" SAPCommon/$(VERSION)/SAPCommon.podspec
	rm $(TMPDIR)/SAPCommon.zip
	curl -n -L -f $(ROOT_URL)/SAPFoundation/$(VERSION)/SAPFoundation-$(VERSION)-Release.xcframework.zip -o $(TMPDIR)/SAPFoundation.zip
	$(eval SHA := $(shell shasum -a 256 $(TMPDIR)/SAPFoundation.zip | awk '{print $$1}'))
	sed -i '' "s|{ :http => '\(.*SAPFoundation.*\)' }|{ :http => '\1', :sha256 => '$(SHA)' }|" SAPFoundation/$(VERSION)/SAPFoundation.podspec
	rm $(TMPDIR)/SAPFoundation.zip
	curl -n -L -f $(ROOT_URL)/SAPFiori/$(VERSION)/SAPFiori-$(VERSION)-Release.xcframework.zip -o $(TMPDIR)/SAPFiori.zip
	$(eval SHA := $(shell shasum -a 256 $(TMPDIR)/SAPFiori.zip | awk '{print $$1}'))
	sed -i '' "s|{ :http => '\(.*SAPFiori/.*\)' }|{ :http => '\1', :sha256 => '$(SHA)' }|" SAPFiori/$(VERSION)/SAPFiori.podspec
	rm $(TMPDIR)/SAPFiori.zip
	curl -n -L -f $(ROOT_URL)/SAPFioriFlows/$(VERSION)/SAPFioriFlows-$(VERSION)-Release.xcframework.zip -o $(TMPDIR)/SAPFioriFlows.zip
	$(eval SHA := $(shell shasum -a 256 $(TMPDIR)/SAPFioriFlows.zip | awk '{print $$1}'))
	sed -i '' "s|{ :http => '\(.*SAPFioriFlows.*\)' }|{ :http => '\1', :sha256 => '$(SHA)' }|" SAPFioriFlows/$(VERSION)/SAPFioriFlows.podspec
	rm $(TMPDIR)/SAPFioriFlows.zip
	curl -n -L -f $(ROOT_URL)/SAPML/$(VERSION)/SAPML-$(VERSION)-Release.xcframework.zip -o $(TMPDIR)/SAPML.zip
	$(eval SHA := $(shell shasum -a 256 $(TMPDIR)/SAPML.zip | awk '{print $$1}'))
	sed -i '' "s|{ :http => '\(.*SAPML.*\)' }|{ :http => '\1', :sha256 => '$(SHA)' }|" SAPML/$(VERSION)/SAPML.podspec
	rm $(TMPDIR)/SAPML.zip
	curl -n -L -f $(ROOT_URL)/SAPOData/$(VERSION)/SAPOData-$(VERSION)-Release.xcframework.zip -o $(TMPDIR)/SAPOData.zip
	$(eval SHA := $(shell shasum -a 256 $(TMPDIR)/SAPOData.zip | awk '{print $$1}'))
	sed -i '' "s|{ :http => '\(.*SAPOData/.*\)' }|{ :http => '\1', :sha256 => '$(SHA)' }|" SAPOData/$(VERSION)/SAPOData.podspec
	rm $(TMPDIR)/SAPOData.zip
	curl -n -L -f $(ROOT_URL)/SAPOfflineOData/$(VERSION)/SAPOfflineOData-$(VERSION)-Release.xcframework.zip -o $(TMPDIR)/SAPOfflineOData.zip
	$(eval SHA := $(shell shasum -a 256 $(TMPDIR)/SAPOfflineOData.zip | awk '{print $$1}'))
	sed -i '' "s|{ :http => '\(.*SAPOfflineOData.*\)' }|{ :http => '\1', :sha256 => '$(SHA)' }|" SAPOfflineOData/$(VERSION)/SAPOfflineOData.podspec
	rm $(TMPDIR)/SAPOfflineOData.zip
	rmdir $(TMPDIR)
download_zips: # e.g. make download_zips VERSION=6.1.0
	curl -LO https://rbsc.repositories.cloud.sap/nexus3/repository/maven73554900100900005307dev/com/sap/mobile/platform/client/hcp/sdk/ios/foundation/SAPCommon/$(VERSION)/SAPCommon-$(VERSION)-Release-xcframework.zip -netrc
	curl -LO https://rbsc.repositories.cloud.sap/nexus3/repository/maven73554900100900005307dev/com/sap/mobile/platform/client/hcp/sdk/ios/foundation/SAPFoundation/$(VERSION)/SAPFoundation-$(VERSION)-Release-xcframework.zip -netrc
	curl -LO https://rbsc.repositories.cloud.sap/nexus3/repository/maven73554900100900005307dev/com/sap/mobile/platform/client/hcp/sdk/ios/uireuse/SAPFiori/$(VERSION)/SAPFiori-$(VERSION)-Release-xcframework.zip -netrc
	curl -LO https://rbsc.repositories.cloud.sap/nexus3/repository/maven73554900100900005307dev/com/sap/mobile/platform/client/hcp/sdk/ios/flows/SAPFioriFlows/$(VERSION)/SAPFioriFlows-$(VERSION)-Release-xcframework.zip -netrc
	curl -LO https://rbsc.repositories.cloud.sap/nexus3/repository/maven73554900100900005307dev/com/sap/mobile/platform/client/hcp/sdk/ios/uireuse/SAPML/$(VERSION)/SAPML-$(VERSION)-Release-xcframework.zip -netrc
	curl -LO https://rbsc.repositories.cloud.sap/nexus3/repository/maven73554900100900005307dev/com/sap/mobile/platform/client/hcp/sdk/ios/foundation/SAPOData/$(VERSION)/SAPOData-$(VERSION)-Release-xcframework.zip -netrc
	curl -LO https://rbsc.repositories.cloud.sap/nexus3/repository/maven73554900100900005307dev/com/sap/mobile/platform/client/hcp/sdk/ios/foundation/SAPOfflineOData/$(VERSION)/SAPOfflineOData-$(VERSION)-Release-xcframework.zip -netrc
