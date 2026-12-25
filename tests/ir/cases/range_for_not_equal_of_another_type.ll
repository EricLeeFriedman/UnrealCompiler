target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??9@YAHUIt@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v16 = alloca [4 x i8], align 4
  %v17 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v16, align 4
  store i32 %a1, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr %v16, align 4
  %t2 = sub nsw i32 %t0, %t1
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [8 x i8], align 4
  %m16 = alloca [8 x i8], align 4
  %m17 = alloca [16 x i8], align 8
  %m18 = alloca [8 x i8], align 4
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %v63 = alloca double, align 8
  %v64 = alloca i32, align 4
  store i32 0, ptr %v60, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 4, ptr %t0, align 4
  call void @"?begin@?$R@UIt@@@@QEBA?AUIt@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m1)
  call void @"?end@?$R@UIt@@@@QEBA?AUIt@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m2)
  br label %L1
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %m2, i64 4, i1 false)
  %t2 = load i32, ptr %m4, align 4
  %t3 = call i32 @"??9@YAHUIt@@0@Z"(i32 %t1, i32 %t2)
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = call i32 @"??DIt@@QEBAHXZ"(ptr %m1)
  store i32 %t5, ptr %v61, align 4
  %t6 = load i32, ptr %v61, align 4
  %t7 = load i32, ptr %v60, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v60, align 4
  br label %L3
L3:
  %t9 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m1)
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 1, ptr %m5, align 4
  %t10 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 4, i1 false)
  store i32 4, ptr %t10, align 4
  call void @"?begin@?$R@UJt@@@@QEBA?AUJt@@XZ"(ptr %m5, ptr sret([4 x i8]) align 4 %m6)
  call void @"?end@?$R@UJt@@@@QEBA?AUJt@@XZ"(ptr %m5, ptr sret([4 x i8]) align 4 %m7)
  br label %L5
L5:
  call void @"??9Jt@@QEBA?AUBl@@AEBU0@@Z"(ptr %m6, ptr sret([4 x i8]) align 4 %m8, ptr %m7)
  %t11 = call zeroext i1 @"??BBl@@QEBA_NXZ"(ptr %m8)
  br i1 %t11, label %L6, label %L8
L6:
  %t12 = call i32 @"??DJt@@QEBAHXZ"(ptr %m6)
  store i32 %t12, ptr %v62, align 4
  %t13 = load i32, ptr %v62, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load i32, ptr %v60, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v60, align 4
  br label %L7
L7:
  call void @"??EJt@@QEAAXXZ"(ptr %m6)
  br label %L5
L8:
  call void @llvm.memset.p0.i64(ptr align 8 %m9, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m9, i8 0, i64 8, i1 false)
  %t17 = sitofp i32 1 to double
  store double %t17, ptr %m9, align 8
  %t18 = getelementptr inbounds i8, ptr %m9, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t18, i8 0, i64 8, i1 false)
  %t19 = sitofp i32 4 to double
  store double %t19, ptr %t18, align 8
  call void @"?begin@?$R@UDt@@@@QEBA?AUDt@@XZ"(ptr %m9, ptr sret([8 x i8]) align 8 %m10)
  call void @"?end@?$R@UDt@@@@QEBA?AUDt@@XZ"(ptr %m9, ptr sret([8 x i8]) align 8 %m11)
  br label %L9
L9:
  %t20 = call double @"??9Dt@@QEBANAEBU0@@Z"(ptr %m10, ptr %m11)
  %t21 = fcmp une double %t20, 0.0
  br i1 %t21, label %L10, label %L12
L10:
  %t22 = call double @"??DDt@@QEBANXZ"(ptr %m10)
  store double %t22, ptr %v63, align 8
  %t23 = load double, ptr %v63, align 8
  %t24 = sitofp i32 100 to double
  %t25 = fmul double %t23, %t24
  %t26 = load i32, ptr %v60, align 4
  %t27 = sitofp i32 %t26 to double
  %t28 = fadd double %t27, %t25
  %t29 = fptosi double %t28 to i32
  store i32 %t29, ptr %v60, align 4
  br label %L11
L11:
  call void @"??EDt@@QEAAXXZ"(ptr %m10)
  br label %L9
L12:
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 4, i1 false)
  store i32 1, ptr %m12, align 4
  %t30 = getelementptr inbounds i8, ptr %m12, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t30, i8 0, i64 4, i1 false)
  store i32 4, ptr %t30, align 4
  call void @"?begin@?$R@UPt@@@@QEBA?AUPt@@XZ"(ptr %m12, ptr sret([4 x i8]) align 4 %m13)
  call void @"?end@?$R@UPt@@@@QEBA?AUPt@@XZ"(ptr %m12, ptr sret([4 x i8]) align 4 %m14)
  br label %L13
L13:
  %t31 = call ptr @"??9Pt@@QEBAPEAHAEBU0@@Z"(ptr %m13, ptr %m14)
  %t32 = icmp ne ptr %t31, null
  br i1 %t32, label %L14, label %L16
