class SettingsController < ApplicationController
  def edit
    @settings = SettingsStore.load
  end

  def update
    SettingsStore.save(settings_params.to_h)
    redirect_to edit_settings_path, notice: "Настройки сохранены"
  end

  private

  def settings_params
    params.require(:settings).permit(:anki_connect_url, :config_path)
  end
end
