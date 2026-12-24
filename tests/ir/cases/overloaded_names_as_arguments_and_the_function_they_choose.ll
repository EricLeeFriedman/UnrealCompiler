target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ia@n2@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

@"?ca@n2@@3PADA" = dso_local global [4 x i8] zeroinitializer, align 1

define dso_local void @"?one@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  ret void
}

define dso_local void @"?one@n0@@YAXN@Z"(double %a0) {
L0:
  %v14 = alloca double, align 8
  store double %a0, ptr %v14, align 8
  ret void
}

define dso_local void @"?two@n0@@YAXN@Z"(double %a0) {
L0:
  %v16 = alloca double, align 8
  store double %a0, ptr %v16, align 8
  ret void
}

define dso_local void @"?two@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  ret void
}

define dso_local void @"?two@n0@@YAXD@Z"(i8 %a0) {
L0:
  %v20 = alloca i8, align 1
  store i8 %a0, ptr %v20, align 1
  ret void
}

define dso_local i32 @"?a@n0@@YAHAEBQ6AXH@Z@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 2
}

define dso_local i32 @"?h@n0@@YAHA6AXH@Z@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 2
}

define dso_local i32 @"?m@n0@@YAH$$QEAP6AXH@Z@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 1
}

define dso_local i32 @"?m@n0@@YAHAEBQ6AXH@Z@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 2
}

define dso_local void @"?quiet@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  ret void
}

define dso_local void @"?quiet@n0@@YAXN@Z"(double %a0) {
L0:
  %v50 = alloca double, align 8
  store double %a0, ptr %v50, align 8
  ret void
}

define dso_local i32 @"?l@n0@@YAHP6AXH@Z@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  ret i32 1
}

define dso_local i32 @"?l@n0@@YAHP6AXH@_E@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 2
}

define dso_local i32 @"?k@n0@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v79 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v79, align 1
  ret i32 3
}

define dso_local i32 @"?g@n0@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  ret i32 1
}

define dso_local i32 @"?g@n0@@YAH$$QEAD@Z"(ptr %a0) {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  ret i32 2
}

define dso_local i32 @"?p1@n1@@YAHAEBQEBD@Z"(ptr %a0) {
L0:
  %v104 = alloca ptr, align 8
  store ptr %a0, ptr %v104, align 8
  ret i32 1
}

define dso_local i32 @"?p1@n1@@YAHAEBE@Z"(ptr %a0) {
L0:
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v106, align 8
  %t0 = load ptr, ptr %v106, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = zext i8 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?p2@n1@@YAHAEBM@Z"(ptr %a0) {
L0:
  %v108 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  ret i32 1
}

define dso_local i32 @"?p2@n1@@YAHAEBUD@1@@Z"(ptr %a0) {
L0:
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?p3@n1@@YAHAEBQEAX@Z"(ptr %a0) {
L0:
  %v112 = alloca ptr, align 8
  store ptr %a0, ptr %v112, align 8
  ret i32 1
}

define dso_local i32 @"?p3@n1@@YAHE@Z"(i8 %a0) {
L0:
  %v114 = alloca i8, align 1
  store i8 %a0, ptr %v114, align 1
  %t0 = load i8, ptr %v114, align 1
  %t1 = zext i8 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?p4@n1@@YAHAEBW4F@1@@Z"(ptr %a0) {
L0:
  %v116 = alloca ptr, align 8
  store ptr %a0, ptr %v116, align 8
  ret i32 1
}

define dso_local i32 @"?p4@n1@@YAHAEB_J@Z"(ptr %a0) {
L0:
  %v118 = alloca ptr, align 8
  store ptr %a0, ptr %v118, align 8
  %t0 = load ptr, ptr %v118, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?p5@n1@@YAHAEBQEAUB@1@@Z"(ptr %a0) {
L0:
  %v120 = alloca ptr, align 8
  store ptr %a0, ptr %v120, align 8
  %t0 = load ptr, ptr %v120, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?p5@n1@@YAHNH@Z"(double %a0, i32 %a1) {
L0:
  %v122 = alloca double, align 8
  %v123 = alloca i32, align 4
  store double %a0, ptr %v122, align 8
  store i32 %a1, ptr %v123, align 4
  ret i32 2
}

