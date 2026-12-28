target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?local@@YAHXZ"() {
L0:
  %v37 = alloca [7 x i32], align 4
  %t0 = sext i32 1 to i64
  %t1 = sub i64 8, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?local2@@YAHXZ"() {
L0:
  %v39 = alloca [7 x i32], align 4
  %t0 = sext i32 1 to i64
  %t1 = sub i64 8, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?taken@@YAHXZ"() {
L0:
  %v64 = alloca [7 x i32], align 4
  %v65 = alloca [3 x i64], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 24, i1 false)
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v65, align 8
  %t1 = getelementptr inbounds i8, ptr %v65, i64 8
  %t2 = sext i32 2 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v65, i64 16
  %t4 = sext i32 3 to i64
  store i64 %t4, ptr %t3, align 8
  %t5 = call i32 @"??$A1@H$06@@YAHAEAY06$$CBH@Z"(ptr %v64)
  %t6 = call i32 @"??$A1@_J$02@@YAHAEAY02$$CB_J@Z"(ptr %v65)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$A2@H$06@@YAHAEAY06H@Z"(ptr %v64)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$A3@$06@@YAHAEAY06H@Z"(ptr %v64)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"??$A4@H@@YAHAEAY06H@Z"(ptr %v64)
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$A5@$$CB_J$02@@YAHAEAY02$$CB_J@Z"(ptr %v65)
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v67 = alloca [20 x i8], align 1
  %t0 = call i32 @"?Len@H@@SAHXZ"()
  %t1 = call i32 @"?Len2@H@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?local@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?local2@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?m@H@@QEBAHXZ"(ptr %v67)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?taken@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$A1@H$06@@YAHAEAY06$$CBH@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 7
}

$"??$A1@H$06@@YAHAEAY06$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A1@_J$02@@YAHAEAY02$$CB_J@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 3
}

$"??$A1@_J$02@@YAHAEAY02$$CB_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A2@H$06@@YAHAEAY06H@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = trunc i64 28 to i32
  %t1 = add i32 7, %t0
  ret i32 %t1
}

$"??$A2@H$06@@YAHAEAY06H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A3@$06@@YAHAEAY06H@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  ret i32 7
}

$"??$A3@$06@@YAHAEAY06H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A4@H@@YAHAEAY06H@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$A4@H@@YAHAEAY06H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A5@$$CB_J$02@@YAHAEAY02$$CB_J@Z"(ptr %a0) comdat {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"??$A5@$$CB_J$02@@YAHAEAY02$$CB_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?Len@H@@SAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = sub i64 21, %t0
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"?Len@H@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Len2@H@@SAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = sub i64 21, %t0
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"?Len2@H@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = sub i64 21, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"?m@H@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

