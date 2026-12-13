target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v48 = alloca [48 x i8], align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [40 x i8], align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca [40 x i8], align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v48, i32 1)
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %v48, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %v48, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %v48, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v49, align 8
  %t8 = load ptr, ptr %v49, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds ptr, ptr %t9, i64 1
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call i32 %t11(ptr %t8)
  %t13 = load ptr, ptr %v49, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds ptr, ptr %t14, i64 2
  %t16 = load ptr, ptr %t15, align 8
  %t17 = call i32 %t16(ptr %t13)
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t12, %t18
  store i32 %t19, ptr %v50, align 4
  %t20 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 40)
  %t21 = call ptr @"??0B@@QEAA@XZ"(ptr %t20, i32 1)
  store ptr %t20, ptr %v51, align 8
  %t22 = load ptr, ptr %v51, align 8
  store ptr null, ptr %m1, align 8
  %t23 = icmp eq ptr %t22, null
  br i1 %t23, label %L4, label %L3
L3:
  %t24 = load ptr, ptr %t22, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = sext i32 %t26 to i64
  %t28 = getelementptr inbounds i8, ptr %t22, i64 %t27
  store ptr %t28, ptr %m1, align 8
  br label %L4
L4:
  %t29 = load ptr, ptr %m1, align 8
  store ptr %t29, ptr %v52, align 8
  %t30 = load ptr, ptr %v52, align 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = getelementptr inbounds ptr, ptr %t31, i64 1
  %t33 = load ptr, ptr %t32, align 8
  %t34 = call i32 %t33(ptr %t30)
  %t35 = mul nsw i32 %t34, 10000
  %t36 = load i32, ptr %v50, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v50, align 4
  %t38 = load ptr, ptr %v52, align 8
  %t39 = icmp ne ptr %t38, null
  br i1 %t39, label %L5, label %L6
L5:
  %t40 = load ptr, ptr %t38, align 8
  %t41 = getelementptr inbounds ptr, ptr %t40, i64 0
  %t42 = load ptr, ptr %t41, align 8
  %t43 = call ptr %t42(ptr %t38, i32 1)
  br label %L6
L6:
  store i32 0, ptr %v53, align 4
  %t44 = call ptr @"??0Watcher@@QEAA@PEAH@Z"(ptr %v54, ptr %v53, i32 1)
  store ptr null, ptr %m2, align 8
  %t45 = icmp eq ptr %v54, null
  br i1 %t45, label %L8, label %L7
L7:
  %t46 = load ptr, ptr %v54, align 8
  %t47 = getelementptr inbounds i8, ptr %t46, i64 4
  %t48 = load i32, ptr %t47, align 4
  %t49 = sext i32 %t48 to i64
  %t50 = getelementptr inbounds i8, ptr %v54, i64 %t49
  store ptr %t50, ptr %m2, align 8
  br label %L8
L8:
  %t51 = load ptr, ptr %m2, align 8
  store ptr %t51, ptr %v55, align 8
  %t52 = load ptr, ptr %v55, align 8
  %t53 = load ptr, ptr %t52, align 8
  %t54 = getelementptr inbounds ptr, ptr %t53, i64 1
  %t55 = load ptr, ptr %t54, align 8
  %t56 = call i32 %t55(ptr %t52)
  %t57 = mul nsw i32 %t56, 100000
  %t58 = load i32, ptr %v50, align 4
  %t59 = add nsw i32 %t58, %t57
  store i32 %t59, ptr %v50, align 4
  %t60 = getelementptr inbounds i8, ptr %v54, i64 24
  call void @"??1Watcher@@UEAA@XZ"(ptr %t60)
  %t61 = getelementptr inbounds i8, ptr %v54, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t61)
  %t62 = load i32, ptr %v53, align 4
  %t63 = mul nsw i32 %t62, 1000000
  %t64 = load i32, ptr %v50, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v50, align 4
  %t66 = call ptr @"??0W@@QEAA@XZ"(ptr %v56, i32 1)
  store ptr null, ptr %m3, align 8
  %t67 = icmp eq ptr %v56, null
  br i1 %t67, label %L10, label %L9
L9:
  %t68 = load ptr, ptr %v56, align 8
  %t69 = getelementptr inbounds i8, ptr %t68, i64 4
  %t70 = load i32, ptr %t69, align 4
  %t71 = sext i32 %t70 to i64
  %t72 = getelementptr inbounds i8, ptr %v56, i64 %t71
  %t73 = getelementptr inbounds i8, ptr %t72, i64 8
  store ptr %t73, ptr %m3, align 8
  br label %L10
