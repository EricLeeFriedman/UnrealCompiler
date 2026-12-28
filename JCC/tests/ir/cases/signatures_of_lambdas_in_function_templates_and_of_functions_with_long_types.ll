target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?hash@@3HA" = dso_local global i32 7, align 4

define dso_local void @"?use@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr @"?hash@@3HA", align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = load ptr, ptr %v25, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = and i32 %t9, 16777215
  store i32 %t10, ptr @"?hash@@3HA", align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %v25, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 1
  store ptr %t12, ptr %v25, align 8
  br label %L1
L4:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  call void @"??$written@H$02@@YAXH@Z"(i32 1)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$written@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@$01@@YAXUA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@@Z"(i8 %t0)
  %t1 = load i8, ptr %m1, align 1
  call void @"??$packed@HUA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@@@YAXHUA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@@Z"(i32 1, i8 %t1)
  %t2 = load i8, ptr %m2, align 1
  call void @"??$one@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@YAXU?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@Z"(i8 %t2)
  %t3 = load i8, ptr %m3, align 1
  call void @"?member@?$Holder@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@QEAAXU?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@Z"(ptr %v77, i8 %t3)
  call void @"?with_lambda@?$Holder@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@QEAAXXZ"(ptr %v77)
  %t4 = load i8, ptr %m4, align 1
  call void @"??$member_template@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@?$Holder@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@QEAAXU?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@Z"(ptr %v77, i8 %t4)
  %t5 = load i32, ptr @"?hash@@3HA", align 4
  ret i32 %t5
}

define internal void @"lambda.0"(ptr %closure, i32 %a0, ptr %a1, i32 %a2, ptr %a3) {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store i32 %a0, ptr %v32, align 4
  store ptr %a1, ptr %v33, align 8
  store i32 %a2, ptr %v34, align 4
  store ptr %a3, ptr %v35, align 8
  call void @"?use@@YAXPEBD@Z"(ptr @.str.0)
  ret void
}

define internal void @"lambda.2"(ptr %closure, i32 %a0, i32 %a1, i8 %a2, i32 %a3) {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  store i8 %a2, ptr %v38, align 1
  store i32 %a3, ptr %v39, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.1)
  ret void
}

define internal void @"lambda.4"(ptr %closure, i32 %a0, i32 %a1, i32 %a2, i8 %a3) {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  store i32 %a2, ptr %v43, align 4
  store i8 %a3, ptr %v44, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.2)
  ret void
}

define internal void @"lambda.7"(ptr %closure, i32 %a0, i32 %a1, i8 %a2) {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v46, align 4
  store i32 %a1, ptr %v47, align 4
  store i8 %a2, ptr %v48, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.3)
  ret void
}

define internal void @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.7"(ptr %m0, i32 0, i32 1, i8 %t0)
  ret void
}

define internal void @"lambda.9"(ptr %closure, i32 %a0, i8 %a1) {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v50, align 4
  store i8 %a1, ptr %v51, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.4)
  ret void
}

define internal void @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.9"(ptr %m0, i32 0, i8 %t0)
  ret void
}

define linkonce_odr dso_local void @"??$written@H$02@@YAXH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  store i32 0, ptr %m1, align 4
  call void @"lambda.0"(ptr %m0, i32 0, ptr null, i32 1, ptr %m1)
  %t0 = load i8, ptr %m3, align 1
  call void @"lambda.2"(ptr %m2, i32 1, i32 0, i8 %t0, i32 1)
  %t1 = load i8, ptr %m5, align 1
  call void @"lambda.4"(ptr %m4, i32 1, i32 0, i32 1, i8 %t1)
  call void @"lambda.6"(ptr %m6, i32 2)
  call void @"lambda.8"(ptr %m7, i32 0)
  ret void
}

$"??$written@H$02@@YAXH@Z" = comdat any

define internal void @"lambda.10"(ptr %closure, i8 %a0, ptr %a1, i32 %a2, ptr %a3) {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store i8 %a0, ptr %v32, align 1
  store ptr %a1, ptr %v33, align 8
  store i32 %a2, ptr %v34, align 4
  store ptr %a3, ptr %v35, align 8
  call void @"?use@@YAXPEBD@Z"(ptr @.str.5)
  ret void
}

define internal void @"lambda.12"(ptr %closure, i32 %a0, i8 %a1, i8 %a2, i32 %a3) {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  store i8 %a1, ptr %v37, align 1
  store i8 %a2, ptr %v38, align 1
  store i32 %a3, ptr %v39, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.6)
  ret void
}

define internal void @"lambda.14"(ptr %closure, i32 %a0, i8 %a1, i32 %a2, i8 %a3) {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca i32, align 4
  %v44 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v41, align 4
  store i8 %a1, ptr %v42, align 1
  store i32 %a2, ptr %v43, align 4
  store i8 %a3, ptr %v44, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.7)
  ret void
}

define internal void @"lambda.17"(ptr %closure, i8 %a0, i32 %a1, i8 %a2) {
L0:
  %v46 = alloca [1 x i8], align 1
  %v47 = alloca i32, align 4
  %v48 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v46, align 1
  store i32 %a1, ptr %v47, align 4
  store i8 %a2, ptr %v48, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.8)
  ret void
}

define internal void @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  call void @"lambda.17"(ptr %m0, i8 %t1, i32 1, i8 %t0)
  ret void
}

define internal void @"lambda.19"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v50 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v50, align 1
  store i8 %a1, ptr %v51, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.9)
  ret void
}

define internal void @"lambda.18"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v49, align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  call void @"lambda.19"(ptr %m0, i8 %t1, i8 %t0)
  ret void
}

