target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?GetMutable@Metadata@@QEAAPEAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$With@P8Domain@@EAAPEAHH@ZAEAH@Metadata@@QEAA?A_THP8Domain@@EAAPEAHH@ZAEAH@Z"(ptr %t0, i32 0, ptr @"?Get@Domain@@QEAAPEAHH@Z", ptr %v46)
  ret ptr %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v49 = alloca [16 x i8], align 4
  %v50 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 16, i1 false)
  store i32 5, ptr %v49, align 4
  %t0 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 11, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v49, i64 12
  store i32 13, ptr %t2, align 4
  %t3 = call ptr @"?GetMutable@Metadata@@QEAAPEAHH@Z"(ptr %v49, i32 2)
  store ptr %t3, ptr %v50, align 8
  %t4 = load ptr, ptr %v50, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %v50, align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 1, ptr %m0, align 4
  store i32 3, ptr %m1, align 4
  %t9 = call i32 @"??$Add@HH@Metadata@@QEBA?A_P$$QEAH0@Z"(ptr %v49, ptr %m0, ptr %m1)
  %t10 = add nsw i32 %t8, %t9
  store i32 0, ptr %m2, align 4
  %t11 = call ptr @"??$With@P8Domain@@EAAPEAHH@ZH@Metadata@@QEAA?A_THP8Domain@@EAAPEAHH@Z$$QEAH@Z"(ptr %v49, i32 0, ptr @"?Get@Domain@@QEAAPEAHH@Z", ptr %m2)
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"?Get@Domain@@QEAAPEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v14, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"?Get@Domain@@QEAAPEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$With@P8Domain@@EAAPEAHH@ZAEAH@Metadata@@QEAA?A_THP8Domain@@EAAPEAHH@ZAEAH@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  store ptr %a1, ptr %v38, align 8
  store ptr %a2, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load ptr, ptr %v52, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr %t1(ptr %t0, i32 %t3)
  ret ptr %t4
}

$"??$With@P8Domain@@EAAPEAHH@ZAEAH@Metadata@@QEAA?A_THP8Domain@@EAAPEAHH@ZAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Add@HH@Metadata@@QEBA?A_P$$QEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v52, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v53, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"?Sum@Domain@@QEBAHHH@Z"(ptr %t0, i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$Add@HH@Metadata@@QEBA?A_P$$QEAH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$With@P8Domain@@EAAPEAHH@ZH@Metadata@@QEAA?A_THP8Domain@@EAAPEAHH@Z$$QEAH@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  store ptr %a1, ptr %v38, align 8
  store ptr %a2, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load ptr, ptr %v52, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr %t1(ptr %t0, i32 %t3)
  ret ptr %t4
}

$"??$With@P8Domain@@EAAPEAHH@ZH@Metadata@@QEAA?A_THP8Domain@@EAAPEAHH@Z$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Sum@Domain@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v16, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %v17, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t5, %t11
  ret i32 %t12
}

$"?Sum@Domain@@QEBAHHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

