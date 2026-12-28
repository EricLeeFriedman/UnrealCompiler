target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca [64 x i8], align 8
  %v48 = alloca [32 x i8], align 8
  %v49 = alloca [32 x i8], align 8
  %v50 = alloca [40 x i8], align 8
  %v51 = alloca [32 x i8], align 8
  %v52 = alloca i32, align 4
  %t0 = call ptr @"??0Wide@@QEAA@XZ"(ptr %v47, i32 1)
  %t1 = call ptr @"??0D@@QEAA@XZ"(ptr %v48, i32 1)
  %t2 = call ptr @"??0F@@QEAA@XZ"(ptr %v49, i32 1)
  %t3 = call ptr @"??0Both@@QEAA@XZ"(ptr %v50, i32 1)
  %t4 = call ptr @"??0H@@QEAA@XZ"(ptr %v51, i32 1)
  %t5 = load ptr, ptr %v48, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %v48, i64 %t8
  %t10 = getelementptr i8, ptr %t9, i64 8
  %t11 = call i32 @"?w@B@@UEAAHXZ"(ptr %t10)
  %t12 = load ptr, ptr %v48, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %v48, i64 %t15
  %t17 = call i32 @"??BB@@QEAAHXZ"(ptr %t16)
  %t18 = mul nsw i32 10, %t17
  %t19 = add nsw i32 %t11, %t18
  %t20 = load ptr, ptr %v48, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = sext i32 %t22 to i64
  %t24 = getelementptr inbounds i8, ptr %v48, i64 %t23
  %t25 = load ptr, ptr %t24, align 8
  %t26 = getelementptr inbounds ptr, ptr %t25, i64 0
  %t27 = load ptr, ptr %t26, align 8
  %t28 = call i32 %t27(ptr %t24)
  %t29 = mul nsw i32 100, %t28
  %t30 = add nsw i32 %t19, %t29
  %t31 = load ptr, ptr %v49, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 12
  %t33 = load i32, ptr %t32, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = getelementptr inbounds i8, ptr %v49, i64 %t34
  %t36 = getelementptr i8, ptr %t35, i64 8
  %t37 = call i32 @"?w@E@@UEAAHXZ"(ptr %t36)
  %t38 = mul nsw i32 1000, %t37
  %t39 = add nsw i32 %t30, %t38
  store i32 %t39, ptr %v52, align 4
  %t40 = getelementptr inbounds i8, ptr %v50, i64 16
  %t41 = load ptr, ptr %t40, align 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 4
  %t43 = load i32, ptr %t42, align 4
  %t44 = sext i32 %t43 to i64
  %t45 = getelementptr inbounds i8, ptr %t40, i64 %t44
  %t46 = load ptr, ptr %t45, align 8
  %t47 = getelementptr inbounds ptr, ptr %t46, i64 0
  %t48 = load ptr, ptr %t47, align 8
  %t49 = call i32 %t48(ptr %t45)
  %t50 = mul nsw i32 10000, %t49
  %t51 = load ptr, ptr %v50, align 8
  %t52 = getelementptr inbounds ptr, ptr %t51, i64 0
  %t53 = load ptr, ptr %t52, align 8
  %t54 = call i32 %t53(ptr %v50)
  %t55 = mul nsw i32 100000, %t54
  %t56 = add nsw i32 %t50, %t55
  %t57 = load i32, ptr %v52, align 4
  %t58 = add nsw i32 %t57, %t56
  store i32 %t58, ptr %v52, align 4
  %t59 = load ptr, ptr %v48, align 8
  %t60 = getelementptr inbounds i8, ptr %t59, i64 4
  %t61 = load i32, ptr %t60, align 4
  %t62 = sext i32 %t61 to i64
  %t63 = getelementptr inbounds i8, ptr %v48, i64 %t62
  %t64 = getelementptr inbounds i8, ptr %t63, i64 8
  %t65 = load i32, ptr %t64, align 4
  %t66 = mul nsw i32 1000000, %t65
  %t67 = load ptr, ptr %v51, align 8
  %t68 = getelementptr inbounds i8, ptr %t67, i64 4
  %t69 = load i32, ptr %t68, align 4
  %t70 = sext i32 %t69 to i64
  %t71 = getelementptr inbounds i8, ptr %v51, i64 %t70
  %t72 = load ptr, ptr %t71, align 8
  %t73 = getelementptr inbounds ptr, ptr %t72, i64 0
  %t74 = load ptr, ptr %t73, align 8
  %t75 = call i32 %t74(ptr %t71)
  %t76 = mul nsw i32 10000000, %t75
  %t77 = add nsw i32 %t66, %t76
  %t78 = load i32, ptr %v52, align 4
  %t79 = add nsw i32 %t78, %t77
  store i32 %t79, ptr %v52, align 4
  %t80 = getelementptr inbounds i8, ptr %v47, i64 16
  %t81 = load ptr, ptr %t80, align 8
  %t82 = getelementptr inbounds i8, ptr %t81, i64 12
  %t83 = load i32, ptr %t82, align 4
  %t84 = sext i32 %t83 to i64
  %t85 = getelementptr inbounds i8, ptr %t80, i64 %t84
  %t86 = load ptr, ptr %t85, align 8
  %t87 = getelementptr inbounds i8, ptr %t86, i64 4
  %t88 = load i32, ptr %t87, align 4
  %t89 = sext i32 %t88 to i64
  %t90 = getelementptr inbounds i8, ptr %t85, i64 %t89
  %t91 = load ptr, ptr %t90, align 8
  %t92 = getelementptr inbounds ptr, ptr %t91, i64 0
  %t93 = load ptr, ptr %t92, align 8
  %t94 = call i32 %t93(ptr %t90)
  %t95 = mul nsw i32 100000000, %t94
  %t96 = load i32, ptr %v52, align 4
  %t97 = add nsw i32 %t96, %t95
  store i32 %t97, ptr %v52, align 4
  %t98 = load i32, ptr %v52, align 4
  ret i32 %t98
}

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Wide@@7B0@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_8Wide@@7BPad@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 56
  store ptr @"??_8Wide@@7BB@@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7A@@6B@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %this, i64 40
  %t6 = call ptr @"??0Pad@@QEAA@XZ"(ptr %t5, i32 0)
  %t7 = getelementptr inbounds i8, ptr %this, i64 56
  %t8 = call ptr @"??0B@@QEAA@XZ"(ptr %t7, i32 0)
  br label %L2
