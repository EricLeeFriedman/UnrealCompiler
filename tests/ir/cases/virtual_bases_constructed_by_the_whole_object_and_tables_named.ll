target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_seen@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?pick@@YAHPEAUBase@@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2)
  br label %L3
L2:
  %t7 = sub nsw i32 0, 1
  br label %L3
L3:
  %t8 = phi i32 [ %t6, %L1 ], [ %t7, %L2 ]
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v43 = alloca i32, align 4
  %v44 = alloca [72 x i8], align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca [72 x i8], align 8
  %v48 = alloca [40 x i8], align 8
  store i32 0, ptr %v43, align 4
  %t0 = call ptr @"??0Both@@QEAA@XZ"(ptr %v44, i32 1)
  %t1 = load ptr, ptr %v44, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %v44)
  %t5 = getelementptr inbounds i8, ptr %v44, i64 24
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 0
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %t5)
  %t10 = add nsw i32 %t4, %t9
  %t11 = getelementptr inbounds i8, ptr %v44, i64 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t11, i64 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t10, %t19
  %t21 = getelementptr inbounds i8, ptr %v44, i64 48
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10000
  %t24 = add nsw i32 %t20, %t23
  %t25 = load i32, ptr %v43, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v43, align 4
  store ptr %v44, ptr %v45, align 8
  %t27 = load ptr, ptr %v45, align 8
  %t28 = load ptr, ptr %t27, align 8
  %t29 = getelementptr inbounds ptr, ptr %t28, i64 0
  %t30 = load ptr, ptr %t29, align 8
  %t31 = call i32 %t30(ptr %t27)
  %t32 = mul nsw i32 %t31, 100000
  %t33 = load i32, ptr %v43, align 4
  %t34 = add nsw i32 %t33, %t32
  store i32 %t34, ptr %v43, align 4
  store ptr null, ptr %m0, align 8
  %t35 = icmp eq ptr %v44, null
  br i1 %t35, label %L2, label %L1
L1:
  %t36 = getelementptr inbounds i8, ptr %v44, i64 8
  %t37 = load ptr, ptr %t36, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 4
  %t39 = load i32, ptr %t38, align 4
  %t40 = sext i32 %t39 to i64
  %t41 = getelementptr inbounds i8, ptr %t36, i64 %t40
  store ptr %t41, ptr %m0, align 8
  br label %L2
L2:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = call i32 @"?pick@@YAHPEAUBase@@@Z"(ptr %t42)
  %t44 = mul nsw i32 %t43, 1000000
  %t45 = load i32, ptr %v43, align 4
  %t46 = add nsw i32 %t45, %t44
  store i32 %t46, ptr %v43, align 4
  store ptr null, ptr %v46, align 8
  %t47 = load ptr, ptr %v46, align 8
  store ptr null, ptr %m1, align 8
  %t48 = icmp eq ptr %t47, null
  br i1 %t48, label %L4, label %L3
L3:
  %t49 = getelementptr inbounds i8, ptr %t47, i64 8
  %t50 = load ptr, ptr %t49, align 8
  %t51 = getelementptr inbounds i8, ptr %t50, i64 4
  %t52 = load i32, ptr %t51, align 4
  %t53 = sext i32 %t52 to i64
  %t54 = getelementptr inbounds i8, ptr %t49, i64 %t53
  store ptr %t54, ptr %m1, align 8
  br label %L4
