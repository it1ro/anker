class SettingsStore
  PATH = Rails.root.join("config", "anki_sync.yml")

  def self.load
    YAML.load_file(PATH)
  end

  def self.save(params)
    File.write(PATH, params.to_yaml)
  end
end
