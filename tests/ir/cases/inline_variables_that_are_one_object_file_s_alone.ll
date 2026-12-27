target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define internal void @"??__Ecounted@@3HA@@YAXXZ"() {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 2)
  store i32 %t0, ptr @"?counted@@3HA", align 4
  ret void
}

@"?counted@@3HA" = internal global [4 x i8] zeroinitializer, align 4

@"?kept@@3HA" = internal global i32 7, align 4

define internal void @"??__Eobject@@3UN@@A@@YAXXZ"() {
L0:
  %t0 = call ptr @"??0N@@QEAA@XZ"(ptr @"?object@@3UN@@A")
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?object@@3UN@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"??__Etwo@@3PAUN@@A@@YAXXZ"() {
L0:
  %t0 = call ptr @"??0N@@QEAA@XZ"(ptr @"?two@@3PAUN@@A")
  %t1 = getelementptr inbounds i8, ptr @"?two@@3PAUN@@A", i64 4
  %t2 = call ptr @"??0N@@QEAA@XZ"(ptr %t1)
  %t3 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?two@@3PAUN@@A" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = load i16, ptr @"??$of@F@?A0x74C3D617@@3FA", align 2
  %t1 = sext i16 %t0 to i32
  store i32 %t1, ptr @"?reads@@3HA", align 4
  ret void
}

@"?reads@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"??__Ehidden@?A0x74C3D617@@3HA@@YAXXZ"() {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?hidden@?A0x74C3D617@@3HA", align 4
  ret void
}

@"?hidden@?A0x74C3D617@@3HA" = internal global [4 x i8] zeroinitializer, align 4

@"?named@?A0x74C3D617@@3PEAHEA" = internal global <{ ptr }> <{ ptr @"?kept@@3HA" }>, align 8

define internal void @"??__Ebound@?A0x74C3D617@@3AEBUN@@EB@@YAXXZ"() {
L0:
  %t0 = call ptr @"??0N@@QEAA@XZ"(ptr @"?$RT1@bound@?A0x74C3D617@@3AEBUN@@EB")
  store ptr @"?$RT1@bound@?A0x74C3D617@@3AEBUN@@EB", ptr @"?bound@?A0x74C3D617@@3AEBUN@@EB", align 8
  %t1 = call i32 @atexit(ptr @"static.end.2")
  ret void
}

@"?$RT1@bound@?A0x74C3D617@@3AEBUN@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?bound@?A0x74C3D617@@3AEBUN@@EB" = internal global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?next@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?made@@3HA", align 4
  %t2 = load i32, ptr %v12, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"??$zero@H@?A0x74C3D617@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"??$zero@H@?A0x74C3D617@@3HA", align 4
  %t2 = load ptr, ptr @"?named@?A0x74C3D617@@3PEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load i32, ptr @"?constant@Holder@?A0x74C3D617@@2HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?constant@Holder@?A0x74C3D617@@2HA", align 4
  %t7 = load i32, ptr @"?counted@@3HA", align 4
  %t8 = load i32, ptr @"?kept@@3HA", align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?object@@3UN@@A", align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = add nsw i32 %t10, %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"?two@@3PAUN@@A", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 5
  %t19 = add nsw i32 %t13, %t18
  %t20 = load i32, ptr @"?hidden@?A0x74C3D617@@3HA", align 4
  %t21 = mul nsw i32 %t20, 7
  %t22 = add nsw i32 %t19, %t21
  %t23 = load ptr, ptr @"?bound@?A0x74C3D617@@3AEBUN@@EB", align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 11
  %t26 = add nsw i32 %t22, %t25
  %t27 = load i32, ptr @"?computed@Holder@?A0x74C3D617@@2HA", align 4
  %t28 = mul nsw i32 %t27, 13
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr @"?constant@Holder@?A0x74C3D617@@2HA", align 4
  %t31 = add nsw i32 %t29, %t30
  %t32 = load i32, ptr @"?value@?$Of@H@?A0x74C3D617@@2HA", align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr @"?value@?$Of@H@?A0x74C3D617@@2HA", align 4
  %t34 = load i32, ptr @"?value@?$Of@H@?A0x74C3D617@@2HA", align 4
  %t35 = add nsw i32 %t31, %t34
  %t36 = load i32, ptr @"?defined@?$Of@H@?A0x74C3D617@@2HA", align 4
  %t37 = add nsw i32 %t35, %t36
  %t38 = load i32, ptr @"??$zero@H@?A0x74C3D617@@3HA", align 4
  %t39 = add nsw i32 %t37, %t38
  %t40 = load i32, ptr @"??$of@H@?A0x74C3D617@@3HA", align 4
  %t41 = add nsw i32 %t39, %t40
  %t42 = load i32, ptr @"?reads@@3HA", align 4
  %t43 = mul nsw i32 %t42, 17
  %t44 = add nsw i32 %t41, %t43
  %t45 = load i32, ptr @"?made@@3HA", align 4
  %t46 = mul nsw i32 %t45, 19
  %t47 = add nsw i32 %t44, %t46
  ret i32 %t47
}

