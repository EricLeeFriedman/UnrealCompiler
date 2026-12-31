target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

$"?v@?$O@H@n1@@2HB" = comdat any

@"?v@?$O@H@n1@@2HB" = weak_odr dso_local constant [4 x i8] c",\01\00\00", comdat, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

@"?said@n2@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  call void @"??$go@H@n0@@YAXXZ"()
  call void @"??$go@J@n0@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  call void @"??$go@H@n1@@YAXXZ"()
  call void @"??$go@J@n1@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  call void @"??$go@H@n2@@YAXXZ"()
  call void @"??$go@J@n2@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v124 = alloca i32, align 4
  store i32 7, ptr %v124, align 4
  %t0 = load i32, ptr %v124, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v124, align 4
  %t4 = load i32, ptr %v124, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v124, align 4
  %t8 = load i32, ptr %v124, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v124, align 4
  %t12 = load i32, ptr %v124, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v124, align 4
  %t16 = load i32, ptr %v124, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v124, align 4
  %t20 = load i32, ptr %v124, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v124, align 4
  %t24 = load i32, ptr %v124, align 4
  ret i32 %t24
}

define linkonce_odr dso_local void @"??$go@H@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$I@$$BY0A@H@?$O@H@n0@@SAHXZ"()
  %t1 = call i32 @"?f@?$I@F@?$O@H@n0@@SAHXZ"()
  %t2 = call i32 @"?f@?$I@D@?$O@H@n0@@SAHXZ"()
  %t3 = call i32 @"?f@?$I@PEAH@?$O@H@n0@@SAHXZ"()
  %t4 = call i32 @"?f@?$I@H@?$O@H@n0@@SAHXZ"()
  %t5 = call i32 @"??$printf@HHHHH@n0@@YAHPEBDHHHHH@Z"(ptr @.str.0, i32 %t4, i32 %t3, i32 %t2, i32 %t1, i32 %t0)
  ret void
}

$"??$go@H@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@J@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$I@$$BY0A@H@?$O@J@n0@@SAHXZ"()
  %t1 = call i32 @"?f@?$I@F@?$O@J@n0@@SAHXZ"()
  %t2 = call i32 @"?f@?$I@D@?$O@J@n0@@SAHXZ"()
  %t3 = call i32 @"?f@?$I@PEAH@?$O@J@n0@@SAHXZ"()
  %t4 = call i32 @"?f@?$I@H@?$O@J@n0@@SAHXZ"()
  %t5 = call i32 @"??$printf@HHHHH@n0@@YAHPEBDHHHHH@Z"(ptr @.str.0, i32 %t4, i32 %t3, i32 %t2, i32 %t1, i32 %t0)
  ret void
}

$"??$go@J@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@H@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHH@n1@@YAHPEBDHHH@Z"(ptr @.str.1, i32 100, i32 100, i32 300)
  ret void
}

$"??$go@H@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@J@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@HHH@n1@@YAHPEBDHHH@Z"(ptr @.str.1, i32 1, i32 2, i32 1)
  ret void
}

$"??$go@J@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@H@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$K@PEAH@M@?$O@H@n2@@SAHXZ"()
  %t1 = call i32 @"?f@?$K@H@M@?$O@H@n2@@SAHXZ"()
  %t2 = call i32 @"?f@?$I@PEAH@?$O@H@n2@@SAHXZ"()
  %t3 = call i32 @"??$printf@HHH@n2@@YAHPEBDHHH@Z"(ptr @.str.1, i32 %t2, i32 %t1, i32 %t0)
  ret void
}

$"??$go@H@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@J@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"?f@?$K@PEAH@M@?$O@J@n2@@SAHXZ"()
  %t1 = call i32 @"?f@?$K@H@M@?$O@J@n2@@SAHXZ"()
  %t2 = call i32 @"?f@?$I@PEAH@?$O@J@n2@@SAHXZ"()
  %t3 = call i32 @"??$printf@HHH@n2@@YAHPEBDHHH@Z"(ptr @.str.1, i32 %t2, i32 %t1, i32 %t0)
  ret void
}

$"??$go@J@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@$$BY0A@H@?$O@H@n0@@SAHXZ"() comdat {
L0:
  ret i32 100
}

