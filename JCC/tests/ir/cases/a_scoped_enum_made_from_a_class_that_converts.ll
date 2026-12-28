target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0?$opt@W4Mode@@@@QEAA@XZ"(ptr @"?E@@3U?$opt@W4Mode@@@@A")
  ret void
}

@"?E@@3U?$opt@W4Mode@@@@A" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0?$opt@_N@@QEAA@XZ"(ptr @"?G@@3U?$opt@_N@@A")
  ret void
}

@"?G@@3U?$opt@_N@@A" = internal global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v121 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0?$Opt@W4Mode@@@@QEAA@XZ"(ptr %v121)
  %t1 = getelementptr inbounds i8, ptr %v121, i64 8
  %t2 = call ptr @"??0?$Opt@_N@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr @"?E@@3U?$opt@W4Mode@@@@A", i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr @"?G@@3U?$opt@_N@@A", i64 4
  %t5 = zext i1 true to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = call i32 @"?getNumOccurrences@Option@@QEBAHXZ"(ptr @"?E@@3U?$opt@W4Mode@@@@A")
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = call ptr @"??$?4AEAU?$opt@W4Mode@@@@$0A@@?$Opt@W4Mode@@@@QEAAAEAU0@AEAU?$opt@W4Mode@@@@@Z"(ptr %v121, ptr @"?E@@3U?$opt@W4Mode@@@@A")
  br label %L2
L2:
  %t9 = getelementptr inbounds i8, ptr %v121, i64 8
  %t10 = call ptr @"??$?4AEAU?$opt@_N@@$0A@@?$Opt@_N@@QEAAAEAU0@AEAU?$opt@_N@@@Z"(ptr %t9, ptr @"?G@@3U?$opt@_N@@A")
  %t11 = load i32, ptr %v121, align 4
  %t12 = getelementptr inbounds i8, ptr %v121, i64 4
  %t13 = load i8, ptr %t12, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t11, %t16
  %t18 = getelementptr inbounds i8, ptr %v121, i64 8
  %t19 = load i8, ptr %t18, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 100
  %t23 = add nsw i32 %t17, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0?$opt@W4Mode@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$opt@W4Mode@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$opt@_N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = zext i1 false to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$opt@_N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Opt@W4Mode@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = zext i1 false to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Opt@W4Mode@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Opt@_N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %t1, i64 1
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Opt@_N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?getNumOccurrences@Option@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?getNumOccurrences@Option@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?4AEAU?$opt@W4Mode@@@@$0A@@?$Opt@W4Mode@@@@QEAAAEAU0@AEAU?$opt@W4Mode@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call i32 @"??B?$st@W4Mode@@$0A@$0A@@@QEBA?AW4Mode@@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?4AEAU?$opt@W4Mode@@@@$0A@@?$Opt@W4Mode@@@@QEAAAEAU0@AEAU?$opt@W4Mode@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4AEAU?$opt@_N@@$0A@@?$Opt@_N@@QEAAAEAU0@AEAU?$opt@_N@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call zeroext i1 @"??B?$st@_N$0A@$0A@@@QEBA_NXZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = zext i1 %t2 to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  %t7 = zext i1 true to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?4AEAU?$opt@_N@@$0A@@?$Opt@_N@@QEAAAEAU0@AEAU?$opt@_N@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??B?$st@W4Mode@@$0A@$0A@@@QEBA?AW4Mode@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?getValue@?$st@W4Mode@@$0A@$0A@@@QEBA?AW4Mode@@XZ"(ptr %t0)
  ret i32 %t1
}

$"??B?$st@W4Mode@@$0A@$0A@@@QEBA?AW4Mode@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$st@_N$0A@$0A@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"?getValue@?$st@_N$0A@$0A@@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

$"??B?$st@_N$0A@$0A@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?getValue@?$st@W4Mode@@$0A@$0A@@@QEBA?AW4Mode@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?getValue@?$st@W4Mode@@$0A@$0A@@@QEBA?AW4Mode@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?getValue@?$st@_N$0A@$0A@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

$"?getValue@?$st@_N$0A@$0A@@@QEBA_NXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

