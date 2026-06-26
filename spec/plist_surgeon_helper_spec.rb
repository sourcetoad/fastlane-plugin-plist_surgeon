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

    it 'supports searching in arrays using (key=value) syntax' do
      plist = {
        'items' => [
          { 'id' => 'first', 'value' => 1 },
          { 'id' => 'second', 'value' => 2 }
        ]
      }
      Fastlane::Helper::PlistSurgeonHelper.set_value(plist, 'items.(id=second).value', 3)
      expect(plist['items'][1]['value']).to eq(3)
      expect(plist['items'][0]['value']).to eq(1)
    end

    it 'falls back to index if search syntax is not used or not found' do
      plist = { 'list' => ['a', 'b'] }
      Fastlane::Helper::PlistSurgeonHelper.set_value(plist, 'list.1', 'c')
      expect(plist['list'][1]).to eq('c')
    end
  end

  describe '#delete_key' do
    it 'deletes a top-level key' do
      plist = { 'CFBundleAlternateIcons' => { 'ic_launcher' => {} }, 'CFBundlePrimaryIcon' => {} }
      Fastlane::Helper::PlistSurgeonHelper.delete_key(plist, 'CFBundleAlternateIcons')
      expect(plist.key?('CFBundleAlternateIcons')).to be false
      expect(plist.key?('CFBundlePrimaryIcon')).to be true
    end

    it 'deletes a nested key' do
      plist = { 'outer' => { 'inner' => 'value', 'other' => 'keep' } }
      Fastlane::Helper::PlistSurgeonHelper.delete_key(plist, 'outer.inner')
      expect(plist['outer'].key?('inner')).to be false
      expect(plist['outer']['other']).to eq('keep')
    end

    it 'deletes an item from an array by index' do
      plist = { 'list' => ['zero', 'one', 'two'] }
      Fastlane::Helper::PlistSurgeonHelper.delete_key(plist, 'list.1')
      expect(plist['list']).to eq(['zero', 'two'])
    end

    it 'deletes an item from an array by search' do
      plist = {
        'items' => [
          { 'id' => 'first', 'value' => 1 },
          { 'id' => 'second', 'value' => 2 }
        ]
      }
      Fastlane::Helper::PlistSurgeonHelper.delete_key(plist, 'items.(id=second)')
      expect(plist['items'].size).to eq(1)
      expect(plist['items'][0]['id']).to eq('first')
    end
  end
end
