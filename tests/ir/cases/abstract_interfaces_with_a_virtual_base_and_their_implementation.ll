target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v63 = alloca [24 x i8], align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca [48 x i8], align 8
  store ptr @"??_7Readable@@6B@", ptr %v63, align 8
  %t0 = getelementptr inbounds i8, ptr %v63, i64 8
  store ptr @"??_7Writable@@6B@", ptr %t0, align 8
  store ptr @"??_7Stream@@6BReadable@@@", ptr %v63, align 8
  %t1 = getelementptr inbounds i8, ptr %v63, i64 8
  store ptr @"??_7Stream@@6BWritable@@@", ptr %t1, align 8
  store ptr @"??_7Memory@@6BReadable@@@", ptr %v63, align 8
  %t2 = getelementptr inbounds i8, ptr %v63, i64 8
  store ptr @"??_7Memory@@6BWritable@@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v63, i64 16
  store i32 0, ptr %t3, align 4
  store ptr %v63, ptr %v64, align 8
  %t4 = load ptr, ptr %v64, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 1
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %t4, i32 1)
  %t9 = icmp eq ptr %v63, null
  %t10 = getelementptr inbounds i8, ptr %v63, i64 8
  %t11 = select i1 %t9, ptr null, ptr %t10
  %t12 = load ptr, ptr %v63, align 8
  %t13 = getelementptr inbounds ptr, ptr %t12, i64 0
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call i32 %t14(ptr %v63, ptr %t11, i32 4)
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t8, %t16
  store i32 %t17, ptr %v65, align 4
  %t18 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 48)
  %t19 = call ptr @"??0Impl@@QEAA@XZ"(ptr %t18, i32 1)
  store ptr %t18, ptr %v66, align 8
  %t20 = load ptr, ptr %v66, align 8
  store ptr null, ptr %m0, align 8
  %t21 = icmp eq ptr %t20, null
  br i1 %t21, label %L2, label %L1
L1:
  %t22 = getelementptr inbounds i8, ptr %t20, i64 8
  %t23 = load ptr, ptr %t22, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = getelementptr inbounds i8, ptr %t22, i64 %t26
  store ptr %t27, ptr %m0, align 8
  br label %L2
L2:
  %t28 = load ptr, ptr %m0, align 8
  store ptr %t28, ptr %v67, align 8
  %t29 = load ptr, ptr %v66, align 8
  store ptr %t29, ptr %v68, align 8
  %t30 = load ptr, ptr %v66, align 8
  %t31 = icmp eq ptr %t30, null
  %t32 = getelementptr inbounds i8, ptr %t30, i64 16
  %t33 = select i1 %t31, ptr null, ptr %t32
  store ptr %t33, ptr %v69, align 8
  %t34 = load ptr, ptr %v67, align 8
  %t35 = load ptr, ptr %t34, align 8
  %t36 = getelementptr inbounds ptr, ptr %t35, i64 2
  %t37 = load ptr, ptr %t36, align 8
  %t38 = call i32 %t37(ptr %t34)
  %t39 = mul nsw i32 %t38, 100
  %t40 = load ptr, ptr %v68, align 8
  %t41 = load ptr, ptr %t40, align 8
  %t42 = getelementptr inbounds ptr, ptr %t41, i64 0
  %t43 = load ptr, ptr %t42, align 8
  %t44 = call i32 %t43(ptr %t40)
  %t45 = mul nsw i32 %t44, 1000
  %t46 = add nsw i32 %t39, %t45
  %t47 = load ptr, ptr %v69, align 8
  %t48 = load ptr, ptr %t47, align 8
  %t49 = getelementptr inbounds ptr, ptr %t48, i64 0
  %t50 = load ptr, ptr %t49, align 8
  %t51 = call i32 %t50(ptr %t47)
  %t52 = mul nsw i32 %t51, 10000
  %t53 = add nsw i32 %t46, %t52
  %t54 = load ptr, ptr %v66, align 8
  %t55 = load ptr, ptr %t54, align 8
  %t56 = getelementptr inbounds ptr, ptr %t55, i64 1
  %t57 = load ptr, ptr %t56, align 8
  %t58 = call i32 %t57(ptr %t54)
  %t59 = mul nsw i32 %t58, 100000
  %t60 = add nsw i32 %t53, %t59
  %t61 = load i32, ptr %v65, align 4
  %t62 = add nsw i32 %t61, %t60
  store i32 %t62, ptr %v65, align 4
  %t63 = load ptr, ptr %v66, align 8
  %t64 = call ptr @"??0Impl@@QEAA@AEBU0@@Z"(ptr %v70, ptr %t63, i32 1)
  %t65 = getelementptr inbounds i8, ptr %v70, i64 8
  %t66 = load ptr, ptr %t65, align 8
  %t67 = getelementptr inbounds i8, ptr %t66, i64 4
  %t68 = load i32, ptr %t67, align 4
  %t69 = sext i32 %t68 to i64
  %t70 = getelementptr inbounds i8, ptr %t65, i64 %t69
  %t71 = load ptr, ptr %t70, align 8
  %t72 = getelementptr inbounds ptr, ptr %t71, i64 1
  %t73 = load ptr, ptr %t72, align 8
  %t74 = call i32 %t73(ptr %t70)
  %t75 = load i32, ptr %v65, align 4
  %t76 = add nsw i32 %t75, %t74
  store i32 %t76, ptr %v65, align 4
  %t77 = load ptr, ptr %v66, align 8
  %t78 = icmp ne ptr %t77, null
  br i1 %t78, label %L3, label %L4
