target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?total@@3IA" = comdat any

@"?total@@3IA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"?l@n0@@3V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?l@n0@@3V<lambda_1>@01@B" = comdat any

@"?l2@n0@@3V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?l2@n0@@3V<lambda_1>@01@B" = comdat any

@"?lc@n0@@3V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?lc@n0@@3V<lambda_1>@01@B" = comdat any

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 2003)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 3005)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 4004)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 4004)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 3003)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 5008)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @.const.0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = load i32, ptr %t0, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 @.const.1, i64 8, i1 false)
  %t2 = load i32, ptr %m1, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 @.const.2, i64 8, i1 false)
  %t3 = load i32, ptr %m2, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 %t3)
  %t4 = load i32, ptr @"?total@@3IA", align 4
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 2003)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 3005)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 3008)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 2003)
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = and i32 %t0, 2147483647
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v107 = alloca i32, align 4
  store i32 %a0, ptr %v107, align 4
  %t0 = load i32, ptr %v107, align 4
  %t1 = call i32 @"?w@@YAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 4
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v110 = alloca ptr, align 8
  %v112 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v110, align 8
  store i32 %a0, ptr %v112, align 4
  %t0 = load i32, ptr %v112, align 4
  %t1 = add nsw i32 %t0, 6
  %t2 = load ptr, ptr %v110, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %v105 = alloca [4 x i8], align 4
  %v106 = alloca [1 x i8], align 1
  %v108 = alloca [1 x i8], align 1
  %v110 = alloca i32, align 4
  %v111 = alloca [8 x i8], align 8
  %t0 = call i32 @"?w@@YAHH@Z"(i32 1)
  %t1 = trunc i32 %t0 to i16
  %t2 = call i32 @"??$h@F@n2@@YAHF@Z"(i16 %t1)
  %t3 = call i32 @"?w@@YAHH@Z"(i32 1)
  %t4 = call i32 @"??$g@H@n2@@YAHH@Z"(i32 %t3)
  call void @"??$say@HHH@@YAXPEBDHHH@Z"(ptr @.str.1, i32 %t4, i32 2002, i32 %t2)
  %t5 = call i32 @"?w@@YAHH@Z"(i32 1)
  %t6 = call i32 @"?pl@n2@@YAHH@Z"(i32 %t5)
  %t7 = call i32 @"?w@@YAHH@Z"(i32 1)
  %t8 = call i32 @"??$k@H@n2@@YAHH@Z"(i32 %t7)
  %t9 = call i32 @"?w@@YAHH@Z"(i32 1)
  %t10 = call i32 @"??$j@H@n2@@YAHH@Z"(i32 %t9)
  call void @"??$say@HHH@@YAXPEBDHHH@Z"(ptr @.str.1, i32 %t10, i32 %t8, i32 %t6)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v105, ptr align 4 @.const.3, i64 4, i1 false)
  %t11 = call i32 @"?m@?$Q@H@n2@@QEBAHXZ"(ptr %v105)
  call void @"??$say@HH@@YAXPEBDHH@Z"(ptr @.str.2, i32 %t11, i32 2005)
  call void @"??$say@HH@@YAXPEBDHH@Z"(ptr @.str.2, i32 5007, i32 3006)
  %t12 = call i32 @"?w@@YAHH@Z"(i32 1)
  %t13 = call i32 @"??$nc@H@n2@@YAHH@Z"(i32 %t12)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 %t13)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v106, ptr align 1 %m0, i64 1, i1 false)
  %t14 = call i32 @"?w@@YAHH@Z"(i32 1)
  %t15 = call i32 @"lambda.3"(ptr %v106, i32 %t14)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 %t15)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v108, ptr align 1 %m1, i64 1, i1 false)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 4003)
  store i32 5, ptr %v110, align 4
  store ptr %v110, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v111, ptr align 8 %m2, i64 8, i1 false)
  %t16 = call i32 @"?w@@YAHH@Z"(i32 1)
  %t17 = call i32 @"lambda.2"(ptr %v111, i32 %t16)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.0, i32 %t17)
  %t18 = load i32, ptr @"?total@@3IA", align 4
  %t19 = and i32 %t18, 2147483647
  ret i32 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run@n0@@YAHXZ"()
  %t1 = call i32 @"?run@n1@@YAHXZ"()
  %t2 = xor i32 %t0, %t1
  %t3 = call i32 @"?run@n2@@YAHXZ"()
  %t4 = xor i32 %t2, %t3
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$say@H@@YAXPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v115 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v115, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v115, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@H@@YAXPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"?w@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 2000
  ret i32 %t1
}

$"?w@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@F@n2@@YAHF@Z"(i16 %a0) comdat {
L0:
  %v69 = alloca i16, align 2
  store i16 %a0, ptr %v69, align 2
  %t0 = load i16, ptr %v69, align 2
  %t1 = sext i16 %t0 to i32
  %t2 = call i32 @"?w@@YAHH@Z"(i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"??$h@F@n2@@YAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@n2@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = call i32 @"?w@@YAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$g@H@n2@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$say@HHH@@YAXPEBDHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v115 = alloca i32, align 4
  %v116 = alloca i32, align 4
  %v117 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v115, align 4
  store i32 %a2, ptr %v116, align 4
  store i32 %a3, ptr %v117, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v115, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3IA", align 4
  %t4 = load i32, ptr @"?total@@3IA", align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr %v116, align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr @"?total@@3IA", align 4
  %t8 = load i32, ptr @"?total@@3IA", align 4
  %t9 = mul i32 %t8, 31
  %t10 = load i32, ptr %v117, align 4
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@HHH@@YAXPEBDHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?pl@n2@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = call i32 @"?w@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"?pl@n2@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@n2@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v78 = alloca i32, align 4
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  store i32 8, ptr %v81, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = call i32 @"?w@@YAHH@Z"(i32 %t0)
  %t2 = load i32, ptr %v81, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t3, 8
  ret i32 %t4
}

$"??$k@H@n2@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$j@H@n2@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v73 = alloca i32, align 4
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  store i32 6, ptr %v76, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = call i32 @"?w@@YAHH@Z"(i32 %t0)
  %t2 = load i32, ptr %v76, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$j@H@n2@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$Q@H@n2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?w@@YAHH@Z"(i32 %t1)
  %t3 = add nsw i32 4, %t2
  ret i32 %t3
}

$"?m@?$Q@H@n2@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??$say@HH@@YAXPEBDHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v115 = alloca i32, align 4
  %v116 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v115, align 4
  store i32 %a2, ptr %v116, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v115, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3IA", align 4
  %t4 = load i32, ptr @"?total@@3IA", align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr %v116, align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@HH@@YAXPEBDHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nc@H@n2@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v101 = alloca i32, align 4
  store i32 %a0, ptr %v101, align 4
  %t0 = load i32, ptr %v101, align 4
  %t1 = call i32 @"?w@@YAHH@Z"(i32 %t0)
  %t2 = add nsw i32 %t1, 12
  ret i32 %t2
}

$"??$nc@H@n2@@YAHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.1 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.2 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.const.0 = private unnamed_addr constant [8 x i8] c"\04\00\00\00\EA\03\00\00", align 4

@.const.1 = private unnamed_addr constant [8 x i8] c"\04\00\00\00\EA\03\00\00", align 4

@.const.2 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\EA\03\00\00", align 4

@.const.3 = private unnamed_addr constant [4 x i8] c"\03\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

