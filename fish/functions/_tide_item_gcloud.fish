function _tide_item_gcloud
    set -q CLOUDSDK_CONFIG || set -l CLOUDSDK_CONFIG ~/.config/gcloud

    # Pull active config from file
    path is $CLOUDSDK_CONFIG/active_config &&
      read -l config <$CLOUDSDK_CONFIG/active_config

    # Override by env
    set -q CLOUDSDK_ACTIVE_CONFIG_NAME &&
      set -l config $CLOUDSDK_ACTIVE_CONFIG_NAME

    # Pull project from file
    set -q config &&
      set -l config_file $CLOUDSDK_CONFIG/configurations/config_$config &&
      path is $config_file &&
      string match -qr '^\s*project\s*=\s*(?<project>.*)' <$config_file &&

    # Override by env
    set -q CLOUDSDK_CORE_PROJECT &&
      set -l project $CLOUDSDK_CORE_PROJECT

    set -q project && _tide_print_item gcloud $tide_gcloud_icon' ' $project
end