L3:
  %t79 = getelementptr inbounds i8, ptr %t77, i64 8
  %t80 = load ptr, ptr %t79, align 8
  %t81 = getelementptr inbounds i8, ptr %t80, i64 4
  %t82 = load i32, ptr %t81, align 4
  %t83 = sext i32 %t82 to i64
  %t84 = getelementptr inbounds i8, ptr %t79, i64 %t83
  %t85 = load ptr, ptr %t84, align 8
  %t86 = getelementptr inbounds ptr, ptr %t85, i64 0
  %t87 = load ptr, ptr %t86, align 8
  %t88 = call ptr %t87(ptr %t84, i32 1)
  br label %L4
L4:
  %t89 = load i32, ptr %v65, align 4
  %t90 = getelementptr inbounds i8, ptr %v70, i64 16
  %t91 = getelementptr inbounds i8, ptr %v70, i64 40
  call void @"??1Header@@MEAA@XZ"(ptr %t91)
  call void @"??1Stream@@UEAA@XZ"(ptr %v63)
  ret i32 %t89
}

define linkonce_odr dso_local ptr @"??0Impl@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Impl@@7BBehavior@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8Impl@@7BGeometry@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_7Header@@6B@", ptr %t2, align 8
  store ptr @"??_7Definition@@6B@", ptr %t2, align 8
  br label %L2
L2:
  %t3 = call ptr @"??0Reader@@QEAA@XZ"(ptr %this, i32 0)
  store ptr @"??_7Impl@@6BBehavior@@@", ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Impl@@6BGeometry@@@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %this, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  store ptr @"??_7Impl@@6BDefinition@@@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %this, i64 32
  store i32 3, ptr %t11, align 4
  ret ptr %this
}

$"??0Impl@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Impl@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Impl@@7BBehavior@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8Impl@@7BGeometry@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 40
  %t3 = getelementptr inbounds i8, ptr %other, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  store ptr @"??_7Header@@6B@", ptr %t2, align 8
  store ptr @"??_7Definition@@6B@", ptr %t2, align 8
  br label %L2
L2:
  %t9 = call ptr @"??0Reader@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 0)
  store ptr @"??_7Impl@@6BBehavior@@@", ptr %this, align 8
  %t10 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Impl@@6BGeometry@@@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %this, i64 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t11, i64 %t15
  store ptr @"??_7Impl@@6BDefinition@@@", ptr %t16, align 8
  %t17 = getelementptr inbounds i8, ptr %this, i64 32
  %t18 = getelementptr inbounds i8, ptr %other, i64 32
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %t17, align 4
  store ptr @"??_7Impl@@6BBehavior@@@", ptr %this, align 8
  %t20 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Impl@@6BGeometry@@@", ptr %t20, align 8
  %t21 = getelementptr inbounds i8, ptr %this, i64 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = getelementptr inbounds i8, ptr %t21, i64 %t25
  store ptr @"??_7Impl@@6BDefinition@@@", ptr %t26, align 8
  ret ptr %this
}

