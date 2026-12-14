target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Hits@@3HA" = internal global i32 0, align 4

@"?x0@@3UTbl0@@A" = dso_local global <{ [24 x i8], ptr, ptr }> <{ [24 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\00\01\00\00\08\00\00\00\04  \00", ptr @"?f2@@YAXPEAX@Z", ptr @"?f1@@YAXPEAX@Z" }>, align 8

@"?p@@3PEBUBase@@EB" = dso_local global <{ ptr }> <{ ptr @"??$Inst@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@3U?$Tb@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@B" }>, align 8

@"?q@@3PEBU?$Tb@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@EB" = dso_local global <{ ptr }> <{ ptr @"??$Inst@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@3U?$Tb@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@B" }>, align 8

define dso_local void @"?f1@@YAXPEAX@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load i32, ptr @"?Hits@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?Hits@@3HA", align 4
  ret void
}

define dso_local void @"?f2@@YAXPEAX@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load i32, ptr @"?Hits@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?Hits@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?x0@@3UTbl0@@A", i64 24
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  call void %t2(ptr null)
  %t3 = load ptr, ptr @"?q@@3PEBU?$Tb@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@EB", align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 24
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  call void %t6(ptr null)
  %t7 = load ptr, ptr @"?q@@3PEBU?$Tb@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@EB", align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 24
  %t9 = load ptr, ptr %t8, align 8
  call void %t9(ptr null)
  %t10 = load i32, ptr @"?Hits@@3HA", align 4
  %t11 = load i32, ptr @"?x0@@3UTbl0@@A", align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load ptr, ptr @"?p@@3PEBUBase@@EB", align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = load ptr, ptr @"?p@@3PEBUBase@@EB", align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load i64, ptr %t17, align 8
  %t19 = sext i32 40 to i64
  %t20 = lshr i64 %t18, %t19
  %t21 = trunc i64 %t20 to i32
  %t22 = add nsw i32 %t15, %t21
  %t23 = load ptr, ptr @"?p@@3PEBUBase@@EB", align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 13
  %t26 = load i8, ptr %t25, align 1
  %t27 = sext i8 %t26 to i32
  %t28 = add nsw i32 %t22, %t27
  ret i32 %t28
}

$"??$Inst@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@3U?$Tb@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@B" = comdat any

@"??$Inst@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@3U?$Tb@$MP6AXPEAX@Z1?f1@@YAX0@Z$MP6AX0@Z1?f2@@YAX0@Z@@B" = linkonce_odr dso_local constant <{ [24 x i8], ptr, ptr }> <{ [24 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\00\01\00\00\08\00\00\00\04  \00", ptr @"?f2@@YAXPEAX@Z", ptr @"?f1@@YAXPEAX@Z" }>, comdat, align 8

