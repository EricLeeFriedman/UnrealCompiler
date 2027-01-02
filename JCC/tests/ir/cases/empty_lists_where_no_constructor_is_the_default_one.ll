target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?vv@@YAHUL2@@@Z"(i32 %a0) {
L0:
  %v29 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v39 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %v39, ptr %m0)
  %t2 = load i32, ptr %v39, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"?vv@@YAHUL2@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v43 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %v43, ptr %m0)
  %t2 = load i32, ptr %v43, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr null, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t1, align 8
  %t2 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %t0, ptr %m0)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v46 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %v46, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = load i32, ptr %v46, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$t@UL2@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v54 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %v54, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v54, i64 4
  store ptr null, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t3, align 8
  %t4 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %t2, ptr %m1)
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v54, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v56 = alloca ptr, align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m1)
  store ptr %m0, ptr %v56, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local void @"?rr@@YA?AUL2@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %ret, ptr %m0)
  ret void
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?rr@@YA?AUL2@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v60 = alloca i32, align 4
  store i32 0, ptr %v60, align 4
  %t0 = load i32, ptr %v60, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v60, align 4
  %t4 = load i32, ptr %v60, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v60, align 4
  %t8 = load i32, ptr %v60, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v60, align 4
  %t12 = load i32, ptr %v60, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v60, align 4
  %t16 = load i32, ptr %v60, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v60, align 4
  %t20 = load i32, ptr %v60, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v60, align 4
  %t24 = load i32, ptr %v60, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v60, align 4
  %t28 = load i32, ptr %v60, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v60, align 4
  %t32 = load i32, ptr %v60, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v60, align 4
  %t36 = load i32, ptr %v60, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v60, align 4
  %t40 = load i32, ptr %v60, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v60, align 4
  %t44 = load i32, ptr %v60, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 20, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@UL2@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v51 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %v51, ptr %m0)
  %t2 = load i32, ptr %v51, align 4
  store ptr null, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 0, ptr %t3, align 8
  %t4 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %m1, ptr %m2)
  %t5 = load i32, ptr %m1, align 4
  %t6 = call i32 @"?vv@@YAHUL2@@@Z"(i32 %t5)
  %t7 = add nsw i32 %t2, %t6
  store ptr null, ptr %m4, align 8
  %t8 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 0, ptr %t8, align 8
  %t9 = call ptr @"??0L2@@QEAA@AEBV?$initializer_list@N@std@@@Z"(ptr %m3, ptr %m4)
  %t10 = load i32, ptr %m3, align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

$"??$t@UL2@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@N@std@@QEBA_KXZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

