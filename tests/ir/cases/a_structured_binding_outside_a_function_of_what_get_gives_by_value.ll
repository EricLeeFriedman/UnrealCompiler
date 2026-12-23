target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?trace@@3HA" = dso_local global i32 0, align 4

@"?$S1@@3UU@@A" = dso_local global [1 x i8] c"\00", align 1

define internal void @"global.init.0"() {
L0:
  call void @"??$get@$0A@@U@@QEBA?AUD@@XZ"(ptr @"?$S1@@3UU@@A", ptr sret([4 x i8]) align 4 @"?$RT1@c@@3$$QEAUD@@EA")
  %t0 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"?$RT1@c@@3$$QEAUD@@EA", ptr @"?c@@3$$QEAUD@@EA", align 8
  ret void
}

@"?c@@3$$QEAUD@@EA" = dso_local global ptr null, align 8

@"?$RT1@c@@3$$QEAUD@@EA" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  call void @"??$get@$00@U@@QEBA?AUD@@XZ"(ptr @"?$S1@@3UU@@A", ptr sret([4 x i8]) align 4 @"?$RT1@d@@3$$QEAUD@@EA")
  %t0 = call i32 @atexit(ptr @"static.end.1")
  store ptr @"?$RT1@d@@3$$QEAUD@@EA", ptr @"?d@@3$$QEAUD@@EA", align 8
  ret void
}

@"?d@@3$$QEAUD@@EA" = dso_local global ptr null, align 8

@"?$RT1@d@@3$$QEAUD@@EA" = internal global [4 x i8] zeroinitializer, align 4

@"?$S2@@3UT@@A" = dso_local global [1 x i8] c"\00", align 1

define internal void @"global.init.2"() {
L0:
  %t0 = call i16 @"??$get@$0A@@T@@QEBAFXZ"(ptr @"?$S2@@3UT@@A")
  %t1 = sext i16 %t0 to i64
  store i64 %t1, ptr @"?$RT1@a@@3$$QEA_JEA", align 8
  store ptr @"?$RT1@a@@3$$QEA_JEA", ptr @"?a@@3$$QEA_JEA", align 8
  ret void
}

@"?a@@3$$QEA_JEA" = dso_local global ptr null, align 8

@"?$RT1@a@@3$$QEA_JEA" = internal global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = call i16 @"??$get@$00@T@@QEBAFXZ"(ptr @"?$S2@@3UT@@A")
  %t1 = sext i16 %t0 to i64
  store i64 %t1, ptr @"?$RT1@b@@3$$QEA_JEA", align 8
  store ptr @"?$RT1@b@@3$$QEA_JEA", ptr @"?b@@3$$QEA_JEA", align 8
  ret void
}

@"?b@@3$$QEA_JEA" = dso_local global ptr null, align 8

@"?$RT1@b@@3$$QEA_JEA" = internal global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?c@@3$$QEAUD@@EA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr @"?c@@3$$QEAUD@@EA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr @"?d@@3$$QEAUD@@EA", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr @"?a@@3$$QEA_JEA", align 8
  %t10 = load i64, ptr %t9, align 8
  %t11 = sext i32 10000 to i64
  %t12 = mul nsw i64 %t10, %t11
  %t13 = sext i32 %t8 to i64
  %t14 = add nsw i64 %t13, %t12
  %t15 = load ptr, ptr @"?b@@3$$QEA_JEA", align 8
  %t16 = load i64, ptr %t15, align 8
  %t17 = sext i32 100000 to i64
  %t18 = mul nsw i64 %t16, %t17
  %t19 = add nsw i64 %t14, %t18
  %t20 = trunc i64 %t19 to i32
  ret i32 %t20
}

define internal void @"static.end.0"() {
L0:
  call void @"??1D@@QEAA@XZ"(ptr @"?$RT1@c@@3$$QEAUD@@EA")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1D@@QEAA@XZ"(ptr @"?$RT1@d@@3$$QEAUD@@EA")
  ret void
}

define linkonce_odr dso_local void @"??$get@$0A@@U@@QEBA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 3 to i64
  %t1 = add i64 0, %t0
  %t2 = trunc i64 %t1 to i32
  %t3 = call ptr @"??0D@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$get@$0A@@U@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local void @"??$get@$00@U@@QEBA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 3 to i64
  %t1 = add i64 1, %t0
  %t2 = trunc i64 %t1 to i32
  %t3 = call ptr @"??0D@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$get@$00@U@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local i16 @"??$get@$0A@@T@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = add i64 0, %t0
  %t2 = trunc i64 %t1 to i16
  ret i16 %t2
}

$"??$get@$0A@@T@@QEBAFXZ" = comdat any

define linkonce_odr dso_local i16 @"??$get@$00@T@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = add i64 1, %t0
  %t2 = trunc i64 %t1 to i16
  ret i16 %t2
}

$"??$get@$00@T@@QEBAFXZ" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?trace@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?trace@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

