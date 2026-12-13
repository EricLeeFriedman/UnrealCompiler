target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v26, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v26, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call zeroext i1 @"?ok@D@@QEBA_NXZ"(ptr %v26)
  %t3 = call zeroext i1 @"?ok2@D@@QEBA_NXZ"(ptr %v26)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 %t2 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call i32 @"?three@D@@QEBAHXZ"(ptr %v26)
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local zeroext i1 @"?ok@D@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call zeroext i1 @"??BBaseIt@@QEBA_NXZ"(ptr %t1)
  ret i1 %t2
}

$"?ok@D@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ok2@D@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call zeroext i1 @"??BBaseIt@@QEBA_NXZ"(ptr %t1)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp slt i32 %t5, 4
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  ret i1 %t7
}

$"?ok2@D@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?three@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call i32 @"??BBaseIt@@QEBAHXZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = call i32 @"??BBaseIt@@QEBAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?three@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BBaseIt@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BBaseIt@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??BBaseIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

$"??BBaseIt@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

