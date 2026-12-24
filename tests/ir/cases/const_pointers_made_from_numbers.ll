target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?rehash_flag@@3QEAXEA" = internal constant [8 x i8] c"\03\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  %t0 = sext i32 3 to i64
  %t1 = inttoptr i64 %t0 to ptr
  store ptr %t1, ptr %v27, align 8
  %t2 = call zeroext i1 @"??$marked@UNode@@@@YA_NPEAUNode@@@Z"(ptr %v26)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = load ptr, ptr %v27, align 8
  %t5 = call zeroext i1 @"??$marked@UNode@@@@YA_NPEAUNode@@@Z"(ptr %t4)
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t7 = add nsw i32 %t3, %t6
  %t8 = call zeroext i1 @"??$empty@UNode@@@@YA_NPEAUNode@@@Z"(ptr %v26)
  br i1 %t8, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t10 = add nsw i32 %t7, %t9
  %t11 = call zeroext i1 @"??$empty@UNode@@@@YA_NPEAUNode@@@Z"(ptr null)
  br i1 %t11, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t12 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local zeroext i1 @"??$marked@UNode@@@@YA_NPEAUNode@@@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = sext i32 3 to i64
  %t2 = inttoptr i64 %t1 to ptr
  %t3 = icmp eq ptr %t0, %t2
  ret i1 %t3
}

$"??$marked@UNode@@@@YA_NPEAUNode@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$empty@UNode@@@@YA_NPEAUNode@@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = icmp eq ptr %t0, null
  ret i1 %t1
}

$"??$empty@UNode@@@@YA_NPEAUNode@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

