import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../models/attendance_record.dart';
import '../models/homework.dart';
import '../models/meeting_request.dart';
import '../models/message.dart';
import '../models/notice.dart';
import '../models/progress_remark.dart';
import '../models/student.dart';
import '../services/demo_translation_service.dart';
import '../services/translation_service.dart';

/// Active demonstration user role.
enum UserRole { teacher, parent }

/// Central application state holder for ClassConnect MVP (local demo data).
class AppState extends ChangeNotifier {
  AppState({TranslationService? translationService})
      : _translationService = translationService ?? const DemoTranslationService(),
        _homework = SeedData.initialHomework(),
        _notices = SeedData.initialNotices(),
        _attendance = SeedData.initialAttendance(),
        _remarks = SeedData.initialRemarks(),
        _messages = SeedData.initialMessages(),
        _meetings = SeedData.initialMeetings();

  final TranslationService _translationService;

  UserRole _role = UserRole.teacher;
  String _preferredLanguageCode = 'en';
  ThemeMode _themeMode = ThemeMode.system;

  final List<Homework> _homework;
  final List<Notice> _notices;
  final List<AttendanceRecord> _attendance;
  final List<ProgressRemark> _remarks;
  final List<Message> _messages;
  final List<MeetingRequest> _meetings;

  UserRole get role => _role;
  bool get isTeacher => _role == UserRole.teacher;
  String get preferredLanguageCode => _preferredLanguageCode;
  ThemeMode get themeMode => _themeMode;
  TranslationService get translationService => _translationService;

  List<Student> get students => SeedData.students;
  List<Homework> get homework => List<Homework>.unmodifiable(_homework);
  List<Notice> get notices => List<Notice>.unmodifiable(_notices);
  List<AttendanceRecord> get attendance => List<AttendanceRecord>.unmodifiable(_attendance);
  List<ProgressRemark> get remarks => List<ProgressRemark>.unmodifiable(_remarks);
  List<Message> get messages => List<Message>.unmodifiable(_messages);
  List<MeetingRequest> get meetings => List<MeetingRequest>.unmodifiable(_meetings);

  /// Updates the active role.
  void setRole(UserRole role) {
    _role = role;
    notifyListeners();
  }

  /// Updates the preferred language code.
  void setPreferredLanguageCode(String code) {
    _preferredLanguageCode = code;
    notifyListeners();
  }

  /// Updates the active theme mode.
  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  /// Adds a new homework assignment.
  void addHomework({
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
  }) {
    _homework.insert(
      0,
      Homework(
        id: 'hw_${DateTime.now().microsecondsSinceEpoch}',
        classId: SeedData.schoolClass.id,
        subject: subject.trim(),
        title: title.trim(),
        description: description.trim(),
        dueDate: dueDate,
        createdAt: DateTime.now(),
        teacherId: SeedData.teacher.id,
      ),
    );
    notifyListeners();
  }

  /// Toggles completion state of a homework item.
  void toggleHomework(String id) {
    final index = _homework.indexWhere((h) => h.id == id);
    if (index == -1) return;
    final current = _homework[index];
    _homework[index] = Homework(
      id: current.id,
      classId: current.classId,
      subject: current.subject,
      title: current.title,
      description: current.description,
      dueDate: current.dueDate,
      createdAt: current.createdAt,
      teacherId: current.teacherId,
      isCompleted: !current.isCompleted,
    );
    notifyListeners();
  }

  /// Posts a new school notice.
  void addNotice({
    required String title,
    required String body,
    required String category,
    bool isPinned = false,
  }) {
    _notices.insert(
      0,
      Notice(
        id: 'n_${DateTime.now().microsecondsSinceEpoch}',
        classId: SeedData.schoolClass.id,
        title: title.trim(),
        body: body.trim(),
        category: category.trim(),
        isPinned: isPinned,
        createdAt: DateTime.now(),
        authorId: SeedData.teacher.id,
      ),
    );
    notifyListeners();
  }

