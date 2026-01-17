# ysat

Block Slack traffic except for the last 10 minutes of each hour (configurable).

## Installation

```bash
git clone https://github.com/dataders/ysat.git
cd ysat
./install.sh
```

Or manually:
```bash
./ysat install
```

## Usage

```bash
ysat status           # Show current state and schedule
ysat pause 30         # Unblock Slack for 30 minutes
ysat stop             # Disable blocking entirely
ysat start            # Re-enable blocking
```

## Configuration

Default schedule: block at `:00`, unblock at `:50` (Slack available last 10 min of each hour).

Change the schedule:
```bash
ysat config set-schedule 0 50    # Block at :00, unblock at :50 (default)
ysat config set-schedule 0 45    # Block at :00, unblock at :45 (15 min window)
ysat config set-schedule 30 50   # Block at :30, unblock at :50
```

## How It Works

- Adds Slack domains to `/etc/hosts` to block traffic
- Uses macOS `launchd` to trigger block/unblock at scheduled times
- Sends desktop notifications when Slack is blocked/unblocked
- Flushes DNS cache after changes

## Commands

| Command | Description |
|---------|-------------|
| `install` | Set up launchd jobs and install script |
| `uninstall` | Remove launchd jobs and script |
| `start` | Enable automatic blocking schedule |
| `stop` | Disable blocking (unblocks Slack) |
| `pause [min]` | Pause blocking for N minutes (default: 60) |
| `status` | Show current state and schedule |
| `config` | Show current configuration |
| `config set-schedule X Y` | Set block/unblock minutes |

## Uninstall

```bash
ysat uninstall
```

## Requirements

- macOS
- Bash