define linkonce_odr dso_local void @"??$written@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@$01@@YAXUA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v29, align 1
  %t0 = load i8, ptr %m2, align 1
  call void @"lambda.10"(ptr %m0, i8 %t0, ptr null, i32 1, ptr %m1)
  %t1 = load i8, ptr %m4, align 1
  %t2 = load i8, ptr %m5, align 1
  call void @"lambda.12"(ptr %m3, i32 1, i8 %t2, i8 %t1, i32 1)
  %t3 = load i8, ptr %m7, align 1
  %t4 = load i8, ptr %m8, align 1
  call void @"lambda.14"(ptr %m6, i32 1, i8 %t4, i32 1, i8 %t3)
  call void @"lambda.16"(ptr %m9, i32 2)
  %t5 = load i8, ptr %m11, align 1
  call void @"lambda.18"(ptr %m10, i8 %t5)
  ret void
}

$"??$written@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@$01@@YAXUA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@@Z" = comdat any

define internal void @"lambda.21"(ptr %closure, i32 %a0, i8 %a1, i32 %a2) {
L0:
  %v79 = alloca i32, align 4
  %v80 = alloca [1 x i8], align 1
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  store i8 %a1, ptr %v80, align 1
  store i32 %a2, ptr %v57, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.10)
  ret void
}

define linkonce_odr dso_local void @"??$packed@HUA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@@@YAXHUA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v79 = alloca i32, align 4
  %v80 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v79, align 4
  store i8 %a1, ptr %v80, align 1
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.21"(ptr %m0, i32 0, i8 %t0, i32 1)
  ret void
}

$"??$packed@HUA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@@@YAXHUA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@@Z" = comdat any

define internal void @"lambda.22"(ptr %closure, i8 %a0) {
L0:
  %v62 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v62, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.12)
  ret void
}

define linkonce_odr dso_local void @"??$one@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@YAXU?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v59 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v59, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.11)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.22"(ptr %m0, i8 %t0)
  ret void
}

$"??$one@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@YAXU?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@Z" = comdat any

define linkonce_odr dso_local void @"?member@?$Holder@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@QEAAXU?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v67, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.13)
  ret void
}

$"?member@?$Holder@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@QEAAXU?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@Z" = comdat any

define internal void @"lambda.23"(ptr %closure, i8 %a0) {
L0:
  %v74 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v74, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.14)
  ret void
}

define linkonce_odr dso_local void @"?with_lambda@?$Holder@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.23"(ptr %m0, i8 %t0)
  ret void
}

$"?with_lambda@?$Holder@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$member_template@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@?$Holder@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@QEAAXU?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v71, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.15)
  ret void
}

$"??$member_template@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@?$Holder@U?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@@QEAAXU?$Long@UA_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters@@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@U1@@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [87 x i8] c"auto written(int)::(anonymous class)::operator()(T, Box<T, n> *, Int, const T &) const\00", align 1

@.str.1 = private unnamed_addr constant [100 x i8] c"auto written(int)::(anonymous class)::operator()(auto, int, Box<int, 3>, Int) const [auto:1 = long]\00", align 1

@.str.2 = private unnamed_addr constant [90 x i8] c"auto written(int)::(anonymous class)::operator()(U, int, Int, Box<U, 2>) const [U = long]\00", align 1

@.str.3 = private unnamed_addr constant [115 x i8] c"auto written(int)::(anonymous class)::operator()(long)::(anonymous class)::operator()(int, Int, Box<int, 3>) const\00", align 1

@.str.4 = private unnamed_addr constant [105 x i8] c"auto written(int)::(anonymous class)::operator()(int)::(anonymous class)::operator()(T, Box<T, n>) const\00", align 1

@.str.5 = private unnamed_addr constant [171 x i8] c"auto written(A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters)::(anonymous class)::operator()(T, Box<T, n> *, Int, const T &) const\00", align 1

@.str.6 = private unnamed_addr constant [352 x i8] c"auto written(A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters)::(anonymous class)::operator()(auto, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, Box<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, 2>, Int) const [auto:1 = long]\00", align 1

@.str.7 = private unnamed_addr constant [258 x i8] c"auto written(A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters)::(anonymous class)::operator()(U, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, Int, Box<U, 2>) const [U = long]\00", align 1

@.str.8 = private unnamed_addr constant [367 x i8] c"auto written(A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters)::(anonymous class)::operator()(long)::(anonymous class)::operator()(A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, Int, Box<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, 2>) const\00", align 1

@.str.9 = private unnamed_addr constant [273 x i8] c"auto written(A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters)::(anonymous class)::operator()(A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters)::(anonymous class)::operator()(T, Box<T, n>) const\00", align 1

@.str.10 = private unnamed_addr constant [154 x i8] c"auto packed(int, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters)::(anonymous class)::operator()(T..., int) const\00", align 1

@.str.11 = private unnamed_addr constant [1180 x i8] c"void one(T) [T = Long<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters>]\00", align 1

@.str.12 = private unnamed_addr constant [1212 x i8] c"auto one(Long<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters>)::(anonymous class)::operator()(T) const\00", align 1

@.str.13 = private unnamed_addr constant [2354 x i8] c"void Holder<Long<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters>>::member(T) [T = Long<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters>]\00", align 1

@.str.14 = private unnamed_addr constant [2398 x i8] c"auto Holder<Long<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters>>::with_lambda()::(anonymous class)::operator()(T) const [T = Long<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters>]\00", align 1

@.str.15 = private unnamed_addr constant [3530 x i8] c"void Holder<Long<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters>>::member_template(U) [T = Long<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters>, U = Long<A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters, A_name_that_is_long_enough_for_a_list_of_thirteen_to_be_more_than_a_thousand_characters>]\00", align 1

