target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"?Use@?$View@H@@QEBAHAEBH@Z"(ptr %v37, ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?Use@?$View@H@@QEBAHAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v34 = alloca [8 x i8], align 8
  %v35 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v32, align 8
  call void @"??$GetRow@URow@@@?$View@H@@QEBA?AU?$Ptr@U?$Row@H@@@@AEBH@Z"(ptr %t0, ptr sret([8 x i8]) align 8 %v34, ptr %t1)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v32, align 8
  call void @"??$GetRow@URow@@@?$View@H@@QEBA?AU?$Ptr@U?$Row@H@@@@AEBH@Z"(ptr %t2, ptr sret([8 x i8]) align 8 %v35, ptr %t3)
  %t4 = call zeroext i1 @"?IsValid@?$Ptr@U?$Row@H@@@@QEBA_NXZ"(ptr %v34)
  %t5 = call zeroext i1 @"?IsValid@?$Ptr@U?$Row@H@@@@QEBA_NXZ"(ptr %v35)
  %t6 = zext i1 %t4 to i32
  %t7 = zext i1 %t5 to i32
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"?Use@?$View@H@@QEBAHAEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$GetRow@URow@@@?$View@H@@QEBA?AU?$Ptr@U?$Row@H@@@@AEBH@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"??$GetRow@URow@@@?$View@H@@QEBA?AU?$Ptr@U?$Row@H@@@@AEBH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsValid@?$Ptr@U?$Row@H@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"?IsValid@?$Ptr@U?$Row@H@@@@QEBA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

