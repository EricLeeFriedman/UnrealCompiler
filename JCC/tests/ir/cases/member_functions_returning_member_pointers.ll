target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?v@M@@UEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v67 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v67, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v67, align 4
  call void @"?m@M@@QEBAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %t0, i32 %t1)
  %t2 = load { ptr, i32 }, ptr %m0, align 8
  store { ptr, i32 } %t2, ptr %ret, align 8
  ret void
}

define dso_local void @"?v@N@@UEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v69, align 4
  store { ptr, i32 } { ptr @"?f@V@@QEAAHH@Z", i32 0 }, ptr %ret, align 8
  ret void
}

define dso_local void @"?v2@N@@UEAAP8VB@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v71, align 4
  store { ptr, i32, i32 } { ptr @"?f@VB@@QEAAHH@Z", i32 0, i32 0 }, ptr %ret, align 8
  ret void
}

define dso_local void @"?v@O@@UEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t0, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi { ptr, i32 } [ { ptr @"?f@V@@QEAAHH@Z", i32 0 }, %L1 ], [ { ptr @"?g@V@@QEAAHH@Z", i32 0 }, %L2 ]
  store { ptr, i32 } %t5, ptr %ret, align 8
  ret void
}

define dso_local void @"?v2@O@@UEAAP8VB@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t0, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi { ptr, i32, i32 } [ { ptr @"?f@VB@@QEAAHH@Z", i32 0, i32 0 }, %L1 ], [ { ptr null, i32 0, i32 -1 }, %L2 ]
  store { ptr, i32, i32 } %t5, ptr %ret, align 8
  ret void
}

define dso_local i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %a0) {
L0:
  %v77 = alloca ptr, align 8
  %v79 = alloca [12 x i8], align 4
  store ptr %a0, ptr %v77, align 8
  store i32 1, ptr %v79, align 4
  %t0 = getelementptr inbounds i8, ptr %v79, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v79, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %v77, align 8
  %t3 = load { ptr, i32 }, ptr %t2, align 8
  %t4 = extractvalue { ptr, i32 } %t3, 0
  %t5 = extractvalue { ptr, i32 } %t3, 1
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %v79, i64 %t6
  %t8 = call i32 %t4(ptr %t7, i32 4)
  ret i32 %t8
}

define dso_local ptr @"?other@@YAAEAUN@@AEAUO@@@Z"(ptr %a0) {
L0:
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  ret ptr %t1
}

