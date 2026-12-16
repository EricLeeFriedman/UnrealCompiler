target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take_wide@@YAHUWide@@@Z"(i32 %a0) {
L0:
  %v36 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %v39, align 8
  %t0 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 3, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 4, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 5, ptr %v41, align 4
  call void @"??BText@@QEBA?AUView@@XZ"(ptr %v39, ptr sret([16 x i8]) align 8 %m1)
  %t1 = call i32 @"??RHasher@@QEBAHUView@@@Z"(ptr %m0, ptr %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v41, i64 4, i1 false)
  %t2 = load i32, ptr %m3, align 4
  %t3 = call ptr @"??0Wide@@QEAA@UMade@@@Z"(ptr %m2, i32 %t2)
  %t4 = load i32, ptr %m2, align 4
  %t5 = call i32 @"?take_wide@@YAHUWide@@@Z"(i32 %t4)
  %t6 = add nsw i32 %t1, %t5
  store i32 %t6, ptr %v42, align 4
  %t7 = load i32, ptr %v42, align 4
  %t8 = add nsw i32 %t7, 10
  store i32 %t8, ptr %v42, align 4
  %t9 = load i32, ptr %v42, align 4
  %t10 = add nsw i32 %t9, 100
  store i32 %t10, ptr %v42, align 4
  %t11 = load i32, ptr %v42, align 4
  %t12 = add nsw i32 %t11, 1000
  store i32 %t12, ptr %v42, align 4
  %t13 = load i32, ptr %v42, align 4
  ret i32 %t13
}

define linkonce_odr dso_local void @"??BText@@QEBA?AUView@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t2, align 4
  ret void
}

$"??BText@@QEBA?AUView@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??RHasher@@QEBAHUView@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??RHasher@@QEBAHUView@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@UMade@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Wide@@QEAA@UMade@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

