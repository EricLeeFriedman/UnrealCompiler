target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Name@@3QBDB" = dso_local constant [4 x i8] c"abc\00", align 1

define dso_local i32 @"?count@@YAHPEAY0A@$$CBD@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp eq i32 %t4, 98
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 2, %L1 ], [ 0, %L2 ]
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = call zeroext i1 @"??$eq@H$$BY0A@D@@YA_NAEBHAEAY0A@$$CBD@Z"(ptr %m0, ptr @"?Name@@3QBDB")
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = call i32 @"?count@@YAHPEAY0A@$$CBD@Z"(ptr @"?Name@@3QBDB")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local zeroext i1 @"??$eq@H$$BY0A@D@@YA_NAEBHAEAY0A@$$CBD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp eq i32 %t4, 97
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v14, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp eq i32 %t7, 1
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  ret i1 %t9
}

$"??$eq@H$$BY0A@D@@YA_NAEBHAEAY0A@$$CBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

