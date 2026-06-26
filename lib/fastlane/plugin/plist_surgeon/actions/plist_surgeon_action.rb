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
        [:ios, :mac].include?(platform)
      end
    end
  end
end
