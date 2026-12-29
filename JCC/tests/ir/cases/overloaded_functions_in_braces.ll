target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  ret i32 1
}

define dso_local i32 @"?a@@YAHD@Z"(i8 %a0) {
L0:
  %v24 = alloca i8, align 1
  store i8 %a0, ptr %v24, align 1
  ret i32 2
}

define dso_local i32 @"?b@@YAHH@Z"(i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  ret i32 7
}

define dso_local i32 @"?scalar@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?scalar@@YAHH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  ret i32 5
}

define dso_local i32 @"?listed@@YAHV?$initializer_list@P6AHH@Z@std@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store i32 0, ptr %v40, align 4
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call ptr @"?begin@?$initializer_list@P6AHH@Z@std@@QEBAPEBQ6AHH@ZXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@P6AHH@Z@std@@QEBAPEBQ6AHH@ZXZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %t6, align 8
  store ptr %t7, ptr %v41, align 8
  %t8 = load i32, ptr %v40, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %v41, align 8
  %t11 = call i32 %t10(i32 1)
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v40, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  store ptr %t14, ptr %m0, align 8
  br label %L1
L4:
  %t15 = load i32, ptr %v40, align 4
  ret i32 %t15
}

define dso_local i32 @"?listed@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 5
}

define dso_local i32 @"?bound@@YAHA6AHD@Z@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = trunc i32 1 to i8
  %t2 = call i32 %t0(i8 %t1)
  ret i32 %t2
}

define dso_local i32 @"?bound@@YAHH@Z"(i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  ret i32 5
}

define dso_local i32 @"?of_template@@YAHP6AHD@Z@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = trunc i32 1 to i8
  %t2 = call i32 %t0(i8 %t1)
  ret i32 %t2
}

define dso_local i32 @"?of_template@@YAHH@Z"(i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  ret i32 5
}

