target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?first@@YAHV?$initializer_list@H@std@@@Z"(ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = add nsw i32 10, %t2
  ret i32 %t3
}

define dso_local i32 @"?first@@YAHV?$initializer_list@U?$Two@HH@@@std@@@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = call i64 @"?size@?$initializer_list@U?$Two@HH@@@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = add nsw i32 20, %t2
  ret i32 %t3
}

define dso_local i32 @"?third@@YAHAEBUS@@@Z"(ptr %a0) {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 100, %t1
  ret i32 %t2
}

define dso_local i32 @"?fourth@@YAHAEBUS@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  store ptr %a1, ptr %v80, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v80, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?seventh@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v91 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v91, align 1
  ret i32 1
}

define dso_local i32 @"?seventh@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  ret i32 2
}

define dso_local i32 @"?seventh@@YAHAEAY00$$CBH@Z"(ptr %a0) {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load ptr, ptr %v95, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 30, %t4
  ret i32 %t5
}

define dso_local i32 @"?eighth@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 4, %L1 ], [ 5, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?ninth@@YAHAEBUAgg@@@Z"(ptr %a0) {
L0:
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = load ptr, ptr %v103, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v103, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load double, ptr %t3, align 8
  %t5 = fptosi double %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define dso_local i32 @"?tenth@@YAHAEBUAgg@@@Z"(ptr %a0) {
L0:
  %v119 = alloca ptr, align 8
  store ptr %a0, ptr %v119, align 8
  ret i32 2
}

define dso_local i32 @"?eleventh@@YAHAEAY01$$CBUPoint@@@Z"(ptr %a0) {
L0:
  %v128 = alloca ptr, align 8
  store ptr %a0, ptr %v128, align 8
  %t0 = load ptr, ptr %v128, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr %v128, align 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t6, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [8 x i8], align 4
  %m11 = alloca [8 x i8], align 4
  %m12 = alloca [8 x i8], align 4
  %m13 = alloca [8 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [16 x i8], align 8
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [16 x i8], align 4
  %m18 = alloca [16 x i8], align 4
  %v135 = alloca [1 x i8], align 1
  store i32 0, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t1, ptr %t0, align 8
  %t2 = call i32 @"?first@@YAHV?$initializer_list@H@std@@@Z"(ptr %m0)
  %t3 = icmp ne i32 %t2, 11
  br i1 %t3, label %L2, label %L1
L1:
  store i32 0, ptr %m3, align 4
  %t4 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 0, ptr %t4, align 4
  store ptr %m3, ptr %m2, align 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  %t6 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %t6, ptr %t5, align 8
  %t7 = call i32 @"?first@@YAHV?$initializer_list@H@std@@@Z"(ptr %m2)
  %t8 = icmp ne i32 %t7, 12
  br label %L2
L2:
  %t9 = phi i1 [ true, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  ret i32 1
L4:
  store i32 0, ptr %m5, align 4
  store ptr %m5, ptr %m4, align 8
  %t10 = getelementptr inbounds i8, ptr %m4, i64 8
  %t11 = getelementptr inbounds i8, ptr %m5, i64 4
  store ptr %t11, ptr %t10, align 8
  %t12 = call i32 @"??$second@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %m4)
  %t13 = icmp ne i32 %t12, 11
  br i1 %t13, label %L5, label %L6
L5:
  ret i32 2
L6:
  %t14 = call ptr @"??0S@@QEAA@H@Z"(ptr %m6, i32 7)
  %t15 = call i32 @"?third@@YAHAEBUS@@@Z"(ptr %m6)
  %t16 = icmp ne i32 %t15, 107
  br i1 %t16, label %L8, label %L7
L7:
  %t17 = call ptr @"??0S@@QEAA@H@Z"(ptr %m7, i32 5)
  %t18 = call i32 @"?third@@YAHAEBUS@@@Z"(ptr %m7)
  %t19 = icmp ne i32 %t18, 105
  br label %L8
L8:
  %t20 = phi i1 [ true, %L6 ], [ %t19, %L7 ]
  br i1 %t20, label %L9, label %L10
L9:
  ret i32 3
L10:
  %t21 = sext i8 97 to i32
  %t22 = call ptr @"??0S@@QEAA@H@Z"(ptr %m8, i32 %t21)
  %t23 = call ptr @"??0S@@QEAA@H@Z"(ptr %m9, i32 1)
  %t24 = call i32 @"?fourth@@YAHAEBUS@@0@Z"(ptr %m9, ptr %m8)
  %t25 = sext i8 97 to i32
  %t26 = add nsw i32 10, %t25
  %t27 = icmp ne i32 %t24, %t26
  br i1 %t27, label %L11, label %L12
L11:
  ret i32 4
L12:
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 8, i1 false)
  %t28 = call i32 @"??$fifth@H$00@@YAHAEAY101$$CBH@Z"(ptr %m10)
  %t29 = icmp ne i32 %t28, 10
  br i1 %t29, label %L13, label %L14
L13:
  ret i32 5
L14:
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 8, i1 false)
  store i32 0, ptr %m11, align 4
  %t30 = getelementptr inbounds i8, ptr %m11, i64 4
  store i32 0, ptr %t30, align 4
  %t31 = call i32 @"??$sixth@H@@YAHAEAY01$$CBH@Z"(ptr %m11)
  %t32 = icmp ne i32 %t31, 0
  br i1 %t32, label %L16, label %L15
L15:
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 8, i1 false)
  store i32 3, ptr %m12, align 4
  %t33 = getelementptr inbounds i8, ptr %m12, i64 4
  store i32 4, ptr %t33, align 4
  %t34 = call i32 @"??$sixth@H@@YAHAEAY01$$CBH@Z"(ptr %m12)
  %t35 = icmp ne i32 %t34, 34
  br label %L16
L16:
  %t36 = phi i1 [ true, %L14 ], [ %t35, %L15 ]
  br i1 %t36, label %L18, label %L17
L17:
  call void @llvm.memset.p0.i64(ptr align 4 %m13, i8 0, i64 8, i1 false)
  store i32 0, ptr %m13, align 4
  %t37 = getelementptr inbounds i8, ptr %m13, i64 4
  store i32 6, ptr %t37, align 4
  %t38 = call i32 @"??$sixth@H@@YAHAEAY01$$CBH@Z"(ptr %m13)
  %t39 = icmp ne i32 %t38, 6
  br label %L18
L18:
  %t40 = phi i1 [ true, %L16 ], [ %t39, %L17 ]
  br i1 %t40, label %L19, label %L20
L19:
  ret i32 6
L20:
  call void @llvm.memset.p0.i64(ptr align 4 %m14, i8 0, i64 4, i1 false)
  store i32 8, ptr %m14, align 4
  %t41 = call i32 @"?seventh@@YAHAEAY00$$CBH@Z"(ptr %m14)
  %t42 = icmp ne i32 %t41, 38
  br i1 %t42, label %L21, label %L22
L21:
  ret i32 7
L22:
  %t43 = call i32 @"?eighth@@YAHPEBD@Z"(ptr null)
  %t44 = icmp ne i32 %t43, 4
  br i1 %t44, label %L23, label %L24
L23:
  ret i32 8
L24:
  call void @llvm.memset.p0.i64(ptr align 8 %m15, i8 0, i64 16, i1 false)
  %t45 = call i32 @"??BNum@@QEBAHXZ"(ptr %v135)
  store i32 %t45, ptr %m15, align 4
  %t46 = call i32 @"?ninth@@YAHAEBUAgg@@@Z"(ptr %m15)
  %t47 = icmp ne i32 %t46, 3
  br i1 %t47, label %L25, label %L26
L25:
  ret i32 9
L26:
  call void @llvm.memset.p0.i64(ptr align 8 %m16, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m16, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %m16, align 8
  %t48 = getelementptr inbounds i8, ptr %m16, i64 8
  store ptr @.str.1, ptr %t48, align 8
  %t49 = call i32 @"??$tenth@PEBD$00@@YAHAEAY101QEBD@Z"(ptr %m16)
  %t50 = sext i8 98 to i32
  %t51 = add nsw i32 100, %t50
  %t52 = icmp ne i32 %t49, %t51
  br i1 %t52, label %L27, label %L28
L27:
  ret i32 10
L28:
  call void @llvm.memset.p0.i64(ptr align 4 %m17, i8 0, i64 16, i1 false)
  %t53 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %m17, i32 1, i32 2)
  %t54 = getelementptr inbounds i8, ptr %m17, i64 8
  %t55 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %t54, i32 3, i32 4)
  %t56 = call i32 @"?eleventh@@YAHAEAY01$$CBUPoint@@@Z"(ptr %m17)
  %t57 = icmp ne i32 %t56, 24
  br i1 %t57, label %L30, label %L29
