target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [32 x i8], align 8
  %v37 = alloca [8 x i8], align 8
  %v38 = alloca [4 x i8], align 4
  store ptr @"??_7Object@@6B@", ptr %v36, align 8
  %t0 = getelementptr inbounds i8, ptr %v36, i64 8
  store i32 1, ptr %t0, align 4
  store ptr @"??_7PropertySet@@6B@", ptr %v36, align 8
  %t1 = getelementptr inbounds i8, ptr %v36, i64 16
  store i32 10, ptr %t1, align 4
  store ptr @"??_7ToolProps@@6B@", ptr %v36, align 8
  %t2 = getelementptr inbounds i8, ptr %v36, i64 24
  store i32 100, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 8, i1 false)
  store ptr %v36, ptr %v37, align 8
  store i32 0, ptr %v38, align 4
  %t3 = call ptr @"??B?$ObjectPtr@UToolProps@@@@QEBAPEAUToolProps@@XZ"(ptr %v37)
  call void @"?AddSource@Tool@@QEAAXPEAUPropertySet@@@Z"(ptr %v38, ptr %t3)
  %t4 = load i32, ptr %v38, align 4
  call void @"??1Object@@UEAA@XZ"(ptr %v36)
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??B?$ObjectPtr@UToolProps@@@@QEBAPEAUToolProps@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$ObjectPtr@UToolProps@@@@QEBAPEAUToolProps@@XZ" = comdat any

define linkonce_odr dso_local void @"?AddSource@Tool@@QEAAXPEAUPropertySet@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"?AddSource@Tool@@QEAAXPEAUPropertySet@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Object@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Object@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Object@@UEAA@XZ" = comdat any

@"??_7Object@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GObject@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Object@@6B@" = comdat any

@"??_7PropertySet@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GPropertySet@@UEAAPEAXI@Z"], comdat, align 8

$"??_7PropertySet@@6B@" = comdat any

@"??_7ToolProps@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GToolProps@@UEAAPEAXI@Z"], comdat, align 8

$"??_7ToolProps@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GObject@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Object@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GObject@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GPropertySet@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Object@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GPropertySet@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GToolProps@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Object@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GToolProps@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

