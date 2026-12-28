target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define weak_odr dso_local dllexport ptr @"??0C27@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C27@@QEAA@H@Z" = comdat any

define weak_odr dso_local dllexport void @"??1D27@N27@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7D27@N27@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D27@N27@@UEAA@XZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v67 = alloca [16 x i8], align 8
  %v68 = alloca [16 x i8], align 8
  %v69 = alloca [16 x i8], align 8
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [32 x i8], align 8
  %v73 = alloca [32 x i8], align 8
  %v74 = alloca i32, align 4
  %v75 = alloca [8 x i8], align 8
  %v76 = alloca [8 x i8], align 4
  %v77 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v67, i64 8
  %t1 = call ptr @"??0M27@@QEAA@XZ"(ptr %t0)
  store i32 4, ptr %v67, align 4
  %t2 = load i32, ptr %v67, align 4
  store i32 %t2, ptr %v68, align 4
  %t3 = getelementptr inbounds i8, ptr %v68, i64 8
  %t4 = getelementptr inbounds i8, ptr %v67, i64 8
  %t5 = call ptr @"??0M27@@QEAA@AEBU0@@Z"(ptr %t3, ptr %t4)
  %t6 = load i32, ptr %v67, align 4
  store i32 %t6, ptr %v68, align 4
  %t7 = getelementptr inbounds i8, ptr %v68, i64 8
  %t8 = getelementptr inbounds i8, ptr %v67, i64 8
  %t9 = call ptr @"??4M27@@QEAAAEAU0@AEBU0@@Z"(ptr %t7, ptr %t8)
  store i32 3, ptr %v69, align 4
  %t10 = call ptr @"??0C27@@QEAA@H@Z"(ptr %v70, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v71, ptr align 4 %v70, i64 4, i1 false)
  store ptr @"??_7D27@N27@@6B@", ptr %v72, align 8
  store ptr @"??_7E27@N27@@6B@", ptr %v72, align 8
  %t11 = getelementptr inbounds i8, ptr %v72, i64 24
  %t12 = call ptr @"??0M27@@QEAA@XZ"(ptr %t11)
  store ptr @"??_7D27@N27@@6B@", ptr %v73, align 8
  %t13 = getelementptr inbounds i8, ptr %v73, i64 8
  %t14 = getelementptr inbounds i8, ptr %v72, i64 8
  %t15 = load i32, ptr %t14, align 4
  store i32 %t15, ptr %t13, align 4
  store ptr @"??_7E27@N27@@6B@", ptr %v73, align 8
  %t16 = getelementptr inbounds i8, ptr %v73, i64 16
  %t17 = getelementptr inbounds i8, ptr %v72, i64 16
  %t18 = load i32, ptr %t17, align 4
  store i32 %t18, ptr %t16, align 4
  %t19 = getelementptr inbounds i8, ptr %v73, i64 24
  %t20 = getelementptr inbounds i8, ptr %v72, i64 24
  %t21 = call ptr @"??0M27@@QEAA@AEBU0@@Z"(ptr %t19, ptr %t20)
  %t22 = getelementptr inbounds i8, ptr %v73, i64 8
  %t23 = getelementptr inbounds i8, ptr %v72, i64 8
  %t24 = load i32, ptr %t23, align 4
  store i32 %t24, ptr %t22, align 4
  %t25 = getelementptr inbounds i8, ptr %v73, i64 16
  %t26 = getelementptr inbounds i8, ptr %v72, i64 16
  %t27 = load i32, ptr %t26, align 4
  store i32 %t27, ptr %t25, align 4
  %t28 = getelementptr inbounds i8, ptr %v73, i64 24
  %t29 = getelementptr inbounds i8, ptr %v72, i64 24
  %t30 = call ptr @"??4M27@@QEAAAEAU0@AEBU0@@Z"(ptr %t28, ptr %t29)
  store i32 1, ptr %v74, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v75, i8 0, i64 8, i1 false)
  store ptr %v74, ptr %v75, align 8
  %t31 = call ptr @"??0G27@@QEAA@XZ"(ptr %v76)
  %t32 = call ptr @"??0?$Base27@H@@QEAA@XZ"(ptr %v77)
  %t33 = getelementptr inbounds i8, ptr %v77, i64 4
  store i32 2, ptr %t33, align 4
  %t34 = load i32, ptr %v68, align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = load i32, ptr %v69, align 4
  %t37 = mul nsw i32 %t36, 100
  %t38 = add nsw i32 %t35, %t37
  %t39 = load i32, ptr %v71, align 4
  %t40 = mul nsw i32 %t39, 10
  %t41 = add nsw i32 %t38, %t40
  %t42 = load ptr, ptr %v75, align 8
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t41, %t43
  %t45 = getelementptr inbounds i8, ptr %v76, i64 4
  %t46 = load i32, ptr %t45, align 4
  %t47 = mul nsw i32 %t46, 0
  %t48 = add nsw i32 %t44, %t47
  %t49 = getelementptr inbounds i8, ptr %v77, i64 4
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t48, %t50
  %t52 = load i32, ptr %v77, align 4
  %t53 = add nsw i32 %t51, %t52
  %t54 = getelementptr inbounds i8, ptr %v73, i64 24
  call void @"??1M27@@QEAA@XZ"(ptr %t54)
  call void @"??1D27@N27@@UEAA@XZ"(ptr %v73)
  %t55 = getelementptr inbounds i8, ptr %v72, i64 24
  call void @"??1M27@@QEAA@XZ"(ptr %t55)
  call void @"??1D27@N27@@UEAA@XZ"(ptr %v72)
  %t56 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1M27@@QEAA@XZ"(ptr %t56)
  %t57 = getelementptr inbounds i8, ptr %v67, i64 8
  call void @"??1M27@@QEAA@XZ"(ptr %t57)
  ret i32 %t53
}

