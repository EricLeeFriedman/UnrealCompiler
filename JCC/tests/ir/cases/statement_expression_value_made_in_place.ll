target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?f1@@YA?AUA@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  call void @"??1A@@QEAA@XZ"(ptr %a0)
  ret void
}

define dso_local void @"?f2@@YA?AUA@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v31 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %v31, i32 2)
  %t1 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %ret, ptr %v31)
  call void @"??1A@@QEAA@XZ"(ptr %v31)
  ret void
}

define dso_local void @"?f3@@YA?AUA@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %ret, i32 3)
  ret void
L2:
  %t3 = call ptr @"??0A@@QEAA@H@Z"(ptr %v34, i32 4)
  %t4 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %ret, ptr %v34)
  call void @"??1A@@QEAA@XZ"(ptr %v34)
  ret void
}

define dso_local void @"?f4@@YA?AUA@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  %v37 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %v37, i32 5)
  %t3 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %ret, ptr %v37)
  call void @"??1A@@QEAA@XZ"(ptr %v37)
  br label %L3
L2:
  %t4 = call ptr @"??0A@@QEAA@H@Z"(ptr %ret, i32 6)
  br label %L3
L3:
  ret void
}

define dso_local void @"?take@@YAXUA@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t1)
  call void @"??1A@@QEAA@XZ"(ptr %a0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [8 x i8], align 4
  %v64 = alloca ptr, align 8
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [2 x [4 x i8]], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [8 x i8], align 4
  %v69 = alloca [8 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %v48, i32 10)
  %t1 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v47, ptr %v48)
  call void @"??1A@@QEAA@XZ"(ptr %v48)
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %v50, i32 11)
  %t3 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v49, ptr %v50)
  call void @"??1A@@QEAA@XZ"(ptr %v50)
  %t4 = call ptr @"??0A@@QEAA@H@Z"(ptr %v52, i32 12)
  %t5 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v51, ptr %v52)
  call void @"??1A@@QEAA@XZ"(ptr %v52)
  %t6 = call ptr @"??0A@@QEAA@H@Z"(ptr %v53, i32 13)
  %t7 = call ptr @"??0A@@QEAA@H@Z"(ptr %v55, i32 14)
  %t8 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v55)
  call void @"??1A@@QEAA@XZ"(ptr %v55)
  store ptr %m0, ptr %v54, align 8
  %t9 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v47)
  call void @"?f1@@YA?AUA@@U1@@Z"(ptr sret([4 x i8]) align 4 %v56, ptr %m1)
  call void @"?f2@@YA?AUA@@XZ"(ptr sret([4 x i8]) align 4 %v57)
  call void @"?f3@@YA?AUA@@H@Z"(ptr sret([4 x i8]) align 4 %v58, i32 0)
  call void @"?f3@@YA?AUA@@H@Z"(ptr sret([4 x i8]) align 4 %v59, i32 1)
  call void @"?f4@@YA?AUA@@H@Z"(ptr sret([4 x i8]) align 4 %v60, i32 0)
  call void @"?f4@@YA?AUA@@H@Z"(ptr sret([4 x i8]) align 4 %v61, i32 1)
  %t10 = call ptr @"??0A@@QEAA@H@Z"(ptr %v62, i32 15)
  %t11 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v62)
  call void @"??1A@@QEAA@XZ"(ptr %v62)
  call void @"?take@@YAXUA@@@Z"(ptr %m2)
  %t12 = call ptr @"??0H@@QEAA@XZ"(ptr %v63)
  %t13 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t14 = call ptr @"??0A@@QEAA@H@Z"(ptr %v65, i32 16)
  %t15 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %t13, ptr %v65)
  call void @"??1A@@QEAA@XZ"(ptr %v65)
  store ptr %t13, ptr %v64, align 8
  %t16 = load ptr, ptr %v64, align 8
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L1, label %L2
L1:
  call void @"??1A@@QEAA@XZ"(ptr %t16)
  call void @"??3@YAXPEAX_K@Z"(ptr %t16, i64 4)
  br label %L2
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  %t18 = call ptr @"??0A@@QEAA@H@Z"(ptr %v67, i32 17)
  %t19 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v66, ptr %v67)
  call void @"??1A@@QEAA@XZ"(ptr %v67)
  %t20 = getelementptr inbounds i8, ptr %v66, i64 4
  %t21 = call ptr @"??0A@@QEAA@H@Z"(ptr %t20, i32 18)
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 8, i1 false)
  store i32 1, ptr %v69, align 4
  %t22 = getelementptr inbounds i8, ptr %v69, i64 4
  store i32 2, ptr %t22, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v68, ptr align 4 %v69, i64 8, i1 false)
  %t23 = call ptr @"??0A@@QEAA@H@Z"(ptr %v71, i32 19)
  br label %L3
