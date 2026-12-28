target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?width_of@@YAHAEBUStream@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call i32 @"?get@Root@@QEBAHXZ"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"?width_of_both@@YAHAEAUBoth@@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call i32 @"?get@Root@@QEBAHXZ"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"?peek_of@@YAHPEAUDeep@@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call i32 @"?peek@Inner@@QEBAHXZ"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"?good@@YAHAEBUStream@@@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call zeroext i1 @"??BRoot@@QEBA_NXZ"(ptr %t5)
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca [64 x i8], align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v48, i8 0, i64 64, i1 false)
  store ptr @"static.47.0", ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr %v48, ptr %v49, i64 8, i1 false)
  store i32 2, ptr %v50, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v50, align 4
  %t1 = icmp slt i32 %t0, 16
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v50, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v51, align 4
  %t5 = load i32, ptr %v50, align 4
  %t6 = mul nsw i32 %t5, 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %v48, i64 %t7
  call void @llvm.memcpy.p0.p0.i64(ptr %t8, ptr %v51, i64 4, i1 false)
  br label %L3
L3:
  %t9 = load i32, ptr %v50, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v50, align 4
  br label %L1
L4:
  %t11 = call i32 @"?width_of@@YAHAEBUStream@@@Z"(ptr %v48)
  store i32 %t11, ptr %v52, align 4
  %t12 = call i32 @"?width_of_both@@YAHAEAUBoth@@@Z"(ptr %v48)
  %t13 = mul nsw i32 %t12, 100
  %t14 = load i32, ptr %v52, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v52, align 4
  %t16 = call i32 @"?peek_of@@YAHPEAUDeep@@@Z"(ptr %v48)
  %t17 = mul nsw i32 %t16, 10000
  %t18 = load i32, ptr %v52, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v52, align 4
  %t20 = call i32 @"?good@@YAHAEBUStream@@@Z"(ptr %v48)
  %t21 = mul nsw i32 %t20, 1000000
  %t22 = load i32, ptr %v52, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v52, align 4
  %t24 = load i32, ptr %v52, align 4
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"?get@Root@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Root@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?peek@Inner@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?peek@Inner@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BRoot@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 4
  ret i1 %t2
}

$"??BRoot@@QEBA_NXZ" = comdat any

@"static.47.0" = internal constant [16 x i8] c"\00\00\00\00\08\00\00\00\10\00\00\00\18\00\00\00", align 16

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

