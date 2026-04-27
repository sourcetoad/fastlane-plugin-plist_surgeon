require 'tempfile'

describe Fastlane::Actions::PrivacySurgeonAction do
  describe '#run' do
    it 'updates a value in an xcprivacy file' do
      temp_file = Tempfile.new('test.xcprivacy')
      content = { 'NSPrivacyTracking' => false }.to_plist
      temp_file.write(content)
      temp_file.close

      Fastlane::Actions::PrivacySurgeonAction.run(
        path: temp_file.path,
        key: 'NSPrivacyTracking',
        value: true
      )

      updated_plist = Plist.parse_xml(temp_file.path)
      expect(updated_plist['NSPrivacyTracking']).to eq(true)
    ensure
      temp_file.unlink
    end
  end
end
