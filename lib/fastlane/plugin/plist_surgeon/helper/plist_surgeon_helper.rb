require 'fastlane_core/ui/ui'
require 'plist'

module Fastlane
  module Helper
    class PlistSurgeonHelper
      def self.run(path, key, value)
        unless File.exist?(path)
          FastlaneCore::UI.user_error!("File not found at path: #{path}")
        end

        plist = Plist.parse_xml(path)
        if plist.nil?
          FastlaneCore::UI.user_error!("Failed to parse plist at path: #{path}")
        end

        set_value(plist, key, value)
        plist_content = plist.to_plist
        File.write(path, plist_content)
        "#{File.basename(path)} saved with #{key} change."
      end

      def self.set_value(plist, key, value)
        if value.kind_of?(String) && value.start_with?('{', '[')
          begin
            require 'json'
            value = JSON.parse(value)
          rescue JSON::ParserError
            # Not JSON, keep as string
          end
        end

        if key.include?('.')
          set_nested_value(plist, key, value)
        else
          plist[key] = value
        end
      end

      def self.set_nested_value(plist, key, value)
        keys = key.split('.')
        last_key = keys.pop
        current = plist
        keys.each do |k|
          if current.kind_of?(Array)
            current = current[k.to_i]
          else
            current[k] ||= {}
            current = current[k]
          end
        end

        if current.kind_of?(Array)
          current[last_key.to_i] = value
        else
          current[last_key] = value
        end
      end
    end
  end
end