define internal void @"static.end.0"() {
L0:
  call void @"??1N@@QEAA@XZ"(ptr @"?object@@3UN@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?two@@3PAUN@@A", i64 4
  call void @"??1N@@QEAA@XZ"(ptr %t0)
  call void @"??1N@@QEAA@XZ"(ptr @"?two@@3PAUN@@A")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1N@@QEAA@XZ"(ptr @"?$RT1@bound@?A0x74C3D617@@3AEBUN@@EB")
  ret void
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?next@@YAHH@Z"(i32 1)
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr @"?made@@3HA", align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1N@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"??__Ecounted@@3HA@@YAXXZ"()
  call void @"??__Eobject@@3UN@@A@@YAXXZ"()
  call void @"??__Etwo@@3PAUN@@A@@YAXXZ"()
  call void @"global.init.3"()
  call void @"??__Ehidden@?A0x74C3D617@@3HA@@YAXXZ"()
  call void @"??__Ebound@?A0x74C3D617@@3AEBUN@@EB@@YAXXZ"()
  call void @"??__E?computed@Holder@?A0x74C3D617@@2HA@@YAXXZ"()
  ret void
}

@llvm.global_ctors = appending global [4 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$of@F@?A0x74C3D617@@3FA@@YAXXZ", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?defined@?$Of@H@?A0x74C3D617@@2HA@@YAXXZ", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$of@H@?A0x74C3D617@@3HA@@YAXXZ", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

define internal void @"??__E?$of@F@?A0x74C3D617@@3FA@@YAXXZ"() {
L0:
  %t0 = trunc i64 2 to i32
  %t1 = call i32 @"?next@@YAHH@Z"(i32 %t0)
  %t2 = trunc i32 %t1 to i16
  store i16 %t2, ptr @"??$of@F@?A0x74C3D617@@3FA", align 2
  ret void
}

@"??$of@F@?A0x74C3D617@@3FA" = internal global [2 x i8] zeroinitializer, align 2

define internal void @"??__E?computed@Holder@?A0x74C3D617@@2HA@@YAXXZ"() {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 2)
  store i32 %t0, ptr @"?computed@Holder@?A0x74C3D617@@2HA", align 4
  ret void
}

@"?computed@Holder@?A0x74C3D617@@2HA" = internal global [4 x i8] zeroinitializer, align 4

@"?constant@Holder@?A0x74C3D617@@2HA" = internal global [4 x i8] c"\03\00\00\00", align 4

define internal void @"??__E?defined@?$Of@H@?A0x74C3D617@@2HA@@YAXXZ"() {
L0:
  %t0 = call i32 @"?next@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?defined@?$Of@H@?A0x74C3D617@@2HA", align 4
  ret void
}

@"?defined@?$Of@H@?A0x74C3D617@@2HA" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"??__E?$of@H@?A0x74C3D617@@3HA@@YAXXZ"() {
L0:
  %t0 = trunc i64 4 to i32
  %t1 = call i32 @"?next@@YAHH@Z"(i32 %t0)
  store i32 %t1, ptr @"??$of@H@?A0x74C3D617@@3HA", align 4
  ret void
}

@"??$of@H@?A0x74C3D617@@3HA" = internal global [4 x i8] zeroinitializer, align 4

@"??$zero@H@?A0x74C3D617@@3HA" = internal global i32 zeroinitializer, align 4

@"?value@?$Of@H@?A0x74C3D617@@2HA" = internal global i32 4, align 4

