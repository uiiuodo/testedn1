import 'package:get/get.dart';
import '../../../data/model/person.dart';
import '../../../data/model/group.dart';
import '../../../data/repository/person_repository.dart';
import '../../../data/repository/group_repository.dart';

class HomeController extends GetxController {
  final PersonRepository _personRepository = PersonRepository();
  final GroupRepository _groupRepository = GroupRepository();

  final RxList<Person> people = <Person>[].obs;
  final RxList<Group> groups = <Group>[].obs;
  final RxString selectedGroupId = 'all'.obs;
  final RxString searchQuery = ''.obs;
  final RxInt tabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchGroups();
    fetchPeople();
  }

  void fetchGroups() {
    groups.value = _groupRepository.getGroups();
  }

  void fetchPeople() {
    people.value = _personRepository.getPeople();
  }

  List<Person> get filteredPeople {
    return people.where((person) {
      final matchesGroup =
          selectedGroupId.value == 'all' ||
          person.groupId == selectedGroupId.value;
      final matchesSearch =
          person.name.contains(searchQuery.value) ||
          (person.nickname?.contains(searchQuery.value) ?? false);
      return matchesGroup && matchesSearch;
    }).toList();
  }

  void selectGroup(String groupId) {
    selectedGroupId.value = groupId;
  }

  void search(String query) {
    searchQuery.value = query;
  }

  void changeTab(int index) {
    tabIndex.value = index;
  }
}