define dso_local i32 @"?p6@n1@@YAHAEBQEBX@Z"(ptr %a0) {
L0:
  %v125 = alloca ptr, align 8
  store ptr %a0, ptr %v125, align 8
  %t0 = load ptr, ptr %v125, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?p6@n1@@YAHUFD@1@@Z"(i8 %a0) {
L0:
  %v127 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v127, align 1
  ret i32 5
}

define dso_local i32 @"?v1@n1@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v133 = alloca ptr, align 8
  store ptr %a0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?v1@n1@@YAHAEBW4F@1@@Z"(ptr %a0) {
L0:
  %v135 = alloca ptr, align 8
  store ptr %a0, ptr %v135, align 8
  ret i32 2
}

define dso_local i32 @"?v2@n1@@YAHM@Z"(float %a0) {
L0:
  %v141 = alloca float, align 4
  store float %a0, ptr %v141, align 4
  ret i32 2
}

define dso_local i32 @"?v3@n1@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v147 = alloca ptr, align 8
  store ptr %a0, ptr %v147, align 8
  %t0 = load ptr, ptr %v147, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t2
}

define dso_local void @"?one@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v151 = alloca i32, align 4
  store i32 %a0, ptr %v151, align 4
  ret void
}

define dso_local void @"?one@n1@@YAXN@Z"(double %a0) {
L0:
  %v153 = alloca double, align 8
  store double %a0, ptr %v153, align 8
  ret void
}

define dso_local i32 @"?w@n1@@YAHUFP@1@@Z"(i8 %a0) {
L0:
  %v159 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v159, align 1
  ret i32 1
}

define dso_local i32 @"?w@n1@@YAHAEBQ6AXH@Z@Z"(ptr %a0) {
L0:
  %v162 = alloca ptr, align 8
  store ptr %a0, ptr %v162, align 8
  ret i32 2
}

define dso_local i32 @"?g@n2@@YAHAEBQEAH@Z"(ptr %a0) {
L0:
  %v177 = alloca ptr, align 8
  store ptr %a0, ptr %v177, align 8
  ret i32 2
}

define dso_local i32 @"?h@n2@@YAH$$T@Z"(ptr %a0) {
L0:
  %v183 = alloca ptr, align 8
  store ptr %a0, ptr %v183, align 8
  ret i32 2
}

define dso_local i32 @"?h@n2@@YAHAEBQEAD@Z"(ptr %a0) {
L0:
  %v185 = alloca ptr, align 8
  store ptr %a0, ptr %v185, align 8
  ret i32 3
}

define dso_local i32 @"?k@n2@@YAHAEBQEBD@Z"(ptr %a0) {
L0:
  %v191 = alloca ptr, align 8
  store ptr %a0, ptr %v191, align 8
  ret i32 2
}

define dso_local i32 @"?m@n2@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v197 = alloca ptr, align 8
  store ptr %a0, ptr %v197, align 8
  ret i32 2
}

define dso_local i32 @"?n@n2@@YAHAEAY02$$CBH@Z"(ptr %a0) {
L0:
  %v199 = alloca ptr, align 8
  store ptr %a0, ptr %v199, align 8
  ret i32 1
}

define dso_local i32 @"?n@n2@@YAHAEBQEAH@Z"(ptr %a0) {
L0:
  %v201 = alloca ptr, align 8
  store ptr %a0, ptr %v201, align 8
  ret i32 2
}

define dso_local i32 @"?f0@n2@@YAHH@Z"(i32 %a0) {
L0:
  %v203 = alloca i32, align 4
  store i32 %a0, ptr %v203, align 4
  ret i32 0
}

