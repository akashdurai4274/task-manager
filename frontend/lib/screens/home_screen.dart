
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/main.dart';

/* 
 -- Types of accessing provider -- 
ref.read =  used for functionality read only once 
ref.watch = user for UI for continously watching for state changes to update the UI
*/

// Sample for using the ref in stateful widget
class HomeScreen2 extends ConsumerStatefulWidget {
  const HomeScreen2({super.key});

  @override
  ConsumerState<HomeScreen2> createState() => _HomeScreen2State();
}

class _HomeScreen2State extends ConsumerState<HomeScreen2> {
  @override
  Widget build(BuildContext context) {
    // reason for not using widget ref the consumerState itself containing the ref
    final name = ref.watch(nameProvider);
    // final nameRead = ref.read(nameProvider);
    return Scaffold(
      body: Column(children: [Center(child: Text(name))]),
    );
  }
}

// sample for using the widget ref in Stateless widget
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

 /*  void onSubmit(WidgetRef ref, String value) {
    // ref.read(nameProvider2.notifier).update((state) => value);
    ref.read(userProvider.notifier).updateName(value);
  }

  void logOut = (ref)=>{
    
  }
 */
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(nameProvider); // Provider with watch method
    final father_name = ref.watch(nameProvider2) ?? ''; // StateProvider
    final nameRead = ref.read(nameProvider); // Provider with read method

    final user = ref.watch(
      userProvider,
    ); // StateProvider and State Notifier Provider

    return Scaffold(
      body: Column(
        children: [
          Center(child: Text(user.name)),
          Center(child: Text(user.age.toString())),
          Center(child: Text(father_name)),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(hintText: "Name"),
                  onFieldSubmitted: (newValue) =>
                      ref.read(userProvider.notifier).updateName(newValue),
                ),
                const SizedBox(height: 30),
                TextFormField(
                  decoration: InputDecoration(hintText: "Age"),
                  onFieldSubmitted: (newValue) => ref
                      .read(userProvider.notifier)
                      .updateAge(int.parse(newValue)),
                ),
                // ElevatedButton(onPressed: (){}, child: const Text("Log out"))
                // FutureProviderExample(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FutureProviderExample extends ConsumerWidget {
  const FutureProviderExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(fetchUserProvider);
    return user.when(
      data: (data) {
        return Column(children: [Center(child: Text(data.name))]);
      },
      error: (error, stackTrace) {
        return Center(child: Text(error.toString()));
      },
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
