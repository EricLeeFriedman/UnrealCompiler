target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?log@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define dso_local void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v26, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load i32, ptr %v26, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %t2, i32 %t4)
  ret void
}

define dso_local void @"?go@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %m4 = alloca [1 x i8], align 1
  store i8 0, ptr %m4, align 1
  %m5 = alloca [1 x i8], align 1
  store i8 0, ptr %m5, align 1
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [1 x i8], align 1
  store i8 0, ptr %m7, align 1
  %v32 = alloca i32, align 4
  %v34 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v32, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1)
  store i8 1, ptr %m1, align 1
  br label %L3
L2:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 %m2, i32 3)
  store i8 1, ptr %m3, align 1
  %t2 = getelementptr inbounds i8, ptr %m2, i64 4
  br label %L3
L3:
  %t3 = phi ptr [ %m0, %L1 ], [ %t2, %L2 ]
  store ptr %t3, ptr %v34, align 8
  %t6 = ptrtoint ptr %t3 to i64
  %t7 = ptrtoint ptr %m0 to i64
  %t4 = sub i64 %t6, %t7
  %t5 = icmp ult i64 %t4, 8
  %t9 = load i8, ptr %m1, align 1
  %t8 = icmp ne i8 %t9, 0
  store i8 0, ptr %m1, align 1
  %t10 = and i1 %t8, %t5
  %t11 = xor i1 %t5, true
  %t12 = and i1 %t8, %t11
  %t13 = zext i1 %t10 to i8
  %t14 = zext i1 %t12 to i8
  store i8 %t13, ptr %m4, align 1
  store i8 %t14, ptr %m5, align 1
  %t17 = ptrtoint ptr %t3 to i64
  %t18 = ptrtoint ptr %m2 to i64
  %t15 = sub i64 %t17, %t18
  %t16 = icmp ult i64 %t15, 8
  %t20 = load i8, ptr %m3, align 1
  %t19 = icmp ne i8 %t20, 0
  store i8 0, ptr %m3, align 1
  %t21 = and i1 %t19, %t16
  %t22 = xor i1 %t16, true
  %t23 = and i1 %t19, %t22
  %t24 = zext i1 %t21 to i8
  %t25 = zext i1 %t23 to i8
  store i8 %t24, ptr %m6, align 1
  store i8 %t25, ptr %m7, align 1
  %t26 = getelementptr inbounds i8, ptr %v34, i64 8
  %t27 = call ptr @"??0T@@QEAA@H@Z"(ptr %t26, i32 5)
  %t28 = load i8, ptr %m7, align 1
  %t29 = icmp ne i8 %t28, 0
  br i1 %t29, label %L4, label %L5
L4:
  %t30 = getelementptr inbounds i8, ptr %m2, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t30)
  call void @"??1T@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m7, align 1
  br label %L5
L5:
  %t31 = load i8, ptr %m5, align 1
  %t32 = icmp ne i8 %t31, 0
  br i1 %t32, label %L6, label %L7
L6:
  %t33 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t33)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m5, align 1
  br label %L7
L7:
  %t34 = load ptr, ptr %v34, align 8
  %t35 = load i32, ptr %t34, align 4
  call void @"?log@@YAXH@Z"(i32 %t35)
  %t36 = getelementptr inbounds i8, ptr %v34, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t36)
  %t37 = load i8, ptr %m6, align 1
  %t38 = icmp ne i8 %t37, 0
  br i1 %t38, label %L8, label %L9
L8:
  %t39 = getelementptr inbounds i8, ptr %m2, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t39)
  call void @"??1T@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m6, align 1
  br label %L9
L9:
  %t40 = load i8, ptr %m4, align 1
  %t41 = icmp ne i8 %t40, 0
  br i1 %t41, label %L10, label %L11
L10:
  %t42 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t42)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m4, align 1
  br label %L11
L11:
  ret void
}

define dso_local void @"?deeper@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [4 x i8], align 4
  %v35 = alloca i32, align 4
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v35, align 4
  %t1 = icmp sgt i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 20)
  br label %L3
