# Instructions for Claude

Each tool has its own folder, with its own `CLAUDE.md`. Before you work on one, read that file and run commands from that
folder.

- `JCC/`: the compiler. Read [JCC/CLAUDE.md](JCC/CLAUDE.md).

`.github/workflows/` is shared. The jobs of the compiler run in `JCC` (`working-directory`), but the paths given to actions, such as
`actions/cache` and `actions/upload-artifact`, start at the top of the repository.
