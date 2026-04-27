describe Fastlane::Helper::PlistSurgeonHelper do
  describe '#set_value' do
    it 'sets a top-level value' do
      plist = { 'key' => 'old' }
      Fastlane::Helper::PlistSurgeonHelper.set_value(plist, 'key', 'new')
      expect(plist['key']).to eq('new')
    end

    it 'sets a nested value' do
      plist = { 'outer' => { 'inner' => 'old' } }
      Fastlane::Helper::PlistSurgeonHelper.set_value(plist, 'outer.inner', 'new')
      expect(plist['outer']['inner']).to eq('new')
    end

    it 'creates intermediate dictionaries if they do not exist' do
      plist = {}
      Fastlane::Helper::PlistSurgeonHelper.set_value(plist, 'a.b.c', 'value')
      expect(plist['a']['b']['c']).to eq('value')
    end

    it 'supports array indexing' do
      plist = { 'list' => ['zero', 'one'] }
      Fastlane::Helper::PlistSurgeonHelper.set_value(plist, 'list.1', 'one-new')
      expect(plist['list'][1]).to eq('one-new')
    end

    it 'supports nested array indexing' do
      plist = { 'list' => [{ 'name' => 'first' }, { 'name' => 'second' }] }
      Fastlane::Helper::PlistSurgeonHelper.set_value(plist, 'list.0.name', 'updated')
      expect(plist['list'][0]['name']).to eq('updated')
    end

    it 'parses JSON string values' do
      plist = {}
      json_value = '{"nested":{"key":"value"},"array":[1,2,3]}'
      Fastlane::Helper::PlistSurgeonHelper.set_value(plist, 'config', json_value)
      expect(plist['config']).to eq({
        "nested" => { "key" => "value" },
        "array" => [1, 2, 3]
      })
    end
  end
end
