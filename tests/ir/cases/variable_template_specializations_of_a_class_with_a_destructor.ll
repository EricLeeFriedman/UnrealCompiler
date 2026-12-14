target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca ptr, align 8
  store ptr @"??$Shown@H@?A0x74C3D617@@3UText@@A", ptr %v26, align 8
  %t0 = load i32, ptr @"??$Shown@J@?A0x74C3D617@@3UText@@A", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"??$Shown@J@?A0x74C3D617@@3UText@@A", align 4
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr @"??$Shown@J@?A0x74C3D617@@3UText@@A", align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr @"?ended@@3HA", align 4
  %t8 = mul nsw i32 %t7, 1000000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Text@@QEAA@XZ"(ptr @"??$Shown@H@?A0x74C3D617@@3UText@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1Text@@QEAA@XZ"(ptr @"??$Shown@J@?A0x74C3D617@@3UText@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0Text@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  %t3 = mul nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Text@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Text@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Text@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$Shown@H@?A0x74C3D617@@3UText@@A@@YAXXZ", ptr @"??$Shown@H@?A0x74C3D617@@3UText@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$Shown@J@?A0x74C3D617@@3UText@@A@@YAXXZ", ptr @"??$Shown@J@?A0x74C3D617@@3UText@@A" }]

declare dso_local i32 @atexit(ptr)

define linkonce_odr dso_local void @"??__E?$Shown@H@?A0x74C3D617@@3UText@@A@@YAXXZ"() comdat {
L0:
  %t0 = add nsw i32 41, 1
  %t1 = call ptr @"??0Text@@QEAA@H@Z"(ptr @"??$Shown@H@?A0x74C3D617@@3UText@@A", i32 %t0)
  %t2 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

$"??__E?$Shown@H@?A0x74C3D617@@3UText@@A@@YAXXZ" = comdat any

$"??$Shown@H@?A0x74C3D617@@3UText@@A" = comdat any

@"??$Shown@H@?A0x74C3D617@@3UText@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?$Shown@J@?A0x74C3D617@@3UText@@A@@YAXXZ"() comdat {
L0:
  %t0 = add nsw i32 41, 1
  %t1 = call ptr @"??0Text@@QEAA@H@Z"(ptr @"??$Shown@J@?A0x74C3D617@@3UText@@A", i32 %t0)
  %t2 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

$"??__E?$Shown@J@?A0x74C3D617@@3UText@@A@@YAXXZ" = comdat any

$"??$Shown@J@?A0x74C3D617@@3UText@@A" = comdat any

@"??$Shown@J@?A0x74C3D617@@3UText@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

