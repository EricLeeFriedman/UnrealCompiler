target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@H@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %t0 = call i32 @"??$id@I@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = add nsw i32 %t1, 97
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %t0 = call i32 @"??$id@_K@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %t0 = call i32 @"??$id@H@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = add nsw i32 %t1, 1
  %t3 = add nsw i32 0, %t2
  %t4 = call i32 @"??$id@H@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t5, 98
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %t0 = call i32 @"??$id@D@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = sext i8 99 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$all@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v23 = alloca i32, align 4
  %v26 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v23, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m3, i64 1, i1 false)
  %t0 = load i32, ptr %v23, align 4
  %t1 = call i32 @"lambda.4"(ptr %v26)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"lambda.5"(ptr %v28)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"lambda.6"(ptr %v30)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"lambda.7"(ptr %v32)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$all@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$id@I@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t0 = phi i32 [ 4, %L10 ], [ 5, %L11 ]
  br label %L9
L9:
  %t1 = phi i32 [ 3, %L7 ], [ %t0, %L12 ]
  br label %L6
L6:
  %t2 = phi i32 [ 2, %L4 ], [ %t1, %L9 ]
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L6 ]
  ret i32 %t3
}

$"??$id@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$id@_K@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t0 = phi i32 [ 4, %L10 ], [ 5, %L11 ]
  br label %L9
L9:
  %t1 = phi i32 [ 3, %L7 ], [ %t0, %L12 ]
  br label %L6
L6:
  %t2 = phi i32 [ 2, %L4 ], [ %t1, %L9 ]
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L6 ]
  ret i32 %t3
}

$"??$id@_K@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$id@H@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t0 = phi i32 [ 4, %L10 ], [ 5, %L11 ]
  br label %L9
L9:
  %t1 = phi i32 [ 3, %L7 ], [ %t0, %L12 ]
  br label %L6
L6:
  %t2 = phi i32 [ 2, %L4 ], [ %t1, %L9 ]
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L6 ]
  ret i32 %t3
}

$"??$id@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$id@D@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t0 = phi i32 [ 4, %L10 ], [ 5, %L11 ]
  br label %L9
L9:
  %t1 = phi i32 [ 3, %L7 ], [ %t0, %L12 ]
  br label %L6
L6:
  %t2 = phi i32 [ 2, %L4 ], [ %t1, %L9 ]
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L6 ]
  ret i32 %t3
}

$"??$id@D@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