define dso_local ptr @"?first@@YAAEAUM@@AEAU1@@Z"(ptr %a0) {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  ret ptr %t0
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v85 = alloca [16 x i8], align 8
  store ptr @"??_7M@@6B@", ptr %v85, align 8
  %t0 = getelementptr inbounds i8, ptr %v85, i64 8
  store i32 3, ptr %t0, align 4
  call void @"?m@M@@QEBAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %v85, i32 0)
  %t1 = load { ptr, i32 }, ptr %m1, align 8
  store { ptr, i32 } %t1, ptr %m0, align 8
  %t2 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m0)
  %t3 = mul nsw i32 %t2, 100
  call void @"?m@M@@QEBAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %m3, ptr %v85, i32 2)
  %t4 = load { ptr, i32 }, ptr %m3, align 8
  store { ptr, i32 } %t4, ptr %m2, align 8
  %t5 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m2)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v87 = alloca [16 x i8], align 8
  store ptr @"??_7M@@6B@", ptr %v87, align 8
  %t0 = getelementptr inbounds i8, ptr %v87, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = call ptr @"?first@@YAAEAUM@@AEAU1@@Z"(ptr %v87)
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  call void %t4(ptr sret([16 x i8]) align 8 %m1, ptr %t1, i32 2)
  %t5 = load { ptr, i32 }, ptr %m1, align 8
  store { ptr, i32 } %t5, ptr %m0, align 8
  %t6 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m0)
  ret i32 %t6
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v89 = alloca [40 x i8], align 8
  store ptr @"??_7M@@6B@", ptr %v89, align 8
  %t0 = getelementptr inbounds i8, ptr %v89, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v89, i64 16
  store ptr @"??_7N@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 9, ptr %t2, align 4
  store ptr @"??_7O@@6BM@@@", ptr %v89, align 8
  %t3 = getelementptr inbounds i8, ptr %v89, i64 16
  store ptr @"??_7O@@6BN@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v89, i64 32
  store i32 11, ptr %t4, align 4
  %t5 = call ptr @"?other@@YAAEAUN@@AEAUO@@@Z"(ptr %v89)
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 0
  %t8 = load ptr, ptr %t7, align 8
  call void %t8(ptr sret([16 x i8]) align 8 %m1, ptr %t5, i32 11)
  %t9 = load { ptr, i32 }, ptr %m1, align 8
  store { ptr, i32 } %t9, ptr %m0, align 8
  %t10 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m0)
  %t11 = mul nsw i32 %t10, 100
  %t12 = call ptr @"?other@@YAAEAUN@@AEAUO@@@Z"(ptr %v89)
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds ptr, ptr %t13, i64 0
  %t15 = load ptr, ptr %t14, align 8
  call void %t15(ptr sret([16 x i8]) align 8 %m3, ptr %t12, i32 1)
  %t16 = load { ptr, i32 }, ptr %m3, align 8
  store { ptr, i32 } %t16, ptr %m2, align 8
  %t17 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m2)
  %t18 = add nsw i32 %t11, %t17
  ret i32 %t18
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v91 = alloca [40 x i8], align 8
  %v92 = alloca [24 x i8], align 8
  store ptr @"??_7M@@6B@", ptr %v91, align 8
  %t0 = getelementptr inbounds i8, ptr %v91, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v91, i64 16
  store ptr @"??_7N@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 9, ptr %t2, align 4
  store ptr @"??_7O@@6BM@@@", ptr %v91, align 8
  %t3 = getelementptr inbounds i8, ptr %v91, i64 16
  store ptr @"??_7O@@6BN@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v91, i64 32
  store i32 11, ptr %t4, align 4
  %t5 = call ptr @"??0VB@@QEAA@XZ"(ptr %v92, i32 1)
  %t6 = call ptr @"?other@@YAAEAUN@@AEAUO@@@Z"(ptr %v91)
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 1
  %t9 = load ptr, ptr %t8, align 8
  call void %t9(ptr sret([16 x i8]) align 8 %m0, ptr %t6, i32 11)
  %t10 = load { ptr, i32, i32 }, ptr %m0, align 8
  %t11 = extractvalue { ptr, i32, i32 } %t10, 0
  %t12 = extractvalue { ptr, i32, i32 } %t10, 1
  %t13 = extractvalue { ptr, i32, i32 } %t10, 2
  %t14 = load ptr, ptr %v92, align 8
  %t15 = ashr exact i32 %t13, 2
  %t16 = getelementptr inbounds i32, ptr %t14, i32 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = getelementptr inbounds i8, ptr %v92, i32 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i32 %t12
  %t20 = call i32 %t11(ptr %t19, i32 1)
  %t21 = call ptr @"?other@@YAAEAUN@@AEAUO@@@Z"(ptr %v91)
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds ptr, ptr %t22, i64 1
  %t24 = load ptr, ptr %t23, align 8
  call void %t24(ptr sret([16 x i8]) align 8 %m1, ptr %t21, i32 1)
  %t25 = load { ptr, i32, i32 }, ptr %m1, align 8
  %t26 = extractvalue { ptr, i32, i32 } %t25, 0
  %t27 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 0
  %t28 = icmp eq ptr %t26, %t27
  %t29 = icmp eq ptr %t26, null
  %t30 = extractvalue { ptr, i32, i32 } %t25, 1
  %t31 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 1
  %t32 = icmp eq i32 %t30, %t31
  %t33 = extractvalue { ptr, i32, i32 } %t25, 2
  %t34 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 2
  %t35 = icmp eq i32 %t33, %t34
  %t36 = and i1 %t32, %t35
  %t37 = or i1 %t29, %t36
  %t38 = and i1 %t28, %t37
  %t39 = zext i1 %t38 to i32
  %t40 = add nsw i32 %t20, %t39
  ret i32 %t40
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v94 = alloca [16 x i8], align 8
  store ptr @"??_7M@@6B@", ptr %v94, align 8
  %t0 = getelementptr inbounds i8, ptr %v94, i64 8
  store i32 3, ptr %t0, align 4
  call void @"??RM@@QEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %v94, i32 2)
  %t1 = load { ptr, i32 }, ptr %m1, align 8
  store { ptr, i32 } %t1, ptr %m0, align 8
  %t2 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v96 = alloca [16 x i8], align 8
  %v97 = alloca { ptr, i32 }, align 8
  store ptr @"??_7M@@6B@", ptr %v96, align 8
  %t0 = getelementptr inbounds i8, ptr %v96, i64 8
  store i32 3, ptr %t0, align 4
  call void @"??BM@@QEAAP8V@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %m0, ptr %v96)
  %t1 = load { ptr, i32 }, ptr %m0, align 8
  store { ptr, i32 } %t1, ptr %v97, align 8
  %t2 = load { ptr, i32 }, ptr %v97, align 8
  store { ptr, i32 } %t2, ptr %m1, align 8
  %t3 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v99 = alloca [16 x i8], align 8
  %v100 = alloca [24 x i8], align 8
  %v101 = alloca { ptr, i32, i32 }, align 8
  store ptr @"??_7M@@6B@", ptr %v99, align 8
  %t0 = getelementptr inbounds i8, ptr %v99, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = call ptr @"??0VB@@QEAA@XZ"(ptr %v100, i32 1)
  call void @"??BM@@QEBAP8VB@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %m0, ptr %v99)
  %t2 = load { ptr, i32, i32 }, ptr %m0, align 8
  store { ptr, i32, i32 } %t2, ptr %v101, align 8
  %t3 = load { ptr, i32, i32 }, ptr %v101, align 8
  %t4 = extractvalue { ptr, i32, i32 } %t3, 0
  %t5 = extractvalue { ptr, i32, i32 } %t3, 1
  %t6 = extractvalue { ptr, i32, i32 } %t3, 2
  %t7 = load ptr, ptr %v100, align 8
  %t8 = ashr exact i32 %t6, 2
  %t9 = getelementptr inbounds i32, ptr %t7, i32 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v100, i32 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i32 %t5
  %t13 = call i32 %t4(ptr %t12, i32 2)
  ret i32 %t13
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v103 = alloca [16 x i8], align 8
  %v104 = alloca [24 x i8], align 8
  store ptr @"??_7M@@6B@", ptr %v103, align 8
  %t0 = getelementptr inbounds i8, ptr %v103, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = call ptr @"??0VB@@QEAA@XZ"(ptr %v104, i32 1)
  %t2 = call i64 @"?d@M@@QEAAPEQVB@@HXZ"(ptr %v103)
  store i64 %t2, ptr %m0, align 4
  %t3 = load { i32, i32 }, ptr %m0, align 4
  %t4 = extractvalue { i32, i32 } %t3, 1
  %t5 = load ptr, ptr %v104, align 8
  %t6 = ashr exact i32 %t4, 2
  %t7 = getelementptr inbounds i32, ptr %t5, i32 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v104, i32 %t8
  %t10 = extractvalue { i32, i32 } %t3, 0
  %t11 = getelementptr inbounds i8, ptr %t9, i32 %t10
  %t12 = load i32, ptr %t11, align 4
  ret i32 %t12
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v106 = alloca [16 x i8], align 8
  %v107 = alloca { double, double }, align 8
  %v108 = alloca { double, double }, align 8
  store ptr @"??_7M@@6B@", ptr %v106, align 8
  %t0 = getelementptr inbounds i8, ptr %v106, i64 8
  store i32 3, ptr %t0, align 4
  call void @"?c@M@@QEAAU?$_Complex@N@__clang@@H@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %v106, i32 8)
  %t1 = load { double, double }, ptr %m0, align 8
  store { double, double } %t1, ptr %v107, align 8
  call void @"??BM@@QEAAU?$_Complex@N@__clang@@XZ"(ptr sret([16 x i8]) align 8 %m1, ptr %v106)
  %t2 = load { double, double }, ptr %m1, align 8
  store { double, double } %t2, ptr %v108, align 8
  %t3 = getelementptr inbounds { double, double }, ptr %v107, i32 0, i32 0
  %t4 = load double, ptr %t3, align 8
  %t5 = sitofp i32 100 to double
  %t6 = fmul double %t4, %t5
  %t7 = getelementptr inbounds { double, double }, ptr %v107, i32 0, i32 1
  %t8 = load double, ptr %t7, align 8
  %t9 = fadd double %t6, %t8
  %t10 = getelementptr inbounds { double, double }, ptr %v108, i32 0, i32 1
  %t11 = load double, ptr %t10, align 8
  %t12 = fadd double %t9, %t11
  %t13 = fptosi double %t12 to i32
  ret i32 %t13
}

