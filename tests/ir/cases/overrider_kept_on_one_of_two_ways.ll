target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?asked@@YAHAEAUBase@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v38, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 1
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 %t9(ptr %t6)
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [64 x i8], align 8
  %v42 = alloca [64 x i8], align 8
  %v43 = alloca [64 x i8], align 8
  %v44 = alloca [104 x i8], align 8
  %v45 = alloca ptr, align 8
  %t0 = call ptr @"??0OverFirst@@QEAA@XZ"(ptr %v41, i32 1)
  %t1 = call ptr @"??0PlainFirst@@QEAA@XZ"(ptr %v42, i32 1)
  %t2 = call ptr @"??0Mixed@@QEAA@XZ"(ptr %v43, i32 1)
  %t3 = call ptr @"??0Most@@QEAA@XZ"(ptr %v44, i32 1)
  %t4 = load ptr, ptr %v41, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %v41, i64 %t7
  store ptr %t8, ptr %v45, align 8
  %t9 = load ptr, ptr %v41, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %v41, i64 %t12
  %t14 = call i32 @"?asked@@YAHAEAUBase@@@Z"(ptr %t13)
  %t15 = load ptr, ptr %v42, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %v42, i64 %t18
  %t20 = call i32 @"?asked@@YAHAEAUBase@@@Z"(ptr %t19)
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t14, %t21
  %t23 = load ptr, ptr %v43, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = getelementptr inbounds i8, ptr %v43, i64 %t26
  %t28 = call i32 @"?asked@@YAHAEAUBase@@@Z"(ptr %t27)
  %t29 = load ptr, ptr %v44, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = sext i32 %t31 to i64
  %t33 = getelementptr inbounds i8, ptr %v44, i64 %t32
  %t34 = call i32 @"?asked@@YAHAEAUBase@@@Z"(ptr %t33)
  %t35 = mul nsw i32 %t34, 100
  %t36 = add nsw i32 %t28, %t35
  %t37 = srem i32 %t36, 7919
  %t38 = mul nsw i32 %t37, 10000
  %t39 = add nsw i32 %t22, %t38
  %t40 = load ptr, ptr %v45, align 8
  %t41 = load ptr, ptr %t40, align 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 4
  %t43 = load i32, ptr %t42, align 4
  %t44 = sext i32 %t43 to i64
  %t45 = getelementptr inbounds i8, ptr %t40, i64 %t44
  %t46 = load ptr, ptr %t45, align 8
  %t47 = getelementptr inbounds ptr, ptr %t46, i64 0
  %t48 = load ptr, ptr %t47, align 8
  %t49 = call i32 %t48(ptr %t45)
  %t50 = mul nsw i32 %t49, 100000000
  %t51 = add nsw i32 %t39, %t50
  ret i32 %t51
}

define linkonce_odr dso_local ptr @"??0OverFirst@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8OverFirst@@7BOver@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8OverFirst@@7BPlain@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 48
  store ptr @"??_8OverFirst@@7BMiddle@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_7Base@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %this, i64 48
  %t5 = call ptr @"??0Middle@@QEAA@XZ"(ptr %t4, i32 0)
  br label %L2
L2:
  %t6 = call ptr @"??0Over@@QEAA@XZ"(ptr %this, i32 0)
  %t7 = getelementptr inbounds i8, ptr %this, i64 16
  %t8 = call ptr @"??0Plain@@QEAA@XZ"(ptr %t7, i32 0)
  %t9 = load ptr, ptr %this, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %this, i64 %t12
  store ptr @"??_7OverFirst@@6B@", ptr %t13, align 8
  ret ptr %this
}

$"??0OverFirst@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0PlainFirst@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8PlainFirst@@7BPlain@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8PlainFirst@@7BOver@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 48
  store ptr @"??_8PlainFirst@@7BMiddle@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_7Base@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %this, i64 48
  %t5 = call ptr @"??0Middle@@QEAA@XZ"(ptr %t4, i32 0)
  br label %L2
L2:
  %t6 = call ptr @"??0Plain@@QEAA@XZ"(ptr %this, i32 0)
  %t7 = getelementptr inbounds i8, ptr %this, i64 16
  %t8 = call ptr @"??0Over@@QEAA@XZ"(ptr %t7, i32 0)
  %t9 = load ptr, ptr %this, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %this, i64 %t12
  store ptr @"??_7PlainFirst@@6B@", ptr %t13, align 8
  ret ptr %this
}

