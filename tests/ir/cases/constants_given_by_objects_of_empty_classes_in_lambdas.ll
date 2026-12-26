target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?ax1@@YAHXZ"() {
L0:
  %v19 = alloca [1 x i8], align 1
  %v20 = alloca i32, align 4
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v19)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v20, align 4
  %t2 = load i32, ptr %v20, align 4
  ret i32 %t2
}

define dso_local i32 @"?ax2@@YAHXZ"() {
L0:
  %v22 = alloca [1 x i8], align 1
  %v23 = alloca i32, align 4
  %v24 = alloca [5 x i32], align 4
  %t0 = trunc i64 20 to i32
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 5
}

define dso_local i32 @"?ax3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v26 = alloca [1 x i8], align 1
  %v27 = alloca i32, align 4
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v26)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v27, align 4
  %t2 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 5
}

define dso_local i32 @"?ax4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca i32, align 4
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v29)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v30, align 4
  %t2 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  ret i32 8
}

define dso_local i32 @"?ax5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  store i32 8, ptr %v33, align 4
  %t0 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  ret i32 4
}

define dso_local i32 @"?ax6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  store i32 4, ptr %v36, align 4
  %t0 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  ret i32 1
}

define dso_local i32 @"?ax7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  %t0 = trunc i64 1 to i32
  store i32 %t0, ptr %v39, align 4
  %t1 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  ret i32 4
}

define dso_local i32 @"?ax8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 3, ptr %v41, align 4
  %t0 = trunc i64 4 to i32
  store i32 %t0, ptr %v42, align 4
  %t1 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?bx5@@YAHXZ"() {
L0:
  %v67 = alloca [1 x i8], align 1
  %v68 = alloca i32, align 4
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v67)
  %t1 = zext i1 %t0 to i32
  store i32 %t1, ptr %v68, align 4
  %t2 = call i32 @"?f@L@?1??bx5@@YAHXZ@SAHXZ"()
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  %t0 = trunc i64 4 to i32
  store i32 %t0, ptr %v74, align 4
  %t1 = load i32, ptr %v74, align 4
  ret i32 %t1
}

define dso_local i32 @"?cx1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.7"(ptr %m0, i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  ret i32 4
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  %t0 = trunc i64 4 to i32
  store i32 %t0, ptr %v77, align 4
  %t1 = call i32 @"lambda.10"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?cx2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.9"(ptr %m0, i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  %v81 = alloca [4 x i32], align 4
  store i32 %a0, ptr %v79, align 4
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

define dso_local i32 @"?cx3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.12"(ptr %m0, i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.14"(ptr %closure, i8 %a0) {
L0:
  %v83 = alloca [1 x i8], align 1
  %v84 = alloca i32, align 4
  %v85 = alloca [5 x i32], align 4
  store i8 %a0, ptr %v83, align 1
  %t0 = trunc i64 20 to i32
  ret i32 %t0
}

define dso_local i32 @"?cx4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.14"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.16"(ptr %closure, i8 %a0) {
L0:
  %v87 = alloca [1 x i8], align 1
  %v88 = alloca i32, align 4
  store i8 %a0, ptr %v87, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v87)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v88, align 4
  ret i32 1
}

define dso_local i32 @"?cx5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.16"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  ret i32 4
}

define internal i32 @"lambda.18"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v90 = alloca i32, align 4
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v90, align 4
  %t0 = trunc i64 4 to i32
  store i32 %t0, ptr %v92, align 4
  %t1 = call i32 @"lambda.19"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?cx6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.18"(ptr %m0, i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  ret i32 5
}

define internal i32 @"lambda.21"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v94 = alloca [1 x i8], align 1
  %v95 = alloca i32, align 4
  store i8 %a0, ptr %v94, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %m0)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  store i32 %t1, ptr %v95, align 4
  %t2 = call i32 @"lambda.22"(ptr %m1)
  ret i32 %t2
}

define dso_local i32 @"?cx7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.21"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.26"(ptr %closure, i32 %a0) {
L0:
  %v98 = alloca ptr, align 8
  %v99 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v98, align 8
  store i32 %a0, ptr %v99, align 4
  %t0 = load ptr, ptr %v98, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v99, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.24"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v97 = alloca [1 x i8], align 1
  %v98 = alloca i32, align 4
  store i8 %a0, ptr %v97, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v97)
  %t1 = zext i1 %t0 to i32
  store i32 %t1, ptr %v98, align 4
  store ptr %v98, ptr %m0, align 8
  %t2 = call i32 @"lambda.26"(ptr %m0, i32 1)
  ret i32 %t2
}

