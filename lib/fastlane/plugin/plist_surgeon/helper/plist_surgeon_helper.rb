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
        value = parse_json_if_needed(value)

        if plist.kind_of?(Hash) && plist.key?(key)
          plist[key] = value
        elsif key.include?('.')
          set_nested_value(plist, key, value)
        else
          set_direct_value(plist, key, value)
        end
      end

      def self.set_direct_value(plist, key, value)
        if plist.kind_of?(Array)
          index = find_index_for_key(plist, key)
          plist[index] = value
        else
          plist[key] = value
        end
      end

      def self.find_index_for_key(array, key)
        if key.start_with?('(') && key.end_with?(')')
          search_term = key[1...-1]
          search_key, search_value = search_term.split('=', 2)
          if search_key && search_value
            index = array.index { |item| item.kind_of?(Hash) && item[search_key].to_s == search_value }
            return index if index
          end
        end
        key.to_i
      end

      def self.parse_json_if_needed(value)
        if value.kind_of?(String) && value.start_with?('{', '[')
          begin
            require 'json'
            return JSON.parse(value)
          rescue JSON::ParserError
            # Not JSON, keep as string
          end
        end
        value
      end

      def self.set_nested_value(plist, key, value)
        # Attempt to find if any prefix of the key exists as a literal key
        parts = key.split('.')
        prefix_key = find_prefix_key(plist, parts)

        if prefix_key
          prefix, remainder = prefix_key
          set_value(plist[prefix], remainder, value)
        else
          set_deep_nested_value(plist, parts, value)
        end
      end

      def self.find_prefix_key(plist, parts)
        return nil unless plist.kind_of?(Hash)

        (parts.size - 1).downto(1) do |i|
          prefix = parts[0...i].join('.')
          if plist.key?(prefix)
            return [prefix, parts[i..-1].join('.')]
          end
        end
        nil
      end

      def self.set_deep_nested_value(plist, keys, value)
        last_key = keys.pop
        current = plist
        keys.each do |k|
          if current.kind_of?(Array)
            index = find_index_for_key(current, k)
            current = current[index]
          else
            current[k] ||= {}
            current = current[k]
          end
        end

        if current.kind_of?(Array)
          index = find_index_for_key(current, last_key)
          current[index] = value
        else
          current[last_key] = value
        end
      end
    end
  end
end