L29:
  call void @llvm.memset.p0.i64(ptr align 4 %m18, i8 0, i64 16, i1 false)
  %t58 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %m18, i32 1, i32 2)
  %t59 = getelementptr inbounds i8, ptr %m18, i64 8
  %t60 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %t59, i32 3, i32 9)
  %t61 = call i32 @"?eleventh@@YAHAEAY01$$CBUPoint@@@Z"(ptr %m18)
  %t62 = icmp ne i32 %t61, 29
  br label %L30
L30:
  %t63 = phi i1 [ true, %L28 ], [ %t62, %L29 ]
  br i1 %t63, label %L31, label %L32
L31:
  ret i32 11
L32:
  ret i32 0
}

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

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$Two@HH@@@std@@QEBA_KXZ"(ptr %this) comdat {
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

$"?size@?$initializer_list@U?$Two@HH@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i32 @"??$second@H@@YAHV?$initializer_list@H@std@@@Z"(ptr %a0) comdat {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = add nsw i32 10, %t2
  ret i32 %t3
}

$"??$second@H@@YAHV?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fifth@H$00@@YAHAEAY101$$CBH@Z"(ptr %a0) comdat {
L0:
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = mul nsw i32 1, 10
  %t1 = load ptr, ptr %v84, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t0, %t8
  ret i32 %t9
}

$"??$fifth@H$00@@YAHAEAY101$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sixth@H@@YAHAEAY01$$CBH@Z"(ptr %a0) comdat {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v88, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

$"??$sixth@H@@YAHAEAY01$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??BNum@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BNum@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$tenth@PEBD$00@@YAHAEAY101QEBD@Z"(ptr %a0) comdat {
L0:
  %v112 = alloca ptr, align 8
  store ptr %a0, ptr %v112, align 8
  %t0 = mul nsw i32 1, 100
  %t1 = load ptr, ptr %v112, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = sext i32 0 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t0, %t12
  ret i32 %t13
}

$"??$tenth@PEBD$00@@YAHAEAY101QEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Point@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v125 = alloca i32, align 4
  %v126 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v125, align 4
  store i32 %a1, ptr %v126, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v125, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v126, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Point@@QEAA@HH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

