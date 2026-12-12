target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca [16 x i8], align 8
  %v74 = alloca [4 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v73, i64 8
  store i32 1, ptr %t0, align 4
  %t1 = sext i32 4 to i64
  call void @"?Extend@?$Builder@D@@QEAAX_K@Z"(ptr %v73, i64 %t1)
  %t2 = sext i32 3 to i64
  call void @"?Resize@Any@?$Heap@$0CA@@@QEAAXHH_K@Z"(ptr %v74, i32 1, i32 2, i64 %t2)
  %t3 = call i32 @"?Twice@?$Builder@D@@QEBAHXZ"(ptr %v73)
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v74, align 4
  %t6 = add nsw i32 %t4, %t5
  call void @"??1?$Builder@D@@QEAA@XZ"(ptr %v73)
  ret i32 %t6
}

define weak_odr dso_local dllexport void @"?Extend@?$Builder@D@@QEAAX_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v25, align 8
  %t0 = load i64, ptr %v25, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t1
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"?Extend@?$Builder@D@@QEAAX_K@Z" = comdat any

define weak_odr dso_local dllexport void @"?Resize@Any@?$Heap@$0CA@@@QEAAXHH_K@Z"(ptr %this, i32 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  store i32 %a1, ptr %v53, align 4
  store i64 %a2, ptr %v54, align 8
  %t0 = load i32, ptr %v52, align 4
  %t1 = load i32, ptr %v53, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i64, ptr %v54, align 8
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  %t6 = add nsw i32 %t5, 32
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

$"?Resize@Any@?$Heap@$0CA@@@QEAAXHH_K@Z" = comdat any

define weak_odr dso_local i32 @"?Twice@?$Builder@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?Twice@?$Builder@D@@QEBAHXZ" = comdat any

define weak_odr dso_local dllexport void @"??1?$Builder@D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Builder@D@@QEAA@XZ" = comdat any

define weak_odr dso_local i32 @"?Count@?$Builder@D@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  store i32 %a1, ptr %v31, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load i32, ptr %v31, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 1 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?Count@?$Builder@D@@SAHHH@Z" = comdat any

define weak_odr dso_local dllexport void @"?Extend@?$Builder@_W@@QEAAX_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v25, align 8
  %t0 = load i64, ptr %v25, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t1
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"?Extend@?$Builder@_W@@QEAAX_K@Z" = comdat any

define weak_odr dso_local dllexport void @"??1?$Builder@_W@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Builder@_W@@QEAA@XZ" = comdat any

define weak_odr dso_local i32 @"?Twice@?$Builder@_W@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?Twice@?$Builder@_W@@QEBAHXZ" = comdat any

define weak_odr dso_local i32 @"?Count@?$Builder@_W@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  store i32 %a1, ptr %v31, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load i32, ptr %v31, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 2 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?Count@?$Builder@_W@@SAHHH@Z" = comdat any

define weak_odr dso_local void @"?Resize@Any@?$Heap@$0CA@@@QEAAXHH_KI@Z"(ptr %this, i32 %a0, i32 %a1, i64 %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i64, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v57, align 4
  store i32 %a1, ptr %v58, align 4
  store i64 %a2, ptr %v59, align 8
  store i32 %a3, ptr %v60, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = load i32, ptr %v58, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load i64, ptr %v59, align 8
  %t4 = load i32, ptr %v60, align 4
  %t5 = zext i32 %t4 to i64
  %t6 = add i64 %t3, %t5
  %t7 = trunc i64 %t6 to i32
  %t8 = add nsw i32 %t2, %t7
  %t9 = add nsw i32 %t8, 32
  %t10 = load ptr, ptr %this.addr, align 8
  store i32 %t9, ptr %t10, align 4
  ret void
}

$"?Resize@Any@?$Heap@$0CA@@@QEAAXHH_KI@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Handle@MX@Storage@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Handle@MX@Storage@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Handle@MX@Storage@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v92 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v92, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v92, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Handle@MX@Storage@@QEAA@H@Z" = comdat any

define weak_odr dso_local dllexport zeroext i1 @"?IsValid@?$Handle@MX@Storage@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"?IsValid@?$Handle@MX@Storage@@QEBA_NXZ" = comdat any

