target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  store i32 3, ptr @"?derived@@3UDerived@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?derived@@3UDerived@@A", i64 4
  store i32 4, ptr %t0, align 4
  ret void
}

@"?derived@@3UDerived@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?counter@@3HA" = dso_local global i32 5, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0FName@@QEAA@PEB_W@Z"(ptr @"?$RT1@G@@3AEBUFName@@EB", ptr @.str.0)
  store ptr @"?$RT1@G@@3AEBUFName@@EB", ptr @"?G@@3AEBUFName@@EB", align 8
  ret void
}

@"?$RT1@G@@3AEBUFName@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?G@@3AEBUFName@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define linkonce_odr dso_local void @"??__EH@@3AEBUFName@@EB@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0FName@@QEAA@PEB_W@Z"(ptr @"?$RT1@H@@3AEBUFName@@EB", ptr @.str.1)
  store ptr @"?$RT1@H@@3AEBUFName@@EB", ptr @"?H@@3AEBUFName@@EB", align 8
  ret void
}

$"?$RT1@H@@3AEBUFName@@EB" = comdat any

@"?$RT1@H@@3AEBUFName@@EB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??__EH@@3AEBUFName@@EB@@YAXXZ" = comdat any

$"?H@@3AEBUFName@@EB" = comdat any

@"?H@@3AEBUFName@@EB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = call i32 @"?next@@YAHXZ"()
  call void @"?make@@YA?AUFName@@H@Z"(ptr sret([4 x i8]) align 4 @"?$RT1@M@@3AEBUFName@@EB", i32 %t0)
  store ptr @"?$RT1@M@@3AEBUFName@@EB", ptr @"?M@@3AEBUFName@@EB", align 8
  ret void
}

@"?$RT1@M@@3AEBUFName@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?M@@3AEBUFName@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

@"?B@@3AEBUBase@@EB" = dso_local constant ptr @"?derived@@3UDerived@@A", align 8

define internal void @"global.init.4"() {
L0:
  %t0 = call i32 @"?next@@YAHXZ"()
  store i32 %t0, ptr @"?$RT1@I@@3AEBHEB", align 4
  store ptr @"?$RT1@I@@3AEBHEB", ptr @"?I@@3AEBHEB", align 8
  ret void
}

@"?$RT1@I@@3AEBHEB" = internal global [4 x i8] zeroinitializer, align 4

@"?I@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.5"() {
L0:
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = call ptr @"??0Ended@@QEAA@H@Z"(ptr @"?$RT1@E@@3AEBUEnded@@EB", i32 %t0)
  store ptr @"?$RT1@E@@3AEBUEnded@@EB", ptr @"?E@@3AEBUEnded@@EB", align 8
  %t2 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?$RT1@E@@3AEBUEnded@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?E@@3AEBUEnded@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.6"() {
L0:
  call void @"?make@@YA?AUFName@@H@Z"(ptr sret([4 x i8]) align 4 @"?$RT1@Other@Node@@2AEBUFName@@EB", i32 2)
  store ptr @"?$RT1@Other@Node@@2AEBUFName@@EB", ptr @"?Other@Node@@2AEBUFName@@EB", align 8
  ret void
}

@"?$RT1@Other@Node@@2AEBUFName@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?Other@Node@@2AEBUFName@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local zeroext i1 @"??8@YA_NAEBUFName@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

define dso_local i32 @"?next@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?counter@@3HA", align 4
  %t2 = load i32, ptr @"?counter@@3HA", align 4
  ret i32 %t2
}