define dso_local i32 @"?q@n2@@YAHAEBQ6AHH@Z@Z"(ptr %a0) {
L0:
  %v210 = alloca ptr, align 8
  store ptr %a0, ptr %v210, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v221 = alloca i32, align 4
  store i32 7, ptr %v221, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v221, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v221, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v221, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v221, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v221, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v221, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v221, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v221, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v221, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v221, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v221, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v221, align 4
  %t18 = call i32 @"?t1@n1@@YAHXZ"()
  %t19 = load i32, ptr %v221, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v221, align 4
  %t21 = call i32 @"?t2@n1@@YAHXZ"()
  %t22 = load i32, ptr %v221, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v221, align 4
  %t24 = call i32 @"?t3@n1@@YAHXZ"()
  %t25 = load i32, ptr %v221, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v221, align 4
  %t27 = call i32 @"?t4@n1@@YAHXZ"()
  %t28 = load i32, ptr %v221, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v221, align 4
  %t30 = call i32 @"?t5@n1@@YAHXZ"()
  %t31 = load i32, ptr %v221, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v221, align 4
  %t33 = call i32 @"?t1@n2@@YAHXZ"()
  %t34 = load i32, ptr %v221, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v221, align 4
  %t36 = call i32 @"?t2@n2@@YAHXZ"()
  %t37 = load i32, ptr %v221, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v221, align 4
  %t39 = call i32 @"?t3@n2@@YAHXZ"()
  %t40 = load i32, ptr %v221, align 4
  %t41 = call i32 @"?add@@YAIIH@Z"(i32 %t40, i32 %t39)
  store i32 %t41, ptr %v221, align 4
  %t42 = call i32 @"?t4@n2@@YAHXZ"()
  %t43 = load i32, ptr %v221, align 4
  %t44 = call i32 @"?add@@YAIIH@Z"(i32 %t43, i32 %t42)
  store i32 %t44, ptr %v221, align 4
  %t45 = call i32 @"?t6@n2@@YAHXZ"()
  %t46 = load i32, ptr %v221, align 4
  %t47 = call i32 @"?add@@YAIIH@Z"(i32 %t46, i32 %t45)
  store i32 %t47, ptr %v221, align 4
  %t48 = load i32, ptr %v221, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  store ptr @"?one@n0@@YAXH@Z", ptr %m0, align 8
  %t0 = call i32 @"?a@n0@@YAHAEBQ6AXH@Z@Z"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  store ptr @"?one@n0@@YAXH@Z", ptr %m1, align 8
  %t2 = call i32 @"?a@n0@@YAHAEBQ6AXH@Z@Z"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v217 = alloca i32, align 4
  %v218 = alloca i32, align 4
  store i32 %a0, ptr %v217, align 4
  store i32 %a1, ptr %v218, align 4
  %t0 = load i32, ptr %v217, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v218, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c@H@n0@@YAHP6AXH@ZH@Z"(ptr @"?one@n0@@YAXH@Z", i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$c@D@n0@@YAHP6AXD@ZD@Z"(ptr @"?two@n0@@YAXD@Z", i8 97)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$c@N@n0@@YAHP6AXN@ZN@Z"(ptr @"?two@n0@@YAXN@Z", double 0x3FF8000000000000)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call i32 @"?h@n0@@YAHA6AXH@Z@Z"(ptr @"?one@n0@@YAXH@Z")
  %t1 = mul nsw i32 %t0, 10
  store ptr @"?one@n0@@YAXH@Z", ptr %m0, align 8
  %t2 = call i32 @"?m@n0@@YAH$$QEAP6AXH@Z@Z"(ptr %m0)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v74 = alloca [1 x i8], align 1
  %t0 = call i32 @"?l@n0@@YAHP6AXH@_E@Z"(ptr @"?quiet@n0@@YAXH@Z")
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$j@UC@n0@@H@n0@@YAHPEAUC@0@P810@EAAXH@Z@Z"(ptr %v74, ptr @"?f@C@n0@@QEAAXH@Z")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %t0 = icmp ne ptr @"?t1@n0@@YAHXZ", null
  %t1 = call i32 @"?k@n0@@YAH_N@Z"(i1 zeroext %t0)
  ret i32 %t1
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"??BN@n0@@QEBAHXZ"(ptr %m0)
  store i32 %t0, ptr %m1, align 4
  %t1 = call i32 @"?g@n0@@YAHAEBH@Z"(ptr %m1)
  ret i32 %t1
}

