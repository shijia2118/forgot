class PermissionDenied implements Exception {
  final String _message = 'Permission denied';

  @override
  String toString() {
    return _message;
  }
}

class NoNetworkConnection implements Exception {
  final String _message =
      'No internet connection found.\nPlease try again later.';

  @override
  String toString() {
    return _message;
  }
}

class RoleAlreadyExist implements Exception {
  final String _message = 'Role already exist';

  @override
  String toString() {
    return _message;
  }
}

class RequiredRoleMissing implements Exception {
  String _message = 'Required role missing';

  RequiredRoleMissing([String message = 'Required role missing']) {
    _message = message;
  }

  @override
  String toString() {
    return _message;
  }
}

class InsufficientCameraAccess implements Exception {
  String _message = 'Insufficient camera access';

  InsufficientCameraAccess([String message = 'Insufficient camera access']) {
    _message = message;
  }

  @override
  String toString() {
    return _message;
  }
}

class InsufficientGalleryAccess implements Exception {
  String _message = 'Insufficient gallery access';

  InsufficientGalleryAccess([String message = 'Insufficient gallery access']) {
    _message = message;
  }

  @override
  String toString() {
    return _message;
  }
}

class AccountHasBeenDeleted implements Exception {
  final String _message = 'Account has been deleted';

  @override
  String toString() {
    return _message;
  }
}
