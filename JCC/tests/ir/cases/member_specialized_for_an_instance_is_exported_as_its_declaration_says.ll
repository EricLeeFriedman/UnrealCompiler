target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport void @"?OnRemove@?$TSimp@U?$TQ@N@@@@UEAAXH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 1
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 %t1, ptr %t3, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [16 x i8], align 8
  store ptr @"??_7?$TSimp@U?$TQ@N@@@@6B@", ptr %v33, align 8
  %t0 = getelementptr inbounds i8, ptr %v33, i64 8
  store i32 0, ptr %t0, align 4
  %t1 = load ptr, ptr %v33, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  call void %t3(ptr %v33, i32 1)
  %t4 = getelementptr inbounds i8, ptr %v33, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp eq i32 %t5, 2
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  call void @"??1?$TSimp@U?$TQ@N@@@@UEAA@XZ"(ptr %v33)
  ret i32 %t7
}

define weak_odr dso_local dllexport ptr @"??0?$TSimp@U?$TQ@N@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$TSimp@U?$TQ@N@@@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 0, ptr %t0, align 4
  ret ptr %this
}

$"??0?$TSimp@U?$TQ@N@@@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$TSimp@U?$TQ@N@@@@QEAA@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$TSimp@U?$TQ@N@@@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7?$TSimp@U?$TQ@N@@@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$TSimp@U?$TQ@N@@@@QEAA@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$TSimp@U?$TQ@N@@@@QEAAAEAV0@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  ret ptr %this
}

$"??4?$TSimp@U?$TQ@N@@@@QEAAAEAV0@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$TSimp@U?$TQ@M@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$TSimp@U?$TQ@M@@@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 0, ptr %t0, align 4
  ret ptr %this
}

$"??0?$TSimp@U?$TQ@M@@@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$TSimp@U?$TQ@M@@@@QEAA@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$TSimp@U?$TQ@M@@@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7?$TSimp@U?$TQ@M@@@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$TSimp@U?$TQ@M@@@@QEAA@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$TSimp@U?$TQ@M@@@@QEAAAEAV0@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  ret ptr %this
}

$"??4?$TSimp@U?$TQ@M@@@@QEAAAEAV0@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??1?$TSimp@U?$TQ@N@@@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$TSimp@U?$TQ@N@@@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$TSimp@U?$TQ@N@@@@UEAA@XZ" = comdat any

define weak_odr dso_local dllexport void @"??1?$TSimp@U?$TQ@M@@@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$TSimp@U?$TQ@M@@@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$TSimp@U?$TQ@M@@@@UEAA@XZ" = comdat any

define weak_odr dso_local dllexport void @"?OnRemove@?$TSimp@U?$TQ@M@@@@UEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t0, ptr %t2, align 4
  ret void
}

$"?OnRemove@?$TSimp@U?$TQ@M@@@@UEAAXH@Z" = comdat any

@"??_7?$TSimp@U?$TQ@N@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$TSimp@U?$TQ@N@@@@UEAAPEAXI@Z", ptr @"?OnRemove@?$TSimp@U?$TQ@N@@@@UEAAXH@Z"], comdat, align 8

$"??_7?$TSimp@U?$TQ@N@@@@6B@" = comdat any

@"??_7?$TSimp@U?$TQ@M@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$TSimp@U?$TQ@M@@@@UEAAPEAXI@Z", ptr @"?OnRemove@?$TSimp@U?$TQ@M@@@@UEAAXH@Z"], comdat, align 8

$"??_7?$TSimp@U?$TQ@M@@@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TSimp@U?$TQ@N@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$TSimp@U?$TQ@N@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TSimp@U?$TQ@N@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TSimp@U?$TQ@M@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$TSimp@U?$TQ@M@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TSimp@U?$TQ@M@@@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

