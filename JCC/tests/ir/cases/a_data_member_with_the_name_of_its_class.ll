target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?get@Conn@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0?$Arr@UWorkspace@Workspaces@Conn@@@@QEAA@XZ"(ptr %v38)
  %t1 = getelementptr inbounds i8, ptr %v38, i64 8
  %t2 = load i32, ptr %t1, align 4
  call void @"??1?$Arr@UWorkspace@Workspaces@Conn@@@@QEAA@XZ"(ptr %v38)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@Conn@@QEAAHXZ"(ptr %v40)
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0?$Arr@UWorkspace@Workspaces@Conn@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Arr@UWorkspace@Workspaces@Conn@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Arr@UWorkspace@Workspaces@Conn@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Arr@UWorkspace@Workspaces@Conn@@@@QEAA@XZ" = comdat any

