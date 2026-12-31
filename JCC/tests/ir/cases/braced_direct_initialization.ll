target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [12 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [4 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca [8 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@XZ"(ptr %v52)
  %t1 = call ptr @"??0C@@QEAA@HH@Z"(ptr %v53, i32 1, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %v53, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0B@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v54, ptr %m2)
  %t6 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 7, ptr %t6, align 4
  store i32 3, ptr %m4, align 4
  store ptr %m4, ptr %m3, align 8
  %t7 = getelementptr inbounds i8, ptr %m3, i64 8
  %t8 = getelementptr inbounds i8, ptr %m4, i64 4
  store ptr %t8, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t9 = call ptr @"??0B@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v55, ptr %m5)
  %t10 = getelementptr inbounds i8, ptr %v55, i64 4
  store i32 7, ptr %t10, align 4
  store i32 1, ptr %m7, align 4
  %t11 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 2, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %m7, i64 8
  store i32 3, ptr %t12, align 4
  store ptr %m7, ptr %m6, align 8
  %t13 = getelementptr inbounds i8, ptr %m6, i64 8
  %t14 = getelementptr inbounds i8, ptr %m7, i64 12
  store ptr %t14, ptr %t13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t15 = call ptr @"??0B@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v56, ptr %m8)
  %t16 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 7, ptr %t16, align 4
  %t17 = load i32, ptr %v52, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = getelementptr inbounds i8, ptr %v52, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t18, %t21
  %t23 = load i32, ptr %v53, align 4
  %t24 = add nsw i32 %t22, %t23
  %t25 = getelementptr inbounds i8, ptr %v53, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = add nsw i32 %t24, %t27
  store i32 %t28, ptr %v57, align 4
  %t29 = call ptr @"??0C@@QEAA@XZ"(ptr %v58)
  %t30 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v59, ptr %v58)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %v58, i64 8, i1 false)
  %t31 = call ptr @"??0M@@QEAA@H@Z"(ptr %m9, i32 4)
  %t32 = call ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %v60, ptr %m9)
  call void @"??1M@@QEAA@XZ"(ptr %m9)
  %t33 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %v61, ptr %v60)
  %t34 = load i32, ptr %v60, align 4
  %t35 = load i32, ptr %v61, align 4
  %t36 = add nsw i32 %t34, %t35
  %t37 = load i32, ptr %v57, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v57, align 4
  call void @"??1M@@QEAA@XZ"(ptr %v61)
  call void @"??1M@@QEAA@XZ"(ptr %v60)
  %t39 = getelementptr inbounds i8, ptr %v59, i64 4
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 7
  %t42 = getelementptr inbounds i8, ptr %v53, i64 4
  %t43 = load i32, ptr %t42, align 4
  %t44 = mul nsw i32 %t43, 11
  %t45 = add nsw i32 %t41, %t44
  %t46 = load i32, ptr @"?made@@3HA", align 4
  %t47 = mul nsw i32 %t46, 100
  %t48 = add nsw i32 %t45, %t47
  %t49 = load i32, ptr %v57, align 4
  %t50 = add nsw i32 %t49, %t48
  store i32 %t50, ptr %v57, align 4
  %t51 = load i32, ptr %v57, align 4
  %t52 = mul nsw i32 %t51, 1000
  %t53 = load i32, ptr %v54, align 4
  %t54 = mul nsw i32 %t53, 100
  %t55 = add nsw i32 %t52, %t54
  %t56 = getelementptr inbounds i8, ptr %v54, i64 4
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t55, %t57
  %t59 = load i32, ptr %v55, align 4
  %t60 = add nsw i32 %t58, %t59
  %t61 = getelementptr inbounds i8, ptr %v55, i64 4
  %t62 = load i32, ptr %t61, align 4
  %t63 = mul nsw i32 %t62, 10
  %t64 = add nsw i32 %t60, %t63
  %t65 = load i32, ptr %v56, align 4
  %t66 = add nsw i32 %t64, %t65
  ret i32 %t66
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v25, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v27, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v44, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr @"?made@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0M@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr @"?made@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?made@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0M@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

