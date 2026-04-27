require 'fastlane/action'
require_relative '../helper/plist_surgeon_helper'

module Fastlane
  module Actions
    class PlistSurgeonAction < Action
      def self.run(params)
        UI.message("The plist_surgeon plugin is working!")
      end

      def self.description
        "Edit .plist, .entitlements or .xcprivacy files for any reason as part of your pipeline."
      end

      def self.authors
        ["Connor Tumbleson"]
      end

      def self.return_value
        # If your method provides a return value, you can describe here what it does
      end

      def self.details
        # Optional:
        "TODO"
      end

      def self.available_options
        [
          # FastlaneCore::ConfigItem.new(key: :your_option,
          #                         env_name: "PLIST_SURGEON_YOUR_OPTION",
          #                      description: "A description of your option",
          #                         optional: false,
          #                             type: String)
        ]
      end

      def self.is_supported?(platform)
        # Adjust this if your plugin only works for a particular platform (iOS vs. Android, for example)
        # See: https://docs.fastlane.tools/advanced/#control-configuration-by-lane-and-by-platform
        #
        # [:ios, :mac, :android].include?(platform)
        true
      end
    end
  end
end
