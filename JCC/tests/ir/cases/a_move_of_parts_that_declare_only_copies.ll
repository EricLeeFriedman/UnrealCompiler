target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca [24 x i8], align 8
  %v54 = alloca [24 x i8], align 8
  %v55 = alloca i32, align 4
  %v56 = alloca [24 x i8], align 8
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca [8 x i8], align 4
  %v60 = alloca [8 x i8], align 4
  %v61 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Value@@QEAA@XZ"(ptr %v53)
  %t1 = getelementptr inbounds i8, ptr %v53, i64 12
  store i32 5, ptr %t1, align 4
  store ptr @"??_7Option@@6B@", ptr %v54, align 8
  store ptr @"??_7Copied@@6B@", ptr %v54, align 8
  %t2 = getelementptr inbounds i8, ptr %v54, i64 8
  %t3 = getelementptr inbounds i8, ptr %v53, i64 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr %t2, align 1
  %t7 = getelementptr inbounds i8, ptr %v54, i64 12
  %t8 = getelementptr inbounds i8, ptr %v53, i64 12
  %t9 = call ptr @"??0Owned@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  store ptr @"??_7Value@@6B@", ptr %v54, align 8
  %t10 = getelementptr inbounds i8, ptr %v54, i64 16
  %t11 = getelementptr inbounds i8, ptr %v53, i64 16
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  %t13 = getelementptr inbounds i8, ptr %v53, i64 12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = getelementptr inbounds i8, ptr %v54, i64 12
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  store i32 %t18, ptr %v55, align 4
  %t19 = call ptr @"??0Value@@QEAA@XZ"(ptr %v56)
  %t20 = getelementptr inbounds i8, ptr %v56, i64 8
  %t21 = getelementptr inbounds i8, ptr %v54, i64 8
  %t22 = load i8, ptr %t21, align 1
  %t23 = trunc i8 %t22 to i1
  %t24 = zext i1 %t23 to i8
  store i8 %t24, ptr %t20, align 1
  %t25 = getelementptr inbounds i8, ptr %v56, i64 12
  %t26 = getelementptr inbounds i8, ptr %v54, i64 12
  %t27 = call ptr @"??4Owned@@QEAAAEAU0@AEBU0@@Z"(ptr %t25, ptr %t26)
  %t28 = getelementptr inbounds i8, ptr %v56, i64 16
  %t29 = getelementptr inbounds i8, ptr %v54, i64 16
  %t30 = load i32, ptr %t29, align 4
  store i32 %t30, ptr %t28, align 4
  %t31 = load i32, ptr %v55, align 4
  %t32 = mul nsw i32 %t31, 10
  %t33 = getelementptr inbounds i8, ptr %v54, i64 12
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t32, %t34
  store i32 %t35, ptr %v55, align 4
  %t36 = call ptr @"??0Owned@@QEAA@XZ"(ptr %v57)
  %t37 = getelementptr inbounds i8, ptr %v57, i64 4
  %t38 = call ptr @"??0Owned@@QEAA@XZ"(ptr %t37)
  store i32 3, ptr %v57, align 4
  %t39 = getelementptr inbounds i8, ptr %v57, i64 4
  store i32 4, ptr %t39, align 4
  %t40 = call ptr @"??0Owned@@QEAA@AEBU0@@Z"(ptr %v58, ptr %v57)
  %t41 = getelementptr inbounds i8, ptr %v58, i64 4
  %t42 = getelementptr inbounds i8, ptr %v57, i64 4
  %t43 = call ptr @"??0Owned@@QEAA@$$QEAU0@@Z"(ptr %t41, ptr %t42)
  %t44 = load i32, ptr %v55, align 4
  %t45 = mul nsw i32 %t44, 10
  %t46 = load i32, ptr %v57, align 4
  %t47 = add nsw i32 %t45, %t46
  %t48 = getelementptr inbounds i8, ptr %v57, i64 4
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t47, %t49
  store i32 %t50, ptr %v55, align 4
  %t51 = call ptr @"??0Owned@@QEAA@XZ"(ptr %v59)
  %t52 = getelementptr inbounds i8, ptr %v59, i64 4
  %t53 = call ptr @"??0Owned@@QEAA@XZ"(ptr %t52)
  %t54 = call ptr @"??4Owned@@QEAAAEAU0@AEBU0@@Z"(ptr %v59, ptr %v58)
  %t55 = getelementptr inbounds i8, ptr %v59, i64 4
  %t56 = getelementptr inbounds i8, ptr %v58, i64 4
  %t57 = call ptr @"??4Owned@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t55, ptr %t56)
  %t58 = load i32, ptr %v55, align 4
  %t59 = mul nsw i32 %t58, 10
  %t60 = load i32, ptr %v58, align 4
  %t61 = add nsw i32 %t59, %t60
  %t62 = getelementptr inbounds i8, ptr %v58, i64 4
  %t63 = load i32, ptr %t62, align 4
  %t64 = add nsw i32 %t61, %t63
  store i32 %t64, ptr %v55, align 4
  %t65 = call ptr @"??0Owned@@QEAA@XZ"(ptr %v60)
  %t66 = getelementptr inbounds i8, ptr %v60, i64 4
  %t67 = call ptr @"??0Owned@@QEAA@XZ"(ptr %t66)
  %t68 = sext i32 1 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %v60, i64 %t69
  store i32 6, ptr %t70, align 4
  %t71 = call ptr @"??0Owned@@QEAA@AEBU0@@Z"(ptr %v61, ptr %v60)
  %t72 = getelementptr inbounds i8, ptr %v61, i64 4
  %t73 = getelementptr inbounds i8, ptr %v60, i64 4
  %t74 = call ptr @"??0Owned@@QEAA@AEBU0@@Z"(ptr %t72, ptr %t73)
  %t75 = load i32, ptr %v55, align 4
  %t76 = mul nsw i32 %t75, 10
  %t77 = sext i32 1 to i64
  %t78 = mul i64 %t77, 4
  %t79 = getelementptr inbounds i8, ptr %v60, i64 %t78
  %t80 = load i32, ptr %t79, align 4
  %t81 = add nsw i32 %t76, %t80
  %t82 = sext i32 1 to i64
  %t83 = mul i64 %t82, 4
  %t84 = getelementptr inbounds i8, ptr %v61, i64 %t83
  %t85 = load i32, ptr %t84, align 4
  %t86 = add nsw i32 %t81, %t85
  %t87 = getelementptr inbounds i8, ptr %v56, i64 16
  %t88 = load i32, ptr %t87, align 4
  %t89 = add nsw i32 %t86, %t88
  %t90 = getelementptr inbounds i8, ptr %v61, i64 4
  call void @"??1Ended@@QEAA@XZ"(ptr %t90)
  call void @"??1Ended@@QEAA@XZ"(ptr %v61)
  %t91 = getelementptr inbounds i8, ptr %v60, i64 4
  call void @"??1Ended@@QEAA@XZ"(ptr %t91)
  call void @"??1Ended@@QEAA@XZ"(ptr %v60)
  %t92 = getelementptr inbounds i8, ptr %v59, i64 4
  call void @"??1Owned@@QEAA@XZ"(ptr %t92)
  call void @"??1Ended@@QEAA@XZ"(ptr %v59)
  %t93 = getelementptr inbounds i8, ptr %v58, i64 4
  call void @"??1Owned@@QEAA@XZ"(ptr %t93)
  call void @"??1Ended@@QEAA@XZ"(ptr %v58)
  %t94 = getelementptr inbounds i8, ptr %v57, i64 4
  call void @"??1Owned@@QEAA@XZ"(ptr %t94)
  call void @"??1Ended@@QEAA@XZ"(ptr %v57)
  %t95 = getelementptr inbounds i8, ptr %v56, i64 12
  call void @"??1Owned@@QEAA@XZ"(ptr %t95)
  call void @"??1Option@@UEAA@XZ"(ptr %v56)
  %t96 = getelementptr inbounds i8, ptr %v54, i64 12
  call void @"??1Owned@@QEAA@XZ"(ptr %t96)
  call void @"??1Option@@UEAA@XZ"(ptr %v54)
  %t97 = getelementptr inbounds i8, ptr %v53, i64 12
  call void @"??1Owned@@QEAA@XZ"(ptr %t97)
  call void @"??1Option@@UEAA@XZ"(ptr %v53)
  ret i32 %t89
}

