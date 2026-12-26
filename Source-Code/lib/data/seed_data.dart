import '../models/attendance_record.dart';
import '../models/homework.dart';
import '../models/language_preference.dart';
import '../models/meeting_request.dart';
import '../models/message.dart';
import '../models/notice.dart';
import '../models/parent.dart';
import '../models/progress_remark.dart';
import '../models/school_class.dart';
import '../models/student.dart';
import '../models/teacher.dart';

/// Fictional demonstration seed data for ClassConnect.
class SeedData {
  SeedData._();

  /// Supported demonstration languages (English, Tamil, Hindi, Telugu, Spanish, Kannada).
  static const List<LanguagePreference> languages = <LanguagePreference>[
    LanguagePreference(
      code: 'en',
      displayName: 'English',
      nativeName: 'English',
      isDefault: true,
    ),
    LanguagePreference(code: 'ta', displayName: 'Tamil', nativeName: 'தமிழ்'),
    LanguagePreference(code: 'hi', displayName: 'Hindi', nativeName: 'हिन्दी'),
    LanguagePreference(code: 'te', displayName: 'Telugu', nativeName: 'తెలుగు'),
    LanguagePreference(code: 'kn', displayName: 'Kannada', nativeName: 'ಕನ್ನಡ'),
    LanguagePreference(code: 'es', displayName: 'Spanish', nativeName: 'Español'),
  ];

  static const Teacher teacher = Teacher(
    id: 't1',
    name: 'Ms. Elena Vance',
    email: 'elena.vance@oakridge.edu',
    subjectSpecialty: 'Mathematics & Science',
    assignedClassIds: <String>['c5a'],
  );

  static const SchoolClass schoolClass = SchoolClass(
    id: 'c5a',
    name: 'Grade 5A',
    grade: '5',
    section: 'A',
    teacherId: 't1',
  );

  static const List<Parent> parents = <Parent>[
    Parent(
      id: 'p1',
      name: 'Priya Sharma',
      email: 'priya.sharma@example.com',
      phone: '+91 90000 11223',
      preferredLanguageCode: 'en',
      studentIds: <String>['s1'],
    ),
    Parent(
      id: 'p2',
      name: 'Carlos Mendez',
      email: 'carlos.mendez@example.com',
      phone: '+1 555 014 8821',
      preferredLanguageCode: 'es',
      studentIds: <String>['s2'],
    ),
  ];

  static const List<Student> students = <Student>[
    Student(
      id: 's1',
      name: 'Aarav Sharma',
      rollNumber: '01',
      classId: 'c5a',
      parentId: 'p1',
      avatarInitials: 'AS',
    ),
    Student(
      id: 's2',
      name: 'Maya Mendez',
      rollNumber: '02',
      classId: 'c5a',
      parentId: 'p2',
      avatarInitials: 'MM',
    ),
    Student(
      id: 's3',
      name: 'Noah Patel',
      rollNumber: '03',
      classId: 'c5a',
      parentId: 'p1',
      avatarInitials: 'NP',
    ),
    Student(
      id: 's4',
      name: 'Sophia Kim',
      rollNumber: '04',
      classId: 'c5a',
      parentId: 'p2',
      avatarInitials: 'SK',
    ),
  ];

  static List<Homework> initialHomework() {
    final now = DateTime.now();
    return <Homework>[
      Homework(
        id: 'hw1',
        classId: 'c5a',
        subject: 'Mathematics',
        title: 'Fractions Worksheet #4',
        description: 'Complete exercises 1–12 on equivalent fractions.',
        dueDate: now.add(const Duration(days: 1)),
        createdAt: now.subtract(const Duration(hours: 5)),
        teacherId: 't1',
      ),
      Homework(
        id: 'hw2',
        classId: 'c5a',
        subject: 'Science',
        title: 'Plant Life Cycle Diagram',
        description: 'Draw and label the 5 stages of a flowering plant.',
        dueDate: now.add(const Duration(days: 3)),
        createdAt: now.subtract(const Duration(days: 1)),
        teacherId: 't1',
        isCompleted: true,
      ),
      Homework(
        id: 'hw3',
        classId: 'c5a',
        subject: 'English',
        title: 'Reading Summary',
        description: 'Read Chapter 3 and write 5 sentences summarizing it.',
        dueDate: now.add(const Duration(days: 2)),
        createdAt: now.subtract(const Duration(hours: 18)),
        teacherId: 't1',
      ),
    ];
  }

