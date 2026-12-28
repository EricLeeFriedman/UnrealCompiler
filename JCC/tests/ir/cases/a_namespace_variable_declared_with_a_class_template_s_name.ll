target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Kinds@@3U?$Fixed@W4Kind@@$02@@A" = dso_local global [12 x i8] c"\02\00\00\00\04\00\00\00\06\00\00\00", align 4

@"?Pair@@3U?$Fixed@H$01@@B" = internal constant [8 x i8] c"\05\00\00\00\08\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Num@?$Fixed@W4Kind@@$02@@QEBAIXZ"(ptr @"?Kinds@@3U?$Fixed@W4Kind@@$02@@A")
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"?Kinds@@3U?$Fixed@W4Kind@@$02@@A", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add i32 %t0, %t5
  %t7 = call i32 @"?Num@?$Fixed@H$01@@QEBAIXZ"(ptr @"?Pair@@3U?$Fixed@H$01@@B")
  %t8 = mul i32 %t7, 100
  %t9 = add i32 %t6, %t8
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"?Pair@@3U?$Fixed@H$01@@B", i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"?Num@?$Fixed@W4Kind@@$02@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?Num@?$Fixed@W4Kind@@$02@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Fixed@H$01@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?Num@?$Fixed@H$01@@QEBAIXZ" = comdat any

