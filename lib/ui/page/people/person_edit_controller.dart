import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../data/model/person.dart';
import '../../../data/model/group.dart';
import '../../../data/model/anniversary.dart';
import '../../../data/model/memo.dart';
import '../../../data/model/preference_category.dart';
import '../../../data/repository/person_repository.dart';
import '../../../data/repository/group_repository.dart';
import '../home/home_controller.dart';

class PersonEditController extends GetxController {
  final PersonRepository _personRepository = PersonRepository();
  final GroupRepository _groupRepository = GroupRepository();

  final String? personId;

  final nameController = TextEditingController();
  final nicknameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();

  final Rx<DateTime?> birthDate = Rx<DateTime?>(null);
  final RxString selectedGroupId = ''.obs;

  final RxList<Anniversary> anniversaries = <Anniversary>[].obs;
  final RxList<Memo> memos = <Memo>[].obs;
  final RxList<PreferenceCategory> preferences = <PreferenceCategory>[].obs;

  final RxList<Group> groups = <Group>[].obs;

  PersonEditController({this.personId});

  @override
  void onInit() {
    super.onInit();
    fetchGroups();
    if (personId != null) {
      loadPerson(personId!);
    } else {
      // Default group
      if (groups.isNotEmpty) {
        selectedGroupId.value = groups.first.id;
      }
    }
  }

  void fetchGroups() {
    groups.value = _groupRepository.getGroups();
  }

  void loadPerson(String id) {
    final person = _personRepository.getPerson(id);
    if (person != null) {
      nameController.text = person.name;
      nicknameController.text = person.nickname ?? '';
      phoneController.text = person.phone ?? '';
      addressController.text = person.address ?? '';
      emailController.text = person.email ?? '';
      birthDate.value = person.birthDate;
      selectedGroupId.value = person.groupId;
      anniversaries.value = List.from(person.anniversaries);
      memos.value = List.from(person.memos);
      preferences.value = List.from(person.preferences);
    }
  }

  void savePerson() async {
    if (nameController.text.isEmpty) {
      Get.snackbar('오류', '이름을 입력해주세요');
      return;
    }
    if (selectedGroupId.value.isEmpty) {
      Get.snackbar('오류', '그룹을 선택해주세요');
      return;
    }

    final newPerson = Person(
      id: personId ?? const Uuid().v4(),
      name: nameController.text,
      nickname: nicknameController.text.isNotEmpty
          ? nicknameController.text
          : null,
      birthDate: birthDate.value,
      phone: phoneController.text.isNotEmpty ? phoneController.text : null,
      address: addressController.text.isNotEmpty
          ? addressController.text
          : null,
      email: emailController.text.isNotEmpty ? emailController.text : null,
      groupId: selectedGroupId.value,
      anniversaries: anniversaries,
      memos: memos,
      preferences: preferences,
    );

    if (personId != null) {
      await _personRepository.updatePerson(newPerson);
    } else {
      await _personRepository.addPerson(newPerson);
    }

    // Refresh Home
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().fetchPeople();
    }

    Get.back();
  }

  void addAnniversary(String title, DateTime date) {
    anniversaries.add(
      Anniversary(
        id: const Uuid().v4(),
        personId: personId ?? '', // Will be updated on save if new
        title: title,
        date: date,
        type: AnniversaryType.etc, // Default
      ),
    );
  }

  void addMemo(String content) {
    memos.add(
      Memo(
        id: const Uuid().v4(),
        personId: personId ?? '',
        createdAt: DateTime.now(),
        content: content,
      ),
    );
  }

  void addPreference(String title, String? like, String? dislike) {
    preferences.add(
      PreferenceCategory(
        id: const Uuid().v4(),
        personId: personId ?? '',
        title: title,
        like: like,
        dislike: dislike,
      ),
    );
  }
}