  static List<Notice> initialNotices() {
    final now = DateTime.now();
    return <Notice>[
      Notice(
        id: 'n1',
        classId: 'c5a',
        title: 'Parent-Teacher Conference Next Friday',
        body: 'Slots are open from 9:00 AM to 2:00 PM in Room 204.',
        category: 'Event',
        isPinned: true,
        createdAt: now.subtract(const Duration(hours: 3)),
        authorId: 't1',
      ),
      Notice(
        id: 'n2',
        classId: 'c5a',
        title: 'Science Fair Project Guidelines',
        body: 'Please bring poster boards and project outlines by Monday.',
        category: 'Academic',
        isPinned: false,
        createdAt: now.subtract(const Duration(days: 1)),
        authorId: 't1',
      ),
    ];
  }

  static List<AttendanceRecord> initialAttendance() {
    final today = DateTime.now();
    return <AttendanceRecord>[
      AttendanceRecord(
        id: 'a1',
        studentId: 's1',
        classId: 'c5a',
        date: today,
        status: AttendanceStatus.present,
      ),
      AttendanceRecord(
        id: 'a2',
        studentId: 's2',
        classId: 'c5a',
        date: today,
        status: AttendanceStatus.late,
        note: 'Arrived 10 mins late',
      ),
      AttendanceRecord(
        id: 'a3',
        studentId: 's3',
        classId: 'c5a',
        date: today,
        status: AttendanceStatus.present,
      ),
      AttendanceRecord(
        id: 'a4',
        studentId: 's4',
        classId: 'c5a',
        date: today,
        status: AttendanceStatus.absent,
        note: 'Parent informed',
      ),
    ];
  }

  static List<ProgressRemark> initialRemarks() {
    final now = DateTime.now();
    return <ProgressRemark>[
      ProgressRemark(
        id: 'r1',
        studentId: 's1',
        classId: 'c5a',
        subject: 'Mathematics',
        scoreOrGrade: 'A',
        remark: 'Aarav showed great improvement in solving fraction word problems.',
        createdAt: now.subtract(const Duration(days: 2)),
        teacherId: 't1',
      ),
      ProgressRemark(
        id: 'r2',
        studentId: 's1',
        classId: 'c5a',
        subject: 'Science',
        scoreOrGrade: 'A-',
        remark: 'Active participation during the lab activity.',
        createdAt: now.subtract(const Duration(days: 4)),
        teacherId: 't1',
      ),
    ];
  }

  static List<Message> initialMessages() {
    final now = DateTime.now();
    return <Message>[
      Message(
        id: 'm1',
        threadId: 'th1',
        senderId: 't1',
        senderRole: MessageSenderRole.teacher,
        recipientId: 'p1',
        body: 'Hello! Just a reminder that Fractions Worksheet #4 is due tomorrow.',
        createdAt: now.subtract(const Duration(hours: 2)),
        isRead: true,
      ),
      Message(
        id: 'm2',
        threadId: 'th1',
        senderId: 'p1',
        senderRole: MessageSenderRole.parent,
        recipientId: 't1',
        body: 'Thank you Ms. Vance! Aarav is finishing it tonight.',
        createdAt: now.subtract(const Duration(hours: 1)),
        isRead: true,
      ),
    ];
  }

  static List<MeetingRequest> initialMeetings() {
    final now = DateTime.now();
    return <MeetingRequest>[
      MeetingRequest(
        id: 'mr1',
        parentId: 'p1',
        teacherId: 't1',
        studentId: 's1',
        requestedDateTime: now.add(const Duration(days: 2, hours: 3)),
        topic: 'Mid-term math progress review',
        status: MeetingRequestStatus.pending,
        notes: 'Prefer an afternoon slot if available.',
      ),
    ];
  }
}