L2:
  store ptr @"??_7A@@6B@", ptr %this, align 8
  %t9 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 2, ptr %t9, align 4
  store ptr @"??_7Wide@@6BA@@@", ptr %this, align 8
  %t10 = getelementptr inbounds i8, ptr %this, i64 16
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t10, i64 %t14
  store ptr @"??_7Wide@@6BPad@@@", ptr %t15, align 8
  ret ptr %this
}

$"??0Wide@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8D@@7B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8D@@7BB@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 24
  %t4 = call ptr @"??0B@@QEAA@XZ"(ptr %t3, i32 0)
  br label %L2
L2:
  %t5 = load ptr, ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %this, i64 %t8
  store ptr @"??_7D@@6B@", ptr %t9, align 8
  ret ptr %this
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8F@@7B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8F@@7BE@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7A@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %this, i64 24
  %t5 = call ptr @"??0E@@QEAA@XZ"(ptr %t4, i32 0)
  br label %L2
L2:
  %t6 = load ptr, ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %this, i64 %t9
  store ptr @"??_7F@@6B@", ptr %t10, align 8
  ret ptr %this
}

$"??0F@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Both@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  br label %L2
L2:
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = call ptr @"??0Shared@@QEAA@XZ"(ptr %t3, i32 0)
  store ptr @"??_7A@@6B@", ptr %this, align 8
  %t5 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 2, ptr %t5, align 4
  store ptr @"??_7Plain@@6B@", ptr %this, align 8
  store ptr @"??_7Both@@6BPlain@@@", ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %this, i64 16
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t6, i64 %t10
  store ptr @"??_7Both@@6BShared@@@", ptr %t11, align 8
  ret ptr %this
}

$"??0Both@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8H@@7BMid@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8H@@7BB@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 24
  %t4 = call ptr @"??0B@@QEAA@XZ"(ptr %t3, i32 0)
  br label %L2
L2:
  %t5 = call ptr @"??0Mid@@QEAA@XZ"(ptr %this, i32 0)
  %t6 = load ptr, ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %this, i64 %t9
  store ptr @"??_7H@@6B@", ptr %t10, align 8
  ret ptr %this
}

$"??0H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Pad@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Pad@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 2, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7Pad@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 9, ptr %t7, align 4
  ret ptr %this
}

$"??0Pad@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8B@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 2, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7B@@6B@", ptr %t6, align 8
  ret ptr %this
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8E@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  br label %L2
L2:
  %t3 = load ptr, ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %this, i64 %t6
  store ptr @"??_7E@@6B@", ptr %t7, align 8
  ret ptr %this
}