define dso_local i32 @"?cx8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.24"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.30"(ptr %closure, i32 %a0) {
L0:
  %v104 = alloca i32, align 4
  %v105 = alloca i32, align 4
  store i32 %a0, ptr %v104, align 4
  %t0 = add nsw i32 2, 1
  store i32 %t0, ptr %v105, align 4
  %t1 = load i32, ptr %v105, align 4
  %t2 = load i32, ptr %v104, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.28"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v101 = alloca [1 x i8], align 1
  %v102 = alloca i32, align 4
  %v103 = alloca i32, align 4
  store i8 %a0, ptr %v101, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v101)
  %t1 = zext i1 %t0 to i32
  store i32 %t1, ptr %v102, align 4
  %t2 = load i32, ptr %v102, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v103, align 4
  %t4 = call i32 @"lambda.30"(ptr %m0, i32 1)
  ret i32 %t4
}

define dso_local i32 @"?cx9@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.28"(ptr %m0, i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??B?$IC@$00@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@L@?1??bx5@@YAHXZ@SAHXZ"() comdat {
L0:
  %t0 = add nsw i32 1, 1
  ret i32 %t0
}

$"?f@L@?1??bx5@@YAHXZ@SAHXZ" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?ax1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?ax2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?ax3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?ax4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?ax5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?ax6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?ax7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?ax8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$bx1@H@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = load i8, ptr %m0, align 1
  %t10 = call i32 @"??$bx2@U?$IC@$00@@@@YAHU?$IC@$00@@@Z"(i8 %t9)
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$bx3@D@@YAHD@Z"(i8 97)
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = load i8, ptr %m1, align 1
  %t13 = call i32 @"??$bx4@U?$IC@$00@@@@YAHU?$IC@$00@@@Z"(i8 %t12)
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"?bx5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"?cx1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"?cx2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"?cx3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"?cx4@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"?cx5@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"?cx6@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"?cx7@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = call i32 @"?cx8@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = call i32 @"?cx9@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t23)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v107 = alloca i32, align 4
  store i32 %a0, ptr %v107, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v107, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define internal i32 @"lambda.31"(ptr %closure) {
L0:
  ret i32 4
}

define linkonce_odr dso_local i32 @"??$bx1@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca i32, align 4
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = trunc i64 4 to i32
  store i32 %t0, ptr %v47, align 4
  %t1 = call i32 @"lambda.31"(ptr %m0)
  ret i32 %t1
}

$"??$bx1@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  ret i32 1
}

define linkonce_odr dso_local i32 @"??$bx2@U?$IC@$00@@@@YAHU?$IC@$00@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  %v52 = alloca i32, align 4
  store i8 %a0, ptr %v49, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v49)
  %t1 = zext i1 %t0 to i32
  store i32 %t1, ptr %v52, align 4
  %t2 = call i32 @"lambda.32"(ptr %m0)
  ret i32 %t2
}

$"??$bx2@U?$IC@$00@@@@YAHU?$IC@$00@@@Z" = comdat any

define internal i32 @"lambda.33"(ptr %closure) {
L0:
  ret i32 1
}

define linkonce_odr dso_local i32 @"??$bx3@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v54 = alloca i8, align 1
  %v57 = alloca i32, align 4
  store i8 %a0, ptr %v54, align 1
  %t0 = trunc i64 1 to i32
  store i32 %t0, ptr %v57, align 4
  %t1 = call i32 @"lambda.33"(ptr %m0)
  ret i32 %t1
}

$"??$bx3@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bx4@U?$IC@$00@@@@YAHU?$IC@$00@@@Z"(i8 %a0) comdat {
L0:
  %v59 = alloca [1 x i8], align 1
  %v62 = alloca i32, align 4
  store i8 %a0, ptr %v59, align 1
  %t0 = call zeroext i1 @"??B?$IC@$00@@QEBA_NXZ"(ptr %v59)
  %t1 = zext i1 %t0 to i32
  store i32 %t1, ptr %v62, align 4
  %t2 = call i32 @"?f@L@?1???$bx4@U?$IC@$00@@@@YAHU?$IC@$00@@@Z@SAHXZ"()
  ret i32 %t2
}

$"??$bx4@U?$IC@$00@@@@YAHU?$IC@$00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@L@?1???$bx4@U?$IC@$00@@@@YAHU?$IC@$00@@@Z@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?f@L@?1???$bx4@U?$IC@$00@@@@YAHU?$IC@$00@@@Z@SAHXZ" = comdat any