L2:
  %t3 = load i32, ptr %v35, align 4
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L4, label %L5
L4:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 %m1, i32 21)
  store i8 1, ptr %m2, align 1
  %t5 = getelementptr inbounds i8, ptr %m1, i64 4
  %t6 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t5)
  br label %L6
L5:
  %t7 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 23)
  br label %L6
L6:
  br label %L3
L3:
  store ptr %m0, ptr %v37, align 8
  %t8 = getelementptr inbounds i8, ptr %v37, i64 8
  %t9 = call ptr @"??0T@@QEAA@H@Z"(ptr %t8, i32 24)
  %t10 = load i8, ptr %m2, align 1
  %t11 = icmp ne i8 %t10, 0
  br i1 %t11, label %L7, label %L8
L7:
  %t12 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t12)
  call void @"??1T@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m2, align 1
  br label %L8
L8:
  %t13 = load ptr, ptr %v37, align 8
  %t14 = load i32, ptr %t13, align 4
  call void @"?log@@YAXH@Z"(i32 %t14)
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 16, i1 false)
  %t15 = load i32, ptr %v35, align 4
  %t16 = icmp ne i32 %t15, 0
  br i1 %t16, label %L9, label %L10
L9:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 %m5, i32 6)
  store i8 1, ptr %m6, align 1
  %t17 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %m4, ptr %m5)
  br label %L11
L10:
  %t18 = call ptr @"??0T@@QEAA@H@Z"(ptr %m4, i32 8)
  br label %L11
L11:
  store ptr %m4, ptr %m3, align 8
  %t19 = getelementptr inbounds i8, ptr %m3, i64 8
  %t20 = call ptr @"??0T@@QEAA@H@Z"(ptr %t19, i32 9)
  %t21 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %t21, ptr %v38, align 8
  %t22 = load i8, ptr %m6, align 1
  %t23 = icmp ne i8 %t22, 0
  br i1 %t23, label %L12, label %L13
L12:
  %t24 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t24)
  call void @"??1T@@QEAA@XZ"(ptr %m5)
  store i8 0, ptr %m6, align 1
  br label %L13
L13:
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  %t25 = load i32, ptr %v35, align 4
  %t26 = icmp ne i32 %t25, 0
  br i1 %t26, label %L14, label %L15
L14:
  %t27 = call ptr @"??0T@@QEAA@H@Z"(ptr %m7, i32 10)
  br label %L16
L15:
  %t28 = call ptr @"??0T@@QEAA@H@Z"(ptr %m7, i32 11)
  br label %L16
L16:
  store ptr %m7, ptr %v39, align 8
  %t29 = getelementptr inbounds i8, ptr %v39, i64 8
  %t30 = call ptr @"??0T@@QEAA@H@Z"(ptr %t29, i32 12)
  %t31 = load ptr, ptr %v38, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = load ptr, ptr %v39, align 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t32, %t34
  call void @"?log@@YAXH@Z"(i32 %t35)
  %t36 = getelementptr inbounds i8, ptr %v39, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t36)
  call void @"??1T@@QEAA@XZ"(ptr %m7)
  %t37 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t37)
  call void @"??1T@@QEAA@XZ"(ptr %m4)
  %t38 = getelementptr inbounds i8, ptr %v37, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t38)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v41, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v41, align 4
  call void @"?go@@YAXH@Z"(i32 %t2)
  call void @"?log@@YAXH@Z"(i32 60)
  %t3 = load i32, ptr %v41, align 4
  call void @"?deeper@@YAXH@Z"(i32 %t3)
  call void @"?log@@YAXH@Z"(i32 61)
  br label %L3
L3:
  %t4 = load i32, ptr %v41, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v41, align 4
  br label %L1
L4:
  %t6 = load i32, ptr @"?h@@3HA", align 4
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?log@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 40
  call void @"?log@@YAXH@Z"(i32 %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t3, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?log@@YAXH@Z"(i32 50)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