$"??0E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Shared@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Shared@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 2, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7Shared@@6B@", ptr %t6, align 8
  ret ptr %this
}

$"??0Shared@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mid@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Mid@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 2, ptr %t1, align 4
  br label %L2
L2:
  %t2 = call ptr @"??0B@@QEAA@XZ"(ptr %this, i32 0)
  %t3 = load ptr, ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %this, i64 %t6
  store ptr @"??_7Mid@@6B@", ptr %t7, align 8
  ret ptr %this
}

$"??0Mid@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?w@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 4
}

$"?w@B@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BB@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??BB@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?w@E@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 6
}

$"?w@E@@UEAAHXZ" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@A@@UEAAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7Wide@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@A@@UEAAHXZ"], comdat, align 8

$"??_7Wide@@6BA@@@" = comdat any

define linkonce_odr dso_local i32 @"?w@B@@WPPPPPPNI@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 40
  %t1 = tail call i32 @"?w@B@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?w@B@@WPPPPPPNI@EAAHXZ" = comdat any

@"??_7Wide@@6BPad@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@B@@WPPPPPPNI@EAAHXZ"], comdat, align 8

$"??_7Wide@@6BPad@@@" = comdat any

define linkonce_odr dso_local i32 @"?w@B@@WPPPPPPOI@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 24
  %t1 = tail call i32 @"?w@B@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?w@B@@WPPPPPPOI@EAAHXZ" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@B@@WPPPPPPOI@EAAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?w@E@@WPPPPPPOI@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 24
  %t1 = tail call i32 @"?w@E@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?w@E@@WPPPPPPOI@EAAHXZ" = comdat any

@"??_7F@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@E@@WPPPPPPOI@EAAHXZ"], comdat, align 8

$"??_7F@@6B@" = comdat any

@"??_7Plain@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@Plain@@UEAAHXZ"], comdat, align 8

$"??_7Plain@@6B@" = comdat any

@"??_7Both@@6BPlain@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@Plain@@UEAAHXZ"], comdat, align 8

$"??_7Both@@6BPlain@@@" = comdat any

@"??_7Both@@6BShared@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@A@@UEAAHXZ"], comdat, align 8

$"??_7Both@@6BShared@@@" = comdat any

@"??_7H@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@H@@UEAAHXZ"], comdat, align 8

$"??_7H@@6B@" = comdat any

@"??_7Pad@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@A@@UEAAHXZ"], comdat, align 8

$"??_7Pad@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7E@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@E@@UEAAHXZ"], comdat, align 8

$"??_7E@@6B@" = comdat any

@"??_7Shared@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@A@@UEAAHXZ"], comdat, align 8

$"??_7Shared@@6B@" = comdat any

@"??_7Mid@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?w@B@@UEAAHXZ"], comdat, align 8

$"??_7Mid@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?w@A@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?w@A@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?w@Plain@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?w@Plain@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?w@H@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 8
}

$"?w@H@@UEAAHXZ" = comdat any

$"??_8Wide@@7B0@@" = comdat any

@"??_8Wide@@7B0@@" = linkonce_odr dso_local unnamed_addr constant [4 x i32] [i32 -16, i32 8, i32 24, i32 40], comdat, align 4

$"??_8Wide@@7BPad@@@" = comdat any

@"??_8Wide@@7BPad@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8Wide@@7BB@@@" = comdat any

@"??_8Wide@@7BB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -32], comdat, align 4

$"??_8D@@7B0@@" = comdat any

@"??_8D@@7B0@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 8, i32 24], comdat, align 4

$"??_8D@@7BB@@@" = comdat any

@"??_8D@@7BB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8F@@7B0@@" = comdat any

@"??_8F@@7B0@@" = linkonce_odr dso_local unnamed_addr constant [4 x i32] [i32 0, i32 8, i32 8, i32 24], comdat, align 4

$"??_8F@@7BE@@@" = comdat any

@"??_8F@@7BE@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 -16, i32 -16], comdat, align 4

$"??_8Both@@7B@" = comdat any

@"??_8Both@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8H@@7BMid@@@" = comdat any

@"??_8H@@7BMid@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 8, i32 24], comdat, align 4

$"??_8H@@7BB@@@" = comdat any

@"??_8H@@7BB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8Pad@@7B@" = comdat any

@"??_8Pad@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8B@@7B@" = comdat any

@"??_8B@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8E@@7B@" = comdat any

@"??_8E@@7B@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 8, i32 8], comdat, align 4

$"??_8Shared@@7B@" = comdat any

@"??_8Shared@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8Mid@@7B@" = comdat any

@"??_8Mid@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

