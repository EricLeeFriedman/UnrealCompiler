target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?done@@YAHH@Z"(i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr @"?log_@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v47, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v49, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t4 = load i32, ptr %v49, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v51 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %v51, double 0x4004000000000000)
  %t1 = load i32, ptr %v51, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %m0, double 0x4004000000000000)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v54 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %v54, double 0x4004000000000000)
  %t1 = load i32, ptr %v54, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v56 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %v56, double 0x4004000000000000)
  %t1 = load i32, ptr %v56, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v58 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %v58, double 0x4004000000000000)
  %t1 = load i32, ptr %v58, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %v60 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %v60, double 0x4004000000000000)
  %t1 = load i32, ptr %v60, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %v62 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %v62, double 0x4004000000000000)
  %t1 = load i32, ptr %v62, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %v64 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %v64, double 0x4004000000000000)
  %t1 = load i32, ptr %v64, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %v66 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %v66, double 0x4004000000000000)
  %t1 = load i32, ptr %v66, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %t0, double 0x4004000000000000)
  store ptr %t0, ptr %v68, align 8
  %t2 = load ptr, ptr %v68, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v69, align 4
  %t4 = load ptr, ptr %v68, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t4, i64 4)
  br label %L2
L2:
  %t6 = load i32, ptr %v69, align 4
  %t7 = call i32 @"?done@@YAHH@Z"(i32 %t6)
  ret i32 %t7
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %m0, double 0x4004000000000000)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v72 = alloca ptr, align 8
  %t0 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %m0, double 0x4004000000000000)
  store ptr %m0, ptr %v72, align 8
  %t1 = load ptr, ptr %v72, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?done@@YAHH@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %v74 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0A2@@QEAA@ZZ"(ptr %v74, double 0x4004000000000000)
  %t1 = load i32, ptr %v74, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %v76 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0A2@@QEAA@ZZ"(ptr %v76, double 0x4004000000000000)
  %t1 = load i32, ptr %v76, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %v78 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0A2@@QEAA@ZZ"(ptr %v78, double 0x4004000000000000)
  %t1 = load i32, ptr %v78, align 4
  %t2 = call i32 @"?done@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %v80 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call ptr (ptr, ...) @"??0A2@@QEAA@ZZ"(ptr %t0, double 0x4004000000000000)
  store ptr %t0, ptr %v80, align 8
  %t2 = load ptr, ptr %v80, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v81, align 4
  %t4 = load ptr, ptr %v80, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t4, i64 4)
  br label %L2
L2:
  %t6 = load i32, ptr %v81, align 4
  %t7 = call i32 @"?done@@YAHH@Z"(i32 %t6)
  ret i32 %t7
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  %v88 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0H@@QEAA@XZ"(ptr %v88)
  %t1 = load i32, ptr %v88, align 4
  %t2 = getelementptr inbounds i8, ptr %v88, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"?done@@YAHH@Z"(i32 %t5)
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v90 = alloca i32, align 4
  store i32 0, ptr %v90, align 4
  %t0 = load i32, ptr %v90, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v90, align 4
  %t4 = load i32, ptr %v90, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v90, align 4
  %t8 = load i32, ptr %v90, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v90, align 4
  %t12 = load i32, ptr %v90, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v90, align 4
  %t16 = load i32, ptr %v90, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v90, align 4
  %t20 = load i32, ptr %v90, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v90, align 4
  %t24 = load i32, ptr %v90, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v90, align 4
  %t28 = load i32, ptr %v90, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v90, align 4
  %t32 = load i32, ptr %v90, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v90, align 4
  %t36 = load i32, ptr %v90, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v90, align 4
  %t40 = load i32, ptr %v90, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v90, align 4
  %t44 = load i32, ptr %v90, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_12@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v90, align 4
  %t48 = load i32, ptr %v90, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_13@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v90, align 4
  %t52 = load i32, ptr %v90, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_14@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v90, align 4
  %t56 = load i32, ptr %v90, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_15@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v90, align 4
  %t60 = load i32, ptr %v90, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_16@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v90, align 4
  %t64 = load i32, ptr %v90, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_17@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v90, align 4
  %t68 = load i32, ptr %v90, align 4
  %t69 = and i32 %t68, 2147483647
  ret i32 %t69
}

define linkonce_odr dso_local ptr @"??0B0@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr @"?log_@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 3
  store i32 %t4, ptr @"?log_@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B0@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0A2@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load i32, ptr @"?log_@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 3
  store i32 %t4, ptr @"?log_@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A2@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %t1, double 0x4004000000000000)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr (ptr, ...) @"??0B0@@QEAA@ZZ"(ptr %t3, double 0x3FF8000000000000)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0H@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