$"??0PlainFirst@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mixed@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Mixed@@7BPlain@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_8Mixed@@7BMiddle@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 48
  store ptr @"??_8Mixed@@7BOver@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Base@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %this, i64 32
  %t5 = call ptr @"??0Middle@@QEAA@XZ"(ptr %t4, i32 0)
  %t6 = getelementptr inbounds i8, ptr %this, i64 48
  %t7 = call ptr @"??0Over@@QEAA@XZ"(ptr %t6, i32 0)
  br label %L2
L2:
  %t8 = call ptr @"??0Plain@@QEAA@XZ"(ptr %this, i32 0)
  %t9 = load ptr, ptr %this, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %this, i64 %t12
  store ptr @"??_7Mixed@@6B@", ptr %t13, align 8
  ret ptr %this
}

$"??0Mixed@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Most@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Most@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8Most@@7BMiddle@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_8Most@@7BOver@@OverFirst@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 56
  store ptr @"??_8Most@@7BPlain@@OverFirst@@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 72
  store ptr @"??_8Most@@7BPlain@@PlainFirst@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %this, i64 88
  store ptr @"??_8Most@@7BOver@@PlainFirst@@@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7Base@@6B@", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 1, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %this, i64 24
  %t8 = call ptr @"??0Middle@@QEAA@XZ"(ptr %t7, i32 0)
  %t9 = getelementptr inbounds i8, ptr %this, i64 40
  %t10 = call ptr @"??0OverFirst@@QEAA@XZ"(ptr %t9, i32 0)
  %t11 = getelementptr inbounds i8, ptr %this, i64 72
  %t12 = call ptr @"??0PlainFirst@@QEAA@XZ"(ptr %t11, i32 0)
  br label %L2
L2:
  %t13 = load ptr, ptr %this, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %this, i64 %t16
  store ptr @"??_7Most@@6B@", ptr %t17, align 8
  ret ptr %this
}

$"??0Most@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Middle@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Middle@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7Middle@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 1, ptr %t7, align 4
  ret ptr %this
}

$"??0Middle@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Over@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Over@@7B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_8Over@@7BMiddle@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Base@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 32
  %t4 = call ptr @"??0Middle@@QEAA@XZ"(ptr %t3, i32 0)
  br label %L2
L2:
  %t5 = load ptr, ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %this, i64 %t8
  store ptr @"??_7Over@@6B@", ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 1, ptr %t10, align 4
  ret ptr %this
}

$"??0Over@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Plain@@7B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_8Plain@@7BMiddle@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Base@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 32
  %t4 = call ptr @"??0Middle@@QEAA@XZ"(ptr %t3, i32 0)
  br label %L2
L2:
  %t5 = load ptr, ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %this, i64 %t8
  store ptr @"??_7Plain@@6B@", ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 1, ptr %t10, align 4
  ret ptr %this
}

$"??0Plain@@QEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Base@@UEAAHXZ", ptr @"?second@Base@@UEAAHXZ"], comdat, align 8

$"??_7Base@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?first@Over@@WBA@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call i32 @"?first@Over@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?first@Over@@WBA@EAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?second@Middle@@WPPPPPPOA@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 32
  %t1 = tail call i32 @"?second@Middle@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?second@Middle@@WPPPPPPOA@EAAHXZ" = comdat any

@"??_7OverFirst@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Over@@WBA@EAAHXZ", ptr @"?second@Middle@@WPPPPPPOA@EAAHXZ"], comdat, align 8

$"??_7OverFirst@@6B@" = comdat any

@"??_7PlainFirst@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Over@@UEAAHXZ", ptr @"?second@Middle@@WPPPPPPOA@EAAHXZ"], comdat, align 8

$"??_7PlainFirst@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?first@Over@@WPPPPPPNA@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 48
  %t1 = tail call i32 @"?first@Over@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?first@Over@@WPPPPPPNA@EAAHXZ" = comdat any

@"??_7Mixed@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Over@@WPPPPPPNA@EAAHXZ", ptr @"?second@Middle@@WPPPPPPOA@EAAHXZ"], comdat, align 8

$"??_7Mixed@@6B@" = comdat any

