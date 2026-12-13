#![cfg_attr(
    all(not(debug_assertions), target_os = "windows"),
    windows_subsystem = "windows"
)]

use gio::prelude::*;

const SCHEMA_ID: &str = "com.zigamacele.ami";
const ACCESS_TOKEN_KEY: &str = "access-token";

fn settings() -> Result<gio::Settings, String> {
    let source = gio::SettingsSchemaSource::default()
        .ok_or_else(|| "no GSettings schema source is available".to_string())?;

    let schema = source
        .lookup(SCHEMA_ID, true)
        .ok_or_else(|| format!("GSettings schema {SCHEMA_ID} is not installed"))?;

    Ok(gio::Settings::new_full(
        &schema,
        None::<&gio::SettingsBackend>,
        None,
    ))
}

/// Return the AniList access token stored in dconf.
#[tauri::command]
fn get_access_token() -> Result<String, String> {
    Ok(settings()?.string(ACCESS_TOKEN_KEY).to_string())
}

/// Clear the token, used by the logout button.
#[tauri::command]
fn clear_access_token() -> Result<(), String> {
    let settings = settings()?;

    settings
        .set_string(ACCESS_TOKEN_KEY, "")
        .map_err(|error| error.to_string())?;
    gio::Settings::sync();

    Ok(())
}

fn main() {
    tauri::Builder::default()
        .invoke_handler(tauri::generate_handler![
            get_access_token,
            clear_access_token
        ])
        .run(tauri::generate_context!())
        .expect("error while running tauri application");
}