L10:
  %t74 = load ptr, ptr %m3, align 8
  store ptr %t74, ptr %v57, align 8
  store ptr null, ptr %m4, align 8
  %t75 = icmp eq ptr %v56, null
  br i1 %t75, label %L12, label %L11
L11:
  %t76 = load ptr, ptr %v56, align 8
  %t77 = getelementptr inbounds i8, ptr %t76, i64 4
  %t78 = load i32, ptr %t77, align 4
  %t79 = sext i32 %t78 to i64
  %t80 = getelementptr inbounds i8, ptr %v56, i64 %t79
  store ptr %t80, ptr %m4, align 8
  br label %L12
L12:
  %t81 = load ptr, ptr %m4, align 8
  store ptr %t81, ptr %v58, align 8
  %t82 = load ptr, ptr %v57, align 8
  %t83 = load ptr, ptr %t82, align 8
  %t84 = getelementptr inbounds ptr, ptr %t83, i64 0
  %t85 = load ptr, ptr %t84, align 8
  %t86 = call i32 %t85(ptr %t82)
  %t87 = load ptr, ptr %v58, align 8
  %t88 = load ptr, ptr %t87, align 8
  %t89 = getelementptr inbounds ptr, ptr %t88, i64 0
  %t90 = load ptr, ptr %t89, align 8
  %t91 = call i32 %t90(ptr %t87)
  %t92 = add nsw i32 %t86, %t91
  %t93 = load i32, ptr %v50, align 4
  %t94 = add nsw i32 %t93, %t92
  store i32 %t94, ptr %v50, align 4
  %t95 = load i32, ptr %v50, align 4
  %t96 = getelementptr inbounds i8, ptr %v48, i64 32
  call void @"??1A@@UEAA@XZ"(ptr %t96)
  ret i32 %t95
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8D@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  %t1 = call ptr @"??0A@@QEAA@XZ"(ptr %t0)
  br label %L2
L2:
  %t2 = call ptr @"??0B@@QEAA@XZ"(ptr %this, i32 0)
  %t3 = load ptr, ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %this, i64 %t6
  store ptr @"??_7D@@6B@", ptr %t7, align 8
  %t8 = load ptr, ptr %this, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = add nsw i64 0, %t11
  %t13 = sub i64 %t12, 32
  %t14 = trunc i64 %t13 to i32
  %t15 = getelementptr inbounds i8, ptr %this, i64 %t12
  %t16 = getelementptr i8, ptr %t15, i64 -4
  store i32 %t14, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 4, ptr %t17, align 4
  ret ptr %this
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8B@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  %t3 = call ptr @"??0A@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7B@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %t0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = add nsw i64 0, %t12
  %t14 = sub i64 %t13, 24
  %t15 = trunc i64 %t14 to i32
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t13
  %t17 = getelementptr i8, ptr %t16, i64 -4
  store i32 %t15, ptr %t17, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  store i32 2, ptr %t19, align 4
  %t20 = load ptr, ptr %this.addr, align 8
  ret ptr %t20
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Watcher@@QEAA@PEAH@Z"(ptr %this, ptr %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8Watcher@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  %t3 = call ptr @"??0A@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7Watcher@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %t0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = add nsw i64 0, %t12
  %t14 = sub i64 %t13, 24
  %t15 = trunc i64 %t14 to i32
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t13
  %t17 = getelementptr i8, ptr %t16, i64 -4
  store i32 %t15, ptr %t17, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  %t20 = load ptr, ptr %v30, align 8
  store ptr %t20, ptr %t19, align 8
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0Watcher@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1Watcher@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Watcher@@6B@", ptr %t5, align 8
  %t6 = load ptr, ptr %t0, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add nsw i64 0, %t9
  %t11 = sub i64 %t10, 24
  %t12 = trunc i64 %t11 to i32
  %t13 = getelementptr inbounds i8, ptr %t0, i64 %t10
  %t14 = getelementptr i8, ptr %t13, i64 -4
  store i32 %t12, ptr %t14, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %t15, i64 %t19
  %t21 = load ptr, ptr %t20, align 8
  %t22 = getelementptr inbounds ptr, ptr %t21, i64 1
  %t23 = load ptr, ptr %t22, align 8
  %t24 = call i32 %t23(ptr %t20)
  %t25 = load ptr, ptr %this.addr, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  %t27 = load ptr, ptr %t26, align 8
  store i32 %t24, ptr %t27, align 4
  br label %L1
L1:
  %t28 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Watcher@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1A@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8W@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7P@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store ptr @"??_7Q@@6B@", ptr %t3, align 8
  store ptr @"??_7V@@6BP@@@", ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store ptr @"??_7V@@6BQ@@@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 3, ptr %t5, align 4
  br label %L2
