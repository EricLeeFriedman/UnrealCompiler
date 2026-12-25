target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  ret i32 8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca [2 x i8], align 1
  %v52 = alloca [2 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  %v54 = alloca [1 x i8], align 1
  %v56 = alloca [1 x i8], align 1
  %t0 = getelementptr inbounds i8, ptr %v51, i64 1
  %t1 = getelementptr inbounds i8, ptr %v51, i64 2
  %t2 = getelementptr inbounds i8, ptr %v52, i64 1
  %t3 = getelementptr inbounds i8, ptr %v52, i64 2
  %t4 = getelementptr inbounds i8, ptr %v51, i64 1
  %t5 = sext i8 99 to i32
  %t6 = call i32 @"??RA@@QEBAHH@Z"(ptr %t4, i32 %t5)
  %t7 = icmp ne i32 %t6, 1
  br i1 %t7, label %L2, label %L1
L1:
  %t8 = getelementptr inbounds i8, ptr %v51, i64 2
  %t9 = call i32 @"??RB@@QEBAHPEBD@Z"(ptr %t8, ptr @.str.0)
  %t10 = icmp ne i32 %t9, 2
  br label %L2
L2:
  %t11 = phi i1 [ true, %L0 ], [ %t10, %L1 ]
  br i1 %t11, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t12 = getelementptr inbounds i8, ptr %v51, i64 1
  %t13 = sext i8 99 to i32
  %t14 = call i32 @"?f@A@@QEBAHH@Z"(ptr %t12, i32 %t13)
  %t15 = icmp ne i32 %t14, 5
  br i1 %t15, label %L6, label %L5
L5:
  %t16 = getelementptr inbounds i8, ptr %v51, i64 2
  %t17 = call i32 @"?f@B@@QEBAHPEBD@Z"(ptr %t16, ptr @.str.1)
  %t18 = icmp ne i32 %t17, 6
  br label %L6
L6:
  %t19 = phi i1 [ true, %L4 ], [ %t18, %L5 ]
  br i1 %t19, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t20 = getelementptr inbounds i8, ptr %v52, i64 1
  %t21 = call i32 @"?g@?$Hold@UA@@@@QEBAHPEAUA@@@Z"(ptr %t20, ptr %v53)
  %t22 = icmp ne i32 %t21, 101
  br i1 %t22, label %L9, label %L10
L9:
  ret i32 3
L10:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v54, ptr align 1 %m0, i64 1, i1 false)
  %t23 = getelementptr inbounds i8, ptr %v56, i64 1
  %t24 = getelementptr inbounds i8, ptr %v56, i64 1
  %t25 = sext i8 99 to i32
  %t26 = call i32 @"??RA@@QEBAHH@Z"(ptr %t24, i32 %t25)
  %t27 = icmp eq i32 %t26, 1
  br i1 %t27, label %L11, label %L12
L11:
  br label %L13
L12:
  br label %L13
L13:
  %t28 = phi i32 [ 0, %L11 ], [ 4, %L12 ]
  ret i32 %t28
}

define linkonce_odr dso_local i32 @"??RA@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  ret i32 1
}

$"??RA@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RB@@QEBAHPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 2
}

$"??RB@@QEBAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@A@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  ret i32 5
}

$"?f@A@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@QEBAHPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 6
}

$"?f@B@@QEBAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$Hold@UA@@@@QEBAHPEAUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = trunc i64 1 to i32
  %t1 = add nsw i32 %t0, 100
  ret i32 %t1
}

$"?g@?$Hold@UA@@@@QEBAHPEAUA@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"c\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"c\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

