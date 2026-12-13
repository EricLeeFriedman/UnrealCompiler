target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"??1State@@EEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7State@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %t0 = call ptr @"??$Emplace@H@?$Opt@UMine@@@@QEAAAEAUMine@@H@Z"(ptr %v49, i32 6)
  store ptr %t0, ptr %v50, align 8
  %t1 = load ptr, ptr %v50, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v51, align 4
  %t4 = load ptr, ptr %v50, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 0
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call ptr %t7(ptr %t4, i32 0)
  %t9 = load i32, ptr %v51, align 4
  %t10 = mul nsw i32 %t9, 100
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t11 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t12 = add nsw i32 %t10, %t11
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t13 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t14 = add nsw i32 %t12, %t13
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t15 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t16 = add nsw i32 %t14, %t15
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t17 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??$Emplace@H@?$Opt@UMine@@@@QEAAAEAUMine@@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v53, align 4
  %t2 = call ptr @"??0Mine@@QEAA@H@Z"(ptr %t0, i32 %t1)
  ret ptr %t0
}

$"??$Emplace@H@?$Opt@UMine@@@@QEAAAEAUMine@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Mine@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Ar@@QEAA@XZ"(ptr %t0)
  store ptr @"??_7Mine@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v24, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Mine@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ar@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0State@@AEAA@XZ"(ptr %t0)
  store ptr @"??_7Ar@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Ar@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0State@@AEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7State@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0State@@AEAA@XZ" = comdat any

@"??_7State@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GState@@EEAAPEAXI@Z"], comdat, align 8

$"??_7State@@6B@" = comdat any

@"??_7Mine@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GMine@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Mine@@6B@" = comdat any

@"??_7Ar@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GAr@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Ar@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GState@@EEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1State@@EEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GState@@EEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GMine@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Ar@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GMine@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GAr@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Ar@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GAr@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1Ar@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Ar@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1State@@EEAA@XZ"(ptr %t1)
  ret void
}

$"??1Ar@@UEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

