# gcloud の Application Default Credentials でログインし、
# 成功したら GOOGLE_APPLICATION_CREDENTIALS を現在のシェルに設定する
function gcp-adc () {
    gcloud auth application-default login "$@" || return $?
    export GOOGLE_APPLICATION_CREDENTIALS="$CLOUDSDK_CONFIG/application_default_credentials.json"
    echo "GOOGLE_APPLICATION_CREDENTIALS=$GOOGLE_APPLICATION_CREDENTIALS"
}
