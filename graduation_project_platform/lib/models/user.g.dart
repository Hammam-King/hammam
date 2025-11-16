// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 0;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      id: fields[0] as String,
      name: fields[1] as String,
      email: fields[2] as String,
      type: fields[3] as UserType,
      college: fields[4] as String?,
      department: fields[5] as String?,
      skills: (fields[6] as List).cast<String>(),
      profileImage: fields[7] as String?,
      bio: fields[8] as String?,
      phoneNumber: fields[9] as String?,
      projectIds: (fields[10] as List).cast<String>(),
      rating: fields[11] as double?,
      graduationYear: fields[12] as int?,
      companyName: fields[13] as String?,
      position: fields[14] as String?,
      isVerified: fields[15] as bool,
      createdAt: fields[16] as DateTime,
      updatedAt: fields[17] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(18)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.college)
      ..writeByte(5)
      ..write(obj.department)
      ..writeByte(6)
      ..write(obj.skills)
      ..writeByte(7)
      ..write(obj.profileImage)
      ..writeByte(8)
      ..write(obj.bio)
      ..writeByte(9)
      ..write(obj.phoneNumber)
      ..writeByte(10)
      ..write(obj.projectIds)
      ..writeByte(11)
      ..write(obj.rating)
      ..writeByte(12)
      ..write(obj.graduationYear)
      ..writeByte(13)
      ..write(obj.companyName)
      ..writeByte(14)
      ..write(obj.position)
      ..writeByte(15)
      ..write(obj.isVerified)
      ..writeByte(16)
      ..write(obj.createdAt)
      ..writeByte(17)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class UserTypeAdapterAdapter extends TypeAdapter<UserTypeAdapter> {
  @override
  final int typeId = 1;

  @override
  UserTypeAdapter read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return UserTypeAdapter.student;
      case 1:
        return UserTypeAdapter.supervisor;
      case 2:
        return UserTypeAdapter.company;
      case 3:
        return UserTypeAdapter.investor;
      default:
        return UserTypeAdapter.student;
    }
  }

  @override
  void write(BinaryWriter writer, UserTypeAdapter obj) {
    switch (obj) {
      case UserTypeAdapter.student:
        writer.writeByte(0);
        break;
      case UserTypeAdapter.supervisor:
        writer.writeByte(1);
        break;
      case UserTypeAdapter.company:
        writer.writeByte(2);
        break;
      case UserTypeAdapter.investor:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserTypeAdapterAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
