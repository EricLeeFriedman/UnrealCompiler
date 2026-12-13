target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [40 x i8], align 8
  %m14 = alloca [16 x i8], align 8
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.0)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %t1, ptr @.str.1)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 16
  %t4 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %t3, ptr @.str.2)
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0Arr@@QEAA@V?$initializer_list@UStr@@@std@@@Z"(ptr %v55, ptr %m2)
  store i32 1, ptr %m4, align 4
  %t7 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %m4, i64 8
  store i32 3, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %m4, i64 12
  store i32 4, ptr %t9, align 4
  store ptr %m4, ptr %m3, align 8
  %t10 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 4, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t11 = call ptr @"??0Ints@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v56, ptr %m5)
  %t12 = call ptr @"??0Pair@@QEAA@HH@Z"(ptr %m7, i32 1, i32 2)
  store ptr %m7, ptr %m6, align 8
  %t13 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 1, ptr %t13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t14 = call ptr @"??0Pairs@@QEAA@V?$initializer_list@UPair@@@std@@@Z"(ptr %v57, ptr %m8)
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  %t15 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m10, ptr @.str.3)
  %t16 = getelementptr inbounds i8, ptr %m10, i64 8
  %t17 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %t16, ptr @.str.4)
  store ptr %m10, ptr %m9, align 8
  %t18 = getelementptr inbounds i8, ptr %m9, i64 8
  store i64 2, ptr %t18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t19 = call ptr @"??0Arr@@QEAA@V?$initializer_list@UStr@@@std@@@Z"(ptr %v58, ptr %m11)
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  %t20 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m13, ptr @.str.5)
  %t21 = getelementptr inbounds i8, ptr %m13, i64 8
  %t22 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %t21, ptr @.str.6)
  %t23 = getelementptr inbounds i8, ptr %m13, i64 16
  %t24 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %t23, ptr @.str.7)
  %t25 = getelementptr inbounds i8, ptr %m13, i64 24
  %t26 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %t25, ptr @.str.8)
  %t27 = getelementptr inbounds i8, ptr %m13, i64 32
  %t28 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %t27, ptr @.str.9)
  store ptr %m13, ptr %m12, align 8
  %t29 = getelementptr inbounds i8, ptr %m12, i64 8
  store i64 5, ptr %t29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %m12, i64 16, i1 false)
  %t30 = call ptr @"??0Arr@@QEAA@V?$initializer_list@UStr@@@std@@@Z"(ptr %v59, ptr %m14)
  %t31 = load i32, ptr %v55, align 4
  %t32 = mul nsw i32 %t31, 10000
  %t33 = load i32, ptr %v56, align 4
  %t34 = mul nsw i32 %t33, 1000
  %t35 = add nsw i32 %t32, %t34
  %t36 = load i32, ptr %v57, align 4
  %t37 = mul nsw i32 %t36, 100
  %t38 = add nsw i32 %t35, %t37
  %t39 = load i32, ptr %v58, align 4
  %t40 = mul nsw i32 %t39, 10
  %t41 = add nsw i32 %t38, %t40
  %t42 = load i32, ptr %v59, align 4
  %t43 = add nsw i32 %t41, %t42
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Arr@@QEAA@V?$initializer_list@UStr@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call i64 @"?size@?$initializer_list@UStr@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Arr@@QEAA@V?$initializer_list@UStr@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ints@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Ints@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pair@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v42, align 4
  %t3 = load i32, ptr %v43, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Pair@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pairs@@QEAA@V?$initializer_list@UPair@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = call i64 @"?size@?$initializer_list@UPair@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Pairs@@QEAA@V?$initializer_list@UPair@@@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UStr@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UStr@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UPair@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UPair@@@std@@QEBA_KXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"One\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"Two\00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"Three\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"One\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"Two\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"One\00", align 1

@.str.6 = private unnamed_addr constant [4 x i8] c"Two\00", align 1

@.str.7 = private unnamed_addr constant [6 x i8] c"Three\00", align 1

@.str.8 = private unnamed_addr constant [5 x i8] c"Four\00", align 1

@.str.9 = private unnamed_addr constant [5 x i8] c"Five\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

