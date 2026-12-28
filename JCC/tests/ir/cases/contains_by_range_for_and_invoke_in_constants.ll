target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca [20 x i8], align 4
  %v77 = alloca [20 x i8], align 4
  %v78 = alloca i8, align 1
  %v79 = alloca i8, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v76, ptr align 4 @.const.0, i64 20, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v77, ptr align 4 @.const.1, i64 20, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v78, align 1
  %t1 = zext i1 false to i8
  store i8 %t1, ptr %v79, align 1
  %t2 = call i32 @"??$value@$02@@YAHXZ"()
  %t3 = load i8, ptr %v78, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i8, ptr %v79, align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$value@$02@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$value@$02@@YAHXZ" = comdat any

@.const.0 = private unnamed_addr constant [20 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00", align 4

@.const.1 = private unnamed_addr constant [20 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\01\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

