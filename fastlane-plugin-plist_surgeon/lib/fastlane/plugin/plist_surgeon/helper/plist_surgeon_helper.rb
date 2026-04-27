require 'fastlane_core/ui/ui'

module Fastlane
  UI = FastlaneCore::UI unless Fastlane.const_defined?(:UI)

  module Helper
    class PlistSurgeonHelper
      # class methods that you define here become available in your action
      # as `Helper::PlistSurgeonHelper.your_method`
      #
      def self.show_message
        UI.message("Hello from the plist_surgeon plugin helper!")
      end
    end
  end
end