L4:
  %t55 = load ptr, ptr %m1, align 8
  %t56 = call i32 @"?pick@@YAHPEAUBase@@@Z"(ptr %t55)
  %t57 = add nsw i32 %t56, 1
  %t58 = load i32, ptr %v43, align 4
  %t59 = add nsw i32 %t58, %t57
  store i32 %t59, ptr %v43, align 4
  %t60 = getelementptr inbounds i8, ptr %v44, i64 24
  %t61 = getelementptr inbounds i8, ptr %v44, i64 56
  call void @"??1Base@@UEAA@XZ"(ptr %t61)
  %t62 = call ptr @"??0Deeper@@QEAA@XZ"(ptr %v47, i32 1)
  %t63 = getelementptr inbounds i8, ptr %v47, i64 8
  %t64 = load ptr, ptr %t63, align 8
  %t65 = getelementptr inbounds i8, ptr %t64, i64 4
  %t66 = load i32, ptr %t65, align 4
  %t67 = sext i32 %t66 to i64
  %t68 = getelementptr inbounds i8, ptr %t63, i64 %t67
  %t69 = getelementptr inbounds i8, ptr %t68, i64 8
  %t70 = load i32, ptr %t69, align 4
  %t71 = mul nsw i32 %t70, 3
  %t72 = load i32, ptr %v43, align 4
  %t73 = add nsw i32 %t72, %t71
  store i32 %t73, ptr %v43, align 4
  %t74 = call ptr @"??0Left@ns@@QEAA@XZ"(ptr %v48, i32 1)
  %t75 = load ptr, ptr %v48, align 8
  %t76 = getelementptr inbounds ptr, ptr %t75, i64 0
  %t77 = load ptr, ptr %t76, align 8
  %t78 = call i32 %t77(ptr %v48)
  %t79 = load i32, ptr %v43, align 4
  %t80 = add nsw i32 %t79, %t78
  store i32 %t80, ptr %v43, align 4
  %t81 = getelementptr inbounds i8, ptr %v48, i64 24
  call void @"??1Base@@UEAA@XZ"(ptr %t81)
  %t82 = getelementptr inbounds i8, ptr %v47, i64 24
  %t83 = getelementptr inbounds i8, ptr %v47, i64 56
  call void @"??1Base@@UEAA@XZ"(ptr %t83)
  %t84 = load i32, ptr %v43, align 4
  %t85 = load i32, ptr @"?g_seen@@3HA", align 4
  %t86 = add nsw i32 %t84, %t85
  ret i32 %t86
}

define linkonce_odr dso_local ptr @"??0Both@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8Both@@7BLeft@ns@@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 32
  store ptr @"??_8Both@@7B?$Right@H@ns@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 56
  %t5 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t4, i32 5)
  br label %L2
L2:
  %t6 = call ptr @"??0Left@ns@@QEAA@XZ"(ptr %t0, i32 0)
  %t7 = getelementptr inbounds i8, ptr %t0, i64 24
  %t8 = call ptr @"??0?$Right@H@ns@@QEAA@XZ"(ptr %t7, i32 0)
  store ptr @"??_7Both@@6BLeft@ns@@@", ptr %t0, align 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_7Both@@6B?$Right@H@ns@@@", ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %t0, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t10, i64 %t14
  store ptr @"??_7Both@@6BBase@@@", ptr %t15, align 8
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 48
  store i32 3, ptr %t17, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

$"??0Both@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?g_seen@@3HA", align 4
  %t2 = add nsw i32 %t1, 1000
  store i32 %t2, ptr @"?g_seen@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Deeper@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8Deeper@@7BLeft@ns@@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 32
  store ptr @"??_8Deeper@@7B?$Right@H@ns@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 56
  %t5 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t4, i32 11)
  br label %L2
L2:
  %t6 = call ptr @"??0Both@@QEAA@XZ"(ptr %t0, i32 0)
  store ptr @"??_7Deeper@@6BLeft@ns@@@", ptr %t0, align 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_7Deeper@@6B?$Right@H@ns@@@", ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %t0, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  store ptr @"??_7Deeper@@6BBase@@@", ptr %t13, align 8
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0Deeper@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Left@ns@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8Left@ns@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  %t4 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t3, i32 7)
  br label %L2
L2:
  store ptr @"??_7Left@ns@@6B01@@", ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t0, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  store ptr @"??_7Left@ns@@6BBase@@@", ptr %t10, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 16
  store i32 1, ptr %t12, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0Left@ns@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v15, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load i32, ptr %v15, align 4
  %t5 = load i32, ptr @"?g_seen@@3HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?g_seen@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Base@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Right@H@ns@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8?$Right@H@ns@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  %t4 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t3, i32 9)
  br label %L2
