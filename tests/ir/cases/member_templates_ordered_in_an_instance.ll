target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?holds@@YAHXZ"() {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t2 = add nsw i32 %t0, %t1
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t3 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t4 = add nsw i32 %t2, %t3
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t5 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v55 = alloca [8 x i8], align 8
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca [8 x i8], align 8
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 8, i1 false)
  store ptr @.str.0, ptr %v55, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 8, i1 false)
  store ptr null, ptr %v56, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 8, i1 false)
  store ptr @.str.1, ptr %v57, align 8
  store i32 5, ptr %v58, align 4
  store i32 6, ptr %v59, align 4
  %t0 = call i32 @"?holds@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100000000
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v56, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  %t3 = call i32 @"??$eq@F@?$View@D@@QEBAHU?$View@F@@H@Z"(ptr %v55, i64 %t2, i32 10)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$eq@UText@@@?$View@D@@QEBAHAEBUText@@H@Z"(ptr %v55, ptr %v57, i32 20)
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$eq@D@?$View@D@@QEBAHPEBDH@Z"(ptr %v55, ptr @.str.2, i32 30)
  %t9 = mul nsw i32 %t8, 5
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v58, align 4
  %t12 = call i32 @"??$pick@H@?$View@D@@QEBAHH@Z"(ptr %v55, i32 %t11)
  %t13 = mul nsw i32 %t12, 100000
  %t14 = add nsw i32 %t10, %t13
  %t15 = call i32 @"??$pick@H@?$View@D@@QEBAHPEAH@Z"(ptr %v55, ptr %v58)
  %t16 = mul nsw i32 %t15, 1000000
  %t17 = add nsw i32 %t14, %t16
  %t18 = call i32 @"??$pick@H@?$View@D@@QEBAHPEBH@Z"(ptr %v55, ptr %v59)
  %t19 = mul nsw i32 %t18, 10000000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$eq@F@?$View@D@@QEBAHU?$View@F@@H@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [8 x i8], align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v27, align 8
  store i32 %a1, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 1, %t0
  %t2 = trunc i64 2 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$eq@F@?$View@D@@QEBAHU?$View@F@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UText@@@?$View@D@@QEBAHAEBUText@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = add nsw i32 100, %t0
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call ptr @"?data@Text@@QEBAPEBDXZ"(ptr %t2)
  %t4 = icmp ne ptr %t3, null
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"??$eq@UText@@@?$View@D@@QEBAHAEBUText@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@D@?$View@D@@QEBAHPEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = add nsw i32 1000, %t0
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$eq@D@?$View@D@@QEBAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@H@?$View@D@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  ret i32 1
}

$"??$pick@H@?$View@D@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@H@?$View@D@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 2
}

$"??$pick@H@?$View@D@@QEBAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@H@?$View@D@@QEBAHPEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  ret i32 3
}

$"??$pick@H@?$View@D@@QEBAHPEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"?data@Text@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?data@Text@@QEBAPEBDXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"t\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"A\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

