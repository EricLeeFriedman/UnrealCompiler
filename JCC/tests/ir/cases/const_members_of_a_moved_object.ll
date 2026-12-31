target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v62 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca [60 x i8], align 4
  %v59 = alloca [60 x i8], align 4
  %v60 = alloca [60 x i8], align 4
  %v61 = alloca [60 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  store i32 0, ptr %v57, align 4
  %t0 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v58)
  %t1 = call ptr @"??0Holder@@QEAA@$$QEAU0@@Z"(ptr %v59, ptr %v58)
  %t2 = load i32, ptr %v59, align 4
  %t3 = icmp ne i32 %t2, 51
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = getelementptr inbounds i8, ptr %v59, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t5, 52
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L4, label %L3
L3:
  %t8 = getelementptr inbounds i8, ptr %v59, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp ne i32 %t9, 73
  br label %L4
L4:
  %t11 = phi i1 [ true, %L2 ], [ %t10, %L3 ]
  br i1 %t11, label %L6, label %L5
L5:
  %t12 = getelementptr inbounds i8, ptr %v59, i64 12
  %t13 = load i32, ptr %t12, align 4
  %t14 = icmp ne i32 %t13, 5
  br label %L6
L6:
  %t15 = phi i1 [ true, %L4 ], [ %t14, %L5 ]
  br i1 %t15, label %L7, label %L8
L7:
  %t16 = load i32, ptr %v57, align 4
  %t17 = or i32 %t16, 1
  store i32 %t17, ptr %v57, align 4
  br label %L8
L8:
  %t18 = getelementptr inbounds i8, ptr %v59, i64 16
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = icmp ne i32 %t22, 56
  br i1 %t23, label %L10, label %L9
L9:
  %t24 = getelementptr inbounds i8, ptr %v59, i64 24
  %t25 = sext i32 8 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp ne i32 %t28, 59
  br label %L10
L10:
  %t30 = phi i1 [ true, %L8 ], [ %t29, %L9 ]
  br i1 %t30, label %L11, label %L12
L11:
  %t31 = load i32, ptr %v57, align 4
  %t32 = or i32 %t31, 2
  store i32 %t32, ptr %v57, align 4
  br label %L12
L12:
  %t33 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v60)
  %t34 = call ptr @"??0Holder@@QEAA@AEBU0@@Z"(ptr %v61, ptr %v60)
  %t35 = load i32, ptr %v61, align 4
  %t36 = icmp ne i32 %t35, 2
  br i1 %t36, label %L14, label %L13
L13:
  %t37 = getelementptr inbounds i8, ptr %v61, i64 4
  %t38 = load i32, ptr %t37, align 4
  %t39 = icmp ne i32 %t38, 3
  br label %L14
L14:
  %t40 = phi i1 [ true, %L12 ], [ %t39, %L13 ]
  br i1 %t40, label %L16, label %L15
L15:
  %t41 = getelementptr inbounds i8, ptr %v61, i64 12
  %t42 = load i32, ptr %t41, align 4
  %t43 = icmp ne i32 %t42, 5
  br label %L16
L16:
  %t44 = phi i1 [ true, %L14 ], [ %t43, %L15 ]
  br i1 %t44, label %L17, label %L18
L17:
  %t45 = load i32, ptr %v57, align 4
  %t46 = or i32 %t45, 4
  store i32 %t46, ptr %v57, align 4
  br label %L18
L18:
  %t47 = call ptr @"??0Any@@QEAA@H@Z"(ptr %v62, i32 1)
  %t48 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %v63, ptr %v62)
  %t49 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %v64, ptr %v63)
  %t50 = call i32 @"lambda.0"(ptr %v64)
  %t51 = call i32 @"lambda.0"(ptr %v63)
  %t52 = add nsw i32 %t51, 50
  %t53 = icmp ne i32 %t50, %t52
  br i1 %t53, label %L19, label %L20
L19:
  %t54 = load i32, ptr %v57, align 4
  %t55 = or i32 %t54, 8
  store i32 %t55, ptr %v57, align 4
  br label %L20