define linkonce_odr dso_local ptr @"??0Value@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Copied@@QEAA@XZ"(ptr %t0)
  store ptr @"??_7Value@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Value@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Owned@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Owned@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Owned@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4Owned@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Owned@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Owned@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Owned@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v17, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Owned@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Owned@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v21, align 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Owned@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Ended@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??1Owned@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??1Ended@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Owned@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Owned@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Option@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Option@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Option@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Copied@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Option@@6B@", ptr %t0, align 8
  store ptr @"??_7Copied@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = zext i1 true to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr %t1, i64 12
  %t5 = call ptr @"??0Owned@@QEAA@XZ"(ptr %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Copied@@QEAA@XZ" = comdat any

@"??_7Option@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GOption@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Option@@6B@" = comdat any

@"??_7Copied@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GCopied@@MEAAPEAXI@Z"], comdat, align 8

$"??_7Copied@@6B@" = comdat any

@"??_7Value@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GValue@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Value@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GOption@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Option@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GOption@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GCopied@@MEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 12
  call void @"??1Owned@@QEAA@XZ"(ptr %t0)
  call void @"??1Option@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GCopied@@MEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GValue@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 12
  call void @"??1Owned@@QEAA@XZ"(ptr %t0)
  call void @"??1Option@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GValue@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

