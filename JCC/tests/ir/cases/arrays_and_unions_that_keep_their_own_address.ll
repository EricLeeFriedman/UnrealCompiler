target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?a@n0@@3QBUC@1@B" = comdat any

@"?a@n0@@3QBUC@1@B" = linkonce_odr dso_local constant <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @"?a@n0@@3QBUC@1@B", [8 x i8] c"\03\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n0@@3QBUC@1@B", i64 16) }>, comdat, align 16

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?early@n0@@YAHXZ"()
  store i32 %t0, ptr @"?e@n0@@3HA", align 4
  ret void
}

@"?e@n0@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?q@n0@@3PEBHEB" = internal global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?a@n0@@3QBUC@1@B", i64 16) }>, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?early@n1@@YAHXZ"()
  store i32 %t0, ptr @"?e@n1@@3HA", align 4
  ret void
}

@"?e@n1@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?a@n1@@3QAY01$$CBUC@1@A" = internal global <{ [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @"?a@n1@@3QAY01$$CBUC@1@A", [8 x i8] c"\03\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n1@@3QAY01$$CBUC@1@A", i64 16), [8 x i8] c"\06\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n1@@3QAY01$$CBUC@1@A", i64 32), [8 x i8] c"\07\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n1@@3QAY01$$CBUC@1@A", i64 48) }>, align 16

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @"?early@n2@@YAHXZ"()
  store i32 %t0, ptr @"?e@n2@@3HA", align 4
  ret void
}

@"?e@n2@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?a@n2@@3PAUD@1@A" = dso_local global <{ [8 x i8], ptr, [8 x i8], ptr, [16 x i8], ptr, [8 x i8], ptr, [16 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"?a@n2@@3PAUD@1@A", [8 x i8] c"\02\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n2@@3PAUD@1@A", i64 16), [16 x i8] c"\03\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n2@@3PAUD@1@A", i64 40), [8 x i8] c"\02\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n2@@3PAUD@1@A", i64 56), [16 x i8] c"\03\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n2@@3PAUD@1@A", i64 80), [8 x i8] c"\02\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n2@@3PAUD@1@A", i64 96), [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 16

define internal void @"global.init.3"() {
L0:
  %t0 = call i32 @"?early@n3@@YAHXZ"()
  store i32 %t0, ptr @"?e@n3@@3HA", align 4
  ret void
}

@"?e@n3@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?a@n4@@3QBUC@1@B" = internal constant <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @"?a@n4@@3QBUC@1@B", [8 x i8] c"\03\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?a@n4@@3QBUC@1@B", i64 16) }>, align 16

define internal void @"global.init.4"() {
L0:
  %t0 = call i32 @"?early@n4@@YAHXZ"()
  store i32 %t0, ptr @"?e@n4@@3HA", align 4
  ret void
}

@"?e@n4@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?z@n4@@3QBQEBUC@1@B" = internal constant <{ ptr, ptr }> <{ ptr @"?a@n4@@3QBUC@1@B", ptr getelementptr inbounds (i8, ptr @"?a@n4@@3QBUC@1@B", i64 32) }>, align 16

define internal void @"global.init.5"() {
L0:
  %t0 = call i32 @"?early@n5@@YAHXZ"()
  store i32 %t0, ptr @"?e@n5@@3HA", align 4
  ret void
}

@"?e@n5@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v@n5@@3UC0@1@A" = dso_local global <{ [32 x i8], ptr }> <{ [32 x i8] c"\09\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00\09\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?v@n5@@3UC0@1@A", i64 24) }>, align 8

define internal void @"global.init.6"() {
L0:
  %t0 = call i32 @"?early@n7@@YAHXZ"()
  store i32 %t0, ptr @"?e@n7@@3HA", align 4
  ret void
}

@"?e@n7@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v@n7@@3UC@1@A" = dso_local global <{ [16 x i8], ptr }> <{ [16 x i8] c"\03\00\00\00\03\00\00\00\02\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?v@n7@@3UC@1@A", i64 4) }>, align 8

define internal void @"global.init.7"() {
L0:
  %t0 = call i32 @"?early@n8@@YAHXZ"()
  store i32 %t0, ptr @"?e@n8@@3HA", align 4
  ret void
}

