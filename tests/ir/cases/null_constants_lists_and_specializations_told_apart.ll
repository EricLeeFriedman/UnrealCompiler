target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?tab@@3QBHB" = internal constant [4 x i32] [i32 4, i32 5, i32 6, i32 7], align 4

@"?ps@@3QBUP@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 4

@"?qq@@3UQ@@B" = internal constant [12 x i8] c"\09\00\00\00\07\00\00\00\08\00\00\00", align 4

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?f1@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  ret i32 1
}

define dso_local i32 @"?f1@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?f2@@YAHUP@@@Z"(i64 %a0) {
L0:
  %v71 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v71, align 4
  ret i32 1
}

define dso_local i32 @"?f2@@YAHH@Z"(i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  ret i32 2
}

define dso_local i32 @"?f3@@YAHV?$initializer_list@H@std@@@Z"(ptr %a0) {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  ret i32 1
}

define dso_local i32 @"?f3@@YAHAEBUW@@@Z"(ptr %a0) {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  ret i32 2
}

define dso_local i32 @"?f3@@YAHN@Z"(double %a0) {
L0:
  %v79 = alloca double, align 8
  store double %a0, ptr %v79, align 8
  ret i32 3
}

define dso_local i32 @"?f4@@YAHAEAY01$$CBH@Z"(ptr %a0) {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  ret i32 1
}

define dso_local i32 @"?f4@@YAHV?$initializer_list@H@std@@@Z"(ptr %a0) {
L0:
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  ret i32 2
}

define dso_local i32 @"?f5@@YAHV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v85 = alloca ptr, align 8
  %v87 = alloca i32, align 4
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  store i32 0, ptr %v87, align 4
  %t0 = load ptr, ptr %v85, align 8
  %t1 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v88, align 8
  %t7 = load i32, ptr %v87, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v88, align 8
  %t10 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t9)
  %t11 = trunc i64 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  store i32 %t12, ptr %v87, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 16
  store ptr %t14, ptr %m0, align 8
  br label %L1
L4:
  %t15 = load i32, ptr %v87, align 4
  ret i32 %t15
}

define dso_local i32 @"?f5@@YAHH@Z"(i32 %a0) {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  ret i32 9
}

define dso_local i32 @"?f9@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  ret i32 2
}

define dso_local i32 @"?g1@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v112 = alloca ptr, align 8
  store ptr %a0, ptr %v112, align 8
  ret i32 1
}

define dso_local i32 @"?g1@@YAHJ@Z"(i32 %a0) {
L0:
  %v114 = alloca i32, align 4
  store i32 %a0, ptr %v114, align 4
  ret i32 2
}

define dso_local i32 @"?g2@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v116 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v116, align 1
  ret i32 1
}

define dso_local i32 @"?g2@@YAHUP@@@Z"(i64 %a0) {
L0:
  %v118 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v118, align 4
  ret i32 2
}

define dso_local i32 @"?g3@@YAHAEBUP@@@Z"(ptr %a0) {
L0:
  %v120 = alloca ptr, align 8
  store ptr %a0, ptr %v120, align 8
  ret i32 1
}

define dso_local i32 @"?g3@@YAH$$QEAUP@@@Z"(ptr %a0) {
L0:
  %v122 = alloca ptr, align 8
  store ptr %a0, ptr %v122, align 8
  ret i32 2
}

define dso_local i32 @"?g4@@YAHV?$initializer_list@UP@@@std@@@Z"(ptr %a0) {
L0:
  %v124 = alloca ptr, align 8
  store ptr %a0, ptr %v124, align 8
  ret i32 1
}

define dso_local i32 @"?g4@@YAHUP@@@Z"(i64 %a0) {
L0:
  %v126 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v126, align 4
  ret i32 2
}

define dso_local i32 @"?g5@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %a0) {
L0:
  %v128 = alloca ptr, align 8
  store ptr %a0, ptr %v128, align 8
  %t0 = load ptr, ptr %v128, align 8
  %t1 = call i64 @"?size@?$initializer_list@PEBD@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?g5@@YAHV?$initializer_list@H@std@@@Z"(ptr %a0) {
L0:
  %v130 = alloca ptr, align 8
  store ptr %a0, ptr %v130, align 8
  %t0 = load ptr, ptr %v130, align 8
  %t1 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = add nsw i32 10, %t2
  ret i32 %t3
}

