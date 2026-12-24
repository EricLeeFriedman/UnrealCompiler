target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [8 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v39, i64 4
  store i16 0, ptr %t0, align 2
  %t1 = call i32 @"?go@Attr@@QEAAHXZ"(ptr %v39)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?go@Attr@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"?note@Attr@@SAXHAEAU?$Bits@G$06$0A@@@_N@Z"(i32 2, ptr %t1, i1 zeroext false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  call void @"?note@Attr@@SAXHAEAU?$Bits@G$06$0A@@@_N@Z"(i32 1, ptr %t3, i1 zeroext true)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = call i32 @"?read@Attr@@SAHAEBU?$Bits@G$06$0A@@@@Z"(ptr %t5)
  ret i32 %t6
}

$"?go@Attr@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?note@Attr@@SAXHAEAU?$Bits@G$06$0A@@@_N@Z"(i32 %a0, ptr %a1, i1 zeroext %a2) comdat {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca i8, align 1
  store i32 %a0, ptr %v31, align 4
  store ptr %a1, ptr %v32, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v33, align 1
  %t1 = load ptr, ptr %v32, align 8
  %t2 = load i32, ptr %v31, align 4
  %t3 = trunc i32 %t2 to i16
  %t4 = call ptr @"?add@?$Bits@G$06$0A@@@QEAAAEAU1@G@Z"(ptr %t1, i16 %t3)
  %t5 = load i8, ptr %v33, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr %v32, align 8
  %t8 = load i32, ptr %v31, align 4
  %t9 = shl i32 %t8, 4
  %t10 = trunc i32 %t9 to i16
  %t11 = call ptr @"?add@?$Bits@G$06$0A@@@QEAAAEAU1@G@Z"(ptr %t7, i16 %t10)
  br label %L2
L2:
  ret void
}

$"?note@Attr@@SAXHAEAU?$Bits@G$06$0A@@@_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?read@Attr@@SAHAEBU?$Bits@G$06$0A@@@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = zext i16 %t1 to i32
  ret i32 %t2
}

$"?read@Attr@@SAHAEBU?$Bits@G$06$0A@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?add@?$Bits@G$06$0A@@@QEAAAEAU1@G@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v18, align 2
  %t0 = load i16, ptr %v18, align 2
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i16, ptr %t1, align 2
  %t3 = zext i16 %t2 to i32
  %t4 = zext i16 %t0 to i32
  %t5 = or i32 %t3, %t4
  %t6 = trunc i32 %t5 to i16
  store i16 %t6, ptr %t1, align 2
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"?add@?$Bits@G$06$0A@@@QEAAAEAU1@G@Z" = comdat any

