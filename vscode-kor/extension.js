// Расширение KOR для VS Code: подсветка синтаксиса + кнопка запуска.
//
// Кнопка «▶» в панели редактора собирает и запускает текущий файл.
// Компилятор ищется в корне рабочей папки проекта.
//
// Важно про вызов команды: в PowerShell строка, начинающаяся с кавычек,
// не считается командой — там нужен оператор вызова «&». Поэтому на Windows
// команда запускается через «cmd /c call ...»: эта форма одинаково корректна
// и в cmd.exe, и в PowerShell, независимо от настроек терминала пользователя.

const vscode = require('vscode');
const path = require('path');
const fs = require('fs');

/** Корневая папка проекта KOR (там лежит korc.cmd). */
function projectRoot() {
  const folders = vscode.workspace.workspaceFolders;
  if (!folders || folders.length === 0) {
    return null;
  }
  return folders[0].uri.fsPath;
}

function exists(p) {
  try {
    return fs.existsSync(p);
  } catch (e) {
    return false;
  }
}

/**
 * Путь к компилятору: настройка -> корневая папка -> PATH.
 * Возвращает null, если компилятор не найден.
 */
function korcPath() {
  const configured = vscode.workspace.getConfiguration('kor').get('korcPath');
  if (configured) {
    return configured;
  }

  const root = projectRoot();
  if (root) {
    const exe = path.join(root, 'target', 'release', process.platform === 'win32' ? 'korc.exe' : 'korc');
    if (process.platform === 'win32') {
      const cmd = path.join(root, 'korc.cmd');
      if (exists(cmd)) {
        return cmd;
      }
    }
    if (exists(exe)) {
      return exe;
    }
    return path.join(root, 'korc.cmd');
  }
  return 'korc.cmd';
}

/**
 * Собирает командную строку для терминала.
 * Windows: cmd /c call "<путь>" <подкоманда> "<файл>"  — работает в cmd и PowerShell.
 * Прочее:  "<путь>" <подкоманда> "<файл>"              — обычный запуск в sh.
 */
function buildCommand(korc, subcommand, file) {
  if (process.platform === 'win32') {
    return `cmd /c call "${korc}" ${subcommand} "${file}"`;
  }
  return `"${korc}" ${subcommand} "${file}"`;
}

/** Терминалы переиспользуются, чтобы не плодить окна при повторных запусках. */
const terminals = new Map();

function runInTerminal(korc, subcommand, file, label) {
  let terminal = terminals.get(label);
  if (!terminal || terminal.exitStatus !== undefined) {
    terminal = vscode.window.createTerminal({
      name: label,
      cwd: projectRoot() || undefined
    });
    terminals.set(label, terminal);
  }
  terminal.sendText(buildCommand(korc, subcommand, file), false);
  terminal.show();
}

function register(context, id, subcommand, label, warning) {
  context.subscriptions.push(
    vscode.commands.registerCommand(id, () => {
      const editor = vscode.window.activeTextEditor;
      if (!editor) {
        vscode.window.showWarningMessage(warning);
        return;
      }
      const korc = korcPath();
      if (!korc) {
        vscode.window.showErrorMessage(
          'KOR: компилятор не найден. Соберите его командой cargo build --release или укажите путь в настройке kor.korcPath.'
        );
        return;
      }
      runInTerminal(korc, subcommand, editor.document.uri.fsPath, label);
    })
  );
}

function activate(context) {
  register(context, 'kor.run', 'run', 'KOR: запуск',
    'KOR: открой файл .kor, который нужно запустить.');
  register(context, 'kor.buildIr', 'build', 'KOR: сборка IR',
    'KOR: открой файл .kor, который нужно собрать.');
  register(context, 'kor.compileExe', 'compile', 'KOR: сборка .exe',
    'KOR: открой файл .kor, который нужно собрать.');
}

function deactivate() {}

module.exports = { activate, deactivate };