  /// Returns the attendance record for a given student ID.
  AttendanceRecord? attendanceForStudent(String studentId) {
    for (final record in _attendance) {
      if (record.studentId == studentId) return record;
    }
    return null;
  }

  /// Updates attendance status for a student.
  void setAttendanceStatus(String studentId, AttendanceStatus status) {
    final index = _attendance.indexWhere((a) => a.studentId == studentId);
    final updated = AttendanceRecord(
      id: index == -1 ? 'a_${DateTime.now().microsecondsSinceEpoch}' : _attendance[index].id,
      studentId: studentId,
      classId: SeedData.schoolClass.id,
      date: DateTime.now(),
      status: status,
      note: index == -1 ? '' : _attendance[index].note,
    );
    if (index == -1) {
      _attendance.add(updated);
    } else {
      _attendance[index] = updated;
    }
    notifyListeners();
  }

  /// Adds a student progress remark.
  void addRemark({
    required String studentId,
    required String subject,
    required String scoreOrGrade,
    required String remark,
  }) {
    _remarks.insert(
      0,
      ProgressRemark(
        id: 'r_${DateTime.now().microsecondsSinceEpoch}',
        studentId: studentId,
        classId: SeedData.schoolClass.id,
        subject: subject.trim(),
        scoreOrGrade: scoreOrGrade.trim(),
        remark: remark.trim(),
        createdAt: DateTime.now(),
        teacherId: SeedData.teacher.id,
      ),
    );
    notifyListeners();
  }

  /// Sends a message in the active teacher-parent thread.
  void sendMessage(String body) {
    final trimmed = body.trim();
    if (trimmed.isEmpty) return;
    _messages.add(
      Message(
        id: 'm_${DateTime.now().microsecondsSinceEpoch}',
        threadId: 'th1',
        senderId: isTeacher ? SeedData.teacher.id : SeedData.parents.first.id,
        senderRole: isTeacher ? MessageSenderRole.teacher : MessageSenderRole.parent,
        recipientId: isTeacher ? SeedData.parents.first.id : SeedData.teacher.id,
        body: trimmed,
        createdAt: DateTime.now(),
        isRead: true,
      ),
    );
    notifyListeners();
  }

  /// Creates a new parent-teacher meeting request.
  void addMeetingRequest({
    required String topic,
    required DateTime requestedDateTime,
    String notes = '',
  }) {
    _meetings.insert(
      0,
      MeetingRequest(
        id: 'mr_${DateTime.now().microsecondsSinceEpoch}',
        parentId: SeedData.parents.first.id,
        teacherId: SeedData.teacher.id,
        studentId: SeedData.students.first.id,
        requestedDateTime: requestedDateTime,
        topic: topic.trim(),
        status: MeetingRequestStatus.pending,
        notes: notes.trim(),
      ),
    );
    notifyListeners();
  }

  /// Updates the status of an existing meeting request.
  void updateMeetingStatus(String id, MeetingRequestStatus status) {
    final index = _meetings.indexWhere((m) => m.id == id);
    if (index == -1) return;
    final current = _meetings[index];
    _meetings[index] = MeetingRequest(
      id: current.id,
      parentId: current.parentId,
      teacherId: current.teacherId,
      studentId: current.studentId,
      requestedDateTime: current.requestedDateTime,
      topic: current.topic,
      status: status,
      notes: current.notes,
    );
    notifyListeners();
  }
}

/// InheritedNotifier wrapper exposing [AppState] down the widget tree.
class AppScope extends InheritedNotifier<AppState> {
  /// Creates an [AppScope].
  const AppScope({
    required AppState state,
    required super.child,
    super.key,
  }) : super(notifier: state);

  /// Retrieves the nearest [AppState].
  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'No AppScope found in context.');
    return scope!.notifier!;
  }
}