define dso_local i32 @"?dbl@@YAHH@Z"(i32 %a0) {
L0:
  %v157 = alloca i32, align 4
  store i32 %a0, ptr %v157, align 4
  %t0 = load i32, ptr %v157, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?fv@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?fv2@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?fv3@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  call void @"?part1@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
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
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@PEBD@std@@QEBA_KXZ"(ptr %this) comdat {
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

$"?size@?$initializer_list@PEBD@std@@QEBA_KXZ" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [12 x i8], align 4
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [48 x i8], align 8
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [8 x i8], align 4
  %m14 = alloca [16 x i8], align 8
  %m15 = alloca [16 x i8], align 8
  %m16 = alloca [8 x i8], align 4
  %m17 = alloca [16 x i8], align 8
  %m18 = alloca [16 x i8], align 8
  %m19 = alloca [12 x i8], align 4
  %m20 = alloca [2 x i8], align 1
  %m21 = alloca [8 x i8], align 4
  %m22 = alloca [16 x i8], align 8
  %m23 = alloca [16 x i8], align 8
  %m24 = alloca [16 x i8], align 8
  %m25 = alloca [16 x i8], align 8
  %m26 = alloca [16 x i8], align 4
  %m27 = alloca [12 x i8], align 4
  %m28 = alloca [4 x i8], align 4
  %m29 = alloca [8 x i8], align 4
  %m30 = alloca [8 x i8], align 4
  %m31 = alloca [16 x i8], align 8
  %m32 = alloca [16 x i8], align 4
  %m33 = alloca [8 x i8], align 4
  %m34 = alloca [16 x i8], align 8
  %m35 = alloca [16 x i8], align 8
  %m36 = alloca [16 x i8], align 8
  %m37 = alloca [8 x i8], align 4
  %m38 = alloca [16 x i8], align 8
  %m39 = alloca [8 x i8], align 4
  %t0 = call i32 @"?f1@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?f1@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?f1@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?f1@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?f1@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t4)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = load i64, ptr %m0, align 4
  %t7 = call i32 @"?f2@@YAHUP@@@Z"(i64 %t6)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?f2@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t8)
  store i32 1, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t9 = getelementptr inbounds i8, ptr %m1, i64 8
  %t10 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t10, ptr %t9, align 8
  %t11 = call i32 @"?f3@@YAHV?$initializer_list@H@std@@@Z"(ptr %m1)
  call void @"?told@@YAXH@Z"(i32 %t11)
  store i32 1, ptr %m4, align 4
  %t12 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t12, align 4
  store ptr %m4, ptr %m3, align 8
  %t13 = getelementptr inbounds i8, ptr %m3, i64 8
  %t14 = getelementptr inbounds i8, ptr %m4, i64 8
  store ptr %t14, ptr %t13, align 8
  %t15 = call i32 @"?f3@@YAHV?$initializer_list@H@std@@@Z"(ptr %m3)
  call void @"?told@@YAXH@Z"(i32 %t15)
  store ptr null, ptr %m5, align 8
  %t16 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr null, ptr %t16, align 8
  %t17 = call i32 @"?f3@@YAHV?$initializer_list@H@std@@@Z"(ptr %m5)
  call void @"?told@@YAXH@Z"(i32 %t17)
  store i32 1, ptr %m7, align 4
  %t18 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 2, ptr %t18, align 4
  store ptr %m7, ptr %m6, align 8
  %t19 = getelementptr inbounds i8, ptr %m6, i64 8
  %t20 = getelementptr inbounds i8, ptr %m7, i64 8
  store ptr %t20, ptr %t19, align 8
  %t21 = call i32 @"?f4@@YAHV?$initializer_list@H@std@@@Z"(ptr %m6)
  call void @"?told@@YAXH@Z"(i32 %t21)
  store i32 1, ptr %m9, align 4
  %t22 = getelementptr inbounds i8, ptr %m9, i64 4
  store i32 2, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %m9, i64 8
  store i32 3, ptr %t23, align 4
  store ptr %m9, ptr %m8, align 8
  %t24 = getelementptr inbounds i8, ptr %m8, i64 8
  %t25 = getelementptr inbounds i8, ptr %m9, i64 12
  store ptr %t25, ptr %t24, align 8
  %t26 = call i32 @"?f4@@YAHV?$initializer_list@H@std@@@Z"(ptr %m8)
  call void @"?told@@YAXH@Z"(i32 %t26)
  store i32 1, ptr %m12, align 4
  store ptr %m12, ptr %m11, align 8
  %t27 = getelementptr inbounds i8, ptr %m11, i64 8
  %t28 = getelementptr inbounds i8, ptr %m12, i64 4
  store ptr %t28, ptr %t27, align 8
  %t29 = getelementptr inbounds i8, ptr %m11, i64 16
  store i32 2, ptr %m13, align 4
  %t30 = getelementptr inbounds i8, ptr %m13, i64 4
  store i32 3, ptr %t30, align 4
  store ptr %m13, ptr %t29, align 8
  %t31 = getelementptr inbounds i8, ptr %t29, i64 8
  %t32 = getelementptr inbounds i8, ptr %m13, i64 8
  store ptr %t32, ptr %t31, align 8
  %t33 = getelementptr inbounds i8, ptr %m11, i64 32
  store ptr null, ptr %t33, align 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  store ptr null, ptr %t34, align 8
  store ptr %m11, ptr %m10, align 8
  %t35 = getelementptr inbounds i8, ptr %m10, i64 8
  %t36 = getelementptr inbounds i8, ptr %m11, i64 48
  store ptr %t36, ptr %t35, align 8
  %t37 = call i32 @"?f5@@YAHV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %m10)
  call void @"?told@@YAXH@Z"(i32 %t37)
  store i32 1, ptr %m16, align 4
  %t38 = getelementptr inbounds i8, ptr %m16, i64 4
  store i32 2, ptr %t38, align 4
  store ptr %m16, ptr %m15, align 8
  %t39 = getelementptr inbounds i8, ptr %m15, i64 8
  %t40 = getelementptr inbounds i8, ptr %m16, i64 8
  store ptr %t40, ptr %t39, align 8
  store ptr %m15, ptr %m14, align 8
  %t41 = getelementptr inbounds i8, ptr %m14, i64 8
  %t42 = getelementptr inbounds i8, ptr %m15, i64 16
  store ptr %t42, ptr %t41, align 8
  %t43 = call i32 @"?f5@@YAHV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %m14)
  call void @"?told@@YAXH@Z"(i32 %t43)
  store ptr null, ptr %m18, align 8
  %t44 = getelementptr inbounds i8, ptr %m18, i64 8
  store ptr null, ptr %t44, align 8
  store ptr %m18, ptr %m17, align 8
  %t45 = getelementptr inbounds i8, ptr %m17, i64 8
  %t46 = getelementptr inbounds i8, ptr %m18, i64 16
  store ptr %t46, ptr %t45, align 8
  %t47 = call i32 @"?f5@@YAHV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %m17)
  call void @"?told@@YAXH@Z"(i32 %t47)
  call void @llvm.memset.p0.i64(ptr align 4 %m19, i8 0, i64 12, i1 false)
  store i32 1, ptr %m19, align 4
  %t48 = getelementptr inbounds i8, ptr %m19, i64 4
  store i32 2, ptr %t48, align 4
  %t49 = getelementptr inbounds i8, ptr %m19, i64 8
  store i32 3, ptr %t49, align 4
  %t50 = call i32 @"??$f6@H$02@@YAHAEAY02$$CBH@Z"(ptr %m19)
  call void @"?told@@YAXH@Z"(i32 %t50)
  call void @llvm.memset.p0.i64(ptr align 1 %m20, i8 0, i64 2, i1 false)
  store i8 97, ptr %m20, align 1
  %t51 = getelementptr inbounds i8, ptr %m20, i64 1
  store i8 98, ptr %t51, align 1
  %t52 = call i32 @"??$f6@D$01@@YAHAEAY01$$CBD@Z"(ptr %m20)
  call void @"?told@@YAXH@Z"(i32 %t52)
  call void @llvm.memset.p0.i64(ptr align 4 %m21, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m21, i8 0, i64 8, i1 false)
  store i32 1, ptr %m21, align 4
  %t53 = getelementptr inbounds i8, ptr %m21, i64 4
  store i32 2, ptr %t53, align 4
  %t54 = call i32 @"??$f6@UP@@$00@@YAHAEAY00$$CBUP@@@Z"(ptr %m21)
  call void @"?told@@YAXH@Z"(i32 %t54)
  store double 0x3FF8000000000000, ptr %m23, align 8
  %t55 = getelementptr inbounds i8, ptr %m23, i64 8
  store double 0x4004000000000000, ptr %t55, align 8
  store ptr %m23, ptr %m22, align 8
  %t56 = getelementptr inbounds i8, ptr %m22, i64 8
  %t57 = getelementptr inbounds i8, ptr %m23, i64 16
  store ptr %t57, ptr %t56, align 8
  %t58 = call i32 @"??$f7@N@@YAHV?$initializer_list@N@std@@@Z"(ptr %m22)
  call void @"?told@@YAXH@Z"(i32 %t58)
  store ptr @.str.0, ptr %m25, align 8
  %t59 = getelementptr inbounds i8, ptr %m25, i64 8
  store ptr @.str.1, ptr %t59, align 8
  store ptr %m25, ptr %m24, align 8
  %t60 = getelementptr inbounds i8, ptr %m24, i64 8
  %t61 = getelementptr inbounds i8, ptr %m25, i64 16
  store ptr %t61, ptr %t60, align 8
  %t62 = call i32 @"??$f7@PEBD@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %m24)
  call void @"?told@@YAXH@Z"(i32 %t62)
  call void @llvm.memset.p0.i64(ptr align 4 %m26, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m26, i8 0, i64 8, i1 false)
  store i32 1, ptr %m26, align 4
  %t63 = getelementptr inbounds i8, ptr %m26, i64 4
  store i32 2, ptr %t63, align 4
  %t64 = getelementptr inbounds i8, ptr %m26, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t64, i8 0, i64 8, i1 false)
  store i32 3, ptr %t64, align 4
  %t65 = getelementptr inbounds i8, ptr %t64, i64 4
  store i32 4, ptr %t65, align 4
  %t66 = call i32 @"??$f8@H$01$01@@YAHAEAY111$$CBH@Z"(ptr %m26)
  call void @"?told@@YAXH@Z"(i32 %t66)
  call void @llvm.memset.p0.i64(ptr align 4 %m27, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m27, i8 0, i64 12, i1 false)
  store i32 1, ptr %m27, align 4
  %t67 = getelementptr inbounds i8, ptr %m27, i64 4
  store i32 2, ptr %t67, align 4
  %t68 = getelementptr inbounds i8, ptr %m27, i64 8
  store i32 3, ptr %t68, align 4
  %t69 = call i32 @"??$f8@H$00$02@@YAHAEAY102$$CBH@Z"(ptr %m27)
  call void @"?told@@YAXH@Z"(i32 %t69)
  %t70 = call i32 @"?f9@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t70)
  store i32 0, ptr %m28, align 4
  %t71 = call i32 @"??$f9@H@@YAH$$QEAH@Z"(ptr %m28)
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = call i32 @"?g1@@YAHJ@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t72)
  %t73 = call i32 @"?g1@@YAHPEAX@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t73)
  call void @llvm.memset.p0.i64(ptr align 4 %m29, i8 0, i64 8, i1 false)
  store i32 1, ptr %m29, align 4
  %t74 = getelementptr inbounds i8, ptr %m29, i64 4
  store i32 2, ptr %t74, align 4
  %t75 = load i64, ptr %m29, align 4
  %t76 = call i32 @"?g2@@YAHUP@@@Z"(i64 %t75)
  call void @"?told@@YAXH@Z"(i32 %t76)
  %t77 = call i32 @"?g2@@YAH_N@Z"(i1 zeroext true)
  call void @"?told@@YAXH@Z"(i32 %t77)
  call void @llvm.memset.p0.i64(ptr align 4 %m30, i8 0, i64 8, i1 false)
  store i32 1, ptr %m30, align 4
  %t78 = getelementptr inbounds i8, ptr %m30, i64 4
  store i32 2, ptr %t78, align 4
  %t79 = call i32 @"?g3@@YAH$$QEAUP@@@Z"(ptr %m30)
  call void @"?told@@YAXH@Z"(i32 %t79)
  call void @llvm.memset.p0.i64(ptr align 4 %m32, i8 0, i64 8, i1 false)
  store i32 1, ptr %m32, align 4
  %t80 = getelementptr inbounds i8, ptr %m32, i64 4
  store i32 2, ptr %t80, align 4
  %t81 = getelementptr inbounds i8, ptr %m32, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t81, i8 0, i64 8, i1 false)
  store i32 3, ptr %t81, align 4
  %t82 = getelementptr inbounds i8, ptr %t81, i64 4
  store i32 4, ptr %t82, align 4
  store ptr %m32, ptr %m31, align 8
  %t83 = getelementptr inbounds i8, ptr %m31, i64 8
  %t84 = getelementptr inbounds i8, ptr %m32, i64 16
  store ptr %t84, ptr %t83, align 8
  %t85 = call i32 @"?g4@@YAHV?$initializer_list@UP@@@std@@@Z"(ptr %m31)
  call void @"?told@@YAXH@Z"(i32 %t85)
  call void @llvm.memset.p0.i64(ptr align 4 %m33, i8 0, i64 8, i1 false)
  store i32 1, ptr %m33, align 4
  %t86 = getelementptr inbounds i8, ptr %m33, i64 4
  store i32 2, ptr %t86, align 4
  %t87 = load i64, ptr %m33, align 4
  %t88 = call i32 @"?g4@@YAHUP@@@Z"(i64 %t87)
  call void @"?told@@YAXH@Z"(i32 %t88)
  store ptr @.str.2, ptr %m35, align 8
  %t89 = getelementptr inbounds i8, ptr %m35, i64 8
  store ptr @.str.3, ptr %t89, align 8
  store ptr %m35, ptr %m34, align 8
  %t90 = getelementptr inbounds i8, ptr %m34, i64 8
  %t91 = getelementptr inbounds i8, ptr %m35, i64 16
  store ptr %t91, ptr %t90, align 8
  %t92 = call i32 @"?g5@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %m34)
  call void @"?told@@YAXH@Z"(i32 %t92)
  store i32 1, ptr %m37, align 4
  %t93 = getelementptr inbounds i8, ptr %m37, i64 4
  store i32 2, ptr %t93, align 4
  store ptr %m37, ptr %m36, align 8
  %t94 = getelementptr inbounds i8, ptr %m36, i64 8
  %t95 = getelementptr inbounds i8, ptr %m37, i64 8
  store ptr %t95, ptr %t94, align 8
  %t96 = call i32 @"?g5@@YAHV?$initializer_list@H@std@@@Z"(ptr %m36)
  call void @"?told@@YAXH@Z"(i32 %t96)
  store i32 0, ptr %m39, align 4
  %t97 = getelementptr inbounds i8, ptr %m39, i64 4
  store i32 0, ptr %t97, align 4
  store ptr %m39, ptr %m38, align 8
  %t98 = getelementptr inbounds i8, ptr %m38, i64 8
  %t99 = getelementptr inbounds i8, ptr %m39, i64 8
  store ptr %t99, ptr %t98, align 8
  %t100 = call i32 @"?g5@@YAHV?$initializer_list@H@std@@@Z"(ptr %m38)
  call void @"?told@@YAXH@Z"(i32 %t100)
  %t101 = call i32 @"??$f@D@?$T1@US@@@@SAHPEAUS@@D@Z"(ptr null, i8 99)
  call void @"?told@@YAXH@Z"(i32 %t101)
  %t102 = call i32 @"??$m@H@?$T1@US@@@@SAHP8S@@EAAXXZH@Z"(ptr null, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t102)
  %t103 = call i32 @"??$m@H@?$T1@US@@@@SAHP8S@@EAAXXZH@Z"(ptr @"?h@S@@QEAAXXZ", i32 1)
  call void @"?told@@YAXH@Z"(i32 %t103)
  %t104 = call i32 @"??$mk@H$00$01@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t104)
  %t105 = call i32 @"??$mk@_N$00$00@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t105)
  %t106 = call i32 @"??$mk@D$0GB@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t106)
  ret void
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v290 = alloca [16 x i8], align 8
  %v292 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v290, i8 0, i64 16, i1 false)
  store i32 1, ptr %v290, align 4
  %t0 = getelementptr inbounds i8, ptr %v290, i64 8
  store ptr @"?dbl@@YAHH@Z", ptr %t0, align 8
  store i32 8, ptr %v292, align 4
  %t1 = load i32, ptr %v292, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v290, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 4)
  %t6 = load i32, ptr %v292, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %v290, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 %t9(i32 5)
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v294 = alloca i32, align 4
  %v295 = alloca [16 x i8], align 8
  store i32 8, ptr %v294, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v295, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v294, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr %v295, i64 %t1
  store ptr @"?sf@S@@SAHH@Z", ptr %t2, align 8
  %t3 = load i32, ptr %v294, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %v295, i64 %t4
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(i32 4)
  ret i32 %t7
}