L2:
  store ptr @"??_7?$Right@H@ns@@6B01@@", ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t0, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  store ptr @"??_7?$Right@H@ns@@6BBase@@@", ptr %t10, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 16
  store i32 2, ptr %t12, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0?$Right@H@ns@@QEAA@XZ" = comdat any

@"??_7Both@@6BLeft@ns@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?left@Both@@UEAAHXZ"], comdat, align 8

$"??_7Both@@6BLeft@ns@@@" = comdat any

@"??_7Both@@6B?$Right@H@ns@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?right@?$Right@H@ns@@UEAAHXZ"], comdat, align 8

$"??_7Both@@6B?$Right@H@ns@@@" = comdat any

@"??_7Both@@6BBase@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?get@Base@@UEAAHXZ", ptr @"??_GBoth@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Both@@6BBase@@@" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?get@Base@@UEAAHXZ", ptr @"??_GBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Deeper@@6BLeft@ns@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?left@Both@@UEAAHXZ"], comdat, align 8

$"??_7Deeper@@6BLeft@ns@@@" = comdat any

@"??_7Deeper@@6B?$Right@H@ns@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?right@?$Right@H@ns@@UEAAHXZ"], comdat, align 8

$"??_7Deeper@@6B?$Right@H@ns@@@" = comdat any

@"??_7Deeper@@6BBase@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?get@Base@@UEAAHXZ", ptr @"??_GDeeper@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Deeper@@6BBase@@@" = comdat any

@"??_7Left@ns@@6B01@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?left@Left@ns@@UEAAHXZ"], comdat, align 8

$"??_7Left@ns@@6B01@@" = comdat any

@"??_7Left@ns@@6BBase@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?get@Base@@UEAAHXZ", ptr @"??_GLeft@ns@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Left@ns@@6BBase@@@" = comdat any

@"??_7?$Right@H@ns@@6B01@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?right@?$Right@H@ns@@UEAAHXZ"], comdat, align 8

$"??_7?$Right@H@ns@@6B01@@" = comdat any

@"??_7?$Right@H@ns@@6BBase@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?get@Base@@UEAAHXZ", ptr @"??_G?$Right@H@ns@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$Right@H@ns@@6BBase@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GBoth@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -56
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  %t1 = getelementptr inbounds i8, ptr %start, i64 56
  call void @"??1Base@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 72)
  br label %L2
L2:
  ret ptr %start
}

$"??_GBoth@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDeeper@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -56
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  %t1 = getelementptr inbounds i8, ptr %start, i64 56
  call void @"??1Base@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 72)
  br label %L2
L2:
  ret ptr %start
}

$"??_GDeeper@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GLeft@ns@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1Base@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_GLeft@ns@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Right@H@ns@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1Base@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_G?$Right@H@ns@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?left@Both@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 100
}

$"?left@Both@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?right@?$Right@H@ns@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

$"?right@?$Right@H@ns@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@Base@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?left@Left@ns@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t2, %t11
  ret i32 %t12
}

$"?left@Left@ns@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8Both@@7BLeft@ns@@@" = comdat any

@"??_8Both@@7BLeft@ns@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 48], comdat, align 4

$"??_8Both@@7B?$Right@H@ns@@@" = comdat any

@"??_8Both@@7B?$Right@H@ns@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 24], comdat, align 4

$"??_8Deeper@@7BLeft@ns@@@" = comdat any

@"??_8Deeper@@7BLeft@ns@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 48], comdat, align 4

$"??_8Deeper@@7B?$Right@H@ns@@@" = comdat any

@"??_8Deeper@@7B?$Right@H@ns@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 24], comdat, align 4

$"??_8Left@ns@@7B@" = comdat any

@"??_8Left@ns@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

$"??_8?$Right@H@ns@@7B@" = comdat any

@"??_8?$Right@H@ns@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

