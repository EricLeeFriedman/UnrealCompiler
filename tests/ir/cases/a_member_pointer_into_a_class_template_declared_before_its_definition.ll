target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?apply@@YAHPEAV?$Row@H@@P81@EAAHXZ@Z"(ptr %a0, ptr %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v32, align 8
  %t2 = call i32 %t1(ptr %t0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 3, ptr %v35, align 4
  %t0 = call i32 @"??$call@V?$Row@H@@@@YAHPEBV?$Row@H@@P80@EBA_NXZ@Z"(ptr %v35, ptr @"?IsSelected@?$Row@H@@QEBA_NXZ")
  %t1 = call i32 @"??$call@V?$Row@H@@@@YAHPEBV?$Row@H@@P80@EBA_NXZ@Z"(ptr %v35, ptr @"?IsSelected@?$Row@H@@QEBA_NXZ")
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?apply@@YAHPEAV?$Row@H@@P81@EAAHXZ@Z"(ptr %v35, ptr @"?Twice@?$Row@H@@QEAAHXZ")
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local zeroext i1 @"?IsSelected@?$Row@H@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 2
  ret i1 %t2
}

$"?IsSelected@?$Row@H@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@V?$Row@H@@@@YAHPEBV?$Row@H@@P80@EBA_NXZ@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %v28, align 8
  %t2 = call zeroext i1 %t1(ptr %t0)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t3
}

$"??$call@V?$Row@H@@@@YAHPEBV?$Row@H@@P80@EBA_NXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"?Twice@?$Row@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?Twice@?$Row@H@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

