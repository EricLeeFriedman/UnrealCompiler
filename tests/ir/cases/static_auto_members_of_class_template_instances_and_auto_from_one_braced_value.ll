target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?take@@YA_KAEB_K@Z"(ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %v52 = alloca [8 x i8], align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [16 x i8], align 8
  %v55 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v52, i8 0, i64 8, i1 false)
  %t0 = sext i32 5 to i64
  store i64 %t0, ptr %v52, align 8
  store i32 7, ptr %v53, align 4
  store i32 7, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 8, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 9, ptr %t2, align 4
  store ptr %m0, ptr %v54, align 8
  %t3 = getelementptr inbounds i8, ptr %v54, i64 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 12
  store ptr %t4, ptr %t3, align 8
  %t5 = call i64 @"?find@?$Str@DU?$Alloc@D@@@@QEBA_KD_K@Z"(ptr %v52, i8 97, i64 18446744073709551615)
  %t6 = sext i32 102 to i64
  %t7 = icmp eq i64 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t8, ptr %v55, align 4
  %t9 = xor i64 0, -1
  %t10 = icmp eq i64 18446744073709551615, %t9
  br i1 %t10, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t11 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t12 = load i32, ptr %v55, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v55, align 4
  %t14 = call i64 @"?take@@YA_KAEB_K@Z"(ptr @"?npos@?$Str@FU?$Alloc@F@@@@2_KB")
  %t15 = xor i64 0, -1
  %t16 = icmp eq i64 %t14, %t15
  br i1 %t16, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t17 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t18 = load i32, ptr %v55, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v55, align 4
  %t20 = xor i64 0, -1
  %t21 = sext i32 1 to i64
  %t22 = lshr i64 %t20, %t21
  %t23 = icmp eq i64 9223372036854775807, %t22
  br i1 %t23, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t24 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t25 = load i32, ptr %v55, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v55, align 4
  %t27 = load i32, ptr %v53, align 4
  %t28 = mul nsw i32 %t27, 10000
  %t29 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %v54)
  %t30 = trunc i64 %t29 to i32
  %t31 = mul nsw i32 %t30, 100000
  %t32 = add nsw i32 %t28, %t31
  %t33 = load i32, ptr %v55, align 4
  %t34 = add nsw i32 %t33, %t32
  store i32 %t34, ptr %v55, align 4
  %t35 = load i32, ptr %v55, align 4
  ret i32 %t35
}

define linkonce_odr dso_local i64 @"?find@?$Str@DU?$Alloc@D@@@@QEBA_KD_K@Z"(ptr %this, i8 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i8, align 1
  %v46 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v45, align 1
  store i64 %a1, ptr %v46, align 8
  %t0 = load i64, ptr %v46, align 8
  %t1 = icmp eq i64 %t0, 18446744073709551615
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = load i8, ptr %v45, align 1
  %t5 = sext i8 %t4 to i64
  %t6 = add i64 %t3, %t5
  br label %L3
L2:
  %t7 = load i64, ptr %v46, align 8
  br label %L3
L3:
  %t8 = phi i64 [ %t6, %L1 ], [ %t7, %L2 ]
  ret i64 %t8
}

$"?find@?$Str@DU?$Alloc@D@@@@QEBA_KD_K@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

$"?npos@?$Str@FU?$Alloc@F@@@@2_KB" = comdat any

@"?npos@?$Str@FU?$Alloc@F@@@@2_KB" = linkonce_odr dso_local constant i64 18446744073709551615, comdat, align 8

