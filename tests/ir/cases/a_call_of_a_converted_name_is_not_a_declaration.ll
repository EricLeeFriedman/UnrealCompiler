target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store i32 1, ptr %v27, align 4
  store i32 2, ptr %v28, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = call ptr @"??0F@@QEAA@H@Z"(ptr %m0, i32 %t0)
  call void @"??RF@@QEBA?AU0@H@Z"(ptr %m0, ptr sret([4 x i8]) align 4 %m1, i32 1)
  call void @"??RF@@QEBA?AU0@H@Z"(ptr %m1, ptr sret([4 x i8]) align 4 %m2, i32 2)
  %t2 = load i32, ptr %v27, align 4
  %t3 = call ptr @"??0F@@QEAA@H@Z"(ptr %m3, i32 %t2)
  call void @"??RF@@QEBA?AU0@HH@Z"(ptr %m3, ptr sret([4 x i8]) align 4 %m4, i32 1, i32 2)
  call void @"??RF@@QEBA?AU0@H@Z"(ptr %m4, ptr sret([4 x i8]) align 4 %m5, i32 3)
  %t4 = load i32, ptr %v27, align 4
  %t5 = load i32, ptr %v28, align 4
  %t6 = call ptr @"??0F@@QEAA@HH@Z"(ptr %m6, i32 %t4, i32 %t5)
  call void @"??RF@@QEBA?AU0@H@Z"(ptr %m6, ptr sret([4 x i8]) align 4 %m7, i32 1)
  call void @"??RF@@QEBA?AU0@H@Z"(ptr %m7, ptr sret([4 x i8]) align 4 %m8, i32 2)
  %t7 = load i32, ptr %v27, align 4
  %t8 = load i32, ptr %v28, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = add nsw i32 %t9, 4
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0F@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0F@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??RF@@QEBA?AU0@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v24 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v19, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = call ptr @"??0F@@QEAA@H@Z"(ptr %v24, i32 %t3)
  ret void
}

$"??RF@@QEBA?AU0@H@Z" = comdat any

define linkonce_odr dso_local void @"??RF@@QEBA?AU0@HH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v25 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v22, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = call ptr @"??0F@@QEAA@H@Z"(ptr %v25, i32 %t5)
  ret void
}

$"??RF@@QEBA?AU0@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = load i32, ptr %v17, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0F@@QEAA@HH@Z" = comdat any

