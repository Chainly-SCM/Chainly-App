# Import Organization Best Practices - Chainly Project

## 📋 Current State vs. Best Practice

### ❌ Current Issues Found
1. **Mixed relative and absolute imports** - Inconsistent
2. **Relative imports (../) - Not recommended** - Hard to refactor
3. **Unorganized import order** - Hard to read
4. **Conflicting imports not handled** - Potential bugs

### ✅ Target State
1. **100% absolute imports** - Using `package:chainly/`
2. **Organized by category** - Dart → Flutter → Packages → App
3. **Alphabetically sorted** - Within each category
4. **Conflicts resolved** - Using `as` and `hide`

---

## 🎯 Import Organization Rules (Chainly Project)

### Rule 1: Always Use Absolute Imports (package:)

```dart
# ❌ DON'T - Relative imports
import '../../../data/models/user.dart';
import '../../services/api.dart';
import '../widgets/button.dart';

# ✅ DO - Absolute imports
import 'package:chainly/Feature/User/data/models/user.dart';
import 'package:chainly/core/services/api.dart';
import 'package:chainly/Feature/shared/widgets/button.dart';
```

**Why?**
- Easier to refactor and move files
- Clear where imports come from
- Better IDE support
- Follows Flutter standards

---

### Rule 2: Import Order (Must Follow)

```dart
// 1️⃣ Dart imports (std library)
import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;

// 2️⃣ Flutter imports
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// 3️⃣ Third-party packages (alphabetically)
import 'package:dio/dio.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

// 4️⃣ Your app imports (package:chainly)
// Organize by layer:
// - config (first)
// - core/services
// - Feature/... (by feature)
import 'package:chainly/core/config/flavor_config.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/login/login_cubit.dart';
```

---

### Rule 3: Handle Conflicts with 'as' and 'hide'

```dart
# ❌ BAD - Conflict
import 'dart:developer';
import 'package:logger/logger.dart';

# ✅ GOOD - Clear distinction
import 'dart:developer' as developer;
import 'package:logger/logger.dart' as logger;

developer.log('Dart log');
logger.Logger().i('Logger log');
```

---

### Rule 4: Organize App Imports by Layer

```dart
# ✅ Proper organization for chainly package imports

# Config & Initialization
import 'package:chainly/core/config/flavor_config.dart';
import 'package:chainly/core/config/cache/cache_const.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';

# Error & Log Handling
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/core/error_handling/error_utils.dart';

# Helpers & Utils
import 'package:chainly/core/helpers/app_initializer.dart';
import 'package:chainly/core/helpers/exports.dart';

# Services & Repositories
import 'package:chainly/core/services/api_service.dart';

# Routes
import 'package:chainly/Config/routes/routes.dart';

# Specific Feature Cubits/BLoCs
import 'package:chainly/Feature/Shared/Auth/logic/cubits/login/login_cubit.dart';

# Feature Models
import 'package:chainly/Feature/Shared/Auth/data/models/user_model.dart';

# Feature Widgets
import 'package:chainly/Feature/Shared/Auth/presentation/widgets/login_form.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/widgets/login_dialogs_handler.dart';
```

---

## 🔧 Migration Plan

### Step 1: Identify Relative Imports
All files with `import '../'` need updating.

**Files affected:**
- `lib/Feature/Shared/Auth/logic/cubits/Sign_up_cubit/sign_up_cubit.dart`
- `lib/Feature/Shared/Auth/presentation/login/login_screen.dart` ✅ DONE
- `lib/Feature/Manager/Scanner/presentation/screens/scanner_screen.dart`
- And ~15 more files

### Step 2: Convert to Absolute Imports

Example conversion:
```dart
# Before
import '../../../data/models/Signup/sign_up_request_model.dart';

# After
import 'package:chainly/Feature/Shared/Auth/data/models/Signup/sign_up_request_model.dart';
```

### Step 3: Organize All Imports
Reorder according to the rules above.

### Step 4: Lint & Verify
Use `dart fix --apply` to auto-fix remaining issues.

---

## ✅ Completion Checklist

- [ ] Replace all relative imports with `package:chainly/`
- [ ] Organize imports in correct order (Dart → Flutter → Packages → App)
- [ ] Sort alphabetically within each group
- [ ] Handle conflicts with `as` aliases
- [ ] Remove unused imports
- [ ] Run `dart fix --apply`
- [ ] Run `flutter analyze` - should be clean

---

## 🎓 Benefits After Implementation

✅ **Refactoring Safe** - Moving files won't break imports
✅ **IDE Support** - Go-to-definition works better
✅ **Consistency** - All imports follow same pattern
✅ **Readability** - Easy to understand dependencies
✅ **Team Standard** - Everyone follows same rules
✅ **Production Ready** - Professional codebase

---

## 📚 Dart Analysis Options (Add to analysis_options.yaml)

```yaml
linter:
  rules:
    - avoid_relative_lib_imports      # ✅ Enforces package: imports
    - sort_pub_dependencies           # ✅ Sorts pubspec.yaml
    - unnecessary_import              # ✅ Removes unused imports
    - prefer_single_quotes            # ✅ Enforces single quotes
```

---

## 🚀 Next Steps

1. Run `dart fix --apply` to auto-fix simple issues
2. Manually convert remaining relative imports
3. Organize imports according to rules
4. Run `flutter analyze` to verify
5. Commit changes with message: "refactor: organize imports to senior standards"

---

**Status:** Ready to implement across the project! 🎉