define dso_local i32 @"?member@@YAHUPair@@@Z"(ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v60, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = trunc i32 1 to i8
  %t8 = call i32 %t6(i8 %t7)
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

define dso_local i32 @"?member@@YAHH@Z"(i32 %a0) {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  ret i32 5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [16 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [16 x i8], align 8
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [24 x i8], align 8
  %m18 = alloca [16 x i8], align 8
  %v87 = alloca i32, align 4
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca [4 x i8], align 4
  %t0 = call i32 @"?scalar@@YAHP6AHH@Z@Z"(ptr @"?a@@YAHH@Z")
  store ptr @"?a@@YAHH@Z", ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr @"?b@@YAHH@Z", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr @"?a@@YAHH@Z", ptr %t2, align 8
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 24
  store ptr %t4, ptr %t3, align 8
  %t5 = call i32 @"?listed@@YAHV?$initializer_list@P6AHH@Z@std@@@Z"(ptr %m0)
  %t6 = mul nsw i32 2, %t5
  %t7 = add nsw i32 %t0, %t6
  %t8 = call i32 @"?bound@@YAHA6AHD@Z@Z"(ptr @"?a@@YAHD@Z")
  %t9 = mul nsw i32 3, %t8
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?of_template@@YAHP6AHD@Z@Z"(ptr @"??$sized@D@@YAHD@Z")
  %t12 = mul nsw i32 5, %t11
  %t13 = add nsw i32 %t10, %t12
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  store ptr @"?a@@YAHH@Z", ptr %m2, align 8
  %t14 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr @"?a@@YAHD@Z", ptr %t14, align 8
  %t15 = call i32 @"?member@@YAHUPair@@@Z"(ptr %m2)
  %t16 = mul nsw i32 7, %t15
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v87, align 4
  %t18 = load i32, ptr %v87, align 4
  %t19 = mul nsw i32 %t18, 10
  store ptr @"?a@@YAHD@Z", ptr %m4, align 8
  store ptr %m4, ptr %m3, align 8
  %t20 = getelementptr inbounds i8, ptr %m3, i64 8
  %t21 = getelementptr inbounds i8, ptr %m4, i64 8
  store ptr %t21, ptr %t20, align 8
  %t22 = call i32 @"??$deduced@D@@YAHDV?$initializer_list@P6AHD@Z@std@@@Z"(i8 97, ptr %m3)
  %t23 = add nsw i32 %t19, %t22
  store ptr @"?a@@YAHH@Z", ptr %m6, align 8
  store ptr %m6, ptr %m5, align 8
  %t24 = getelementptr inbounds i8, ptr %m5, i64 8
  %t25 = getelementptr inbounds i8, ptr %m6, i64 8
  store ptr %t25, ptr %t24, align 8
  %t26 = call i32 @"??$deduced@H@@YAHHV?$initializer_list@P6AHH@Z@std@@@Z"(i32 1, ptr %m5)
  %t27 = mul nsw i32 3, %t26
  %t28 = add nsw i32 %t23, %t27
  store i32 %t28, ptr %v87, align 4
  store ptr @"?a@@YAHD@Z", ptr %m8, align 8
  store ptr %m8, ptr %m7, align 8
  %t29 = getelementptr inbounds i8, ptr %m7, i64 8
  %t30 = getelementptr inbounds i8, ptr %m8, i64 8
  store ptr %t30, ptr %t29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m7, i64 16, i1 false)
  %t31 = call ptr @"??0Listed@@QEAA@V?$initializer_list@P6AHD@Z@std@@@Z"(ptr %v88, ptr %m9)
  store ptr @"?a@@YAHD@Z", ptr %m11, align 8
  %t32 = getelementptr inbounds i8, ptr %m11, i64 8
  store ptr @"?a@@YAHD@Z", ptr %t32, align 8
  store ptr %m11, ptr %m10, align 8
  %t33 = getelementptr inbounds i8, ptr %m10, i64 8
  %t34 = getelementptr inbounds i8, ptr %m11, i64 16
  store ptr %t34, ptr %t33, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m10, i64 16, i1 false)
  %t35 = call ptr @"??0Listed@@QEAA@V?$initializer_list@P6AHD@Z@std@@@Z"(ptr %v89, ptr %m12)
  store ptr @"?a@@YAHD@Z", ptr %m14, align 8
  store ptr %m14, ptr %m13, align 8
  %t36 = getelementptr inbounds i8, ptr %m13, i64 8
  %t37 = getelementptr inbounds i8, ptr %m14, i64 8
  store ptr %t37, ptr %t36, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %m13, i64 16, i1 false)
  %t38 = call ptr @"??0Listed@@QEAA@V?$initializer_list@P6AHD@Z@std@@@Z"(ptr %v90, ptr %m15)
  %t39 = call ptr @"??0Made@@QEAA@P6AHD@Z@Z"(ptr %v91, ptr @"?a@@YAHD@Z")
  %t40 = load i32, ptr %v87, align 4
  %t41 = mul nsw i32 %t40, 3
  %t42 = load i32, ptr %v88, align 4
  %t43 = add nsw i32 %t41, %t42
  %t44 = load i32, ptr %v89, align 4
  %t45 = mul nsw i32 2, %t44
  %t46 = add nsw i32 %t43, %t45
  %t47 = load i32, ptr %v90, align 4
  %t48 = mul nsw i32 3, %t47
  %t49 = add nsw i32 %t46, %t48
  %t50 = load i32, ptr %v91, align 4
  %t51 = mul nsw i32 5, %t50
  %t52 = add nsw i32 %t49, %t51
  %t53 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr @"?a@@YAHD@Z", ptr %m17, align 8
  %t54 = getelementptr inbounds i8, ptr %m17, i64 8
  store ptr @"?a@@YAHD@Z", ptr %t54, align 8
  %t55 = getelementptr inbounds i8, ptr %m17, i64 16
  store ptr @"?a@@YAHD@Z", ptr %t55, align 8
  store ptr %m17, ptr %m16, align 8
  %t56 = getelementptr inbounds i8, ptr %m16, i64 8
  %t57 = getelementptr inbounds i8, ptr %m17, i64 24
  store ptr %t57, ptr %t56, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m18, ptr align 8 %m16, i64 16, i1 false)
  %t58 = call ptr @"??0Listed@@QEAA@V?$initializer_list@P6AHD@Z@std@@@Z"(ptr %t53, ptr %m18)
  %t59 = load i32, ptr %t53, align 4
  %t60 = add nsw i32 %t52, %t59
  ret i32 %t60
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@P6AHH@Z@std@@QEBAPEBQ6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@P6AHH@Z@std@@QEBAPEBQ6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@P6AHH@Z@std@@QEBAPEBQ6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@P6AHH@Z@std@@QEBAPEBQ6AHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sized@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v29 = alloca i8, align 1
  store i8 %a0, ptr %v29, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$sized@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@D@@YAHDV?$initializer_list@P6AHD@Z@std@@@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v65 = alloca i8, align 1
  %v67 = alloca ptr, align 8
  store i8 %a0, ptr %v65, align 1
  store ptr %a1, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = call ptr @"?begin@?$initializer_list@P6AHD@Z@std@@QEBAPEBQ6AHD@ZXZ"(ptr %t0)
  %t2 = load ptr, ptr %t1, align 8
  %t3 = trunc i32 1 to i8
  %t4 = call i32 %t2(i8 %t3)
  ret i32 %t4
}

$"??$deduced@D@@YAHDV?$initializer_list@P6AHD@Z@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@H@@YAHHV?$initializer_list@P6AHH@Z@std@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v65 = alloca i32, align 4
  %v67 = alloca ptr, align 8
  store i32 %a0, ptr %v65, align 4
  store ptr %a1, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = call ptr @"?begin@?$initializer_list@P6AHH@Z@std@@QEBAPEBQ6AHH@ZXZ"(ptr %t0)
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(i32 1)
  ret i32 %t3
}

$"??$deduced@H@@YAHHV?$initializer_list@P6AHH@Z@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Listed@@QEAA@V?$initializer_list@P6AHD@Z@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v74, align 8
  %t3 = call ptr @"?begin@?$initializer_list@P6AHD@Z@std@@QEBAPEBQ6AHD@ZXZ"(ptr %t2)
  %t4 = load ptr, ptr %t3, align 8
  %t5 = trunc i32 1 to i8
  %t6 = call i32 %t4(i8 %t5)
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v74, align 8
  %t9 = call i64 @"?size@?$initializer_list@P6AHD@Z@std@@QEBA_KXZ"(ptr %t8)
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Listed@@QEAA@V?$initializer_list@P6AHD@Z@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@P6AHD@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v82, align 8
  %t3 = trunc i32 1 to i8
  %t4 = call i32 %t2(i8 %t3)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Made@@QEAA@P6AHD@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@P6AHD@Z@std@@QEBAPEBQ6AHD@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@P6AHD@Z@std@@QEBAPEBQ6AHD@ZXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@P6AHD@Z@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@P6AHD@Z@std@@QEBA_KXZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

