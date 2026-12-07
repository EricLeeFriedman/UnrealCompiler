target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Empty@Bits@@2PAIA" = dso_local global [1 x i32] [i32 7], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [8 x i8], align 8
  store i32 10, ptr %v61, align 4
  store i32 20, ptr %v62, align 4
  call void @"?reset@Bits@@QEAAXXZ"(ptr %v63)
  %t0 = call i32 @"?grow@?$Inline@UPlain@@@@QEAAHHH@Z"(ptr %v61, i32 1, i32 2)
  %t1 = call i32 @"?grow@?$Inline@UFancy@@@@QEAAHHH@Z"(ptr %v62, i32 3, i32 4)
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v63, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?Len@Bits@@SAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local void @"?reset@Bits@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"?Empty@Bits@@2PAIA", ptr %t0, align 8
  ret void
}

$"?reset@Bits@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?grow@?$Inline@UPlain@@@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  store i32 %a1, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v50, align 4
  %t2 = load i32, ptr %v51, align 4
  %t3 = call i32 @"?resize@?$Inline@UPlain@@@@QEAAHHH_K@Z"(ptr %t0, i32 %t1, i32 %t2, i64 4)
  ret i32 %t3
}

$"?grow@?$Inline@UPlain@@@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?grow@?$Inline@UFancy@@@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  store i32 %a1, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v50, align 4
  %t2 = load i32, ptr %v51, align 4
  %t3 = call i32 @"?resize@?$Inline@UFancy@@@@QEAAHHH_KI@Z"(ptr %t0, i32 %t1, i32 %t2, i64 4, i32 16)
  ret i32 %t3
}

$"?grow@?$Inline@UFancy@@@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Len@Bits@@SAHXZ"() comdat {
L0:
  %t0 = udiv i64 4, 4
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"?Len@Bits@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?resize@?$Inline@UPlain@@@@QEAAHHH_K@Z"(ptr %this, i32 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  store i64 %a2, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v41, align 4
  %t2 = load i32, ptr %v42, align 4
  %t3 = load i64, ptr %v43, align 8
  %t4 = call i32 @"?resize@Plain@@QEAAHHH_K@Z"(ptr %t0, i32 %t1, i32 %t2, i64 %t3)
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

$"?resize@?$Inline@UPlain@@@@QEAAHHH_K@Z" = comdat any

define linkonce_odr dso_local i32 @"?resize@?$Inline@UFancy@@@@QEAAHHH_KI@Z"(ptr %this, i32 %a0, i32 %a1, i64 %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i64, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v46, align 4
  store i64 %a2, ptr %v47, align 8
  store i32 %a3, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v45, align 4
  %t2 = load i32, ptr %v46, align 4
  %t3 = load i64, ptr %v47, align 8
  %t4 = load i32, ptr %v48, align 4
  %t5 = call i32 @"?resize@Fancy@@QEAAHHH_KI@Z"(ptr %t0, i32 %t1, i32 %t2, i64 %t3, i32 %t4)
  %t6 = add nsw i32 %t5, 2
  ret i32 %t6
}

$"?resize@?$Inline@UFancy@@@@QEAAHHH_KI@Z" = comdat any

define linkonce_odr dso_local i32 @"?resize@Plain@@QEAAHHH_K@Z"(ptr %this, i32 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  store i64 %a2, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v20, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v21, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i64, ptr %v22, align 8
  %t7 = trunc i64 %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

$"?resize@Plain@@QEAAHHH_K@Z" = comdat any

define linkonce_odr dso_local i32 @"?resize@Fancy@@QEAAHHH_KI@Z"(ptr %this, i32 %a0, i32 %a1, i64 %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i64, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v28, align 4
  store i64 %a2, ptr %v29, align 8
  store i32 %a3, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v27, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v28, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i64, ptr %v29, align 8
  %t7 = trunc i64 %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v30, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"?resize@Fancy@@QEAAHHH_KI@Z" = comdat any