define internal void @"?part1@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  call void @"?told@@YAXH@Z"(i32 103)
  call void @"?told@@YAXH@Z"(i32 2)
  call void @"?told@@YAXH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 3)
  call void @"?told@@YAXH@Z"(i32 3)
  call void @"?told@@YAXH@Z"(i32 4)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 2)
  call void @"?told@@YAXH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 1)
  %t0 = call i32 @"?fv@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?fv2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?fv3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = load i8, ptr %m0, align 1
  %t4 = call i32 @"?q@N@V@U@@YAHUA@123@@Z"(i8 %t3)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = load i8, ptr %m1, align 1
  %t6 = call i32 @"?q@N@V@U@@YAHUA@123@@Z"(i8 %t5)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = load i8, ptr %m2, align 1
  %t8 = call i32 @"?r@N@U@@YAHUA@1V@2@@Z"(i8 %t7)
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = load i8, ptr %m3, align 1
  %t10 = call i32 @"?q@N@V@U@@YAHUA@123@@Z"(i8 %t9)
  %t11 = load i8, ptr %m4, align 1
  %t12 = call i32 @"?r@N@U@@YAHUA@1V@2@@Z"(i8 %t11)
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i8, ptr %m5, align 1
  %t15 = call i32 @"?s@N@U@@YAHUA@1V@2@@Z"(i8 %t14)
  %t16 = add nsw i32 %t13, %t15
  call void @"?told@@YAXH@Z"(i32 %t16)
  call void @"?told@@YAXH@Z"(i32 567)
  call void @"?told@@YAXH@Z"(i32 45)
  call void @"?told@@YAXH@Z"(i32 41)
  call void @"?told@@YAXH@Z"(i32 43)
  call void @"?told@@YAXH@Z"(i32 56)
  call void @"?told@@YAXH@Z"(i32 78)
  call void @"?told@@YAXH@Z"(i32 102)
  call void @"?told@@YAXH@Z"(i32 37)
  call void @"?told@@YAXH@Z"(i32 34)
  call void @"?told@@YAXH@Z"(i32 123)
  call void @"?told@@YAXH@Z"(i32 13)
  call void @"?told@@YAXH@Z"(i32 8)
  call void @"?told@@YAXH@Z"(i32 6)
  call void @"?told@@YAXH@Z"(i32 1)
  %t17 = call i32 @"??$nt@$02@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"??$nt@$02@@YAHPEAH@Z"(ptr null)
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 (...) @"??$nt@$02@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"lambda.0"(ptr %m6)
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"lambda.1"(ptr %m7)
  call void @"?told@@YAXH@Z"(i32 %t21)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v286 = alloca i32, align 4
  store i32 %a0, ptr %v286, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v286, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$f6@H$02@@YAHAEAY02$$CBH@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$f6@H$02@@YAHAEAY02$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f6@D$01@@YAHAEAY01$$CBD@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = trunc i64 1 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$f6@D$01@@YAHAEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f6@UP@@$00@@YAHAEAY00$$CBUP@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = mul nsw i32 1, 10
  %t1 = trunc i64 8 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$f6@UP@@$00@@YAHAEAY00$$CBUP@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f7@N@@YAHV?$initializer_list@N@std@@@Z"(ptr %a0) comdat {
