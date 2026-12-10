target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHAEAUA@@_N@Z"(ptr %a0, i1 zeroext %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i8, align 1
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load i8, ptr %v27, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 4, %L1 ], [ -1, %L2 ]
  store i32 %t3, ptr %v29, align 4
  %t4 = load i8, ptr %v27, align 1
  %t5 = trunc i8 %t4 to i1
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ -1, %L4 ], [ 0, %L5 ]
  store i32 %t6, ptr %v30, align 4
  %t7 = load i32, ptr %v29, align 4
  %t8 = icmp ne i32 %t7, -1
  br i1 %t8, label %L7, label %L8
L7:
  %t9 = load ptr, ptr %v26, align 8
  %t10 = load i32, ptr %v29, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  br label %L9
L8:
  %t14 = sub nsw i32 0, 1
  br label %L9
L9:
  %t15 = phi i32 [ %t13, %L7 ], [ %t14, %L8 ]
  %t16 = load i32, ptr %v30, align 4
  %t17 = icmp ne i32 %t16, -1
  br i1 %t17, label %L10, label %L11
L10:
  %t18 = load ptr, ptr %v26, align 8
  %t19 = load i32, ptr %v30, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  br label %L12
L11:
  %t23 = sub nsw i32 0, 10
  br label %L12
L12:
  %t24 = phi i32 [ %t22, %L10 ], [ %t23, %L11 ]
  %t25 = add nsw i32 %t15, %t24
  ret i32 %t25
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [8 x i8], align 4
  %v33 = alloca [8 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  store i32 3, ptr %v32, align 4
  %t0 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  store i32 0, ptr %v33, align 4
  %t1 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 5, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 0, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 2, ptr %v35, align 4
  store i32 0, ptr %v36, align 4
  %t2 = call ptr @"??BA@@QEBAP80@EBAXXZXZ"(ptr %v32)
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v36, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v36, align 4
  br label %L2
L2:
  %t6 = call ptr @"??BA@@QEBAP80@EBAXXZXZ"(ptr %v33)
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = load i32, ptr %v36, align 4
  %t9 = add nsw i32 %t8, 2
  store i32 %t9, ptr %v36, align 4
  br label %L4
L4:
  %t10 = call zeroext i1 @"??7A@@QEBA_NXZ"(ptr %v33)
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = load i32, ptr %v36, align 4
  %t12 = add nsw i32 %t11, 4
  store i32 %t12, ptr %v36, align 4
  br label %L6
L6:
  %t13 = call ptr @"??BB@@QEBAP80@EBA_NXZXZ"(ptr %v34)
  %t14 = icmp ne ptr %t13, null
  br i1 %t14, label %L7, label %L8
L7:
  %t15 = load i32, ptr %v36, align 4
  %t16 = add nsw i32 %t15, 8
  store i32 %t16, ptr %v36, align 4
  br label %L8
L8:
  %t17 = call ptr @"??BB@@QEBAP80@EBA_NXZXZ"(ptr %v35)
  %t18 = icmp ne ptr %t17, null
  br i1 %t18, label %L9, label %L10
L9:
  %t19 = load i32, ptr %v36, align 4
  %t20 = add nsw i32 %t19, 16
  store i32 %t20, ptr %v36, align 4
  br label %L10
L10:
  %t21 = load i32, ptr %v36, align 4
  %t22 = call i32 @"?pick@@YAHAEAUA@@_N@Z"(ptr %v32, i1 zeroext true)
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"?pick@@YAHAEAUA@@_N@Z"(ptr %v33, i1 zeroext false)
  %t26 = mul nsw i32 %t25, 1000
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??BA@@QEBAP80@EBAXXZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ @"?fn@A@@QEBAXXZ", %L1 ], [ null, %L2 ]
  ret ptr %t3
}

$"??BA@@QEBAP80@EBAXXZXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??7A@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??7A@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@@QEBAP80@EBA_NXZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"?IsError@B@@QEBA_NXZ"(ptr %t0)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ @"?IsError@B@@QEBA_NXZ", %L1 ], [ null, %L2 ]
  ret ptr %t3
}

$"??BB@@QEBAP80@EBA_NXZXZ" = comdat any

define linkonce_odr dso_local void @"?fn@A@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?fn@A@@QEBAXXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsError@B@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"?IsError@B@@QEBA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

