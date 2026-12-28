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

define dso_local i32 @"?unrelated@@YAHPEAULeft@ns@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = icmp eq ptr %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v48 = alloca i32, align 4
  %v49 = alloca [72 x i8], align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca [72 x i8], align 8
  %v53 = alloca [40 x i8], align 8
  store i32 0, ptr %v48, align 4
  %t0 = call ptr @"??0Both@@QEAA@XZ"(ptr %v49, i32 1)
  %t1 = call i32 @"?left@Both@@UEAAHXZ"(ptr %v49)
  %t2 = getelementptr inbounds i8, ptr %v49, i64 24
  %t3 = call i32 @"?right@?$Right@H@ns@@UEAAHXZ"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = getelementptr inbounds i8, ptr %v49, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t4, %t13
  %t15 = getelementptr inbounds i8, ptr %v49, i64 48
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t14, %t17
  %t19 = load i32, ptr %v48, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v48, align 4
  store ptr %v49, ptr %v50, align 8
  %t21 = load ptr, ptr %v50, align 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds ptr, ptr %t22, i64 0
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call i32 %t24(ptr %t21)
  %t26 = mul nsw i32 %t25, 100000
  %t27 = load i32, ptr %v48, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v48, align 4
  store ptr null, ptr %m0, align 8
  %t29 = icmp eq ptr %v49, null
  br i1 %t29, label %L2, label %L1
L1:
  %t30 = getelementptr inbounds i8, ptr %v49, i64 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = getelementptr inbounds i8, ptr %t30, i64 %t34
  store ptr %t35, ptr %m0, align 8
  br label %L2
L2:
  %t36 = load ptr, ptr %m0, align 8
  %t37 = call i32 @"?pick@@YAHPEAUBase@@@Z"(ptr %t36)
  %t38 = mul nsw i32 %t37, 1000000
  %t39 = load i32, ptr %v48, align 4
  %t40 = add nsw i32 %t39, %t38
  store i32 %t40, ptr %v48, align 4
  store ptr null, ptr %v51, align 8
  %t41 = load ptr, ptr %v51, align 8
  store ptr null, ptr %m1, align 8
  %t42 = icmp eq ptr %t41, null
  br i1 %t42, label %L4, label %L3
L3:
  %t43 = getelementptr inbounds i8, ptr %t41, i64 8
  %t44 = load ptr, ptr %t43, align 8
  %t45 = getelementptr inbounds i8, ptr %t44, i64 4
  %t46 = load i32, ptr %t45, align 4
  %t47 = sext i32 %t46 to i64
  %t48 = getelementptr inbounds i8, ptr %t43, i64 %t47
  store ptr %t48, ptr %m1, align 8
  br label %L4
L4:
  %t49 = load ptr, ptr %m1, align 8
  %t50 = call i32 @"?pick@@YAHPEAUBase@@@Z"(ptr %t49)
  %t51 = add nsw i32 %t50, 1
  %t52 = load i32, ptr %v48, align 4
  %t53 = add nsw i32 %t52, %t51
  store i32 %t53, ptr %v48, align 4
  %t54 = load ptr, ptr %v50, align 8
  %t55 = call i32 @"?unrelated@@YAHPEAULeft@ns@@@Z"(ptr %t54)
  %t56 = mul nsw i32 %t55, 7
  %t57 = load i32, ptr %v48, align 4
  %t58 = add nsw i32 %t57, %t56
  store i32 %t58, ptr %v48, align 4
  %t59 = getelementptr inbounds i8, ptr %v49, i64 24
  %t60 = getelementptr inbounds i8, ptr %v49, i64 56
  call void @"??1Base@@UEAA@XZ"(ptr %t60)
  %t61 = call ptr @"??0Deeper@@QEAA@XZ"(ptr %v52, i32 1)
  %t62 = getelementptr inbounds i8, ptr %v52, i64 8
  %t63 = load ptr, ptr %t62, align 8
  %t64 = getelementptr inbounds i8, ptr %t63, i64 4
  %t65 = load i32, ptr %t64, align 4
  %t66 = sext i32 %t65 to i64
  %t67 = getelementptr inbounds i8, ptr %t62, i64 %t66
  %t68 = getelementptr inbounds i8, ptr %t67, i64 8
  %t69 = load i32, ptr %t68, align 4
  %t70 = mul nsw i32 %t69, 3
  %t71 = load i32, ptr %v48, align 4
  %t72 = add nsw i32 %t71, %t70
  store i32 %t72, ptr %v48, align 4
  %t73 = call ptr @"??0Left@ns@@QEAA@XZ"(ptr %v53, i32 1)
  %t74 = call i32 @"?left@Left@ns@@UEAAHXZ"(ptr %v53)
  %t75 = load i32, ptr %v48, align 4
  %t76 = add nsw i32 %t75, %t74
  store i32 %t76, ptr %v48, align 4
  %t77 = getelementptr inbounds i8, ptr %v53, i64 24
  call void @"??1Base@@UEAA@XZ"(ptr %t77)
  %t78 = getelementptr inbounds i8, ptr %v52, i64 24
  %t79 = getelementptr inbounds i8, ptr %v52, i64 56
  call void @"??1Base@@UEAA@XZ"(ptr %t79)
  %t80 = load i32, ptr %v48, align 4
  %t81 = load i32, ptr @"?g_seen@@3HA", align 4
  %t82 = add nsw i32 %t80, %t81
  ret i32 %t82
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
  %start = getelementptr i8, ptr %this, i64 -56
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
  %start = getelementptr i8, ptr %this, i64 -56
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
  %start = getelementptr i8, ptr %this, i64 -24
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
  %start = getelementptr i8, ptr %this, i64 -24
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

