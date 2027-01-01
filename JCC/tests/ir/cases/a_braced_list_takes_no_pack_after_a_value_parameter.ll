target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHU?$idx@$0A@@@$$QEAY01H@Z"(i8 %a0, ptr %a1) {
L0:
  %v21 = alloca [1 x i8], align 1
  %v22 = alloca ptr, align 8
  store i8 %a0, ptr %v21, align 1
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 2, %t4
  %t6 = load ptr, ptr %v22, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 10, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 20, ptr %t1, align 4
  %t2 = call ptr @"??0V@@QEAA@U?$idx@$0A@@@$$QEAY01H@Z"(ptr %v37, i8 %t0, ptr %m1)
  %t3 = load i8, ptr %m2, align 1
  store i32 5, ptr %m3, align 4
  %t4 = call ptr @"??$?0$00H@V@@QEAA@U?$idx@$00@@$$QEAH@Z"(ptr %v38, i8 %t3, ptr %m3)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 1, ptr %m4, align 4
  %t5 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = load i8, ptr %m5, align 1
  %t7 = call i32 @"?f@@YAHU?$idx@$0A@@@$$QEAY01H@Z"(i8 %t6, ptr %m4)
  %t8 = load i32, ptr %v37, align 4
  %t9 = mul nsw i32 10, %t8
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v38, align 4
  %t12 = mul nsw i32 1000, %t11
  %t13 = add nsw i32 %t10, %t12
  store i32 7, ptr %m6, align 4
  %t14 = load i8, ptr %m7, align 1
  %t15 = call i32 @"??$f@$00H@@YAHU?$idx@$00@@$$QEAH@Z"(i8 %t14, ptr %m6)
  %t16 = mul nsw i32 10000, %t15
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@U?$idx@$0A@@@$$QEAY01H@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v33, align 1
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 3, %t6
  %t8 = load ptr, ptr %v34, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t7, %t12
  store i32 %t13, ptr %t1, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0V@@QEAA@U?$idx@$0A@@@$$QEAY01H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$00H@V@@QEAA@U?$idx@$00@@$$QEAH@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [1 x i8], align 1
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v29, align 1
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0$00H@V@@QEAA@U?$idx@$00@@$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$00H@@YAHU?$idx@$00@@$$QEAH@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v17 = alloca [1 x i8], align 1
  %v40 = alloca ptr, align 8
  store i8 %a0, ptr %v17, align 1
  store ptr %a1, ptr %v40, align 8
  ret i32 1
}

$"??$f@$00H@@YAHU?$idx@$00@@$$QEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

