target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_log@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?g_log@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca i32, align 4
  %v38 = alloca [56 x i8], align 8
  %v39 = alloca [56 x i8], align 8
  %v40 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store i32 0, ptr %v37, align 4
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v38, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v38, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v38, i64 24
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = getelementptr inbounds i8, ptr %v38, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v37, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v37, align 4
  %t13 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %v39, ptr %v38, i32 1)
  %t14 = load ptr, ptr %v39, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr %v39, i64 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 1000
  %t22 = load i32, ptr %v37, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v37, align 4
  %t24 = call ptr @"??4D@@QEAAAEAU0@AEBU0@@Z"(ptr %v39, ptr %v38)
  %t25 = load ptr, ptr %v39, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 4
  %t27 = load i32, ptr %t26, align 4
  %t28 = sext i32 %t27 to i64
  %t29 = getelementptr inbounds i8, ptr %v39, i64 %t28
  %t30 = getelementptr inbounds i8, ptr %t29, i64 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 10000
  %t33 = load i32, ptr %v37, align 4
  %t34 = add nsw i32 %t33, %t32
  store i32 %t34, ptr %v37, align 4
  %t35 = getelementptr inbounds i8, ptr %v39, i64 16
  %t36 = getelementptr inbounds i8, ptr %t35, i64 16
  call void @"??1C@@UEAA@XZ"(ptr %t36)
  %t37 = getelementptr inbounds i8, ptr %v39, i64 40
  call void @"??1A@@UEAA@XZ"(ptr %t37)
  %t38 = getelementptr inbounds i8, ptr %v38, i64 16
  %t39 = getelementptr inbounds i8, ptr %t38, i64 16
  call void @"??1C@@UEAA@XZ"(ptr %t39)
  %t40 = getelementptr inbounds i8, ptr %v38, i64 40
  call void @"??1A@@UEAA@XZ"(ptr %t40)
  %t41 = load i32, ptr @"?g_log@@3HA", align 4
  store i32 %t41, ptr %v40, align 4
  store i32 0, ptr @"?g_log@@3HA", align 4
  %t42 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 56)
  %t43 = call ptr @"??0D@@QEAA@XZ"(ptr %t42, i32 1)
  store ptr null, ptr %m0, align 8
  %t44 = icmp eq ptr %t42, null
  br i1 %t44, label %L2, label %L1
L1:
  %t45 = load ptr, ptr %t42, align 8
  %t46 = getelementptr inbounds i8, ptr %t45, i64 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = sext i32 %t47 to i64
  %t49 = getelementptr inbounds i8, ptr %t42, i64 %t48
  store ptr %t49, ptr %m0, align 8
  br label %L2
L2:
  %t50 = load ptr, ptr %m0, align 8
  store ptr %t50, ptr %v41, align 8
  %t51 = load ptr, ptr %v41, align 8
  %t52 = load ptr, ptr %t51, align 8
  %t53 = getelementptr inbounds ptr, ptr %t52, i64 1
  %t54 = load ptr, ptr %t53, align 8
  %t55 = call i32 %t54(ptr %t51)
  %t56 = mul nsw i32 %t55, 100000
  %t57 = load i32, ptr %v37, align 4
  %t58 = add nsw i32 %t57, %t56
  store i32 %t58, ptr %v37, align 4
  %t59 = load ptr, ptr %v41, align 8
  %t60 = icmp ne ptr %t59, null
  br i1 %t60, label %L3, label %L4
L3:
  %t61 = load ptr, ptr %t59, align 8
  %t62 = getelementptr inbounds ptr, ptr %t61, i64 0
  %t63 = load ptr, ptr %t62, align 8
  %t64 = call ptr %t63(ptr %t59, i32 1)
  br label %L4
L4:
  %t65 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 32)
  %t66 = call ptr @"??0C@@QEAA@XZ"(ptr %t65, i32 1)
  store ptr %t65, ptr %v42, align 8
  %t67 = load ptr, ptr %v42, align 8
  %t68 = getelementptr inbounds i8, ptr %t67, i64 8
  %t69 = load i32, ptr %t68, align 4
  %t70 = load i32, ptr %v37, align 4
  %t71 = add nsw i32 %t70, %t69
  store i32 %t71, ptr %v37, align 4
  %t72 = load ptr, ptr %v42, align 8
  %t73 = icmp ne ptr %t72, null
  br i1 %t73, label %L5, label %L6
L5:
  %t74 = load ptr, ptr %t72, align 8
  %t75 = getelementptr inbounds i8, ptr %t74, i64 4
  %t76 = load i32, ptr %t75, align 4
  %t77 = sext i32 %t76 to i64
  %t78 = getelementptr inbounds i8, ptr %t72, i64 %t77
  %t79 = load ptr, ptr %t78, align 8
  %t80 = getelementptr inbounds ptr, ptr %t79, i64 0
  %t81 = load ptr, ptr %t80, align 8
  %t82 = call ptr %t81(ptr %t78, i32 1)
  br label %L6
