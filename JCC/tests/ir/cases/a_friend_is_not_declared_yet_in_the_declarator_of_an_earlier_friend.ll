target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v45 = alloca [1 x i8], align 1
  %v46 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i8 @"?state@@YA?AU?$S@$01@@U?$number@$01@@PEAPEAU?$TemplateObject@H@@@Z"(i8 %t0, ptr null)
  store i8 %t1, ptr %v46, align 1
  %t2 = mul nsw i32 10, 1
  %t3 = add nsw i32 2, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i8 @"?state@@YA?AU?$S@$01@@U?$number@$01@@PEAPEAU?$TemplateObject@H@@@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca ptr, align 8
  store i8 %a0, ptr %v41, align 1
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  call void @"?prev@?$number@$01@@SA?AU?$number@$00@@XZ"(ptr sret([1 x i8]) align 1 %m2)
  %t1 = load i8, ptr %m2, align 1
  %t2 = call i8 @"?state@@YA?AU?$S@$00@@U?$number@$00@@PEAPEAU?$TemplateObject@H@@@Z"(i8 %t1, ptr %t0)
  store i8 %t2, ptr %m1, align 1
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i8 @"??$increment@$00@@YA?AU?$S@$01@@U?$S@$00@@@Z"(i8 %t3)
  store i8 %t4, ptr %m0, align 1
  %t5 = load i8, ptr %m0, align 1
  ret i8 %t5
}

$"?state@@YA?AU?$S@$01@@U?$number@$01@@PEAPEAU?$TemplateObject@H@@@Z" = comdat any

define linkonce_odr dso_local void @"?prev@?$number@$01@@SA?AU?$number@$00@@XZ"(ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  ret void
}

$"?prev@?$number@$01@@SA?AU?$number@$00@@XZ" = comdat any

define linkonce_odr dso_local i8 @"?state@@YA?AU?$S@$00@@U?$number@$00@@PEAPEAU?$TemplateObject@H@@@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca ptr, align 8
  store i8 %a0, ptr %v38, align 1
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call i8 @"?prev@?$number@$00@@SA?AU?$number@$0A@@@XZ"()
  store i8 %t1, ptr %m2, align 1
  %t2 = load i8, ptr %m2, align 1
  %t3 = call i8 @"?state@@YA?AU?$S@$0A@@@U?$number@$0A@@@PEAPEAU?$TemplateObject@H@@@Z"(i8 %t2, ptr %t0)
  store i8 %t3, ptr %m1, align 1
  %t4 = load i8, ptr %m1, align 1
  %t5 = call i8 @"??$increment@$0A@@@YA?AU?$S@$00@@U?$S@$0A@@@@Z"(i8 %t4)
  store i8 %t5, ptr %m0, align 1
  %t6 = load i8, ptr %m0, align 1
  ret i8 %t6
}

$"?state@@YA?AU?$S@$00@@U?$number@$00@@PEAPEAU?$TemplateObject@H@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$increment@$00@@YA?AU?$S@$01@@U?$S@$00@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$increment@$00@@YA?AU?$S@$01@@U?$S@$00@@@Z" = comdat any

define linkonce_odr dso_local i8 @"?prev@?$number@$00@@SA?AU?$number@$0A@@@XZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"?prev@?$number@$00@@SA?AU?$number@$0A@@@XZ" = comdat any

define linkonce_odr dso_local i8 @"?state@@YA?AU?$S@$0A@@@U?$number@$0A@@@PEAPEAU?$TemplateObject@H@@@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca ptr, align 8
  store i8 %a0, ptr %v35, align 1
  store ptr %a1, ptr %v36, align 8
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"?state@@YA?AU?$S@$0A@@@U?$number@$0A@@@PEAPEAU?$TemplateObject@H@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$increment@$0A@@@YA?AU?$S@$00@@U?$S@$0A@@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$increment@$0A@@@YA?AU?$S@$00@@U?$S@$0A@@@@Z" = comdat any

