target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?weigh@@YAHU?$list@U?$K@$0A@@@U?$K@$00@@U?$K@$01@@@@@Z"(i8 %a0) {
L0:
  %v37 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v37, align 1
  ret i32 1
}

define dso_local i32 @"?weigh@@YAHU?$list@U?$K@$0A@@@U1@U1@@@@Z"(i8 %a0) {
L0:
  %v39 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v39, align 1
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i8 @"??$trailing@$0A@$00$01@@YA?AU?$list@U?$K@$0A@@@U?$K@$00@@U?$K@$01@@@@U?$seq@$0A@$00$01@@@Z"(i8 %t0)
  store i8 %t1, ptr %m0, align 1
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?weigh@@YAHU?$list@U?$K@$0A@@@U?$K@$00@@U?$K@$01@@@@@Z"(i8 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i8, ptr %m3, align 1
  %t6 = call i8 @"??$leading@$0A@$00$01@@YA?AU?$list@U?$K@$0A@@@U?$K@$00@@U?$K@$01@@@@U?$seq@$0A@$00$01@@@Z"(i8 %t5)
  store i8 %t6, ptr %m2, align 1
  %t7 = load i8, ptr %m2, align 1
  %t8 = call i32 @"?weigh@@YAHU?$list@U?$K@$0A@@@U?$K@$00@@U?$K@$01@@@@@Z"(i8 %t7)
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i8 @"??$trailing@$0A@$00$01@@YA?AU?$list@U?$K@$0A@@@U?$K@$00@@U?$K@$01@@@@U?$seq@$0A@$00$01@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$trailing@$0A@$00$01@@YA?AU?$list@U?$K@$0A@@@U?$K@$00@@U?$K@$01@@@@U?$seq@$0A@$00$01@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$leading@$0A@$00$01@@YA?AU?$list@U?$K@$0A@@@U?$K@$00@@U?$K@$01@@@@U?$seq@$0A@$00$01@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v34, align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$leading@$0A@$00$01@@YA?AU?$list@U?$K@$0A@@@U?$K@$00@@U?$K@$01@@@@U?$seq@$0A@$00$01@@@Z" = comdat any

