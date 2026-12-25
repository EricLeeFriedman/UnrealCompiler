target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0?$Opt@UStr@@@@QEAA@XZ"(ptr @"?O1@@3U?$Opt@UStr@@@@A")
  ret void
}

@"?O1@@3U?$Opt@UStr@@@@A" = internal global [24 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v99 = alloca [1 x i8], align 1
  %v100 = alloca ptr, align 8
  store ptr %v99, ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  %t1 = call ptr @"?getValue@Arg@@QEBAPEBDI@Z"(ptr %t0, i32 0)
  store ptr %t1, ptr %m0, align 8
  call void @"??$mk@PEBD@@YA?AU?$Opt@PEBD@@$$QEAPEBD@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %m0)
  %t2 = call ptr @"??$?4PEBD$0A@@?$Opt@UStr@@@@QEAAAEAU0@$$QEAU?$Opt@PEBD@@@Z"(ptr @"?O1@@3U?$Opt@UStr@@@@A", ptr %m1)
  %t3 = getelementptr inbounds i8, ptr @"?O1@@3U?$Opt@UStr@@@@A", i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr @"?O1@@3U?$Opt@UStr@@@@A", i64 20
  %t6 = load i8, ptr %t5, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t4, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$Opt@UStr@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Str@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 20
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Opt@UStr@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?getValue@Arg@@QEBAPEBDI@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v95 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v95, align 4
  ret ptr @.str.0
}

$"?getValue@Arg@@QEBAPEBDI@Z" = comdat any

define linkonce_odr dso_local void @"??$mk@PEBD@@YA?AU?$Opt@PEBD@@$$QEAPEBD@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  %t0 = load ptr, ptr %v90, align 8
  %t1 = call ptr @"??$?0PEBD$0A@@?$Opt@PEBD@@QEAA@$$QEAPEBD@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$mk@PEBD@@YA?AU?$Opt@PEBD@@$$QEAPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4PEBD$0A@@?$Opt@UStr@@@@QEAAAEAU0@$$QEAU?$Opt@PEBD@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 20
  %t6 = zext i1 %t3 to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 20
  %t9 = load i8, ptr %t8, align 1
  %t10 = trunc i8 %t9 to i1
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = load ptr, ptr %v81, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = call ptr @"??4Str@@QEAAAEAU0@PEBD@Z"(ptr %t13, ptr %t12)
  br label %L2
L2:
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??$?4PEBD$0A@@?$Opt@UStr@@@@QEAAAEAU0@$$QEAU?$Opt@PEBD@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEBD$0A@@?$Opt@PEBD@@QEAA@$$QEAPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v66, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = zext i1 true to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0PEBD$0A@@?$Opt@PEBD@@QEAA@$$QEAPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Str@@QEAAAEAU0@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = icmp ne i8 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v35, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v35, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  %t13 = sext i32 %t11 to i64
  %t14 = getelementptr inbounds i8, ptr %t8, i64 %t13
  store i8 %t7, ptr %t14, align 1
  br label %L1
L3:
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 16
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t17, 100
  store i32 %t18, ptr %t16, align 4
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??4Str@@QEAAAEAU0@PEBD@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

