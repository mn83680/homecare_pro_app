import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/features/account_settings/cubit/account_settings_cubit.dart';
import 'package:homecare/features/account_settings/cubit/account_settings_state.dart';
import 'package:homecare/features/account_settings/domain/entities/user_profile_entity.dart';
import '../../../../core/utils/cities_and_regions.dart';
import '../../../Home/widgets/nav_bar_widget.dart';

class AccountSettingsPage extends StatefulWidget {
  const AccountSettingsPage({super.key});

  @override
  State<AccountSettingsPage> createState() => _AccountSettingsPageState();
}

class _AccountSettingsPageState extends State<AccountSettingsPage> {
  @override
  void initState() {
    super.initState();
    context.read<AccountSettingsCubit>().loadUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric( vertical: 32.0),
          child: BlocConsumer<AccountSettingsCubit, AccountSettingsState>(
            listener: (context, state) {
              if (state is AccountSettingsError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
              }
            },
            builder: (context, state) {
              if (state is AccountSettingsLoading || state is AccountSettingsInitial) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is AccountSettingsError) {
                return Center(
                  child: Text(state.message),
                );
              } else if (state is AccountSettingsLoaded) {
                return AccountSettingsForm(userProfile: state.userProfile);
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}

class AccountSettingsForm extends StatefulWidget {
  final UserProfileEntity userProfile;

  const AccountSettingsForm({super.key, required this.userProfile});

  @override
  State<AccountSettingsForm> createState() => _AccountSettingsFormState();
}

class _AccountSettingsFormState extends State<AccountSettingsForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: widget.userProfile.firstName);
    _lastNameController = TextEditingController(text: widget.userProfile.lastName);
    _phoneController = TextEditingController(text: widget.userProfile.phone);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _updateProfile() {
    if (_formKey.currentState!.validate()) {
      context.read<AccountSettingsCubit>().updateProfile(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        phone: _phoneController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.of(context).size.width > 600;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity, // ✅ NavBar بياخد كل العرض
            child: NavBar(isTablet: isTablet),
          ),

          const SizedBox(height: 32),
          _buildProfileSection(
            context,
            title: '   Profile Information',
            children: [
              _buildTextField(
                controller: _firstNameController,
                label: 'First Name',
              ),
              _buildTextField(
                controller: _lastNameController,
                label: 'Last Name',
              ),
              _buildTextField(
                controller: _phoneController,
                label: 'Phone Number',
              ),
              _buildCityDropdown(context),
              const SizedBox(height: 8),
              _buildRegionDropdown(context),
              const SizedBox(height: 16),
              _buildButton(
                text: 'Update Profile',
                onPressed: _updateProfile,
                color: Theme.of(context).primaryColor,
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildProfileSection(
            context,
            title: '   Change Password',
            children: [
              _buildTextField(
                controller: TextEditingController(),
                label: 'Current Password',
                isPassword: true,
              ),
              _buildTextField(
                controller: TextEditingController(),
                label: 'New Password',
                isPassword: true,
              ),
              _buildTextField(
                controller: TextEditingController(),
                label: 'Confirm New Password',
                isPassword: true,
              ),
              const SizedBox(height: 16),
              _buildButton(
                text: 'Change Password',
                onPressed: () {
                  // TODO: Add logic for changing password
                },
                color: Theme.of(context).primaryColor,
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildProfileSection(
            context,
            title: '   Delete Account',
            color: const Color(0xFFFEE2E2),
            children: [
              const Text(
                'This action cannot be undone. All of your data will be permanently removed.',
                style: TextStyle(color: Color(0xFFB91C1C)),
              ),
              const SizedBox(height: 16),
              _buildButton(
                text: 'Delete Account',
                onPressed: () {
                  context.read<AccountSettingsCubit>().deleteAccount();
                },
                color: const Color(0xFFEF4444),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCityDropdown(BuildContext context) {
    return BlocBuilder<AccountSettingsCubit, AccountSettingsState>(
      buildWhen: (previousState, currentState) =>
      (previousState is AccountSettingsLoaded && currentState is AccountSettingsLoaded)
          ? previousState.city != currentState.city
          : previousState is AccountSettingsLoaded || currentState is AccountSettingsLoaded,
      builder: (context, state) {
        if (state is AccountSettingsLoaded) {
          return DropdownButtonFormField<String>(
            decoration: _inputDecoration("City"),
            value: state.city?.isEmpty ?? true ? null : state.city,
            items: CityRegionData.citiesWithRegions.keys
                .map((city) => DropdownMenuItem(
              value: city,
              child: Text(city),
            ))
                .toList(),
            onChanged: (value) {
              context.read<AccountSettingsCubit>().onCityChanged(value);
            },
            validator: (value) => value == null || value.isEmpty ? "Select a city" : null,
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildRegionDropdown(BuildContext context) {
    return BlocBuilder<AccountSettingsCubit, AccountSettingsState>(
      buildWhen: (previousState, currentState) =>
      (previousState is AccountSettingsLoaded && currentState is AccountSettingsLoaded)
          ? previousState.region != currentState.region || previousState.city != currentState.city
          : previousState is AccountSettingsLoaded || currentState is AccountSettingsLoaded,
      builder: (context, state) {
        if (state is AccountSettingsLoaded) {
          return DropdownButtonFormField<String>(
            decoration: _inputDecoration("Region"),
            value: state.region?.isEmpty ?? true ? null : state.region,
            items: state.regions
                .map((region) => DropdownMenuItem(
              value: region,
              child: Text(region),
            ))
                .toList(),
            onChanged: (value) {
              context.read<AccountSettingsCubit>().onRegionChanged(value);
            },
            validator: (value) => value == null || value.isEmpty ? "Select a region" : null,
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      filled: true,
      fillColor: Colors.grey.shade50,
    );
  }

  Widget _buildProfileSection(BuildContext context,
      {required String title, required List<Widget> children, Color? color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: color ?? Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a valid $label';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildButton({required String text, required VoidCallback onPressed, Color? color}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