L3:
  %t24 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v70, ptr %v71)
  call void @"??1A@@QEAA@XZ"(ptr %v71)
  %t25 = call ptr @"??0A@@QEAA@H@Z"(ptr %v73, i32 9)
  %t26 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v72, ptr %v73)
  call void @"??1A@@QEAA@XZ"(ptr %v73)
  %t27 = call i32 (ptr, ...) @"printf"(ptr @.str.1)
  %t28 = load i32, ptr %v47, align 4
  %t29 = load i32, ptr %v49, align 4
  %t30 = add nsw i32 %t28, %t29
  %t31 = load i32, ptr %v51, align 4
  %t32 = add nsw i32 %t30, %t31
  %t33 = load i32, ptr %v53, align 4
  %t34 = add nsw i32 %t32, %t33
  %t35 = load ptr, ptr %v54, align 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t34, %t36
  %t38 = load i32, ptr %v56, align 4
  %t39 = add nsw i32 %t37, %t38
  %t40 = load i32, ptr %v57, align 4
  %t41 = add nsw i32 %t39, %t40
  %t42 = load i32, ptr %v58, align 4
  %t43 = add nsw i32 %t41, %t42
  %t44 = load i32, ptr %v59, align 4
  %t45 = add nsw i32 %t43, %t44
  %t46 = load i32, ptr %v60, align 4
  %t47 = add nsw i32 %t45, %t46
  %t48 = load i32, ptr %v61, align 4
  %t49 = add nsw i32 %t47, %t48
  %t50 = load i32, ptr %v68, align 4
  %t51 = mul nsw i32 %t50, 1000
  %t52 = add nsw i32 %t49, %t51
  %t53 = getelementptr inbounds i8, ptr %v68, i64 4
  %t54 = load i32, ptr %t53, align 4
  %t55 = mul nsw i32 %t54, 10000
  %t56 = add nsw i32 %t52, %t55
  %t57 = load i32, ptr %v70, align 4
  %t58 = add nsw i32 %t56, %t57
  %t59 = load i32, ptr %v63, align 4
  %t60 = add nsw i32 %t58, %t59
  %t61 = getelementptr inbounds i8, ptr %v63, i64 4
  %t62 = load i32, ptr %t61, align 4
  %t63 = add nsw i32 %t60, %t62
  %t64 = sext i32 0 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %v66, i64 %t65
  %t67 = load i32, ptr %t66, align 4
  %t68 = add nsw i32 %t63, %t67
  %t69 = sext i32 1 to i64
  %t70 = mul i64 %t69, 4
  %t71 = getelementptr inbounds i8, ptr %v66, i64 %t70
  %t72 = load i32, ptr %t71, align 4
  %t73 = add nsw i32 %t68, %t72
  %t74 = load i32, ptr %v72, align 4
  %t75 = add nsw i32 %t73, %t74
  call void @"??1A@@QEAA@XZ"(ptr %v72)
  call void @"??1A@@QEAA@XZ"(ptr %v70)
  %t76 = getelementptr inbounds i8, ptr %v66, i64 4
  call void @"??1A@@QEAA@XZ"(ptr %t76)
  call void @"??1A@@QEAA@XZ"(ptr %v66)
  %t77 = getelementptr inbounds i8, ptr %v63, i64 4
  call void @"??1A@@QEAA@XZ"(ptr %t77)
  call void @"??1A@@QEAA@XZ"(ptr %v63)
  call void @"??1A@@QEAA@XZ"(ptr %v61)
  call void @"??1A@@QEAA@XZ"(ptr %v60)
  call void @"??1A@@QEAA@XZ"(ptr %v59)
  call void @"??1A@@QEAA@XZ"(ptr %v58)
  call void @"??1A@@QEAA@XZ"(ptr %v57)
  call void @"??1A@@QEAA@XZ"(ptr %v56)
  call void @"??1A@@QEAA@XZ"(ptr %m0)
  call void @"??1A@@QEAA@XZ"(ptr %v53)
  call void @"??1A@@QEAA@XZ"(ptr %v51)
  call void @"??1A@@QEAA@XZ"(ptr %v49)
  call void @"??1A@@QEAA@XZ"(ptr %v47)
  ret i32 %t75
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %v45, i32 7)
  %t3 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %t1, ptr %v45)
  call void @"??1A@@QEAA@XZ"(ptr %v45)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = call ptr @"??0A@@QEAA@H@Z"(ptr %t4, i32 8)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0H@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [5 x i8] c"t%d \00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"c%d \00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c")%d \00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"(%d \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