L14:
  %t33 = call i32 @"??DPt@@QEBAHXZ"(ptr %m13)
  store i32 %t33, ptr %v64, align 4
  %t34 = load i32, ptr %v64, align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = load i32, ptr %v60, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v60, align 4
  br label %L15
L15:
  call void @"??EPt@@QEAAXXZ"(ptr %m13)
  br label %L13
L16:
  %t38 = load i32, ptr %v60, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m15, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m15, i8 0, i64 4, i1 false)
  store i32 1, ptr %m15, align 4
  %t39 = getelementptr inbounds i8, ptr %m15, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t39, i8 0, i64 4, i1 false)
  store i32 5, ptr %t39, align 4
  %t40 = load i64, ptr %m15, align 4
  %t41 = call i32 @"??$sum@UIt@@@@YAHU?$R@UIt@@@@@Z"(i64 %t40)
  %t42 = mul nsw i32 %t41, 2
  %t43 = add nsw i32 %t38, %t42
  call void @llvm.memset.p0.i64(ptr align 4 %m16, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m16, i8 0, i64 4, i1 false)
  store i32 1, ptr %m16, align 4
  %t44 = getelementptr inbounds i8, ptr %m16, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t44, i8 0, i64 4, i1 false)
  store i32 5, ptr %t44, align 4
  %t45 = load i64, ptr %m16, align 4
  %t46 = call i32 @"??$sum@UJt@@@@YAHU?$R@UJt@@@@@Z"(i64 %t45)
  %t47 = mul nsw i32 %t46, 3
  %t48 = add nsw i32 %t43, %t47
  call void @llvm.memset.p0.i64(ptr align 8 %m17, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m17, i8 0, i64 8, i1 false)
  %t49 = sitofp i32 1 to double
  store double %t49, ptr %m17, align 8
  %t50 = getelementptr inbounds i8, ptr %m17, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t50, i8 0, i64 8, i1 false)
  %t51 = sitofp i32 5 to double
  store double %t51, ptr %t50, align 8
  %t52 = call i32 @"??$sum@UDt@@@@YAHU?$R@UDt@@@@@Z"(ptr %m17)
  %t53 = mul nsw i32 %t52, 4
  %t54 = add nsw i32 %t48, %t53
  call void @llvm.memset.p0.i64(ptr align 4 %m18, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m18, i8 0, i64 4, i1 false)
  store i32 1, ptr %m18, align 4
  %t55 = getelementptr inbounds i8, ptr %m18, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t55, i8 0, i64 4, i1 false)
  store i32 5, ptr %t55, align 4
  %t56 = load i64, ptr %m18, align 4
  %t57 = call i32 @"??$sum@UPt@@@@YAHU?$R@UPt@@@@@Z"(i64 %t56)
  %t58 = mul nsw i32 %t57, 5
  %t59 = add nsw i32 %t54, %t58
  ret i32 %t59
}

define linkonce_odr dso_local void @"?begin@?$R@UIt@@@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?begin@?$R@UIt@@@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@?$R@UIt@@@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t1, i64 4, i1 false)
  ret void
}

$"?end@?$R@UIt@@@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??DIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??DIt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@?$R@UJt@@@@QEBA?AUJt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?begin@?$R@UJt@@@@QEBA?AUJt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@?$R@UJt@@@@QEBA?AUJt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t1, i64 4, i1 false)
  ret void
}

$"?end@?$R@UJt@@@@QEBA?AUJt@@XZ" = comdat any

define linkonce_odr dso_local void @"??9Jt@@QEBA?AUBl@@AEBU0@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t1, %t3
  store i32 %t4, ptr %ret, align 4
  ret void
}

$"??9Jt@@QEBA?AUBl@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BBl@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BBl@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??DJt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??DJt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??EJt@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"??EJt@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?begin@?$R@UDt@@@@QEBA?AUDt@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 8, i1 false)
  ret void
}

$"?begin@?$R@UDt@@@@QEBA?AUDt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@?$R@UDt@@@@QEBA?AUDt@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t1, i64 8, i1 false)
  ret void
}

$"?end@?$R@UDt@@@@QEBA?AUDt@@XZ" = comdat any

define linkonce_odr dso_local double @"??9Dt@@QEBANAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fsub double %t1, %t3
  ret double %t4
}

$"??9Dt@@QEBANAEBU0@@Z" = comdat any

define linkonce_odr dso_local double @"??DDt@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

$"??DDt@@QEBANXZ" = comdat any

define linkonce_odr dso_local void @"??EDt@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 1 to double
  %t3 = fadd double %t1, %t2
  store double %t3, ptr %t0, align 8
  ret void
}

$"??EDt@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?begin@?$R@UPt@@@@QEBA?AUPt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?begin@?$R@UPt@@@@QEBA?AUPt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@?$R@UPt@@@@QEBA?AUPt@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t1, i64 4, i1 false)
  ret void
}

$"?end@?$R@UPt@@@@QEBA?AUPt@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??9Pt@@QEBAPEAHAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi ptr [ null, %L1 ], [ @"?z@?1???9Pt@@QEBAPEAHAEBU1@@Z@4HA", %L2 ]
  ret ptr %t5
}

