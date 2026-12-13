target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca [16 x i8], align 8
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca [16 x i8], align 8
  %v39 = alloca [4 x i8], align 2
  %v40 = alloca [4 x i8], align 2
  store i32 0, ptr %v35, align 4
  %t0 = getelementptr inbounds i8, ptr %v36, i64 8
  %t1 = call ptr @"??0Counter@@QEAA@XZ"(ptr %t0)
  store i32 4, ptr %v36, align 4
  %t2 = getelementptr inbounds i8, ptr %v36, i64 8
  store ptr %v35, ptr %t2, align 8
  %t3 = load i32, ptr %v36, align 4
  store i32 %t3, ptr %v37, align 4
  %t4 = getelementptr inbounds i8, ptr %v37, i64 8
  %t5 = getelementptr inbounds i8, ptr %v36, i64 8
  %t6 = call ptr @"??0Counter@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %v38, i64 8
  %t8 = call ptr @"??0Counter@@QEAA@XZ"(ptr %t7)
  %t9 = load i32, ptr %v37, align 4
  store i32 %t9, ptr %v38, align 4
  %t10 = getelementptr inbounds i8, ptr %v38, i64 8
  %t11 = getelementptr inbounds i8, ptr %v37, i64 8
  %t12 = call ptr @"??4Counter@@QEAAAEAU0@AEBU0@@Z"(ptr %t10, ptr %t11)
  %t13 = call i32 @"?get@?$Box@H@@QEBAHXZ"(ptr %v38)
  %t14 = load i32, ptr %v35, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v35, align 4
  %t16 = getelementptr inbounds i8, ptr %v38, i64 8
  call void @"??1Counter@@QEAA@XZ"(ptr %t16)
  %t17 = getelementptr inbounds i8, ptr %v37, i64 8
  call void @"??1Counter@@QEAA@XZ"(ptr %t17)
  %t18 = getelementptr inbounds i8, ptr %v36, i64 8
  call void @"??1Counter@@QEAA@XZ"(ptr %t18)
  call void @llvm.memset.p0.i64(ptr align 2 %v39, i8 0, i64 4, i1 false)
  %t19 = trunc i32 1 to i16
  store i16 %t19, ptr %v39, align 2
  %t20 = getelementptr inbounds i8, ptr %v39, i64 2
  %t21 = trunc i32 2 to i16
  store i16 %t21, ptr %t20, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %v40, ptr align 2 %v39, i64 4, i1 false)
  %t22 = load i32, ptr %v35, align 4
  %t23 = load i16, ptr %v40, align 2
  %t24 = sext i16 %t23 to i32
  %t25 = add nsw i32 %t22, %t24
  %t26 = getelementptr inbounds i8, ptr %v40, i64 2
  %t27 = load i16, ptr %t26, align 2
  %t28 = sext i16 %t27 to i32
  %t29 = add nsw i32 %t25, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0Counter@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Counter@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counter@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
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
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  br label %L2
L2:
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0Counter@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Counter@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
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
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 10
  store i32 %t9, ptr %t7, align 4
  br label %L2
L2:
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??4Counter@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport i32 @"?get@?$Box@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Box@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Counter@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 100
  store i32 %t6, ptr %t4, align 4
  br label %L3
L3:
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counter@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Box@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = call ptr @"??0Counter@@QEAA@XZ"(ptr %t0)
  ret ptr %this
}

$"??0?$Box@H@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Box@H@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??0Counter@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0?$Box@H@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Box@H@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??0Counter@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??0?$Box@H@@QEAA@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Box@H@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??4Counter@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??4?$Box@H@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Box@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??4Counter@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret ptr %this
}

$"??4?$Box@H@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??1?$Box@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Counter@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??1?$Box@H@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Plain@F@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %this, ptr align 2 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4?$Plain@F@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Plain@F@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %this, ptr align 2 %other, i64 4, i1 false)
  ret ptr %this
}

$"??4?$Plain@F@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

