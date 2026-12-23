target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 7, ptr %v30, align 4
  %t0 = call i32 @"?Run@Obj@@QEAAHXZ"(ptr %v30)
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v21, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v22, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c2, ptr %v23, align 8
  store ptr %a0, ptr %v27, align 8
  store i32 %a1, ptr %v28, align 4
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call zeroext i1 @"?IsValid@Weak@@QEBA_NXZ"(ptr %t0)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = sub nsw i32 0, 1
  ret i32 %t3
L2:
  %t4 = load i32, ptr %v28, align 4
  %t5 = load ptr, ptr %v22, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sge i32 %t4, %t6
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = load ptr, ptr %v21, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load i32, ptr %t9, align 4
  br label %L5
L4:
  %t11 = load ptr, ptr %v27, align 8
  %t12 = load i32, ptr %v28, align 4
  %t13 = add nsw i32 %t12, 1
  %t14 = load ptr, ptr %v27, align 8
  %t15 = call i32 @"lambda.6"(ptr %t11, ptr %t14, i32 %t13)
  %t16 = add nsw i32 %t15, 1
  br label %L5
L5:
  %t17 = phi i32 [ %t10, %L3 ], [ %t16, %L4 ]
  ret i32 %t17
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = call i32 @"lambda.6"(ptr %t0, ptr %t1, i32 0)
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v25, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call i32 @"lambda.5"(ptr %v25)
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  %v26 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v21, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load ptr, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 12
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t4, ptr align 1 %v23, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v26, ptr align 8 %m1, i64 16, i1 false)
  %t5 = call i32 @"lambda.3"(ptr %v23, ptr %v26)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?Run@Obj@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v20 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?AsWeak@Obj@@QEAA?AUWeak@@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v20, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call i32 @"lambda.0"(ptr %v20)
  ret i32 %t2
}

$"?Run@Obj@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?AsWeak@Obj@@QEAA?AUWeak@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"?AsWeak@Obj@@QEAA?AUWeak@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsValid@Weak@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"?IsValid@Weak@@QEBA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