@"?e@n8@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v@n8@@3UC@1@A" = dso_local global <{ [16 x i8], ptr }> <{ [16 x i8] c"\03\00\00\00\03\00\00\00\02\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?v@n8@@3UC@1@A", i64 4) }>, align 8

define internal void @"global.init.8"() {
L0:
  %t0 = call i32 @"?early@n9@@YAHXZ"()
  store i32 %t0, ptr @"?e@n9@@3HA", align 4
  ret void
}

@"?e@n9@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v@n9@@3UC@1@A" = dso_local global <{ [32 x i8], ptr }> <{ [32 x i8] c"\03\00\00\00\03\00\00\00\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?v@n9@@3UC@1@A", i64 12) }>, align 8

define internal void @"global.init.9"() {
L0:
  %t0 = call i32 @"?early@n10@@YAHXZ"()
  store i32 %t0, ptr @"?e@n10@@3HA", align 4
  ret void
}

@"?e@n10@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v@n10@@3UC@1@A" = dso_local global <{ [16 x i8], ptr }> <{ [16 x i8] c"\03\00\00\00\03\00\00\00\02\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?v@n10@@3UC@1@A", i64 4) }>, align 8

@"?a@n16@@3UC@1@B" = internal constant <{ [8 x i8], ptr }> <{ [8 x i8] c"\01\00\00\00\02\00\00\00", ptr @"?a@n16@@3UC@1@B" }>, align 8

@"?b@n16@@3UC@1@B" = internal constant <{ [8 x i8], ptr }> <{ [8 x i8] c"\01\00\00\00\02\00\00\00", ptr @"?b@n16@@3UC@1@B" }>, align 8

@"?a@n17@@3UA@1@B" = internal constant [24 x i8] c"\04\00\00\00\02\00\00\00\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 4