L0:
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = trunc i64 8 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$f7@N@@YAHV?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f7@PEBD@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %a0) comdat {
L0:
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = call i64 @"?size@?$initializer_list@PEBD@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = trunc i64 8 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$f7@PEBD@@YAHV?$initializer_list@PEBD@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f8@H$01$01@@YAHAEAY111$$CBH@Z"(ptr %a0) comdat {
L0:
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = mul nsw i32 2, 100
  %t1 = mul nsw i32 2, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 4 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$f8@H$01$01@@YAHAEAY111$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f8@H$00$02@@YAHAEAY102$$CBH@Z"(ptr %a0) comdat {
L0:
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = mul nsw i32 1, 100
  %t1 = mul nsw i32 3, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 4 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$f8@H$00$02@@YAHAEAY102$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f9@H@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v107 = alloca ptr, align 8
  store ptr %a0, ptr %v107, align 8
  ret i32 1
}

$"??$f9@H@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@?$T1@US@@@@SAHPEAUS@@D@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v137 = alloca ptr, align 8
  %v138 = alloca i8, align 1
  store ptr %a0, ptr %v137, align 8
  store i8 %a1, ptr %v138, align 1
  ret i32 1
}

$"??$f@D@?$T1@US@@@@SAHPEAUS@@D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H@?$T1@US@@@@SAHP8S@@EAAXXZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v145 = alloca ptr, align 8
  %v146 = alloca i32, align 4
  store ptr %a0, ptr %v145, align 8
  store i32 %a1, ptr %v146, align 4
  ret i32 3
}

