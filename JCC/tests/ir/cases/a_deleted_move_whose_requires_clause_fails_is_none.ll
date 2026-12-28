target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v66 = alloca [6 x i32], align 4
  %v67 = alloca [8 x i8], align 4
  %v68 = alloca [8 x i8], align 4
  %v69 = alloca [8 x i8], align 4
  %v70 = alloca [8 x i8], align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 24, i1 false)
  %t0 = call i32 @"??$all@U?$Before@H@@@@YAHXZ"()
  store i32 %t0, ptr %v66, align 4
  %t1 = getelementptr inbounds i8, ptr %v66, i64 4
  %t2 = call i32 @"??$all@U?$After@H@@@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v66, i64 8
  %t4 = call i32 @"??$all@U?$Written@H@@@@YAHXZ"()
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v66, i64 12
  %t6 = call i32 @"??$all@U?$Before@D@@@@YAHXZ"()
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v66, i64 16
  %t8 = call i32 @"??$all@U?$After@D@@@@YAHXZ"()
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v66, i64 20
  %t10 = call i32 @"??$all@U?$Written@D@@@@YAHXZ"()
  store i32 %t10, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 8, i1 false)
  %t11 = getelementptr inbounds i8, ptr %v67, i64 4
  %t12 = call ptr @"??0?$After@H@@QEAA@XZ"(ptr %t11)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 8, i1 false)
  %t13 = getelementptr inbounds i8, ptr %v68, i64 4
  %t14 = call ptr @"??0?$After@H@@QEAA@XZ"(ptr %t13)
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 8, i1 false)
  %t15 = getelementptr inbounds i8, ptr %v69, i64 4
  %t16 = call ptr @"??0?$Written@H@@QEAA@XZ"(ptr %t15)
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 8, i1 false)
  %t17 = getelementptr inbounds i8, ptr %v70, i64 4
  %t18 = call ptr @"??0?$Written@H@@QEAA@XZ"(ptr %t17)
  %t19 = getelementptr inbounds i8, ptr %v68, i64 4
  store i32 9, ptr %t19, align 4
  %t20 = load i32, ptr %v68, align 4
  store i32 %t20, ptr %v67, align 4
  %t21 = getelementptr inbounds i8, ptr %v67, i64 4
  %t22 = getelementptr inbounds i8, ptr %v68, i64 4
  %t23 = load i32, ptr %t22, align 4
  store i32 %t23, ptr %t21, align 4
  %t24 = getelementptr inbounds i8, ptr %v70, i64 4
  store i32 20, ptr %t24, align 4
  %t25 = load i32, ptr %v70, align 4
  store i32 %t25, ptr %v69, align 4
  %t26 = getelementptr inbounds i8, ptr %v69, i64 4
  %t27 = getelementptr inbounds i8, ptr %v70, i64 4
  %t28 = call ptr @"??4?$Written@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t26, ptr %t27)
  %t29 = getelementptr inbounds i8, ptr %v67, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 7
  %t32 = getelementptr inbounds i8, ptr %v69, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  store i32 %t34, ptr %v71, align 4
  store ptr %v66, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %v66, i64 24
  store ptr %t35, ptr %m1, align 8
  br label %L1
L1:
  %t36 = load ptr, ptr %m0, align 8
  %t37 = load ptr, ptr %m1, align 8
  %t38 = icmp ne ptr %t36, %t37
  br i1 %t38, label %L2, label %L4
L2:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = load i32, ptr %t39, align 4
  store i32 %t40, ptr %v72, align 4
  %t41 = load i32, ptr %v71, align 4
  %t42 = mul nsw i32 %t41, 5
  %t43 = load i32, ptr %v72, align 4
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v71, align 4
  br label %L3
L3:
  %t45 = load ptr, ptr %m0, align 8
  %t46 = getelementptr inbounds i8, ptr %t45, i64 4
  store ptr %t46, ptr %m0, align 8
  br label %L1
L4:
  %t47 = load i32, ptr %v71, align 4
  ret i32 %t47
}

define linkonce_odr dso_local i32 @"??$all@U?$Before@H@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$moved@U?$Before@H@@@@YAHXZ"()
  %t1 = call i32 @"??$moved@U?$Holder@U?$Before@H@@@@@@YAHXZ"()
  %t2 = mul nsw i32 16, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$all@U?$Before@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@U?$After@H@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$moved@U?$After@H@@@@YAHXZ"()
  %t1 = call i32 @"??$moved@U?$Holder@U?$After@H@@@@@@YAHXZ"()
  %t2 = mul nsw i32 16, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$all@U?$After@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@U?$Written@H@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$moved@U?$Written@H@@@@YAHXZ"()
  %t1 = call i32 @"??$moved@U?$Holder@U?$Written@H@@@@@@YAHXZ"()
  %t2 = mul nsw i32 16, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$all@U?$Written@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@U?$Before@D@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$moved@U?$Before@D@@@@YAHXZ"()
  %t1 = call i32 @"??$moved@U?$Holder@U?$Before@D@@@@@@YAHXZ"()
  %t2 = mul nsw i32 16, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$all@U?$Before@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@U?$After@D@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$moved@U?$After@D@@@@YAHXZ"()
  %t1 = call i32 @"??$moved@U?$Holder@U?$After@D@@@@@@YAHXZ"()
  %t2 = mul nsw i32 16, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$all@U?$After@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@U?$Written@D@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$moved@U?$Written@D@@@@YAHXZ"()
  %t1 = call i32 @"??$moved@U?$Holder@U?$Written@D@@@@@@YAHXZ"()
  %t2 = mul nsw i32 16, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$all@U?$Written@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$After@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$After@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Written@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Written@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$Written@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4?$Written@H@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Before@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Before@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Holder@U?$Before@H@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Holder@U?$Before@H@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$After@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$After@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Holder@U?$After@H@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Holder@U?$After@H@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Written@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Written@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Holder@U?$Written@H@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Holder@U?$Written@H@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Before@D@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Before@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Holder@U?$Before@D@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Holder@U?$Before@D@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$After@D@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$After@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Holder@U?$After@D@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Holder@U?$After@D@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Written@D@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Written@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@U?$Holder@U?$Written@D@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$moved@U?$Holder@U?$Written@D@@@@@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

