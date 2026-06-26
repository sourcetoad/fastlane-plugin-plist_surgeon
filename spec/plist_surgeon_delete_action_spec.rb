require 'tempfile'

describe Fastlane::Actions::PlistSurgeonDeleteAction do
  describe '#run' do
    it 'deletes a value from a plist file' do
      temp_file = Tempfile.new('test.plist')
      content = { 'test_key' => 'value', 'other_key' => 'keep' }.to_plist
      temp_file.write(content)
      temp_file.close

      Fastlane::Actions::PlistSurgeonDeleteAction.run(
        path: temp_file.path,
        key: 'test_key'
      )

      updated_plist = Plist.parse_xml(temp_file.path)
      expect(updated_plist.key?('test_key')).to be false
      expect(updated_plist['other_key']).to eq('keep')
    ensure
      temp_file.unlink
    end

    it 'deletes a nested value from a plist file' do
      temp_file = Tempfile.new('test.plist')
      content = { 'outer' => { 'inner' => 'value', 'other' => 'keep' } }.to_plist
      temp_file.write(content)
      temp_file.close

      Fastlane::Actions::PlistSurgeonDeleteAction.run(
        path: temp_file.path,
        key: 'outer.inner'
      )

      updated_plist = Plist.parse_xml(temp_file.path)
      expect(updated_plist['outer'].key?('inner')).to be false
      expect(updated_plist['outer']['other']).to eq('keep')
    ensure
      temp_file.unlink
    end
  end
end