@"?b@n17@@3UB@1@B" = internal constant [24 x i8] c"ab\00\00c\00\00\00\01\00\00\00\00\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?c@n17@@3UC@1@B" = internal constant <{ ptr, ptr, ptr, [48 x i8] }> <{ ptr @.str.0, ptr @.str.1, ptr @.str.2, [48 x i8] c"\00\00\00\00\00\00\00\00\01\00\01\00\00\00\00\00\01\00\00\00\00\00\00\00a\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.10"() {
L0:
  %t0 = call i32 @"?early@n17@@YAHXZ"()
  store i32 %t0, ptr @"?e@n17@@3HA", align 4
  ret void
}

@"?e@n17@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?a2@n17@@3UA@1@B" = dso_local constant [24 x i8] c"\05\00\00\00\02\00\00\00\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 4

define dso_local i32 @"?early@n0@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?a@n0@@3QBUC@1@B", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr @"?a@n0@@3QBUC@1@B", i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 16
  %t13 = getelementptr inbounds i8, ptr @"?a@n0@@3QBUC@1@B", i64 %t12
  %t14 = icmp eq ptr %t10, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = add nsw i32 %t5, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n0@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr @"?q@n0@@3PEBHEB", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?early@n1@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 32
  %t2 = getelementptr inbounds i8, ptr @"?a@n1@@3QAY01$$CBUC@1@A", i64 %t1
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 16
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 32
  %t11 = getelementptr inbounds i8, ptr @"?a@n1@@3QAY01$$CBUC@1@A", i64 %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 32
  %t19 = getelementptr inbounds i8, ptr @"?a@n1@@3QAY01$$CBUC@1@A", i64 %t18
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 16
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = icmp eq ptr %t16, %t22
  %t24 = zext i1 %t23 to i32
  %t25 = add nsw i32 %t8, %t24
  ret i32 %t25
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n1@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?early@n2@@YAHXZ"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 40
  %t2 = getelementptr inbounds i8, ptr @"?a@n2@@3PAUD@1@A", i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 16
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n2@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?early@n3@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"??$t@H@n3@@3PAUC@0@A", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?f@n3@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"static.75.1073741824", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n3@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@n3@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?f@n3@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?early@n4@@YAHXZ"() {
L0:
  %t0 = load i32, ptr getelementptr inbounds (i8, ptr @"?a@n4@@3QBUC@1@B", i64 16), align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr @"?z@n4@@3QBQEBUC@1@B", i64 %t3
  %t5 = load ptr, ptr %t4, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr @"?z@n4@@3QBQEBUC@1@B", i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = ptrtoint ptr %t5 to i64
  %t11 = ptrtoint ptr %t9 to i64
  %t12 = sub i64 %t10, %t11
  %t13 = sdiv exact i64 %t12, 16
  %t14 = trunc i64 %t13 to i32
  %t15 = add nsw i32 %t1, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n4@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?early@n5@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?v@n5@@3UC0@1@A", i64 32
  %t1 = load ptr, ptr %t0, align 8
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = ptrtoint ptr @"?v@n5@@3UC0@1@A" to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n5@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"static.125.1073741825", align 8
  %t1 = icmp eq ptr %t0, @"static.125.1073741825"
  %t2 = getelementptr inbounds i8, ptr @"static.126.1073741826", i64 12
  %t3 = load i32, ptr %t2, align 4
  %t4 = zext i1 %t1 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = load ptr, ptr @"static.127.1073741827", align 8
  %t7 = getelementptr inbounds i8, ptr @"static.127.1073741827", i64 8
  %t8 = icmp eq ptr %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define dso_local i32 @"?early@n7@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?v@n7@@3UC@1@A", i64 16
  %t1 = load ptr, ptr %t0, align 8
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = ptrtoint ptr @"?v@n7@@3UC@1@A" to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n7@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?early@n8@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?v@n8@@3UC@1@A", i64 16
  %t1 = load ptr, ptr %t0, align 8
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = ptrtoint ptr @"?v@n8@@3UC@1@A" to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n8@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?early@n9@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?v@n9@@3UC@1@A", i64 32
  %t1 = load ptr, ptr %t0, align 8
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = ptrtoint ptr @"?v@n9@@3UC@1@A" to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n9@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?early@n10@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?v@n10@@3UC@1@A", i64 16
  %t1 = load ptr, ptr %t0, align 8
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = ptrtoint ptr @"?v@n10@@3UC@1@A" to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n10@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n11@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  ret i32 643
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  ret i32 12528
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  ret i32 723460
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  ret i32 1163
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %t0 = call i32 @"?sum@C@n16@@QEBAHXZ"(ptr @"static.256.1073741828")
  %t1 = call i32 @"?sum@C@n16@@QEBAHXZ"(ptr @"?a@n16@@3UC@1@B")
  %t2 = add nsw i32 %t0, %t1
  %t3 = getelementptr inbounds i8, ptr @"static.256.1073741828", i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp eq ptr %t4, @"static.256.1073741828"
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

define dso_local i32 @"?early@n17@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?a2@n17@@3UA@1@B", i64 %t1
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = getelementptr inbounds i8, ptr @"?b@n17@@3UB@1@B", i64 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t7, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?e@n17@@3HA", align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr @"?c@n17@@3UC@1@B", i64 %t3
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = sext i32 1 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t1, %t12
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"?b@n17@@3UB@1@B", i64 %t15
  %t17 = sext i32 0 to i64
  %t18 = getelementptr inbounds i8, ptr %t16, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t19 to i32
  %t21 = add nsw i32 %t13, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v283 = alloca i32, align 4
  store i32 7, ptr %v283, align 4
  %t0 = load i32, ptr %v283, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v283, align 4
  %t4 = load i32, ptr %v283, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v283, align 4
  %t8 = load i32, ptr %v283, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v283, align 4
  %t12 = load i32, ptr %v283, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v283, align 4
  %t16 = load i32, ptr %v283, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v283, align 4
  %t20 = load i32, ptr %v283, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v283, align 4
  %t24 = load i32, ptr %v283, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v283, align 4
  %t28 = load i32, ptr %v283, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v283, align 4
  %t32 = load i32, ptr %v283, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v283, align 4
  %t36 = load i32, ptr %v283, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v283, align 4
  %t40 = load i32, ptr %v283, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v283, align 4
  %t44 = load i32, ptr %v283, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v283, align 4
  %t48 = load i32, ptr %v283, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v283, align 4
  %t52 = load i32, ptr %v283, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v283, align 4
  %t56 = load i32, ptr %v283, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v283, align 4
  %t60 = load i32, ptr %v283, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?run@n15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v283, align 4
  %t64 = load i32, ptr %v283, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n16@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v283, align 4
  %t68 = load i32, ptr %v283, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?run@n17@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v283, align 4
  %t72 = load i32, ptr %v283, align 4
  ret i32 %t72
}

