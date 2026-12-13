target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Single@Lists@?$Common@UBinned@@$02@@2PEAU12@EA" = comdat any

@"?Single@Lists@?$Common@UBinned@@$02@@2PEAU12@EA" = weak_odr dso_local thread_local global [8 x i8] c"\00\00\00\00\00\00\00\00", comdat, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 5, ptr %v32, align 4
  %t0 = call ptr @"?Get@Lists@?$Common@UBinned@@$02@@SAPEAU12@XZ"()
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  store i32 %t2, ptr %v33, align 4
  call void @"?Set@Lists@?$Common@UBinned@@$02@@SAXPEAU12@@Z"(ptr %v32)
  %t3 = call i32 @"?Bump@?$Common@UBinned@@$02@@SAHXZ"()
  %t4 = load i32, ptr %v33, align 4
  %t5 = call ptr @"?Get@Lists@?$Common@UBinned@@$02@@SAPEAU12@XZ"()
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?Bump@?$Common@UBinned@@$02@@SAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?Bump@?$Common@H$01@@SAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"?Get@Lists@?$Common@UBinned@@$02@@SAPEAU12@XZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?Single@Lists@?$Common@UBinned@@$02@@2PEAU12@EA", align 8
  ret ptr %t0
}

$"?Get@Lists@?$Common@UBinned@@$02@@SAPEAU12@XZ" = comdat any

define linkonce_odr dso_local void @"?Set@Lists@?$Common@UBinned@@$02@@SAXPEAU12@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  store ptr %t0, ptr @"?Single@Lists@?$Common@UBinned@@$02@@2PEAU12@EA", align 8
  ret void
}

$"?Set@Lists@?$Common@UBinned@@$02@@SAXPEAU12@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Bump@?$Common@UBinned@@$02@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?Count@?$Common@UBinned@@$02@@2HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?Count@?$Common@UBinned@@$02@@2HA", align 4
  %t2 = load i32, ptr @"?Count@?$Common@UBinned@@$02@@2HA", align 4
  ret i32 %t2
}

$"?Bump@?$Common@UBinned@@$02@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Bump@?$Common@H$01@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?Count@?$Common@H$01@@2HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?Count@?$Common@H$01@@2HA", align 4
  %t2 = load i32, ptr @"?Count@?$Common@H$01@@2HA", align 4
  ret i32 %t2
}

$"?Bump@?$Common@H$01@@SAHXZ" = comdat any

$"?Count@?$Common@UBinned@@$02@@2HA" = comdat any

@"?Count@?$Common@UBinned@@$02@@2HA" = linkonce_odr dso_local thread_local global [4 x i8] c"\1E\00\00\00", comdat, align 4

$"?Count@?$Common@H$01@@2HA" = comdat any

@"?Count@?$Common@H$01@@2HA" = linkonce_odr dso_local thread_local global [4 x i8] c"\14\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

