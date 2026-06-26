require 'fastlane/action'
require_relative '../helper/plist_surgeon_helper'

module Fastlane
  module Actions
    class PlistSurgeonDeleteAction < Action
      def self.run(params)
        Helper::PlistSurgeonHelper.delete(params[:path], params[:key])
      end

      def self.description
        "Delete a key from a .plist file."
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
                                       description: "The key to delete (supports dot notation for nested keys)",
                                       optional: false,
                                       type: String)
        ]
      end

      def self.is_supported?(platform)
        [:ios, :mac].include?(platform)
      end
    end
  end
end
