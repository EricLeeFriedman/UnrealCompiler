target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0It@@QEAA@XZ"(ptr %v37)
  call void @"??H@YA?AUIt@@AEBU0@J@Z"(ptr sret([4 x i8]) align 4 %v38, ptr %v37, i32 10)
  call void @"??G@YA?AUIt@@AEBU0@J@Z"(ptr sret([4 x i8]) align 4 %v39, ptr %v38, i32 3)
  %t1 = call i32 @"??G@YAJAEBUBit@@0@Z"(ptr %v39, ptr %v37)
  %t2 = call i32 @"??G@YAJAEBUBit@@0@Z"(ptr %v38, ptr %v39)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0It@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0It@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??H@YA?AUIt@@AEBU0@J@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, i32 %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v34 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = call ptr @"??0It@@QEAA@XZ"(ptr %v34)
  %t1 = load ptr, ptr %v28, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v29, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v34, align 4
  ret void
}

$"??H@YA?AUIt@@AEBU0@J@Z" = comdat any

define linkonce_odr dso_local void @"??G@YA?AUIt@@AEBU0@J@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, i32 %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v35 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  %t0 = call ptr @"??0It@@QEAA@XZ"(ptr %v35)
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v32, align 4
  %t4 = sub nsw i32 %t2, %t3
  store i32 %t4, ptr %v35, align 4
  ret void
}

$"??G@YA?AUIt@@AEBU0@J@Z" = comdat any

define linkonce_odr dso_local i32 @"??G@YAJAEBUBit@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  ret i32 %t4
}

$"??G@YAJAEBUBit@@0@Z" = comdat any