@"??_7Most@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Most@@UEAAHXZ", ptr @"?second@Most@@UEAAHXZ"], comdat, align 8

$"??_7Most@@6B@" = comdat any

@"??_7Middle@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Middle@@UEAAHXZ", ptr @"?second@Middle@@UEAAHXZ"], comdat, align 8

$"??_7Middle@@6B@" = comdat any

@"??_7Over@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Over@@UEAAHXZ", ptr @"?second@Middle@@WPPPPPPOA@EAAHXZ"], comdat, align 8

$"??_7Over@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?first@Middle@@WPPPPPPOA@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 32
  %t1 = tail call i32 @"?first@Middle@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?first@Middle@@WPPPPPPOA@EAAHXZ" = comdat any

@"??_7Plain@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Middle@@WPPPPPPOA@EAAHXZ", ptr @"?second@Middle@@WPPPPPPOA@EAAHXZ"], comdat, align 8

$"??_7Plain@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?first@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?first@Base@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?second@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?second@Base@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?first@Over@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 3
}

$"?first@Over@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?second@Middle@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 2
}

$"?second@Middle@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?first@Most@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 5
}

$"?first@Most@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?second@Most@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 4
}

$"?second@Most@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?first@Middle@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 2
}

$"?first@Middle@@UEAAHXZ" = comdat any

$"??_8OverFirst@@7BOver@@@" = comdat any

@"??_8OverFirst@@7BOver@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 32, i32 48], comdat, align 4

$"??_8OverFirst@@7BPlain@@@" = comdat any

@"??_8OverFirst@@7BPlain@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 16, i32 32], comdat, align 4

$"??_8OverFirst@@7BMiddle@@@" = comdat any

@"??_8OverFirst@@7BMiddle@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8PlainFirst@@7BPlain@@@" = comdat any

@"??_8PlainFirst@@7BPlain@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 32, i32 48], comdat, align 4

$"??_8PlainFirst@@7BOver@@@" = comdat any

@"??_8PlainFirst@@7BOver@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 16, i32 32], comdat, align 4

$"??_8PlainFirst@@7BMiddle@@@" = comdat any

@"??_8PlainFirst@@7BMiddle@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8Mixed@@7BPlain@@@" = comdat any

@"??_8Mixed@@7BPlain@@@" = linkonce_odr dso_local unnamed_addr constant [4 x i32] [i32 0, i32 16, i32 32, i32 48], comdat, align 4

$"??_8Mixed@@7BMiddle@@@" = comdat any

@"??_8Mixed@@7BMiddle@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8Mixed@@7BOver@@@" = comdat any

@"??_8Mixed@@7BOver@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 -32, i32 -16], comdat, align 4

$"??_8Most@@7B@" = comdat any

@"??_8Most@@7B@" = linkonce_odr dso_local unnamed_addr constant [5 x i32] [i32 0, i32 8, i32 24, i32 40, i32 72], comdat, align 4

$"??_8Most@@7BMiddle@@@" = comdat any

@"??_8Most@@7BMiddle@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8Most@@7BOver@@OverFirst@@@" = comdat any

@"??_8Most@@7BOver@@OverFirst@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 -32, i32 -16], comdat, align 4

$"??_8Most@@7BPlain@@OverFirst@@@" = comdat any

@"??_8Most@@7BPlain@@OverFirst@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 -48, i32 -32], comdat, align 4

$"??_8Most@@7BPlain@@PlainFirst@@@" = comdat any

@"??_8Most@@7BPlain@@PlainFirst@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 -64, i32 -48], comdat, align 4

$"??_8Most@@7BOver@@PlainFirst@@@" = comdat any

@"??_8Most@@7BOver@@PlainFirst@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 -80, i32 -64], comdat, align 4

$"??_8Middle@@7B@" = comdat any

@"??_8Middle@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Over@@7B0@@" = comdat any

@"??_8Over@@7B0@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 16, i32 32], comdat, align 4

$"??_8Over@@7BMiddle@@@" = comdat any

@"??_8Over@@7BMiddle@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8Plain@@7B0@@" = comdat any

@"??_8Plain@@7B0@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 16, i32 32], comdat, align 4

$"??_8Plain@@7BMiddle@@@" = comdat any

@"??_8Plain@@7BMiddle@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

