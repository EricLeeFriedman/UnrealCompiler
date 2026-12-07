target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [16 x i8], align 8
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 16, i1 false)
  store ptr null, ptr %v38, align 8
  %t0 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 3, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  store ptr null, ptr %v39, align 8
  %t1 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 4, ptr %t1, align 4
  call void @"??$swp@UThr@@$0A@@@YAXAEAUThr@@0@Z"(ptr %v38, ptr %v39)
  store i32 1, ptr %v40, align 4
  store i32 2, ptr %v41, align 4
  call void @"??$swp@H$0A@@@YAXAEAH0@Z"(ptr %v40, ptr %v41)
  %t2 = getelementptr inbounds i8, ptr %v38, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = getelementptr inbounds i8, ptr %v39, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v40, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v41, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$which@UThr@@@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$which@UFixed@@@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 1000000
  %t19 = add nsw i32 %t16, %t18
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t20 = phi i32 [ 10000000, %L1 ], [ 0, %L2 ]
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
}

define linkonce_odr dso_local void @"??$swp@UThr@@$0A@@@YAXAEAUThr@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v33 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 %t0, i64 16, i1 false)
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %t1, i64 16, i1 false)
  %t3 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %v33, i64 16, i1 false)
  ret void
}

$"??$swp@UThr@@$0A@@@YAXAEAUThr@@0@Z" = comdat any

define linkonce_odr dso_local void @"??$swp@H$0A@@@YAXAEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v33, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v29, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v33, align 4
  %t6 = load ptr, ptr %v30, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"??$swp@H$0A@@@YAXAEAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$which@UThr@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$which@UThr@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@UFixed@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$which@UFixed@@@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

