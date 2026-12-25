target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0Other@@QEAA@U?$initializer_list@UE@@@std@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 20, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local i32 @"?by_own@@YAHUOwn@@@Z"(ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?by_other@@YAHUOther@@@Z"(ptr %a0) {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?by_plain@@YAHUPlain@@@Z"(ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local void @"?own_of@@YA?AUOwn@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = call ptr @"??0Own@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t0)
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0Own@@QEAA@U?$initializer_list@UOwn@@@std@@@Z"(ptr %ret, ptr %m2)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [16 x i8], align 8
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [16 x i8], align 8
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [16 x i8], align 8
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [16 x i8], align 8
  %m23 = alloca [4 x i8], align 4
  %m24 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %t0 = call ptr @"??0Own@@QEAA@H@Z"(ptr %v69, i32 1)
  %t1 = call ptr @"??0Other@@QEAA@XZ"(ptr %v70)
  %t2 = call ptr @"??0Plain@@QEAA@XZ"(ptr %v71)
  %t3 = call ptr @"??0Plain@@QEAA@XZ"(ptr %v72)
  %t4 = call ptr @"??0Own@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v69)
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0Own@@QEAA@U?$initializer_list@UOwn@@@std@@@Z"(ptr %v73, ptr %m2)
  %t7 = call ptr @"??0Own@@QEAA@AEBU0@@Z"(ptr %m4, ptr %v69)
  store ptr %m4, ptr %m3, align 8
  %t8 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 1, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t9 = call ptr @"??0Own@@QEAA@U?$initializer_list@UOwn@@@std@@@Z"(ptr %v74, ptr %m5)
  %t10 = call ptr @"??0E@@QEAA@AEBUOther@@@Z"(ptr %m7, ptr %v70)
  store ptr %m7, ptr %m6, align 8
  %t11 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 1, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t12 = call ptr @"??0Other@@QEAA@U?$initializer_list@UE@@@std@@@Z"(ptr %v75, ptr %m8)
  %t13 = call ptr @"??0E@@QEAA@AEBUOther@@@Z"(ptr %m10, ptr %v70)
  store ptr %m10, ptr %m9, align 8
  %t14 = getelementptr inbounds i8, ptr %m9, i64 8
  store i64 1, ptr %t14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t15 = call ptr @"??0Other@@QEAA@U?$initializer_list@UE@@@std@@@Z"(ptr %v76, ptr %m11)
  %t16 = call ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %v77, ptr %v71)
  %t17 = call ptr @"??0Plain@@QEAA@XZ"(ptr %v78)
  %t18 = call ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %v79, ptr %v72)
  %t19 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t20 = call ptr @"??0Own@@QEAA@AEBU0@@Z"(ptr %m13, ptr %v69)
  store ptr %m13, ptr %m12, align 8
  %t21 = getelementptr inbounds i8, ptr %m12, i64 8
  store i64 1, ptr %t21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %m12, i64 16, i1 false)
  %t22 = call ptr @"??0Own@@QEAA@U?$initializer_list@UOwn@@@std@@@Z"(ptr %t19, ptr %m14)
  store ptr %t19, ptr %v80, align 8
  %t23 = load i32, ptr %v73, align 4
  store i32 %t23, ptr %v81, align 4
  %t24 = load i32, ptr %v81, align 4
  %t25 = mul nsw i32 %t24, 31
  %t26 = load i32, ptr %v74, align 4
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v81, align 4
  %t28 = load i32, ptr %v81, align 4
  %t29 = mul nsw i32 %t28, 31
  %t30 = load i32, ptr %v75, align 4
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v81, align 4
  %t32 = load i32, ptr %v81, align 4
  %t33 = mul nsw i32 %t32, 31
  %t34 = load i32, ptr %v76, align 4
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v81, align 4
  %t36 = load i32, ptr %v81, align 4
  %t37 = mul nsw i32 %t36, 31
  %t38 = load i32, ptr %v77, align 4
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v81, align 4
  %t40 = load i32, ptr %v81, align 4
  %t41 = mul nsw i32 %t40, 31
  %t42 = load i32, ptr %v78, align 4
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v81, align 4
  %t44 = load i32, ptr %v81, align 4
  %t45 = mul nsw i32 %t44, 31
  %t46 = load i32, ptr %v79, align 4
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v81, align 4
  %t48 = load i32, ptr %v81, align 4
  %t49 = mul nsw i32 %t48, 31
  %t50 = load ptr, ptr %v80, align 8
  %t51 = load i32, ptr %t50, align 4
  %t52 = add nsw i32 %t49, %t51
  store i32 %t52, ptr %v81, align 4
  %t53 = load i32, ptr %v81, align 4
  %t54 = mul nsw i32 %t53, 31
  %t55 = call ptr @"??0Own@@QEAA@AEBU0@@Z"(ptr %m17, ptr %v69)
  store ptr %m17, ptr %m16, align 8
  %t56 = getelementptr inbounds i8, ptr %m16, i64 8
  store i64 1, ptr %t56, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m18, ptr align 8 %m16, i64 16, i1 false)
  %t57 = call ptr @"??0Own@@QEAA@U?$initializer_list@UOwn@@@std@@@Z"(ptr %m15, ptr %m18)
  %t58 = call i32 @"?by_own@@YAHUOwn@@@Z"(ptr %m15)
  %t59 = add nsw i32 %t54, %t58
  store i32 %t59, ptr %v81, align 4
  %t60 = load i32, ptr %v81, align 4
  %t61 = mul nsw i32 %t60, 31
  %t62 = call ptr @"??0E@@QEAA@AEBUOther@@@Z"(ptr %m21, ptr %v70)
  store ptr %m21, ptr %m20, align 8
  %t63 = getelementptr inbounds i8, ptr %m20, i64 8
  store i64 1, ptr %t63, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m22, ptr align 8 %m20, i64 16, i1 false)
  %t64 = call ptr @"??0Other@@QEAA@U?$initializer_list@UE@@@std@@@Z"(ptr %m19, ptr %m22)
  %t65 = call i32 @"?by_other@@YAHUOther@@@Z"(ptr %m19)
  %t66 = add nsw i32 %t61, %t65
  store i32 %t66, ptr %v81, align 4
  %t67 = load i32, ptr %v81, align 4
  %t68 = mul nsw i32 %t67, 31
  %t69 = call ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %m23, ptr %v71)
  %t70 = call i32 @"?by_plain@@YAHUPlain@@@Z"(ptr %m23)
  %t71 = add nsw i32 %t68, %t70
  store i32 %t71, ptr %v81, align 4
  %t72 = load i32, ptr %v81, align 4
  %t73 = mul nsw i32 %t72, 31
  call void @"?own_of@@YA?AUOwn@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %m24, ptr %v69)
  %t74 = load i32, ptr %m24, align 4
  %t75 = add nsw i32 %t73, %t74
  store i32 %t75, ptr %v81, align 4
  %t76 = load i32, ptr %v81, align 4
  ret i32 %t76
}

define linkonce_odr dso_local ptr @"??0Own@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Own@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Own@@QEAA@U?$initializer_list@UOwn@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = call i64 @"?size@?$initializer_list@UOwn@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 10, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Own@@QEAA@U?$initializer_list@UOwn@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Own@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Own@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Other@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Other@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Plain@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@AEBUOther@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0E@@QEAA@AEBUOther@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Plain@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UOwn@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UOwn@@@std@@QEBA_KXZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