define weak_odr dso_local dllexport ptr @"??0A27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = call ptr @"??0M27@@QEAA@XZ"(ptr %t0)
  ret ptr %this
}

$"??0A27@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0A27@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??0M27@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0A27@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0A27@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??0M27@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0A27@@QEAA@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4A27@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??4M27@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??4A27@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4A27@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??4M27@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??4A27@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??1A27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1M27@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??1A27@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0B27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 3, ptr %this, align 4
  ret ptr %this
}

$"??0B27@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??4B27@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 16, i1 false)
  ret ptr %this
}

$"??4B27@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4B27@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 16, i1 false)
  ret ptr %this
}

$"??4B27@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4C27@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4C27@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0D27@N27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7D27@N27@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0D27@N27@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0D27@N27@@QEAA@AEBV01@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7D27@N27@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7D27@N27@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0D27@N27@@QEAA@AEBV01@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4D27@N27@@QEAAAEAV01@AEBV01@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  ret ptr %this
}

$"??4D27@N27@@QEAAAEAV01@AEBV01@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0E27@N27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7D27@N27@@6B@", ptr %this, align 8
  store ptr @"??_7E27@N27@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  %t1 = call ptr @"??0M27@@QEAA@XZ"(ptr %t0)
  ret ptr %this
}

$"??0E27@N27@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0E27@N27@@QEAA@AEBV01@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7D27@N27@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7E27@N27@@6B@", ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %this, i64 24
  %t7 = getelementptr inbounds i8, ptr %other, i64 24
  %t8 = call ptr @"??0M27@@QEAA@AEBU0@@Z"(ptr %t6, ptr %t7)
  store ptr @"??_7E27@N27@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0E27@N27@@QEAA@AEBV01@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0E27@N27@@QEAA@$$QEAV01@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7D27@N27@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7E27@N27@@6B@", ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %this, i64 24
  %t7 = getelementptr inbounds i8, ptr %other, i64 24
  %t8 = call ptr @"??0M27@@QEAA@AEBU0@@Z"(ptr %t6, ptr %t7)
  store ptr @"??_7E27@N27@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0E27@N27@@QEAA@$$QEAV01@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4E27@N27@@QEAAAEAV01@AEBV01@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %this, i64 24
  %t7 = getelementptr inbounds i8, ptr %other, i64 24
  %t8 = call ptr @"??4M27@@QEAAAEAU0@AEBU0@@Z"(ptr %t6, ptr %t7)
  ret ptr %this
}

$"??4E27@N27@@QEAAAEAV01@AEBV01@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4E27@N27@@QEAAAEAV01@$$QEAV01@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %this, i64 24
  %t7 = getelementptr inbounds i8, ptr %other, i64 24
  %t8 = call ptr @"??4M27@@QEAAAEAU0@AEBU0@@Z"(ptr %t6, ptr %t7)
  ret ptr %this
}

$"??4E27@N27@@QEAAAEAV01@$$QEAV01@@Z" = comdat any

define weak_odr dso_local dllexport void @"??1E27@N27@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7E27@N27@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  call void @"??1M27@@QEAA@XZ"(ptr %t0)
  call void @"??1D27@N27@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1E27@N27@@UEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0H27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0G27@@QEAA@XZ"(ptr %this)
  ret ptr %this
}

$"??0H27@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??4H27@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  ret ptr %this
}

$"??4H27@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4H27@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  ret ptr %this
}

$"??4H27@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0I27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0?$Base27@H@@QEAA@XZ"(ptr %this)
  ret ptr %this
}

$"??0I27@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??4I27@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 8, i1 false)
  ret ptr %this
}

$"??4I27@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4I27@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 8, i1 false)
  ret ptr %this
}

$"??4I27@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Base27@H@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4?$Base27@H@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Base27@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4?$Base27@H@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M27@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M27@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0M27@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4M27@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4M27@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0G27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0G27@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Base27@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Base27@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1M27@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1M27@@QEAA@XZ" = comdat any

@"??_7D27@N27@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [1 x ptr] [ptr @"??_GD27@N27@@UEAAPEAXI@Z"], comdat, align 8

$"??_7D27@N27@@6B@" = comdat any

@"??_7E27@N27@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [1 x ptr] [ptr @"??_GE27@N27@@UEAAPEAXI@Z"], comdat, align 8

$"??_7E27@N27@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GD27@N27@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1D27@N27@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GD27@N27@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GE27@N27@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  call void @"??1M27@@QEAA@XZ"(ptr %t0)
  call void @"??1D27@N27@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GE27@N27@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