define internal void @"lambda.0"(ptr sret([16 x i8]) align 8 %ret, ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v111 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  %v113 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v111, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v110, align 8
  store i32 %a0, ptr %v113, align 4
  %t0 = load ptr, ptr %v111, align 8
  %t1 = load i32, ptr %v113, align 4
  %t2 = load ptr, ptr %v110, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  call void @"?m@M@@QEBAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %t0, i32 %t4)
  %t5 = load { ptr, i32 }, ptr %m0, align 8
  store { ptr, i32 } %t5, ptr %ret, align 8
  ret void
}

define internal void @"lambda.1"(ptr sret([16 x i8]) align 8 %ret, ptr %closure, i32 %a0) {
L0:
  %v116 = alloca i32, align 4
  store i32 %a0, ptr %v116, align 4
  %t0 = load i32, ptr %v116, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi { ptr, i32 } [ { ptr @"?f@V@@QEAAHH@Z", i32 0 }, %L1 ], [ { ptr @"?g@V@@QEAAHH@Z", i32 0 }, %L2 ]
  store { ptr, i32 } %t2, ptr %ret, align 8
  ret void
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %v110 = alloca i32, align 4
  %v111 = alloca [16 x i8], align 8
  %v112 = alloca [16 x i8], align 8
  %v115 = alloca ptr, align 8
  store i32 2, ptr %v110, align 4
  store ptr @"??_7M@@6B@", ptr %v111, align 8
  %t0 = getelementptr inbounds i8, ptr %v111, i64 8
  store i32 3, ptr %t0, align 4
  store ptr %v111, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v110, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v112, ptr align 8 %m0, i64 16, i1 false)
  store ptr @"lambda.1.invoke", ptr %v115, align 8
  call void @"lambda.0"(ptr sret([16 x i8]) align 8 %m3, ptr %v112, i32 0)
  %t2 = load { ptr, i32 }, ptr %m3, align 8
  store { ptr, i32 } %t2, ptr %m2, align 8
  %t3 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = load ptr, ptr %v115, align 8
  call void %t5(ptr sret([16 x i8]) align 8 %m5, i32 0)
  %t6 = load { ptr, i32 }, ptr %m5, align 8
  store { ptr, i32 } %t6, ptr %m4, align 8
  %t7 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m4)
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v118 = alloca [16 x i8], align 8
  store ptr @"??_7M@@6B@", ptr %v118, align 8
  %t0 = getelementptr inbounds i8, ptr %v118, i64 8
  store i32 3, ptr %t0, align 4
  call void @"??BM@@QEAAP8V@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %m1, ptr %v118)
  %t1 = load { ptr, i32 }, ptr %m1, align 8
  store { ptr, i32 } %t1, ptr %m0, align 8
  %t2 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m0)
  %t3 = call ptr @"?first@@YAAEAUM@@AEAU1@@Z"(ptr %v118)
  call void @"??BM@@QEAAP8V@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %m3, ptr %t3)
  %t4 = load { ptr, i32 }, ptr %m3, align 8
  store { ptr, i32 } %t4, ptr %m2, align 8
  %t5 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m2)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v120 = alloca i32, align 4
  store i32 0, ptr %v120, align 4
  %t0 = load i32, ptr %v120, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v120, align 4
  %t4 = load i32, ptr %v120, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v120, align 4
  %t8 = load i32, ptr %v120, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v120, align 4
  %t12 = load i32, ptr %v120, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v120, align 4
  %t16 = load i32, ptr %v120, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v120, align 4
  %t20 = load i32, ptr %v120, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v120, align 4
  %t24 = load i32, ptr %v120, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v120, align 4
  %t28 = load i32, ptr %v120, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v120, align 4
  %t32 = load i32, ptr %v120, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v120, align 4
  %t36 = load i32, ptr %v120, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v120, align 4
  %t40 = load i32, ptr %v120, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v120, align 4
  %t44 = load i32, ptr %v120, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local ptr @"??0VB@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8VB@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 1, ptr %t0, align 4
  br label %L2