L2:
  %t6 = load ptr, ptr %t0, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t0, i64 %t9
  store ptr @"??_7W@@6BP@@@", ptr %t10, align 8
  %t11 = load ptr, ptr %t0, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t0, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store ptr @"??_7W@@6BQ@@@", ptr %t16, align 8
  %t17 = load ptr, ptr %t0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = add nsw i64 0, %t20
  %t22 = sub i64 %t21, 16
  %t23 = trunc i64 %t22 to i32
  %t24 = getelementptr inbounds i8, ptr %t0, i64 %t21
  %t25 = getelementptr i8, ptr %t24, i64 -4
  store i32 %t23, ptr %t25, align 4
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  ret ptr %t27
}

$"??0W@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_ED@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GD@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_ED@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@$4PPPPPPPM@7EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 -8
  %t1 = tail call i32 @"?f@B@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@B@@$4PPPPPPPM@7EAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@B@@$2PPPPPPPM@7EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 -8
  %t1 = tail call i32 @"?g@B@@MEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@B@@$2PPPPPPPM@7EAAHXZ" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_ED@@$4PPPPPPPM@A@EAAPEAXI@Z", ptr @"?f@B@@$4PPPPPPPM@7EAAHXZ", ptr @"?g@B@@$2PPPPPPPM@7EAAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_EB@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GB@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EB@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?f@B@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@B@@$4PPPPPPPM@A@EAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@B@@$2PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?g@B@@MEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@B@@$2PPPPPPPM@A@EAAHXZ" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_EB@@$4PPPPPPPM@A@EAAPEAXI@Z", ptr @"?f@B@@$4PPPPPPPM@A@EAAHXZ", ptr @"?g@B@@$2PPPPPPPM@A@EAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_EWatcher@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GWatcher@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EWatcher@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Watcher@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?f@Watcher@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@Watcher@@$4PPPPPPPM@A@EAAHXZ" = comdat any

@"??_7Watcher@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_EWatcher@@$4PPPPPPPM@A@EAAPEAXI@Z", ptr @"?f@Watcher@@$4PPPPPPPM@A@EAAHXZ", ptr @"?g@A@@UEAAHXZ"], comdat, align 8

$"??_7Watcher@@6B@" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GA@@UEAAPEAXI@Z", ptr @"?f@A@@UEAAHXZ", ptr @"?g@A@@UEAAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7P@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?p@P@@UEAAHXZ"], comdat, align 8

$"??_7P@@6B@" = comdat any

@"??_7Q@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?q@Q@@UEAAHXZ"], comdat, align 8

$"??_7Q@@6B@" = comdat any

@"??_7V@@6BP@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?p@P@@UEAAHXZ"], comdat, align 8

$"??_7V@@6BP@@@" = comdat any

@"??_7V@@6BQ@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?q@Q@@UEAAHXZ"], comdat, align 8

$"??_7V@@6BQ@@@" = comdat any

@"??_7W@@6BP@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?p@P@@UEAAHXZ"], comdat, align 8

$"??_7W@@6BP@@@" = comdat any

define linkonce_odr dso_local i32 @"?q@W@@$4PPPPPPPE@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -12
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?q@W@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?q@W@@$4PPPPPPPE@A@EAAHXZ" = comdat any

@"??_7W@@6BQ@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?q@W@@$4PPPPPPPE@A@EAAHXZ"], comdat, align 8

$"??_7W@@6BQ@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -32
  %t0 = getelementptr inbounds i8, ptr %start, i64 32
  call void @"??1A@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 48)
  br label %L2
L2:
  ret ptr %start
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GWatcher@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1Watcher@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1A@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_GWatcher@@UEAAPEAXI@Z" = comdat any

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
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t2, %t10
  ret i32 %t11
}

$"?f@B@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@B@@MEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 200, %t2
  ret i32 %t3
}

$"?g@B@@MEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Watcher@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 7, %t7
  ret i32 %t8
}

$"?f@Watcher@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@A@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 100
}

$"?g@A@@UEAAHXZ" = comdat any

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

define linkonce_odr dso_local i32 @"?p@P@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?p@P@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?q@Q@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?q@Q@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?q@W@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 20, %t7
  ret i32 %t8
}

$"?q@W@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

$"??_8D@@7B@" = comdat any

@"??_8D@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 32], comdat, align 4

$"??_8B@@7B@" = comdat any

@"??_8B@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Watcher@@7B@" = comdat any

@"??_8Watcher@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8W@@7B@" = comdat any

@"??_8W@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