L20:
  %t56 = load i32, ptr %v57, align 4
  ret i32 %t56
}

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0Both@@QEAA@$$QEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  %t5 = getelementptr inbounds i8, ptr %other, i64 8
  %t6 = call ptr @"??0Both@@QEAA@$$QEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %this, i64 16
  %t11 = getelementptr inbounds i8, ptr %other, i64 16
  %t12 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %t10, ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t10, i64 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 4
  %t15 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %t13, ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %this, i64 24
  %t17 = getelementptr inbounds i8, ptr %other, i64 24
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t18 = load i64, ptr %m0, align 8
  %t19 = icmp ult i64 %t18, 9
  br i1 %t19, label %L2, label %L3
L2:
  %t20 = mul i64 %t18, 4
  %t21 = getelementptr inbounds i8, ptr %t16, i64 %t20
  %t22 = getelementptr inbounds i8, ptr %t17, i64 %t20
  %t23 = call ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %t21, ptr %t22)
  %t25 = load i64, ptr %m0, align 8
  %t24 = add i64 %t25, 1
  store i64 %t24, ptr %m0, align 8
  br label %L1
L3:
  ret ptr %this
}

$"??0Holder@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  %t5 = getelementptr inbounds i8, ptr %other, i64 8
  %t6 = call ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %this, i64 16
  %t11 = getelementptr inbounds i8, ptr %other, i64 16
  %t12 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %t10, ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t10, i64 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 4
  %t15 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %t13, ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %this, i64 24
  %t17 = getelementptr inbounds i8, ptr %other, i64 24
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t18 = load i64, ptr %m0, align 8
  %t19 = icmp ult i64 %t18, 9
  br i1 %t19, label %L2, label %L3
L2:
  %t20 = mul i64 %t18, 4
  %t21 = getelementptr inbounds i8, ptr %t16, i64 %t20
  %t22 = getelementptr inbounds i8, ptr %t17, i64 %t20
  %t23 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %t21, ptr %t22)
  %t25 = load i64, ptr %m0, align 8
  %t24 = add i64 %t25, 1
  store i64 %t24, ptr %m0, align 8
  br label %L1
L3:
  ret ptr %this
}

$"??0Holder@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t1, i32 1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0Both@@QEAA@H@Z"(ptr %t3, i32 2)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call ptr @"??0Both@@QEAA@H@Z"(ptr %t5, i32 3)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  %t8 = call ptr @"??0Plain@@QEAA@H@Z"(ptr %t7, i32 4)
  %t9 = getelementptr inbounds i8, ptr %t1, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  %t10 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t9, i32 5)
  %t11 = getelementptr inbounds i8, ptr %t9, i64 4
  %t12 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t11, i32 6)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t13, i8 0, i64 36, i1 false)
  %t14 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t13, i32 1)
  %t15 = getelementptr inbounds i8, ptr %t13, i64 4
  %t16 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t15, i32 2)
  %t17 = getelementptr inbounds i8, ptr %t13, i64 8
  %t18 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t17, i32 3)
  %t19 = getelementptr inbounds i8, ptr %t13, i64 12
  %t20 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t19, i32 4)
  %t21 = getelementptr inbounds i8, ptr %t13, i64 16
  %t22 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t21, i32 5)
  %t23 = getelementptr inbounds i8, ptr %t13, i64 20
  %t24 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t23, i32 6)
  %t25 = getelementptr inbounds i8, ptr %t13, i64 24
  %t26 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t25, i32 7)
  %t27 = getelementptr inbounds i8, ptr %t13, i64 28
  %t28 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t27, i32 8)
  %t29 = getelementptr inbounds i8, ptr %t13, i64 32
  %t30 = call ptr @"??0Any@@QEAA@H@Z"(ptr %t29, i32 9)
  %t31 = load ptr, ptr %this.addr, align 8
  ret ptr %t31
}

$"??0Holder@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Any@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Any@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 50
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0$$CBUAny@@@Any@@QEAA@$$QEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 50
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Both@@QEAA@$$QEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 70
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Both@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Plain@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Both@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Both@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v38, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Plain@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

