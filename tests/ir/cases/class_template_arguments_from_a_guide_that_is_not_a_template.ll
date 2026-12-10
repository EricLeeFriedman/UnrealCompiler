target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHUBase@@0@Z"(i64 %a0, i64 %a1) {
L0:
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v39, align 4
  store i64 %a1, ptr %v40, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = getelementptr inbounds i8, ptr %v39, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v40, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = getelementptr inbounds i8, ptr %v40, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Info@@QEAA@H@Z"(ptr %m2, i32 7)
  %t1 = load i32, ptr %m2, align 4
  %t2 = call ptr @"??0?$Col@X$0A@@@QEAA@UInfo@@@Z"(ptr %m1, i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 4
  %t4 = call ptr @"??0?$Col@UTyped@@$01@@QEAA@XZ"(ptr %m4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %m4, i64 8, i1 false)
  %t5 = load i64, ptr %m3, align 4
  %t6 = call i32 @"?sum@@YAHUBase@@0@Z"(i64 %t3, i64 %t5)
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0Info@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0Info@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Col@X$0A@@@QEAA@UInfo@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v32 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v32, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0Base@@IEAA@UInfo@@H@Z"(ptr %t0, i32 %t1, i32 9)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Col@X$0A@@@QEAA@UInfo@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Col@UTyped@@$01@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?info@Typed@@SA?AUInfo@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0Base@@IEAA@UInfo@@H@Z"(ptr %t0, i32 %t1, i32 2)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Col@UTyped@@$01@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@IEAA@UInfo@@H@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v22, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Base@@IEAA@UInfo@@H@Z" = comdat any

define linkonce_odr dso_local void @"?info@Typed@@SA?AUInfo@@XZ"(ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %t0 = call ptr @"??0Info@@QEAA@H@Z"(ptr %ret, i32 4)
  ret void
}

$"?info@Typed@@SA?AUInfo@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

