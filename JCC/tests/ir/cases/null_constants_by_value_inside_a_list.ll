target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHUF1@@@Z"(i32 %a0) {
L0:
  %v45 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  ret i32 %t0
}

define dso_local i32 @"?f2@@YAHAEBUF2@@@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f3@@YAH$$QEAUF3@@@Z"(ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f4@@YAHUA4@@@Z"(ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v51, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  ret i32 %t6
}

define dso_local i32 @"?f5@@YAHAEBUA5@@@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v53, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load ptr, ptr %t5, align 8
  %t7 = icmp ne ptr %t6, null
  %t8 = xor i1 %t7, true
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load ptr, ptr %v53, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  br label %L5
L4:
  br label %L5
L5:
  %t13 = phi i32 [ %t12, %L3 ], [ 0, %L4 ]
  ret i32 %t13
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@PEBHH@Z"(ptr %m0, ptr null, i32 5)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?f1@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F2@@QEAA@HHH@Z"(ptr %m0, i32 0, i32 6, i32 0)
  %t1 = call i32 @"?f2@@YAHAEBUF2@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F3@@QEAA@HPEAX0@Z"(ptr %m0, i32 7, ptr null, ptr null)
  %t1 = call i32 @"?f3@@YAH$$QEAUF3@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 8, ptr %t0, align 4
  %t1 = call i32 @"?f4@@YAHUA4@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 9, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr null, ptr %t1, align 8
  %t2 = call i32 @"?f5@@YAHAEBUA5@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F2@@QEAA@$$THPEBUS@@@Z"(ptr %m0, ptr null, i32 6, ptr null)
  %t1 = call i32 @"?f2@@YAHAEBUF2@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tt@UZ@@@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define dso_local void @"?r@@YA?AUF1@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0F1@@QEAA@PEBHH@Z"(ptr %ret, ptr null, i32 4)
  ret void
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?r@@YA?AUF1@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?over@@YAHUF1@@@Z"(i32 %a0) {
L0:
  %v75 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v75, align 4
  ret i32 1
}

define dso_local i32 @"?over@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F1@@QEAA@PEBHH@Z"(ptr %m0, ptr null, i32 1)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?over@@YAHUF1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca i32, align 4
  store i32 0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v84, align 4
  %t4 = load i32, ptr %v84, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v84, align 4
  %t8 = load i32, ptr %v84, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v84, align 4
  %t12 = load i32, ptr %v84, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v84, align 4
  %t16 = load i32, ptr %v84, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v84, align 4
  %t20 = load i32, ptr %v84, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v84, align 4
  %t24 = load i32, ptr %v84, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v84, align 4
  %t28 = load i32, ptr %v84, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v84, align 4
  %t32 = load i32, ptr %v84, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v84, align 4
  %t36 = load i32, ptr %v84, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v84, align 4
  %t40 = load i32, ptr %v84, align 4
  %t41 = and i32 %t40, 2147483647
  ret i32 %t41
}

define linkonce_odr dso_local ptr @"??0F1@@QEAA@PEBHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = icmp eq ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v17, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 0, %L2 ]
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0F1@@QEAA@PEBHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F2@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  store i32 %a1, ptr %v27, align 4
  store i32 %a2, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 50, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F2@@QEAA@HHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F3@@QEAA@HPEAX0@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  store ptr %a1, ptr %v34, align 8
  store ptr %a2, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = icmp ne ptr %t2, null
  %t4 = xor i1 %t3, true
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v35, align 8
  %t6 = icmp ne ptr %t5, null
  %t7 = xor i1 %t6, true
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load i32, ptr %v33, align 4
  br label %L5
L4:
  br label %L5
L5:
  %t10 = phi i32 [ %t9, %L3 ], [ 0, %L4 ]
  store i32 %t10, ptr %t1, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0F3@@QEAA@HPEAX0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F2@@QEAA@$$THPEBUS@@@Z"(ptr %this, ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  store ptr %a2, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = icmp eq ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v23, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 0, %L2 ]
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0F2@@QEAA@$$THPEBUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tt@UZ@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = call ptr @"??0F1@@QEAA@PEBHH@Z"(ptr %m0, ptr null, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"?f1@@YAHUF1@@@Z"(i32 %t2)
  %t4 = load i32, ptr %v69, align 4
  %t5 = call ptr @"??0F3@@QEAA@HPEAX0@Z"(ptr %m1, i32 %t4, ptr null, ptr null)
  %t6 = call i32 @"?f3@@YAH$$QEAUF3@@@Z"(ptr %m1)
  %t7 = add nsw i32 %t3, %t6
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  store ptr null, ptr %m2, align 8
  %t8 = getelementptr inbounds i8, ptr %m2, i64 8
  %t9 = load i32, ptr %v69, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = call i32 @"?f4@@YAHUA4@@@Z"(ptr %m2)
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

$"??$tt@UZ@@@@YAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

