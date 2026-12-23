target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v51 = alloca i32, align 4
  %v52 = alloca [8 x i8], align 8
  %v53 = alloca [8 x i8], align 8
  store i32 0, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v52, i8 0, i64 8, i1 false)
  store ptr %v51, ptr %v52, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 8, i1 false)
  store ptr null, ptr %v53, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v53, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v52, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"??$use@U?$A@H@@@@YAXU?$A@H@@0@Z"(i64 %t1, i64 %t0)
  %t2 = load i32, ptr %v51, align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v53, i64 8, i1 false)
  %t4 = load i64, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v52, i64 8, i1 false)
  %t5 = load i64, ptr %m3, align 8
  %t6 = call i32 @"??$use2@U?$A@H@@@@YAHU?$A@H@@0@Z"(i64 %t5, i64 %t4)
  %t7 = icmp eq i32 %t6, 1
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t9 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  ret i32 %t9
}

define linkonce_odr dso_local void @"??$use@U?$A@H@@@@YAXU?$A@H@@0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v29, align 8
  store i64 %a1, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v30, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v29, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"??$fillb@U?$A@H@@@@YAXU?$A@H@@0_N@Z"(i64 %t1, i64 %t0, i1 zeroext true)
  ret void
}

$"??$use@U?$A@H@@@@YAXU?$A@H@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use2@U?$A@H@@@@YAHU?$A@H@@0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v34 = alloca [8 x i8], align 8
  %v35 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v34, align 8
  store i64 %a1, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v35, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v34, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call i32 @"??$countb@U?$A@H@@@@YAHU?$A@H@@0_N@Z"(i64 %t1, i64 %t0, i1 zeroext true)
  ret i32 %t2
}

$"??$use2@U?$A@H@@@@YAHU?$A@H@@0@Z" = comdat any

define linkonce_odr dso_local void @"??$fillb@U?$A@H@@@@YAXU?$A@H@@0_N@Z"(i64 %a0, i64 %a1, i1 zeroext %a2) comdat {
L0:
  %v39 = alloca [8 x i8], align 8
  %v40 = alloca [8 x i8], align 8
  %v41 = alloca i8, align 1
  store i64 %a0, ptr %v39, align 8
  store i64 %a1, ptr %v40, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v41, align 1
  %t1 = load ptr, ptr %v39, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i8, ptr %v41, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = load ptr, ptr %v39, align 8
  %t7 = zext i1 %t5 to i32
  store i32 %t7, ptr %t6, align 4
  br label %L2
L2:
  ret void
}

$"??$fillb@U?$A@H@@@@YAXU?$A@H@@0_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$countb@U?$A@H@@@@YAHU?$A@H@@0_N@Z"(i64 %a0, i64 %a1, i1 zeroext %a2) comdat {
L0:
  %v45 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca i8, align 1
  store i64 %a0, ptr %v45, align 8
  store i64 %a1, ptr %v46, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v47, align 1
  %t1 = load ptr, ptr %v45, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i8, ptr %v47, align 1
  %t5 = trunc i8 %t4 to i1
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  %t7 = zext i1 %t6 to i32
  ret i32 %t7
}

$"??$countb@U?$A@H@@@@YAHU?$A@H@@0_N@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

