target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca [16 x i8], align 4
  %v48 = alloca [8 x i8], align 8
  %v49 = alloca [1 x i8], align 1
  %v50 = alloca [8 x i8], align 8
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca i32, align 4
  %v53 = alloca [16 x i8], align 8
  %v54 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 16, i1 false)
  store i32 4, ptr %v47, align 4
  %t0 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v47, i64 8
  store i32 6, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v47, i64 12
  store i32 7, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 8, i1 false)
  store ptr %v47, ptr %v48, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v49, i8 0, i64 1, i1 false)
  store i8 97, ptr %v49, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 8, i1 false)
  store ptr %v49, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 4, i1 false)
  store i32 8, ptr %v51, align 4
  store i32 0, ptr %v52, align 4
  %t3 = call ptr @"??0Result@?$Manager@ULoop@@@@QEAA@AEAULoop@@H@Z"(ptr %v53, ptr %v51, i32 3)
  call void @"?mark@Result@?$Manager@ULoop@@@@QEAAXXZ"(ptr %v53)
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 8, i1 false)
  store ptr %v53, ptr %v54, align 8
  %t4 = call i32 @"?kind@?$Manager@ULoop@@@@QEAAHXZ"(ptr %v54)
  store i32 %t4, ptr %v52, align 4
  call void @"??1Result@?$Manager@ULoop@@@@QEAA@XZ"(ptr %v53)
  %t5 = load i32, ptr %v52, align 4
  %t6 = call i32 @"?kind@?$Manager@H@@QEAAHXZ"(ptr %v48)
  %t7 = mul nsw i32 100, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?kind@?$Manager@D@@QEAAHXZ"(ptr %v50)
  %t10 = mul nsw i32 1000, %t9
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v51, align 4
  %t13 = mul nsw i32 10000, %t12
  %t14 = add nsw i32 %t11, %t13
  %t15 = add i64 16, 1
  %t16 = trunc i64 %t15 to i32
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0Result@?$Manager@ULoop@@@@QEAA@AEAULoop@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v41, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 12
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Result@?$Manager@ULoop@@@@QEAA@AEAULoop@@H@Z" = comdat any

define linkonce_odr dso_local void @"?mark@Result@?$Manager@ULoop@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  ret void
}

$"?mark@Result@?$Manager@ULoop@@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?kind@?$Manager@ULoop@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?own@Result@?$Manager@ULoop@@@@QEAAHXZ"(ptr %t1)
  %t3 = add nsw i32 3, %t2
  ret i32 %t3
}

$"?kind@?$Manager@ULoop@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Result@?$Manager@ULoop@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store i32 50, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Result@?$Manager@ULoop@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?kind@?$Manager@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?own@Result@?$Manager@H@@QEAAHXZ"(ptr %t1)
  %t3 = add nsw i32 2, %t2
  ret i32 %t3
}

$"?kind@?$Manager@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?kind@?$Manager@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?own@Result@?$Manager@D@@QEAAHXZ"(ptr %t1)
  %t3 = add nsw i32 1, %t2
  ret i32 %t3
}

$"?kind@?$Manager@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@Result@?$Manager@ULoop@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 12
  %t9 = load i8, ptr %t8, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

$"?own@Result@?$Manager@ULoop@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@Result@?$Manager@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?own@Result@?$Manager@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@Result@?$Manager@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?own@Result@?$Manager@D@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

