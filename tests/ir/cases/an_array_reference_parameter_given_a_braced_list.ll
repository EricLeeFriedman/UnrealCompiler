target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?second@@YAHAEAY02$$CBH@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [12 x i8], align 4
  %v44 = alloca [12 x i8], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 7, ptr %t1, align 4
  call void @"??$MakeFixed@W4Kind@@$02@@YA?AU?$Fixed@W4Kind@@$02@@AEAY02$$CBW4Kind@@@Z"(ptr sret([12 x i8]) align 4 %v44, ptr %m0)
  store i32 4, ptr %v45, align 4
  store i32 9, ptr %v46, align 4
  %t2 = call i32 @"?Num@?$Fixed@W4Kind@@$02@@QEBAIXZ"(ptr %v44)
  %t3 = sext i32 2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v44, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add i32 %t2, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  store i32 1, ptr %m1, align 4
  %t9 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %m1, i64 12
  store i32 4, ptr %t11, align 4
  %t12 = call i32 @"??$count@H$03@@YAIAEAY03$$CBH@Z"(ptr %m1)
  %t13 = mul i32 %t12, 100
  %t14 = add i32 %t8, %t13
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t15 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t15, align 4
  %t16 = call i32 @"??$count@H$01@@YAIAEAY01$$CBH@Z"(ptr %m2)
  %t17 = mul i32 %t16, 1000
  %t18 = add i32 %t14, %t17
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 12, i1 false)
  %t19 = load i32, ptr %v45, align 4
  store i32 %t19, ptr %m3, align 4
  %t20 = getelementptr inbounds i8, ptr %m3, i64 4
  %t21 = load i32, ptr %v46, align 4
  store i32 %t21, ptr %t20, align 4
  %t22 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 2, ptr %t22, align 4
  %t23 = call i32 @"??$sum@H$02@@YAHAEAY02$$CBH@Z"(ptr %m3)
  %t24 = mul nsw i32 %t23, 10000
  %t25 = add nsw i32 %t18, %t24
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 12, i1 false)
  %t26 = load i32, ptr %v45, align 4
  store i32 %t26, ptr %m4, align 4
  %t27 = getelementptr inbounds i8, ptr %m4, i64 4
  %t28 = load i32, ptr %v46, align 4
  store i32 %t28, ptr %t27, align 4
  %t29 = call i32 @"?second@@YAHAEAY02$$CBH@Z"(ptr %m4)
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = add nsw i32 %t25, %t30
  ret i32 %t31
}

define linkonce_odr dso_local void @"??$MakeFixed@W4Kind@@$02@@YA?AU?$Fixed@W4Kind@@$02@@AEAY02$$CBW4Kind@@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = alloca [12 x i8], align 4
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 12, i1 false)
  store i32 0, ptr %v24, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v24, align 4
  %t1 = icmp ult i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %v24, align 4
  %t4 = zext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v24, align 4
  %t9 = zext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v23, i64 %t10
  store i32 %t7, ptr %t11, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v24, align 4
  %t13 = add i32 %t12, 1
  store i32 %t13, ptr %v24, align 4
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v23, i64 12, i1 false)
  ret void
}

$"??$MakeFixed@W4Kind@@$02@@YA?AU?$Fixed@W4Kind@@$02@@AEAY02$$CBW4Kind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Fixed@W4Kind@@$02@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?Num@?$Fixed@W4Kind@@$02@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$count@H$03@@YAIAEAY03$$CBH@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 4
}

$"??$count@H$03@@YAIAEAY03$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@H$01@@YAIAEAY01$$CBH@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 2
}

$"??$count@H$01@@YAIAEAY01$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@H$02@@YAHAEAY02$$CBH@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store ptr %a0, ptr %v36, align 8
  store i32 0, ptr %v39, align 4
  store i32 0, ptr %v40, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v40, align 4
  %t1 = icmp ult i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %v40, align 4
  %t4 = zext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v39, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v39, align 4
  br label %L3
L3:
  %t10 = load i32, ptr %v40, align 4
  %t11 = add i32 %t10, 1
  store i32 %t11, ptr %v40, align 4
  br label %L1
L4:
  %t12 = load i32, ptr %v39, align 4
  ret i32 %t12
}

$"??$sum@H$02@@YAHAEAY02$$CBH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