$"??0Impl@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Reader@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Behavior@@QEAA@XZ"(ptr %this, i32 0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  %t2 = call ptr @"??0Geometry@@QEAA@XZ"(ptr %t1, i32 0)
  store ptr @"??_7Reader@@6BBehavior@@@", ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Reader@@6BGeometry@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  store ptr @"??_7Reader@@6BDefinition@@@", ptr %t9, align 8
  ret ptr %this
}

$"??0Reader@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Reader@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Behavior@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  %t2 = getelementptr inbounds i8, ptr %other, i64 16
  %t3 = call ptr @"??0Geometry@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2, i32 0)
  store ptr @"??_7Reader@@6BBehavior@@@", ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Reader@@6BGeometry@@@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %this, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  store ptr @"??_7Reader@@6BDefinition@@@", ptr %t10, align 8
  store ptr @"??_7Reader@@6BBehavior@@@", ptr %this, align 8
  %t11 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Reader@@6BGeometry@@@", ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %this, i64 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t12, i64 %t16
  store ptr @"??_7Reader@@6BDefinition@@@", ptr %t17, align 8
  ret ptr %this
}

$"??0Reader@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Behavior@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Behavior@@6B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Behavior@@6BDefinition@@@", ptr %t5, align 8
  ret ptr %this
}

$"??0Behavior@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Geometry@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Geometry@@6B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Geometry@@6BDefinition@@@", ptr %t5, align 8
  ret ptr %this
}

$"??0Geometry@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Behavior@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Behavior@@6B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Behavior@@6BDefinition@@@", ptr %t5, align 8
  store ptr @"??_7Behavior@@6B0@@", ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t6, i64 %t10
  store ptr @"??_7Behavior@@6BDefinition@@@", ptr %t11, align 8
  ret ptr %this
}

$"??0Behavior@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Geometry@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Geometry@@6B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Geometry@@6BDefinition@@@", ptr %t5, align 8
  store ptr @"??_7Geometry@@6B0@@", ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t6, i64 %t10
  store ptr @"??_7Geometry@@6BDefinition@@@", ptr %t11, align 8
  ret ptr %this
}

$"??0Geometry@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Header@@MEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Header@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Header@@MEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Stream@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Stream@@6BReadable@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7Stream@@6BWritable@@@", ptr %t1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @"??1Writable@@MEAA@XZ"(ptr %t3)
  call void @"??1Readable@@MEAA@XZ"(ptr %t2)
  ret void
}

$"??1Stream@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Writable@@MEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Writable@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Writable@@MEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Readable@@MEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Readable@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Readable@@MEAA@XZ" = comdat any

@"??_7Readable@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"_purecall", ptr @"_purecall", ptr @"??_GReadable@@MEAAPEAXI@Z"], comdat, align 8

$"??_7Readable@@6B@" = comdat any

@"??_7Writable@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"??_GWritable@@MEAAPEAXI@Z"], comdat, align 8

$"??_7Writable@@6B@" = comdat any

@"??_7Stream@@6BReadable@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"_purecall", ptr @"_purecall", ptr @"??_GStream@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Stream@@6BReadable@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EStream@@W7EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"??_GStream@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EStream@@W7EAAPEAXI@Z" = comdat any

@"??_7Stream@@6BWritable@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"??_EStream@@W7EAAPEAXI@Z"], comdat, align 8

$"??_7Stream@@6BWritable@@@" = comdat any

@"??_7Memory@@6BReadable@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?read@Memory@@UEAAHPEAVWritable@@H@Z", ptr @"?read@Memory@@UEAAHH@Z", ptr @"??_GMemory@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Memory@@6BReadable@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EMemory@@W7EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"??_GMemory@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EMemory@@W7EAAPEAXI@Z" = comdat any

@"??_7Memory@@6BWritable@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?write@Memory@@UEAAHH@Z", ptr @"??_EMemory@@W7EAAPEAXI@Z"], comdat, align 8