define internal i32 @"?t1@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %t0 = trunc i32 7 to i8
  store i8 %t0, ptr %m0, align 1
  %t1 = call i32 @"?p1@n1@@YAHAEBE@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 100
  %t3 = trunc i32 9 to i8
  %t4 = call i32 @"?p3@n1@@YAHE@Z"(i8 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = sext i32 3 to i64
  store i64 %t7, ptr %m1, align 8
  %t8 = call i32 @"?p4@n1@@YAHAEB_J@Z"(ptr %m1)
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define internal i32 @"?t2@n1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v131 = alloca [8 x i8], align 4
  store i32 1, ptr %v131, align 4
  %t0 = getelementptr inbounds i8, ptr %v131, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = call i32 @"?p2@n1@@YAHAEBUD@1@@Z"(ptr %v131)
  %t2 = mul nsw i32 %t1, 100
  store ptr %v131, ptr %m0, align 8
  %t3 = call i32 @"?p5@n1@@YAHAEBQEAUB@1@@Z"(ptr %m0)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  store ptr %v131, ptr %m1, align 8
  %t6 = call i32 @"?p6@n1@@YAHAEBQEBX@Z"(ptr %m1)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"?t3@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0FD@n1@@QEAA@N@Z"(ptr %m0, double 0x3FF8000000000000)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"?p6@n1@@YAHUFD@1@@Z"(i8 %t1)
  ret i32 %t2
}

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v150 = alloca i32, align 4
  store i32 %a0, ptr %v150, align 4
  ret void
}

define internal i32 @"?t4@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?v1@n1@@YAHPEAX@Z"(ptr @"lambda.0.invoke")
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?v2@n1@@YAHM@Z"(float 0.0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?v3@n1@@YAHPEBD@Z"(ptr null)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?t5@n1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr @"?one@n1@@YAXH@Z", ptr %m0, align 8
  %t0 = call i32 @"?w@n1@@YAHAEBQ6AXH@Z@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?t1@n2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr @"?ia@n2@@3PAHA", ptr %m0, align 8
  %t0 = call i32 @"?g@n2@@YAHAEBQEAH@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?t2@n2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr @"?ca@n2@@3PADA", ptr %m0, align 8
  %t0 = call i32 @"?h@n2@@YAHAEBQEAD@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?t3@n2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr @.str.0, ptr %m0, align 8
  %t0 = call i32 @"?k@n2@@YAHAEBQEBD@Z"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$k@AEAY03D@n2@@YAHAEAY03D@Z"(ptr @"?ca@n2@@3PADA")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t4@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?m@n2@@YAHPEBD@Z"(ptr @.str.1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$m@$$BY03D@n2@@YAHAEAY03$$CBD@Z"(ptr @"?ca@n2@@3PADA")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t6@n2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr @"?f0@n2@@YAHH@Z", ptr %m0, align 8
  %t0 = call i32 @"?q@n2@@YAHAEBQ6AHH@Z@Z"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$c@H@n0@@YAHP6AXH@ZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$c@H@n0@@YAHP6AXH@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@D@n0@@YAHP6AXD@ZD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i8, align 1
  store ptr %a0, ptr %v33, align 8
  store i8 %a1, ptr %v34, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$c@D@n0@@YAHP6AXD@ZD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@N@n0@@YAHP6AXN@ZN@Z"(ptr %a0, double %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca double, align 8
  store ptr %a0, ptr %v33, align 8
  store double %a1, ptr %v34, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$c@N@n0@@YAHP6AXN@ZN@Z" = comdat any

define linkonce_odr dso_local void @"?f@C@n0@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v59, align 4
  ret void
}

$"?f@C@n0@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$j@UC@n0@@H@n0@@YAHPEAUC@0@P810@EAAXH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v67, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$j@UC@n0@@H@n0@@YAHPEAUC@0@P810@EAAXH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??BN@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BN@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0FD@n1@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v102 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v102, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FD@n1@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@AEAY03D@n2@@YAHAEAY03D@Z"(ptr %a0) comdat {
L0:
  %v188 = alloca ptr, align 8
  store ptr %a0, ptr %v188, align 8
  ret i32 1
}

$"??$k@AEAY03D@n2@@YAHAEAY03D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@$$BY03D@n2@@YAHAEAY03$$CBD@Z"(ptr %a0) comdat {
L0:
  %v194 = alloca ptr, align 8
  store ptr %a0, ptr %v194, align 8
  ret i32 1
}

$"??$m@$$BY03D@n2@@YAHAEAY03$$CBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

define internal void @"lambda.0.invoke"(i32 %a0) {
L0:
  call void @"lambda.0"(ptr null, i32 %a0)
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

