describe Fastlane::Actions::PlistSurgeonAction do
  describe '#run' do
    it 'prints a message' do
      expect(Fastlane::UI).to receive(:message).with("The plist_surgeon plugin is working!")

      Fastlane::Actions::PlistSurgeonAction.run(nil)
    end
  end
end