$"??_7Memory@@6BWritable@@@" = comdat any

@"??_7Header@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GHeader@@MEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7Header@@6B@" = comdat any

@"??_7Definition@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GDefinition@@UEAAPEAXI@Z", ptr @"_purecall", ptr @"_purecall"], comdat, align 8

$"??_7Definition@@6B@" = comdat any

@"??_7Impl@@6BBehavior@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?behave@Impl@@UEBAHXZ", ptr @"?unload@Impl@@UEAAHXZ"], comdat, align 8

$"??_7Impl@@6BBehavior@@@" = comdat any

@"??_7Impl@@6BGeometry@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vertices@Impl@@UEBAHXZ"], comdat, align 8

$"??_7Impl@@6BGeometry@@@" = comdat any

@"??_7Impl@@6BDefinition@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GImpl@@UEAAPEAXI@Z", ptr @"?version@Impl@@UEBAHXZ", ptr @"?count@Impl@@UEBAHXZ"], comdat, align 8

$"??_7Impl@@6BDefinition@@@" = comdat any

@"??_7Reader@@6BBehavior@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"_purecall"], comdat, align 8

$"??_7Reader@@6BBehavior@@@" = comdat any

@"??_7Reader@@6BGeometry@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7Reader@@6BGeometry@@@" = comdat any

@"??_7Reader@@6BDefinition@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GReader@@UEAAPEAXI@Z", ptr @"_purecall", ptr @"_purecall"], comdat, align 8

$"??_7Reader@@6BDefinition@@@" = comdat any

@"??_7Behavior@@6B0@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7Behavior@@6B0@@" = comdat any

@"??_7Behavior@@6BDefinition@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GBehavior@@UEAAPEAXI@Z", ptr @"_purecall", ptr @"_purecall"], comdat, align 8

$"??_7Behavior@@6BDefinition@@@" = comdat any

@"??_7Geometry@@6B0@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7Geometry@@6B0@@" = comdat any

@"??_7Geometry@@6BDefinition@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GGeometry@@UEAAPEAXI@Z", ptr @"_purecall", ptr @"_purecall"], comdat, align 8

$"??_7Geometry@@6BDefinition@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GReadable@@MEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Readable@@MEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GReadable@@MEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GWritable@@MEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Writable@@MEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GWritable@@MEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GStream@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Stream@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GStream@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GMemory@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Stream@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GMemory@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GHeader@@MEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Header@@MEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GHeader@@MEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDefinition@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Header@@MEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDefinition@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GImpl@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -40
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  %t1 = getelementptr inbounds i8, ptr %start, i64 40
  call void @"??1Header@@MEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 48)
  br label %L2
L2:
  ret ptr %start
}

$"??_GImpl@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GReader@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @llvm.trap()
  unreachable
}

$"??_GReader@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBehavior@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @llvm.trap()
  unreachable
}

$"??_GBehavior@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GGeometry@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @llvm.trap()
  unreachable
}

$"??_GGeometry@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?read@Memory@@UEAAHPEAVWritable@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %v34, align 4
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t0, i32 %t1)
  %t6 = add nsw i32 %t5, 1
  ret i32 %t6
}

$"?read@Memory@@UEAAHPEAVWritable@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?read@Memory@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v31, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?read@Memory@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?write@Memory@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 %t0, ptr %t2, align 4
  %t3 = load i32, ptr %v36, align 4
  %t4 = mul nsw i32 %t3, 2
  ret i32 %t4
}

$"?write@Memory@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?behave@Impl@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?behave@Impl@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?unload@Impl@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 11
}

$"?unload@Impl@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?vertices@Impl@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 7
}

$"?vertices@Impl@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?version@Impl@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?version@Impl@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@Impl@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?count@Impl@@UEBAHXZ" = comdat any

declare dso_local void @_purecall()

declare void @llvm.trap()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

$"??_8Impl@@7BBehavior@@@" = comdat any

@"??_8Impl@@7BBehavior@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 32], comdat, align 4

$"??_8Impl@@7BGeometry@@@" = comdat any

@"??_8Impl@@7BGeometry@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

