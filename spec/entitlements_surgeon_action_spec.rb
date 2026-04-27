require 'tempfile'

describe Fastlane::Actions::EntitlementsSurgeonAction do
  describe '#run' do
    it 'updates a value in an entitlements file' do
      temp_file = Tempfile.new('test.entitlements')
      content = { 'aps-environment' => 'development' }.to_plist
      temp_file.write(content)
      temp_file.close

      Fastlane::Actions::EntitlementsSurgeonAction.run(
        path: temp_file.path,
        key: 'aps-environment',
        value: 'production'
      )

      updated_plist = Plist.parse_xml(temp_file.path)
      expect(updated_plist['aps-environment']).to eq('production')
    ensure
      temp_file.unlink
    end
  end
end
