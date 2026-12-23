target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [32 x i8], align 8
  %v41 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca [32 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %t0 = call ptr @"??0Vg@@QEAA@XZ"(ptr %v40, i32 1)
  store ptr @"??_7Vf@@6B@", ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %v40, i64 16
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr %t6, ptr %v42, align 8
  %t7 = getelementptr inbounds i8, ptr %v40, i64 16
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr %t12, ptr %v43, align 8
  store ptr @"??_7P@@6B@", ptr %v44, align 8
  %t13 = getelementptr inbounds i8, ptr %v44, i64 16
  store ptr @"??_7Vi@@6B@", ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  store i32 21, ptr %t14, align 4
  store ptr @"??_7Vj@@6BP@@@", ptr %v44, align 8
  %t15 = getelementptr inbounds i8, ptr %v44, i64 16
  store ptr @"??_7Vj@@6BVi@@@", ptr %t15, align 8
  %t16 = load ptr, ptr %v42, align 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = getelementptr inbounds ptr, ptr %t17, i64 1
  %t19 = load ptr, ptr %t18, align 8
  %t20 = call i32 %t19(ptr %t16)
  store i32 %t20, ptr %v45, align 4
  %t21 = load ptr, ptr %v43, align 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds ptr, ptr %t22, i64 2
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call i32 %t24(ptr %t21)
  store i32 %t25, ptr %v46, align 4
  %t26 = load ptr, ptr %v41, align 8
  %t27 = getelementptr inbounds ptr, ptr %t26, i64 1
  %t28 = load ptr, ptr %t27, align 8
  %t29 = call i32 %t28(ptr %v41)
  store i32 %t29, ptr %v47, align 4
  %t30 = getelementptr inbounds i8, ptr %v40, i64 16
  %t31 = load ptr, ptr %t30, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = getelementptr inbounds i8, ptr %t30, i64 %t34
  %t36 = load ptr, ptr %t35, align 8
  %t37 = getelementptr inbounds ptr, ptr %t36, i64 1
  %t38 = load ptr, ptr %t37, align 8
  %t39 = call i32 %t38(ptr %t35)
  store i32 %t39, ptr %v48, align 4
  %t40 = load ptr, ptr %v42, align 8
  %t41 = load ptr, ptr %t40, align 8
  %t42 = getelementptr inbounds ptr, ptr %t41, i64 3
  %t43 = load ptr, ptr %t42, align 8
  %t44 = call ptr %t43(ptr %t40)
  store ptr %t44, ptr %v49, align 8
  %t45 = load ptr, ptr %v42, align 8
  %t46 = load ptr, ptr %t45, align 8
  %t47 = getelementptr inbounds ptr, ptr %t46, i64 5
  %t48 = load ptr, ptr %t47, align 8
  call void %t48(ptr %t45, ptr sret([4 x i8]) align 4 %v50)
  %t49 = load ptr, ptr %v41, align 8
  %t50 = getelementptr inbounds ptr, ptr %t49, i64 5
  %t51 = load ptr, ptr %t50, align 8
  call void %t51(ptr %v41, ptr sret([4 x i8]) align 4 %v51)
  %t52 = getelementptr inbounds i8, ptr %v44, i64 16
  %t53 = load ptr, ptr %t52, align 8
  %t54 = getelementptr inbounds ptr, ptr %t53, i64 0
  %t55 = load ptr, ptr %t54, align 8
  %t56 = call ptr %t55(ptr %t52)
  store ptr %t56, ptr %v52, align 8
  %t57 = load ptr, ptr %v52, align 8
  %t58 = load i32, ptr %t57, align 4
  %t59 = add nsw i32 %t58, 1
  store i32 %t59, ptr %t57, align 4
  %t60 = getelementptr inbounds i8, ptr %v44, i64 16
  %t61 = load ptr, ptr %t60, align 8
  %t62 = getelementptr inbounds ptr, ptr %t61, i64 0
  %t63 = load ptr, ptr %t62, align 8
  %t64 = call ptr %t63(ptr %t60)
  %t65 = load i32, ptr %t64, align 4
  store i32 %t65, ptr %v53, align 4
  %t66 = load i32, ptr %v45, align 4
  %t67 = load i32, ptr %v46, align 4
  %t68 = mul nsw i32 %t67, 3
  %t69 = add nsw i32 %t66, %t68
  %t70 = load i32, ptr %v47, align 4
  %t71 = mul nsw i32 %t70, 7
  %t72 = add nsw i32 %t69, %t71
  %t73 = load i32, ptr %v48, align 4
  %t74 = mul nsw i32 %t73, 11
  %t75 = add nsw i32 %t72, %t74
  %t76 = load ptr, ptr %v49, align 8
  %t77 = load i32, ptr %t76, align 4
  %t78 = mul nsw i32 %t77, 13
  %t79 = add nsw i32 %t75, %t78
  %t80 = load ptr, ptr %v42, align 8
  %t81 = load ptr, ptr %t80, align 8
  %t82 = getelementptr inbounds ptr, ptr %t81, i64 1
  %t83 = load ptr, ptr %t82, align 8
  %t84 = call i32 %t83(ptr %t80)
  %t85 = icmp ne i32 %t84, 0
  br i1 %t85, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t86 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t87 = add nsw i32 %t79, %t86
  %t88 = load ptr, ptr %v41, align 8
  %t89 = getelementptr inbounds ptr, ptr %t88, i64 1
  %t90 = load ptr, ptr %t89, align 8
  %t91 = call i32 %t90(ptr %v41)
  %t92 = icmp ne i32 %t91, 0
  br i1 %t92, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t93 = phi i32 [ 1000, %L4 ], [ 0, %L5 ]
  %t94 = add nsw i32 %t87, %t93
  %t95 = load i32, ptr %v50, align 4
  %t96 = mul nsw i32 %t95, 17
  %t97 = add nsw i32 %t94, %t96
  %t98 = load i32, ptr %v51, align 4
  %t99 = mul nsw i32 %t98, 19
  %t100 = add nsw i32 %t97, %t99
  %t101 = load i32, ptr %v53, align 4
  %t102 = mul nsw i32 %t101, 23
  %t103 = add nsw i32 %t100, %t102
  call void @"??1Vf@@UEAA@XZ"(ptr %v41)
  %t104 = getelementptr inbounds i8, ptr %v40, i64 24
  call void @"??1Vf@@UEAA@XZ"(ptr %t104)
  ret i32 %t103
}

