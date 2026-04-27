require 'tempfile'

describe Fastlane::Actions::PlistSurgeonAction do
  describe '#run' do
    it 'updates a value in a plist file' do
      temp_file = Tempfile.new('test.plist')
      content = { 'test_key' => 'old_value' }.to_plist
      temp_file.write(content)
      temp_file.close

      Fastlane::Actions::PlistSurgeonAction.run(
        path: temp_file.path,
        key: 'test_key',
        value: 'new_value'
      )

      updated_plist = Plist.parse_xml(temp_file.path)
      expect(updated_plist['test_key']).to eq('new_value')
    ensure
      temp_file.unlink
    end

    it 'updates a nested value in a plist file' do
      temp_file = Tempfile.new('test.plist')
      content = { 'outer' => { 'inner' => 'old' } }.to_plist
      temp_file.write(content)
      temp_file.close

      Fastlane::Actions::PlistSurgeonAction.run(
        path: temp_file.path,
        key: 'outer.inner',
        value: 'new'
      )

      updated_plist = Plist.parse_xml(temp_file.path)
      expect(updated_plist['outer']['inner']).to eq('new')
    ensure
      temp_file.unlink
    end
  end
end