L2:
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 70, ptr %t1, align 4
  ret ptr %this
}

$"??0VB@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?m@M@@QEBAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  %t5 = icmp sgt i32 %t4, 4
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi { ptr, i32 } [ { ptr @"?f@V@@QEAAHH@Z", i32 0 }, %L1 ], [ { ptr @"?g@V@@QEAAHH@Z", i32 0 }, %L2 ]
  store { ptr, i32 } %t6, ptr %ret, align 8
  ret void
}

$"?m@M@@QEBAP8V@@EAAHH@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@V@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v31, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?f@V@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@VB@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?f@VB@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@V@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v33, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"?g@V@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"??RM@@QEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v44, align 4
  call void @"?m@M@@QEBAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %t0, i32 %t1)
  %t2 = load { ptr, i32 }, ptr %m0, align 8
  store { ptr, i32 } %t2, ptr %ret, align 8
  ret void
}

$"??RM@@QEAAP8V@@EAAHH@ZH@Z" = comdat any

define linkonce_odr dso_local void @"??BM@@QEAAP8V@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %ret, ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?m@M@@QEBAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %t0, i32 0)
  %t1 = load { ptr, i32 }, ptr %m0, align 8
  store { ptr, i32 } %t1, ptr %ret, align 8
  ret void
}

