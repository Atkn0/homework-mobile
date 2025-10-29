import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/routes.dart';
import '../viewmodel/auth_viewmodel.dart';
import '../../instructors/viewmodel/instructors_viewmodel.dart';
import '../../instructors/model/instructor.dart';
import '../../infrastructure/viewmodel/infrastructure_viewmodel.dart';
import '../../infrastructure/model/classroom.dart';
import '../../infrastructure/view/classroom_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Department Application'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                final authViewModel = context.read<AuthViewModel>();
                authViewModel.logout();
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              },
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'HAKKINDA'),
              Tab(text: 'KİŞİLER'),
              Tab(text: 'ALTYAPI'),
              Tab(text: 'DERSLER'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            AboutTab(),
            InstructorsTab(),
            InfrastructureTab(),
            CoursesTab(),
          ],
        ),
      ),
    );
  }
}

class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  @override
  Widget build(BuildContext context) {
    final authViewModel = context.watch<AuthViewModel>();
    final user = authViewModel.currentUser;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.school_outlined,
              size: 100,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              'Hoş Geldiniz!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            if (user?.displayName != null) ...[
              Text(
                user!.displayName!,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
            ],
            Text(
              '@${user?.username ?? ""}',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class InstructorsTab extends StatelessWidget {
  const InstructorsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<InstructorsViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (viewModel.instructors.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person_off_outlined,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'Eğitmen bulunamadı',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: viewModel.instructors.length,
          itemBuilder: (context, index) {
            final instructor = viewModel.instructors[index];
            return InstructorCard(instructor: instructor);
          },
        );
      },
    );
  }
}

class InstructorCard extends StatelessWidget {
  final Instructor instructor;

  const InstructorCard({
    super.key,
    required this.instructor,
  });

  Future<void> _makePhoneCall(BuildContext context) async {
    final phoneNumber = instructor.phone.replaceAll(RegExp(r'[^\d+]'), '');
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Telefon araması yapılamadı'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showCallDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Dial a Number'),
          content: Text(
            'Would you like to call ${instructor.name}?\nGSM: ${instructor.phone}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _makePhoneCall(context);
              },
              child: const Text('Yes'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: Text(
                instructor.name.substring(0, 1).toUpperCase(),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${instructor.title} ${instructor.name}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Mail: ${instructor.email}',
                    style: const TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'GSM: ${instructor.phone}',
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () => _showCallDialog(context),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              ),
              child: const Text('CALL'),
            ),
          ],
        ),
      ),
    );
  }
}

class InfrastructureTab extends StatelessWidget {
  const InfrastructureTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<InfrastructureViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (viewModel.classrooms.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.construction_outlined,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'Derslik bulunamadı',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: viewModel.classrooms.length,
          itemBuilder: (context, index) {
            final classroom = viewModel.classrooms[index];
            return ClassroomCard(classroom: classroom);
          },
        );
      },
    );
  }
}

class ClassroomCard extends StatelessWidget {
  final Classroom classroom;

  const ClassroomCard({
    super.key,
    required this.classroom,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(
          classroom.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          'Kapasite: ${classroom.capacity}',
          style: const TextStyle(fontSize: 14),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ClassroomDetailPage(
                classroom: classroom,
              ),
            ),
          );
        },
      ),
    );
  }
}

class CoursesTab extends StatelessWidget {
  const CoursesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.book_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Ders Bilgileri',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}

