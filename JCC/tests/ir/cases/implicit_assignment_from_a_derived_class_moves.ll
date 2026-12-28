target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca [8 x i8], align 4
  %v45 = alloca [1 x i8], align 1
  store i32 6, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 8, ptr %t0, align 4
  store i32 6, ptr %v41, align 4
  %t1 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 8, ptr %t1, align 4
  store i32 6, ptr %v42, align 4
  %t2 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 8, ptr %t2, align 4
  store i32 6, ptr %v43, align 4
  %t3 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 8, ptr %t3, align 4
  store i32 6, ptr %v44, align 4
  %t4 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 8, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 6, ptr %m0, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 8, ptr %t5, align 4
  %t6 = call ptr @"??4B1@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v40, ptr %m0)
  %t7 = getelementptr inbounds i8, ptr %v40, i64 4
  %t8 = getelementptr inbounds i8, ptr %m0, i64 4
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  %t10 = call ptr @"??4B1@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v40, ptr %v41)
  %t11 = getelementptr inbounds i8, ptr %v40, i64 4
  %t12 = getelementptr inbounds i8, ptr %v41, i64 4
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %t11, align 4
  %t14 = call ptr @"??4B1@@QEAAAEAU0@AEBU0@@Z"(ptr %v40, ptr %v41)
  %t15 = getelementptr inbounds i8, ptr %v40, i64 4
  %t16 = getelementptr inbounds i8, ptr %v41, i64 4
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %t15, align 4
  %t18 = call ptr @"??BWR@@QEAA$$QEAUD@@XZ"(ptr %v44)
  %t19 = call ptr @"??4B1@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v40, ptr %t18)
  %t20 = getelementptr inbounds i8, ptr %v40, i64 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 4
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %t20, align 4
  %t23 = call ptr @"??BWL@@QEAAAEAUD@@XZ"(ptr %v42)
  %t24 = call ptr @"??4B1@@QEAAAEAU0@AEBU0@@Z"(ptr %v40, ptr %t23)
  %t25 = getelementptr inbounds i8, ptr %v40, i64 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 4
  %t27 = load i32, ptr %t26, align 4
  store i32 %t27, ptr %t25, align 4
  %t28 = call ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %v43)
  %t29 = call ptr @"??4B1@@QEAAAEAU0@AEBU0@@Z"(ptr %v40, ptr %t28)
  %t30 = getelementptr inbounds i8, ptr %v40, i64 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 4
  %t32 = load i32, ptr %t31, align 4
  store i32 %t32, ptr %t30, align 4
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %v45, ptr sret([8 x i8]) align 4 %m1)
  %t33 = call ptr @"??4B1@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v40, ptr %m1)
  %t34 = getelementptr inbounds i8, ptr %v40, i64 4
  %t35 = getelementptr inbounds i8, ptr %m1, i64 4
  %t36 = load i32, ptr %t35, align 4
  store i32 %t36, ptr %t34, align 4
  %t37 = load i32, ptr @"?n@@3HA", align 4
  %t38 = mul nsw i32 %t37, 100
  %t39 = load i32, ptr %v40, align 4
  %t40 = add nsw i32 %t38, %t39
  ret i32 %t40
}

define linkonce_odr dso_local ptr @"??4B1@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?n@@3HA", align 4
  %t3 = load ptr, ptr %v17, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 4
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??4B1@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4B1@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?n@@3HA", align 4
  %t3 = load ptr, ptr %v15, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 3
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??4B1@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BWR@@QEAA$$QEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BWR@@QEAA$$QEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BWL@@QEAAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BWL@@QEAAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BWC@@QEBAAEBUD@@XZ" = comdat any

define linkonce_odr dso_local void @"??BWV@@QEBA?AUD@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  store i32 6, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 8, ptr %t0, align 4
  ret void
}

$"??BWV@@QEBA?AUD@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