$"?f@?$I@$$BY0A@H@?$O@H@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@F@?$O@H@n0@@SAHXZ"() comdat {
L0:
  ret i32 300
}

$"?f@?$I@F@?$O@H@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@D@?$O@H@n0@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?f@?$I@D@?$O@H@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@PEAH@?$O@H@n0@@SAHXZ"() comdat {
L0:
  ret i32 100
}

$"?f@?$I@PEAH@?$O@H@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@H@?$O@H@n0@@SAHXZ"() comdat {
L0:
  ret i32 100
}

$"?f@?$I@H@?$O@H@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHH@n0@@YAHPEBDHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v126 = alloca i32, align 4
  %v127 = alloca i32, align 4
  %v128 = alloca i32, align 4
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store ptr %a0, ptr %v45, align 8
  store i32 %a1, ptr %v126, align 4
  store i32 %a2, ptr %v127, align 4
  store i32 %a3, ptr %v128, align 4
  store i32 %a4, ptr %v129, align 4
  store i32 %a5, ptr %v130, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v45, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v45, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v126, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v127, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v128, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v129, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v130, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t12)
  ret i32 0
}

$"??$printf@HHHHH@n0@@YAHPEBDHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@$$BY0A@H@?$O@J@n0@@SAHXZ"() comdat {
L0:
  ret i32 4
}

$"?f@?$I@$$BY0A@H@?$O@J@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@F@?$O@J@n0@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?f@?$I@F@?$O@J@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@D@?$O@J@n0@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?f@?$I@D@?$O@J@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@PEAH@?$O@J@n0@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?f@?$I@PEAH@?$O@J@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@H@?$O@J@n0@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?f@?$I@H@?$O@J@n0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHH@n1@@YAHPEBDHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v71 = alloca ptr, align 8
  %v126 = alloca i32, align 4
  %v127 = alloca i32, align 4
  %v128 = alloca i32, align 4
  store ptr %a0, ptr %v71, align 8
  store i32 %a1, ptr %v126, align 4
  store i32 %a2, ptr %v127, align 4
  store i32 %a3, ptr %v128, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v71, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v71, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v126, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v127, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v128, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t10)
  ret i32 0
}

$"??$printf@HHH@n1@@YAHPEBDHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$K@PEAH@M@?$O@H@n2@@SAHXZ"() comdat {
L0:
  ret i32 7
}

$"?f@?$K@PEAH@M@?$O@H@n2@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$K@H@M@?$O@H@n2@@SAHXZ"() comdat {
L0:
  ret i32 7
}

$"?f@?$K@H@M@?$O@H@n2@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@PEAH@?$O@H@n2@@SAHXZ"() comdat {
L0:
  ret i32 200
}

$"?f@?$I@PEAH@?$O@H@n2@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHH@n2@@YAHPEBDHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v115 = alloca ptr, align 8
  %v126 = alloca i32, align 4
  %v127 = alloca i32, align 4
  %v128 = alloca i32, align 4
  store ptr %a0, ptr %v115, align 8
  store i32 %a1, ptr %v126, align 4
  store i32 %a2, ptr %v127, align 4
  store i32 %a3, ptr %v128, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v115, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v115, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v115, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v126, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v127, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v128, align 4
  call void @"?say@n2@@YAXH@Z"(i32 %t10)
  ret i32 0
}

$"??$printf@HHH@n2@@YAHPEBDHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$K@PEAH@M@?$O@J@n2@@SAHXZ"() comdat {
L0:
  ret i32 6
}

$"?f@?$K@PEAH@M@?$O@J@n2@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$K@H@M@?$O@J@n2@@SAHXZ"() comdat {
L0:
  ret i32 5
}

$"?f@?$K@H@M@?$O@J@n2@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$I@PEAH@?$O@J@n2@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?f@?$I@PEAH@?$O@J@n2@@SAHXZ" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v42, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v68, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v112 = alloca i32, align 4
  store i32 %a0, ptr %v112, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v112, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [18 x i8] c"%d %d %d %d %d | \00", align 1

@.str.1 = private unnamed_addr constant [12 x i8] c"%d %d %d | \00", align 1