define linkonce_odr dso_local i32 @"?f@n11@@YAHXZ"() comdat {
L0:
  %v189 = alloca [24 x i8], align 8
  %v190 = alloca ptr, align 8
  %t0 = call ptr @"??0C@n11@@QEAA@H@Z"(ptr %v189, i32 5)
  %t1 = getelementptr inbounds i8, ptr %v189, i64 16
  %t2 = load ptr, ptr %t1, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  store i32 9, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v189, i64 16
  %t7 = load ptr, ptr %t6, align 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 12
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  store ptr %t10, ptr %v190, align 8
  %t11 = getelementptr inbounds i8, ptr %v189, i64 16
  %t12 = load ptr, ptr %t11, align 8
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = getelementptr inbounds i8, ptr %v189, i64 16
  %t19 = load ptr, ptr %t18, align 8
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t17, %t23
  %t25 = sext i32 100 to i64
  %t26 = mul i64 12, %t25
  %t27 = sext i32 %t24 to i64
  %t28 = add i64 %t27, %t26
  %t29 = load ptr, ptr %v190, align 8
  %t30 = getelementptr inbounds i8, ptr %v189, i64 16
  %t31 = load ptr, ptr %t30, align 8
  %t32 = icmp eq ptr %t29, %t31
  %t33 = zext i1 %t32 to i64
  %t34 = add i64 %t28, %t33
  %t35 = load ptr, ptr %v190, align 8
  %t36 = getelementptr inbounds i8, ptr %v189, i64 4
  %t37 = ptrtoint ptr %t35 to i64
  %t38 = ptrtoint ptr %t36 to i64
  %t39 = sub i64 %t37, %t38
  %t40 = sdiv exact i64 %t39, 4
  %t41 = sext i32 1000 to i64
  %t42 = mul nsw i64 %t40, %t41
  %t43 = add i64 %t34, %t42
  %t44 = trunc i64 %t43 to i32
  ret i32 %t44
}

$"?f@n11@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@C@n16@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t6, %t13
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = icmp eq ptr %t17, %t18
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t14, %t21
  ret i32 %t22
}

$"?sum@C@n16@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@n11@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v186 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v186, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v186, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 12, i1 false)
  %t4 = load i32, ptr %v186, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 16
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store ptr %t8, ptr %t6, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0C@n11@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  call void @"global.init.8"()
  call void @"global.init.9"()
  call void @"global.init.10"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"yy\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"z\00", align 1

$"??$t@H@n3@@3PAUC@0@A" = comdat any

@"??$t@H@n3@@3PAUC@0@A" = linkonce_odr dso_local global <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??$t@H@n3@@3PAUC@0@A", [8 x i8] c"\02\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"??$t@H@n3@@3PAUC@0@A", i64 16) }>, comdat, align 16

@"static.75.1073741824" = internal global <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @"static.75.1073741824", [8 x i8] c"\09\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"static.75.1073741824", i64 16) }>, align 16

@"static.125.1073741825" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"static.125.1073741825", [8 x i8] c"\07\00\00\00\08\00\00\00" }>, align 8

@"static.126.1073741826" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"static.126.1073741826", [8 x i8] c"\07\00\00\00\08\00\00\00" }>, align 8

@"static.127.1073741827" = internal constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"static.127.1073741827", i64 8), [8 x i8] c"\04\00\00\00\04\00\00\00" }>, align 8

@"static.256.1073741828" = internal global <{ [8 x i8], ptr }> <{ [8 x i8] c"\01\00\00\00\02\00\00\00", ptr @"static.256.1073741828" }>, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

