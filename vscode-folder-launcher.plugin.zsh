# ~/.oh-my-zsh/custom/plugins/vscode-folder-launcher/vscode-folder-launcher.plugin.zsh

CONFIG_FILE=~/.vscode-folder-launcher

# Check if the configuration file exists, if not create it with a placeholder example
if [ ! -f $CONFIG_FILE ]; then
  echo "# Place your folder mappings here" > $CONFIG_FILE
  echo "# alias_name:folder_path" >> $CONFIG_FILE
fi

# Generic function creator for Visual Studio Code project launchers
function create_code_launcher() {
  local alias_name=$1
  local folder_path=$2

  # Define the launcher function
  eval "
  ${alias_name}() {
    code \"${folder_path}/\$1\"
  }"

  # Define the completion function
  eval "
  _${alias_name}() {
    _files -W \"${folder_path}\" -/
  }"

  # Register the completion
  compdef _${alias_name} ${alias_name}
}

while IFS=':' read -r alias_name folder_path; do
  # skip if the line starts with '# ' or it's empty
  [[ $alias_name =~ ^#\  ]] || [[ -z $folder_path ]] && continue
  create_code_launcher $alias_name "$folder_path"
done < $CONFIG_FILE