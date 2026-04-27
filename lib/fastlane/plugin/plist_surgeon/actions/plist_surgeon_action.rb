require 'fastlane/action'
require_relative '../helper/plist_surgeon_helper'

module Fastlane
  module Actions
    class PlistSurgeonAction < Action
      def self.run(params)
        Helper::PlistSurgeonHelper.run(params[:path], params[:key], params[:value])
      end

      def self.description
        "Edit a .plist file."
      end

      def self.authors
        ["Connor Tumbleson"]
      end

      def self.available_options
        [
          FastlaneCore::ConfigItem.new(key: :path,
                                       env_name: "PLIST_SURGEON_PLIST_PATH",
                                       description: "The path to the plist file",
                                       optional: false,
                                       type: String),
          FastlaneCore::ConfigItem.new(key: :key,
                                       env_name: "PLIST_SURGEON_PLIST_KEY",
                                       description: "The key to update (supports dot notation for nested keys)",
                                       optional: false,
                                       type: String),
          FastlaneCore::ConfigItem.new(key: :value,
                                       env_name: "PLIST_SURGEON_PLIST_VALUE",
                                       description: "The value to set",
                                       optional: false)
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