$"??$m@H@?$T1@US@@@@SAHP8S@@EAAXXZH@Z" = comdat any

define linkonce_odr dso_local void @"?h@S@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?h@S@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mk@H$00$01@@YAHXZ"() comdat {
L0:
  ret i32 103
}

$"??$mk@H$00$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mk@_N$00$00@@YAHXZ"() comdat {
L0:
  ret i32 102
}

$"??$mk@_N$00$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$mk@D$0GB@@@YAHXZ"() comdat {
L0:
  ret i32 197
}

$"??$mk@D$0GB@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?q@N@V@U@@YAHUA@123@@Z"(i8 %a0) comdat {
L0:
  %v230 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v230, align 1
  ret i32 1
}

$"?q@N@V@U@@YAHUA@123@@Z" = comdat any

define linkonce_odr dso_local i32 @"?r@N@U@@YAHUA@1V@2@@Z"(i8 %a0) comdat {
L0:
  %v233 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v233, align 1
  ret i32 2
}

$"?r@N@U@@YAHUA@1V@2@@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@N@U@@YAHUA@1V@2@@Z"(i8 %a0) comdat {
L0:
  %v237 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v237, align 1
  ret i32 3
}

$"?s@N@U@@YAHUA@1V@2@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nt@$02@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v279 = alloca ptr, align 8
  store ptr %a0, ptr %v279, align 8
  ret i32 3
}

$"??$nt@$02@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nt@$02@@YAHZZ"(...) comdat {
L0:
  %t0 = sub nsw i32 0, 3
  ret i32 %t0
}

$"??$nt@$02@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?sf@S@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v155 = alloca i32, align 4
  store i32 %a0, ptr %v155, align 4
  %t0 = load i32, ptr %v155, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?sf@S@@SAHH@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %this) comdat {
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

$"?size@?$initializer_list@N@std@@QEBA_KXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"b\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