L6:
  %t83 = load i32, ptr %v37, align 4
  %t84 = load i32, ptr %v40, align 4
  %t85 = srem i32 %t84, 1000
  %t86 = add nsw i32 %t83, %t85
  %t87 = load i32, ptr @"?g_log@@3HA", align 4
  %t88 = srem i32 %t87, 7
  %t89 = add nsw i32 %t86, %t88
  ret i32 %t89
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8D@@7BB@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8D@@7BC@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  %t2 = call ptr @"??0A@@QEAA@XZ"(ptr %t1)
  br label %L2
L2:
  %t3 = call ptr @"??0B@@QEAA@XZ"(ptr %this, i32 0)
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  %t5 = call ptr @"??0C@@QEAA@XZ"(ptr %t4, i32 0)
  %t6 = load ptr, ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %this, i64 %t9
  store ptr @"??_7D@@6B@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %this, i64 32
  store i32 4, ptr %t11, align 4
  ret ptr %this
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8D@@7BB@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8D@@7BC@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  %t2 = load ptr, ptr %other, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %other, i64 %t5
  %t7 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t6)
  br label %L2
L2:
  %t8 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 0)
  %t9 = getelementptr inbounds i8, ptr %this, i64 16
  %t10 = getelementptr inbounds i8, ptr %other, i64 16
  %t11 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t9, ptr %t10, i32 0)
  %t12 = load ptr, ptr %this, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %this, i64 %t15
  store ptr @"??_7D@@6B@", ptr %t16, align 8
  %t17 = getelementptr inbounds i8, ptr %this, i64 32
  %t18 = getelementptr inbounds i8, ptr %other, i64 32
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %t17, align 4
  %t20 = load ptr, ptr %this, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = sext i32 %t22 to i64
  %t24 = getelementptr inbounds i8, ptr %this, i64 %t23
  store ptr @"??_7D@@6B@", ptr %t24, align 8
  ret ptr %this
}

$"??0D@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4D@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  %t2 = getelementptr inbounds i8, ptr %other, i64 16
  %t3 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 32
  %t5 = getelementptr inbounds i8, ptr %other, i64 32
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  ret ptr %this
}

$"??4D@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8B@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = call ptr @"??0A@@QEAA@XZ"(ptr %t0)
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7B@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 2, ptr %t7, align 4
  ret ptr %this
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8B@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  %t6 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t5)
  br label %L2
L2:
  %t7 = load ptr, ptr %this, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %this, i64 %t10
  store ptr @"??_7B@@6B@", ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %this, i64 8
  %t13 = getelementptr inbounds i8, ptr %other, i64 8
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %t12, align 4
  %t15 = load ptr, ptr %this, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %this, i64 %t18
  store ptr @"??_7B@@6B@", ptr %t19, align 8
  ret ptr %this
}

$"??0B@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8C@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  %t6 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t5)
  br label %L2
L2:
  %t7 = load ptr, ptr %this, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %this, i64 %t10
  store ptr @"??_7C@@6B@", ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %this, i64 8
  %t13 = getelementptr inbounds i8, ptr %other, i64 8
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %t12, align 4
  %t15 = load ptr, ptr %this, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %this, i64 %t18
  store ptr @"??_7C@@6B@", ptr %t19, align 8
  ret ptr %this
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %this, i64 %t3
  %t5 = load ptr, ptr %other, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %other, i64 %t8
  %t10 = call ptr @"??4A@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %this, i64 8
  %t12 = getelementptr inbounds i8, ptr %other, i64 8
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %t11, align 4
  ret ptr %this
}

$"??4B@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %this, i64 %t3
  %t5 = load ptr, ptr %other, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %other, i64 %t8
  %t10 = call ptr @"??4A@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %this, i64 8
  %t12 = getelementptr inbounds i8, ptr %other, i64 8
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %t11, align 4
  ret ptr %this
}

$"??4C@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1C@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7C@@6B@", ptr %t5, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1A@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8C@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0A@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7C@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 3, ptr %t10, align 4
  call void @"?note@@YAXH@Z"(i32 5)
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  call void @"?note@@YAXH@Z"(i32 1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v18, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t2, align 4
  call void @"?note@@YAXH@Z"(i32 2)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4A@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 5
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 %t3, ptr %t5, align 4
  call void @"?note@@YAXH@Z"(i32 3)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4A@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@WBI@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -24
  %t1 = tail call i32 @"?f@B@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@B@@WBI@EAAHXZ" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GD@@UEAAPEAXI@Z", ptr @"?f@B@@WBI@EAAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z", ptr @"?f@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7C@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GC@@UEAAPEAXI@Z", ptr @"?f@A@@UEAAHXZ"], comdat, align 8

$"??_7C@@6B@" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GA@@UEAAPEAXI@Z", ptr @"?f@A@@UEAAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -40
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  call void @"??1C@@UEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %start, i64 40
  call void @"??1A@@UEAA@XZ"(ptr %t2)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 56)
  br label %L2
L2:
  ret ptr %start
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -16
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GC@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -16
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1C@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GC@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t3, %t11
  ret i32 %t12
}

$"?f@B@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@A@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@A@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

$"??_8D@@7BB@@@" = comdat any

@"??_8D@@7BB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 40], comdat, align 4

$"??_8D@@7BC@@@" = comdat any

@"??_8D@@7BC@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8B@@7B@" = comdat any

@"??_8B@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8C@@7B@" = comdat any

@"??_8C@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

