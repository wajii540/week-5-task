# Authentication Pages - Validation Documentation

## Overview
This project includes complete Sign Up and Login pages with comprehensive form validation for a Flutter mobile application.

## Features

### Login Page (`lib/pages/login_page.dart`)
- **Email Validation**: Validates proper email format using regex pattern
- **Password Validation**: Ensures password is not empty and meets minimum requirements
- **Password Visibility Toggle**: Toggle button to show/hide password
- **Forgot Password Link**: Placeholder for password recovery feature
- **Navigation to Signup**: Link to signup page for new users
- **Loading State**: Shows loading indicator during authentication
- **Error Messages**: Clear error messages for validation failures

### Signup Page (`lib/pages/signup_page.dart`)
- **Full Name Validation**: 
  - Minimum 3 characters
  - Only allows letters and spaces
- **Email Validation**: 
  - Validates proper email format using regex
  - Example valid emails: user@example.com, john.doe@company.co.uk
- **Password Validation**:
  - Minimum 6 characters
  - Requires at least one uppercase letter
  - Requires at least one number
- **Confirm Password Validation**: 
  - Ensures password and confirm password match
- **Terms and Conditions Checkbox**: 
  - Must agree to terms before signup
- **Password Visibility Toggle**: Separate toggles for password and confirm password
- **Navigation to Login**: Easy navigation back to login page

## Validation Rules

### Email Format Validation
The app uses this regex pattern to validate emails:
```
^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$
```

**Valid Examples:**
- user@example.com
- john.doe@company.co.uk
- test.email+tag@domain.com
- contact@subdomain.example.org

**Invalid Examples:**
- user@domain (missing TLD)
- @domain.com (missing username)
- user.domain.com (missing @)
- user@@domain.com (double @)

### Password Validation (Signup)
- **Length**: Minimum 6 characters
- **Uppercase**: At least one uppercase letter (A-Z)
- **Number**: At least one digit (0-9)

**Valid Examples:**
- MyPassword123
- Secure@Pass1
- Welcome2023

**Invalid Examples:**
- password123 (no uppercase)
- PASSWORD123 (no lowercase - actually valid as it has uppercase and numbers)
- mypassword (no number)
- Pass1 (too short)

### Password Validation (Login)
- **Minimum 6 characters**
- Must not be empty

## How to Use

### Project Structure
```
lib/
  ├── main.dart                    # App entry point with LoginPage
  └── pages/
      ├── login_page.dart          # Login form with validation
      └── signup_page.dart         # Signup form with validation
```

### Running the App
1. Navigate to your project directory
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app
4. The app will launch with the Login page

### Navigation Flow
```
Login Page → Sign Up Link → Signup Page
     ↓                           ↓
Sign In Button (simulated)   Create Account Button (simulated)
     ↓                           ↓
Shows success SnackBar      Navigates back to Login
                                 ↓
                           Login with new credentials
```

## Validation Methods

### Login Page
```dart
// Email validation
String? _validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'Email is required';
  }
  
  final emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  
  if (!emailRegex.hasMatch(value)) {
    return 'Please enter a valid email address';
  }
  
  return null;
}

// Password validation
String? _validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Password is required';
  }
  
  if (value.length < 6) {
    return 'Password must be at least 6 characters';
  }
  
  return null;
}
```

### Signup Page
```dart
// Email validation (same as login)
// Full name validation
String? _validateFullName(String? value) {
  if (value == null || value.isEmpty) {
    return 'Full name is required';
  }
  
  if (value.length < 3) {
    return 'Full name must be at least 3 characters';
  }
  
  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
    return 'Full name can only contain letters and spaces';
  }
  
  return null;
}

// Password validation (stricter than login)
String? _validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Password is required';
  }
  
  if (value.length < 6) {
    return 'Password must be at least 6 characters';
  }
  
  if (!RegExp(r'[A-Z]').hasMatch(value)) {
    return 'Password must contain at least one uppercase letter';
  }
  
  if (!RegExp(r'[0-9]').hasMatch(value)) {
    return 'Password must contain at least one number';
  }
  
  return null;
}

// Confirm password validation
String? _validateConfirmPassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please confirm your password';
  }
  
  if (value != _passwordController.text) {
    return 'Passwords do not match';
  }
  
  return null;
}
```

## UI Features

### Design Elements
- **Color Scheme**: Purple primary color (#6200EE) for professional look
- **Typography**: Clear hierarchy with large headlines and readable body text
- **Icons**: Material icons for visual clarity (email, lock, person, visibility)
- **Spacing**: Consistent padding and margins for readability
- **Forms**: Outlined text fields with focus states and error handling
- **Buttons**: Full-width elevated buttons with loading states
- **Responsive**: Scrollable content for smaller screens

### Error Handling
- Real-time field validation
- Clear error messages below each field
- Red border highlighting for error fields
- SnackBar notifications for feedback
- Loading indicator during form submission

## Customization

### Changing Email Validation
To modify email validation rules, edit the `_validateEmail` method:
```dart
// Example: Allow only company emails
final emailRegex = RegExp(
  r'^[a-zA-Z0-9._%+-]+@company\.com$',
);
```

### Changing Password Requirements
To modify password validation, edit the `_validatePassword` method:
```dart
// Example: Require special characters
if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
  return 'Password must contain at least one special character';
}
```

### Styling
All colors, fonts, and sizes can be customized in the TextFormField decoration properties:
```dart
decoration: InputDecoration(
  labelText: 'Field Label',
  fillColor: Colors.white,           // Background color
  prefixIcon: Icon(Icons.email),     // Icon
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12), // Corner radius
  ),
  // ... other properties
),
```

## Integration with Backend

The current implementation uses simulated API calls (2-second delays). To integrate with a real backend:

### Login Page
Replace the simulated API call in `_handleLogin`:
```dart
void _handleLogin() async {
  if (_formKey.currentState!.validate()) {
    setState(() => _isLoading = true);
    
    try {
      // Replace this with your API call
      final response = await ApiService.login(
        email: _emailController.text,
        password: _passwordController.text,
      );
      
      if (response.success) {
        // Navigate to home page or dashboard
        Navigator.of(context).pushReplacementNamed('/home');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message)),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }
}
```

### Signup Page
Similar approach for `_handleSignup` method.

## Testing Validation

### Test Cases for Login
1. **Empty email**: Should show "Email is required"
2. **Invalid email format**: Should show "Please enter a valid email address"
3. **Valid email with empty password**: Should show "Password is required"
4. **Valid email with short password**: Should show "Password must be at least 6 characters"
5. **Valid email and password**: Should proceed to login

### Test Cases for Signup
1. **Empty full name**: Should show "Full name is required"
2. **Name with numbers**: Should show "Full name can only contain letters and spaces"
3. **Email validation**: Same as login
4. **Password with no uppercase**: Should show "Password must contain at least one uppercase letter"
5. **Password with no number**: Should show "Password must contain at least one number"
6. **Non-matching passwords**: Should show "Passwords do not match"
7. **Unchecked terms**: Should show SnackBar "Please agree to the terms and conditions"

## Dependencies
The project uses only Flutter's built-in Material Design package. No additional dependencies are required.

## Future Enhancements
- [ ] Add OTP verification
- [ ] Implement biometric authentication
- [ ] Add social login (Google, Facebook)
- [ ] Add remember me functionality
- [ ] Implement password strength meter
- [ ] Add account recovery via email
- [ ] Implement two-factor authentication
- [ ] Add user profile management