define linkonce_odr dso_local ptr @"??0Vg@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Vg@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7Vf@@6B@", ptr %t1, align 8
  br label %L2
L2:
  store ptr @"??_7P@@6B@", ptr %this, align 8
  store ptr @"??_7Vg@@6BP@@@", ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  store ptr @"??_7Vg@@6BVf@@@", ptr %t7, align 8
  ret ptr %this
}

$"??0Vg@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Vf@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Vf@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Vf@@UEAA@XZ" = comdat any

@"??_7Vf@@6B@" = linkonce_odr dso_local unnamed_addr constant [6 x ptr] [ptr @"??_GVf@@UEAAPEAXI@Z", ptr @"??BVf@@UEAAHXZ", ptr @"??BVf@@UEBAJXZ", ptr @"??BVf@@UEAAPEAHXZ", ptr @"??BVf@@UEBA_NXZ", ptr @"??BVf@@UEBA?AUCl@@XZ"], comdat, align 8

$"??_7Vf@@6B@" = comdat any

@"??_7P@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?o@P@@UEAAXXZ"], comdat, align 8

$"??_7P@@6B@" = comdat any

@"??_7Vi@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??BVi@@UEAAAEAHXZ"], comdat, align 8

$"??_7Vi@@6B@" = comdat any

@"??_7Vj@@6BP@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?o@P@@UEAAXXZ"], comdat, align 8

$"??_7Vj@@6BP@@@" = comdat any

@"??_7Vj@@6BVi@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??BVi@@UEAAAEAHXZ"], comdat, align 8

$"??_7Vj@@6BVi@@@" = comdat any

@"??_7Vg@@6BP@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?o@P@@UEAAXXZ"], comdat, align 8

$"??_7Vg@@6BP@@@" = comdat any

@"??_7Vg@@6BVf@@@" = linkonce_odr dso_local unnamed_addr constant [6 x ptr] [ptr @"??_GVg@@UEAAPEAXI@Z", ptr @"??BVg@@UEAAHXZ", ptr @"??BVg@@UEBAJXZ", ptr @"??BVf@@UEAAPEAHXZ", ptr @"??BVg@@UEBA_NXZ", ptr @"??BVg@@UEBA?AUCl@@XZ"], comdat, align 8

$"??_7Vg@@6BVf@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GVf@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Vf@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVf@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GVg@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1Vf@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GVg@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"??BVf@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BVf@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BVf@@UEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??BVf@@UEBAJXZ" = comdat any

define linkonce_odr dso_local ptr @"??BVf@@UEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?a@?1???BVf@@UEAAPEAHXZ@4HA"
}

$"??BVf@@UEAAPEAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BVf@@UEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??BVf@@UEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??BVf@@UEBA?AUCl@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 5, ptr %ret, align 4
  ret void
}

$"??BVf@@UEBA?AUCl@@XZ" = comdat any

define linkonce_odr dso_local void @"?o@P@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?o@P@@UEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??BVi@@UEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"??BVi@@UEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BVg@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 11
}

$"??BVg@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BVg@@UEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 12
}

$"??BVg@@UEBAJXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BVg@@UEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  ret i1 true
}

$"??BVg@@UEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??BVg@@UEBA?AUCl@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 15, ptr %ret, align 4
  ret void
}

$"??BVg@@UEBA?AUCl@@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8Vg@@7B@" = comdat any

@"??_8Vg@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -16, i32 8], comdat, align 4

$"?a@?1???BVf@@UEAAPEAHXZ@4HA" = comdat any

@"?a@?1???BVf@@UEAAPEAHXZ@4HA" = linkonce_odr dso_local global i32 4, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

