-- QML LSP settings (Arch binary is qmlls6)
-- quickshell types resolve from /usr/lib/qt6/qml without extra flags — doc.qt.io/qt-6/qtqml-tooling-qmlls.html

return {
  cmd = { 'qmlls6' },
  filetypes = { 'qml', 'qmljs' },
  -- shell.qml/qmldir root markers: attaches to quickshell configs before git-init
  root_markers = { '.git', 'shell.qml', 'qmldir' },

  -- qmlls formatter hardcodes 4-space indent and ignores options (QTBUG-119971) — formatting goes through qmlformat
  on_attach = function(client)
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
  end,
}