define dso_local void @"?make@@YA?AUFName@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  %v37 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = call ptr @"??0FName@@QEAA@PEB_W@Z"(ptr %v37, ptr @.str.2)
  %t1 = load i32, ptr %v35, align 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v37, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v37, i64 4, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v56 = alloca [8 x i8], align 8
  store ptr @"??_7Node@@6B@", ptr %v56, align 8
  %t0 = call zeroext i1 @"??$IsA@UNode@@@Node@@QEBA_NXZ"(ptr %v56)
  %t1 = load ptr, ptr %v56, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call ptr %t3(ptr %v56)
  %t5 = load i32, ptr %t4, align 4
  %t6 = zext i1 %t0 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = load ptr, ptr @"?G@@3AEBUFName@@EB", align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr @"?H@@3AEBUFName@@EB", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr @"?M@@3AEBUFName@@EB", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr @"?B@@3AEBUBase@@EB", align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  %t20 = load ptr, ptr @"?I@@3AEBHEB", align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  %t23 = load ptr, ptr @"?E@@3AEBUEnded@@EB", align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  %t26 = load ptr, ptr @"?Other@Node@@2AEBUFName@@EB", align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  %t29 = load ptr, ptr @"?B@@3AEBUBase@@EB", align 8
  %t30 = icmp eq ptr %t29, @"?derived@@3UDerived@@A"
  %t31 = zext i1 %t30 to i32
  %t32 = add nsw i32 %t28, %t31
  %t33 = load i32, ptr @"?ended@@3HA", align 4
  %t34 = add nsw i32 %t32, %t33
  ret i32 %t34
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Ended@@QEAA@XZ"(ptr @"?$RT1@E@@3AEBUEnded@@EB")
  ret void
}

define linkonce_odr dso_local ptr @"??0FName@@QEAA@PEB_W@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v14, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 2
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i16, ptr %t5, align 2
  %t7 = zext i16 %t6 to i32
  store i32 %t7, ptr %t1, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0FName@@QEAA@PEB_W@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ended@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0Ended@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$IsA@UNode@@@Node@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr @"?Type@Node@@2AEBUFName@@EB", align 8
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 1
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call zeroext i1 %t4(ptr %t0, ptr %t1)
  ret i1 %t5
}

$"??$IsA@UNode@@@Node@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1Ended@@QEAA@XZ"(ptr %this) comdat {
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

$"??1Ended@@QEAA@XZ" = comdat any

@"??_7Node@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?GetType@Node@@UEBAAEBUFName@@XZ", ptr @"?IsA@Node@@UEBA_NAEBUFName@@@Z"], comdat, align 8

$"??_7Node@@6B@" = comdat any

define linkonce_odr dso_local ptr @"?GetType@Node@@UEBAAEBUFName@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr @"?Type@Node@@2AEBUFName@@EB", align 8
  ret ptr %t0
}

$"?GetType@Node@@UEBAAEBUFName@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsA@Node@@UEBA_NAEBUFName@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr @"?Type@Node@@2AEBUFName@@EB", align 8
  %t1 = load ptr, ptr %v49, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUFName@@0@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

$"?IsA@Node@@UEBA_NAEBUFName@@@Z" = comdat any

@llvm.global_ctors = appending global [8 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.1", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__EH@@3AEBUFName@@EB@@YAXXZ", ptr @"?H@@3AEBUFName@@EB" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.3", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.4", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.5", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.6", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Type@Node@@2AEBUFName@@EB@@YAXXZ", ptr @"?Type@Node@@2AEBUFName@@EB" }]

declare dso_local i32 @atexit(ptr)

@.str.0 = private unnamed_addr constant [5 x i16] [i16 78, i16 111, i16 100, i16 101, i16 0], align 2

@.str.1 = private unnamed_addr constant [5 x i16] [i16 72, i16 111, i16 100, i16 101, i16 0], align 2

@.str.2 = private unnamed_addr constant [2 x i16] [i16 109, i16 0], align 2

@.str.3 = private unnamed_addr constant [5 x i16] [i16 78, i16 111, i16 100, i16 101, i16 0], align 2

define linkonce_odr dso_local void @"??__E?Type@Node@@2AEBUFName@@EB@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0FName@@QEAA@PEB_W@Z"(ptr @"?$RT1@Type@Node@@2AEBUFName@@EB", ptr @.str.3)
  store ptr @"?$RT1@Type@Node@@2AEBUFName@@EB", ptr @"?Type@Node@@2AEBUFName@@EB", align 8
  ret void
}

$"?$RT1@Type@Node@@2AEBUFName@@EB" = comdat any

@"?$RT1@Type@Node@@2AEBUFName@@EB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??__E?Type@Node@@2AEBUFName@@EB@@YAXXZ" = comdat any

$"?Type@Node@@2AEBUFName@@EB" = comdat any

@"?Type@Node@@2AEBUFName@@EB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