$"??BM@@QEAAP8V@@EAAHH@ZXZ" = comdat any

define linkonce_odr dso_local void @"??BM@@QEBAP8VB@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %ret, ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi { ptr, i32, i32 } [ { ptr @"?f@VB@@QEAAHH@Z", i32 0, i32 0 }, %L1 ], [ { ptr null, i32 0, i32 -1 }, %L2 ]
  store { ptr, i32, i32 } %t4, ptr %ret, align 8
  ret void
}

$"??BM@@QEBAP8VB@@EAAHH@ZXZ" = comdat any

define linkonce_odr dso_local i64 @"?d@M@@QEAAPEQVB@@HXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi { i32, i32 } [ { i32 8, i32 0 }, %L1 ], [ { i32 0, i32 -1 }, %L2 ]
  store { i32, i32 } %t4, ptr %m0, align 4
  %t5 = load i64, ptr %m0, align 4
  ret i64 %t5
}

$"?d@M@@QEAAPEQVB@@HXZ" = comdat any

define linkonce_odr dso_local void @"?c@M@@QEAAU?$_Complex@N@__clang@@H@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v52 = alloca { double, double }, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = getelementptr inbounds { double, double }, ptr %v52, i32 0, i32 0
  %t4 = sitofp i32 %t2 to double
  store double %t4, ptr %t3, align 8
  %t5 = load i32, ptr %v49, align 4
  %t6 = getelementptr inbounds { double, double }, ptr %v52, i32 0, i32 1
  %t7 = sitofp i32 %t5 to double
  store double %t7, ptr %t6, align 8
  %t8 = load { double, double }, ptr %v52, align 8
  store { double, double } %t8, ptr %ret, align 8
  ret void
}

$"?c@M@@QEAAU?$_Complex@N@__clang@@H@Z" = comdat any

define linkonce_odr dso_local void @"??BM@@QEAAU?$_Complex@N@__clang@@XZ"(ptr sret([16 x i8]) align 8 %ret, ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?c@M@@QEAAU?$_Complex@N@__clang@@H@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %t0, i32 7)
  %t1 = load { double, double }, ptr %m0, align 8
  store { double, double } %t1, ptr %ret, align 8
  ret void
}

$"??BM@@QEAAU?$_Complex@N@__clang@@XZ" = comdat any

@"??_7M@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@M@@UEAAP8V@@EAAHH@ZH@Z"], comdat, align 8

$"??_7M@@6B@" = comdat any

@"??_7N@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?v@N@@UEAAP8V@@EAAHH@ZH@Z", ptr @"?v2@N@@UEAAP8VB@@EAAHH@ZH@Z"], comdat, align 8

$"??_7N@@6B@" = comdat any

@"??_7O@@6BM@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@O@@UEAAP8V@@EAAHH@ZH@Z"], comdat, align 8

$"??_7O@@6BM@@@" = comdat any

define linkonce_odr dso_local void @"?v@O@@WBA@EAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  tail call void @"?v@O@@UEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %t0, i32 %a0)
  ret void
}

$"?v@O@@WBA@EAAP8V@@EAAHH@ZH@Z" = comdat any

@"??_7O@@6BN@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?v@O@@WBA@EAAP8V@@EAAHH@ZH@Z", ptr @"?v2@O@@UEAAP8VB@@EAAHH@ZH@Z"], comdat, align 8

$"??_7O@@6BN@@@" = comdat any

define internal void @"lambda.1.invoke"(ptr sret([16 x i8]) align 8 %ret, i32 %a0) {
L0:
  call void @"lambda.1"(ptr sret([16 x i8]) align 8 %ret, ptr null, i32 %a0)
  ret void
}

$"??_8VB@@7B@" = comdat any

@"??_8VB@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

