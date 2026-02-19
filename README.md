# Structured Text for VS Code

A VS Code extension that adds syntax highlighting and editor support for **IEC 61131-3 Structured Text** (`.st` files).

## Features

- Syntax highlighting for IEC 61131-3 Structured Text, including:
  - **Control flow** — `IF`/`THEN`/`ELSIF`/`ELSE`/`END_IF`, `CASE`/`OF`/`END_CASE`, `FOR`/`TO`/`BY`/`DO`/`END_FOR`, `WHILE`/`END_WHILE`, `REPEAT`/`UNTIL`/`END_REPEAT`, `RETURN`, `EXIT`, `CONTINUE`, `GOTO`
  - **Declaration keywords** — `PROGRAM`, `FUNCTION`, `FUNCTION_BLOCK`, `CLASS`, `INTERFACE`, `METHOD`, `NAMESPACE`, `TYPE`, `STRUCT`, `UNION`, `ENUM`, `CONFIGURATION`, and more
  - **Variable blocks** — `VAR`, `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, `VAR_EXTERNAL`, `VAR_GLOBAL`, `VAR_TEMP`, `VAR_STAT`, `END_VAR`, and qualifiers (`CONSTANT`, `RETAIN`, `PERSISTENT`, `AT`, etc.)
  - **Elementary data types** — `BOOL`, `BYTE`, `WORD`, `DWORD`, `LWORD`, `SINT`, `INT`, `DINT`, `LINT`, `REAL`, `LREAL`, `TIME`, `DATE`, `STRING`, `WSTRING`, `CHAR`, and all `ANY_*` generic types
  - **Derived/constructed types** — `ARRAY`, `POINTER`, `REFERENCE`, `REF_TO`
  - **OOP keywords** (IEC 61131-3 3rd edition) — `PUBLIC`, `PRIVATE`, `PROTECTED`, `INTERNAL`, `ABSTRACT`, `FINAL`, `OVERRIDE`, `EXTENDS`, `IMPLEMENTS`, `THIS`, `SUPER`
  - **Operators** — `AND`, `OR`, `NOT`, `XOR`, `MOD`
  - **Boolean and null constants** — `TRUE`, `FALSE`, `NULL`
  - **String literals** — single-quoted `STRING` (`'...'`) and double-quoted `WSTRING` (`"..."`) with `$` escape sequences
  - **Comments** — line comments (`//`), block comments (`/* */` and `(* *)`)
- All keywords are matched **case-insensitively**, consistent with the IEC 61131-3 standard.
- Auto-closing and surrounding pairs for `()`, `[]`, `{}`, `''`, `""`.

## Requirements

- VS Code `^1.109.0`
- No runtime dependencies — the extension is purely declarative (TextMate grammar + language configuration).

## Testing the Extension Locally

Press **F5** in VS Code to open an Extension Development Host window with the extension active. Open any `.st` file to see syntax highlighting in action.

## Deploying the Extension

Two scripts package the extension into a `.vsix` file and install it directly into VS Code — no Marketplace publish required.

**Prerequisites:** Node.js must be on your PATH. The scripts will install `@vscode/vsce` automatically if it is missing. The `code` CLI must also be available; if it isn't, open the VS Code Command Palette and run **Shell Command: Install 'code' command in PATH**.

### Linux / macOS

```bash
bash deploy.sh
```

### Windows (PowerShell)

If you get an error about script execution being disabled, allow locally-run scripts for your user first:

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

Then run the deploy script:

```powershell
.\deploy.ps1
```

Both scripts:

1. Read the extension name and version from `package.json`.
2. Install `@vscode/vsce` globally if not already present.
3. Run `vsce package` to produce `<name>-<version>.vsix`.
4. Run `code --install-extension <name>-<version>.vsix --force` to install it.
5. Prompt you to reload VS Code (`Ctrl+Shift+P` → **Developer: Reload Window**) to activate the updated grammar.

## Extension Settings

This extension does not contribute any VS Code settings.

## Known Issues

None.

## Release Notes

### 0.0.1

Initial release — syntax highlighting for IEC 61131-3 Structured Text.