$"??9Pt@@QEBAPEAHAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??DPt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??DPt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??EPt@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"??EPt@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@UIt@@@@YAHU?$R@UIt@@@@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i64 %a0, ptr %v54, align 4
  store i32 0, ptr %v57, align 4
  call void @"?begin@?$R@UIt@@@@QEBA?AUIt@@XZ"(ptr %v54, ptr sret([4 x i8]) align 4 %m0)
  call void @"?end@?$R@UIt@@@@QEBA?AUIt@@XZ"(ptr %v54, ptr sret([4 x i8]) align 4 %m1)
  br label %L1
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m0, i64 4, i1 false)
  %t0 = load i32, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m3, align 4
  %t2 = call i32 @"??9@YAHUIt@@0@Z"(i32 %t0, i32 %t1)
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = call i32 @"??DIt@@QEBAHXZ"(ptr %m0)
  store i32 %t4, ptr %v58, align 4
  %t5 = load i32, ptr %v57, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = load i32, ptr %v58, align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v57, align 4
  br label %L3
L3:
  %t9 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m0)
  br label %L1
L4:
  %t10 = load i32, ptr %v57, align 4
  ret i32 %t10
}

$"??$sum@UIt@@@@YAHU?$R@UIt@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@UJt@@@@YAHU?$R@UJt@@@@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i64 %a0, ptr %v54, align 4
  store i32 0, ptr %v57, align 4
  call void @"?begin@?$R@UJt@@@@QEBA?AUJt@@XZ"(ptr %v54, ptr sret([4 x i8]) align 4 %m0)
  call void @"?end@?$R@UJt@@@@QEBA?AUJt@@XZ"(ptr %v54, ptr sret([4 x i8]) align 4 %m1)
  br label %L1
L1:
  call void @"??9Jt@@QEBA?AUBl@@AEBU0@@Z"(ptr %m0, ptr sret([4 x i8]) align 4 %m2, ptr %m1)
  %t0 = call zeroext i1 @"??BBl@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L2, label %L4
L2:
  %t1 = call i32 @"??DJt@@QEBAHXZ"(ptr %m0)
  store i32 %t1, ptr %v58, align 4
  %t2 = load i32, ptr %v57, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = load i32, ptr %v58, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v57, align 4
  br label %L3
L3:
  call void @"??EJt@@QEAAXXZ"(ptr %m0)
  br label %L1
L4:
  %t6 = load i32, ptr %v57, align 4
  ret i32 %t6
}

$"??$sum@UJt@@@@YAHU?$R@UJt@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@UDt@@@@YAHU?$R@UDt@@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v54 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca double, align 8
  store ptr %a0, ptr %v54, align 8
  store i32 0, ptr %v57, align 4
  %t0 = load ptr, ptr %v54, align 8
  call void @"?begin@?$R@UDt@@@@QEBA?AUDt@@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m0)
  call void @"?end@?$R@UDt@@@@QEBA?AUDt@@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m1)
  br label %L1
L1:
  %t1 = call double @"??9Dt@@QEBANAEBU0@@Z"(ptr %m0, ptr %m1)
  %t2 = fcmp une double %t1, 0.0
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = call double @"??DDt@@QEBANXZ"(ptr %m0)
  store double %t3, ptr %v58, align 8
  %t4 = load i32, ptr %v57, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = load double, ptr %v58, align 8
  %t7 = fptosi double %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v57, align 4
  br label %L3
L3:
  call void @"??EDt@@QEAAXXZ"(ptr %m0)
  br label %L1
L4:
  %t9 = load i32, ptr %v57, align 4
  ret i32 %t9
}

$"??$sum@UDt@@@@YAHU?$R@UDt@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@UPt@@@@YAHU?$R@UPt@@@@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i64 %a0, ptr %v54, align 4
  store i32 0, ptr %v57, align 4
  call void @"?begin@?$R@UPt@@@@QEBA?AUPt@@XZ"(ptr %v54, ptr sret([4 x i8]) align 4 %m0)
  call void @"?end@?$R@UPt@@@@QEBA?AUPt@@XZ"(ptr %v54, ptr sret([4 x i8]) align 4 %m1)
  br label %L1
L1:
  %t0 = call ptr @"??9Pt@@QEBAPEAHAEBU0@@Z"(ptr %m0, ptr %m1)
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call i32 @"??DPt@@QEBAHXZ"(ptr %m0)
  store i32 %t2, ptr %v58, align 4
  %t3 = load i32, ptr %v57, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load i32, ptr %v58, align 4
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v57, align 4
  br label %L3
L3:
  call void @"??EPt@@QEAAXXZ"(ptr %m0)
  br label %L1
L4:
  %t7 = load i32, ptr %v57, align 4
  ret i32 %t7
}

$"??$sum@UPt@@@@YAHU?$R@UPt@@@@@Z" = comdat any

$"?z@?1???9Pt@@QEBAPEAHAEBU1@@Z@4HA" = comdat any

@"?z@?1???9Pt@@QEBAPEAHAEBU1@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

