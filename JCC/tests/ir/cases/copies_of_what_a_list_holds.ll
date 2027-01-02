target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v122 = alloca [1 x i8], align 1
  %v123 = alloca [1 x i8], align 1
  %v124 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v122)
  %t1 = call ptr @"??0B@@QEAA@XZ"(ptr %v123)
  %t2 = call ptr @"??0E@@QEAA@XZ"(ptr %v124)
  call void @"??$test@UA@@@@YAXPEBD@Z"(ptr @.str.0)
  call void @"??$test@UB@@@@YAXPEBD@Z"(ptr @.str.1)
  call void @"??$test@UC@@@@YAXPEBD@Z"(ptr @.str.2)
  call void @"??$test@UD@@@@YAXPEBD@Z"(ptr @.str.3)
  call void @"??$test@UE@@@@YAXPEBD@Z"(ptr @.str.4)
  call void @"??$test@UF@@@@YAXPEBD@Z"(ptr @.str.5)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UA@@@G@@SAXAEBUA@@@Z"(ptr @"?x@?$Ob@UA@@@@2UA@@A")
  %t3 = load i32, ptr @"?log@@3HA", align 4
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t3)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UA@@@G@@SAXAEBUA@@@Z"(ptr @"?c@?$Ob@UA@@@@2UA@@B")
  %t5 = load i32, ptr @"?log@@3HA", align 4
  %t6 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t5)
  store i32 0, ptr @"?log@@3HA", align 4
  %t7 = call ptr @"?m@?$Ob@UA@@@@SA$$QEAUA@@XZ"()
  call void @"?g@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %t7)
  %t8 = load i32, ptr @"?log@@3HA", align 4
  %t9 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t8)
  store i32 0, ptr @"?log@@3HA", align 4
  %t10 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m0, ptr @"?x@?$Ob@UA@@@@2UA@@A")
  %t11 = load i32, ptr @"?log@@3HA", align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.9, i32 %t11)
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.10)
  store i32 0, ptr @"?log@@3HA", align 4
  %t14 = load i32, ptr @"?log@@3HA", align 4
  %t15 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t14)
  store i32 0, ptr @"?log@@3HA", align 4
  %t16 = load i32, ptr @"?log@@3HA", align 4
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t16)
  store i32 0, ptr @"?log@@3HA", align 4
  %t18 = call ptr @"?m@?$Ob@UD@@@@SA$$QEAUD@@XZ"()
  %t19 = load i32, ptr @"?log@@3HA", align 4
  %t20 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t19)
  store i32 0, ptr @"?log@@3HA", align 4
  %t21 = load i32, ptr @"?log@@3HA", align 4
  %t22 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t21)
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$test@UA@@@@YAXPEBD@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.15, ptr %t0)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UA@@@G@@SAXAEBUA@@@Z"(ptr @"?x@?$Ob@UA@@@@2UA@@A")
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t2)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UA@@@G@@SAXAEBUA@@@Z"(ptr @"?c@?$Ob@UA@@@@2UA@@B")
  %t4 = load i32, ptr @"?log@@3HA", align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t4)
  store i32 0, ptr @"?log@@3HA", align 4
  %t6 = call ptr @"?m@?$Ob@UA@@@@SA$$QEAUA@@XZ"()
  call void @"?g@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %t6)
  %t7 = load i32, ptr @"?log@@3HA", align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t7)
  store i32 0, ptr @"?log@@3HA", align 4
  %t9 = call ptr @"??0A@@QEAA@XZ"(ptr %m0)
  call void @"?g@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %m0)
  %t10 = load i32, ptr @"?log@@3HA", align 4
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t10)
  store i32 0, ptr @"?log@@3HA", align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.17)
  store i32 0, ptr @"?log@@3HA", align 4
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.18)
  store i32 0, ptr @"?log@@3HA", align 4
  %t14 = call ptr @"?m@?$Ob@UA@@@@SA$$QEAUA@@XZ"()
  call void @"?i@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %t14)
  %t15 = load i32, ptr @"?log@@3HA", align 4
  %t16 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t15)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UA@@@G@@SAXAEAUA@@@Z"(ptr @"?x@?$Ob@UA@@@@2UA@@A")
  %t17 = load i32, ptr @"?log@@3HA", align 4
  %t18 = call i32 (ptr, ...) @"printf"(ptr @.str.20, i32 %t17)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UA@@@G@@SAXAEBUA@@@Z"(ptr @"?c@?$Ob@UA@@@@2UA@@B")
  %t19 = load i32, ptr @"?log@@3HA", align 4
  %t20 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t19)
  store i32 0, ptr @"?log@@3HA", align 4
  %t21 = call ptr @"?m@?$Ob@UA@@@@SA$$QEAUA@@XZ"()
  call void @"?j@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %t21)
  %t22 = load i32, ptr @"?log@@3HA", align 4
  %t23 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t22)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?k@?$O@UA@@@G@@SAXAEAUA@@@Z"(ptr @"?x@?$Ob@UA@@@@2UA@@A")
  %t24 = load i32, ptr @"?log@@3HA", align 4
  %t25 = call i32 (ptr, ...) @"printf"(ptr @.str.23, i32 %t24)
  store i32 0, ptr @"?log@@3HA", align 4
  %t26 = call ptr @"?m@?$Ob@UA@@@@SA$$QEAUA@@XZ"()
  call void @"?k@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %t26)
  %t27 = load i32, ptr @"?log@@3HA", align 4
  %t28 = call i32 (ptr, ...) @"printf"(ptr @.str.24, i32 %t27)
  store i32 0, ptr @"?log@@3HA", align 4
  %t29 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m1, ptr @"?x@?$Ob@UA@@@@2UA@@A")
  %t30 = load i32, ptr @"?log@@3HA", align 4
  %t31 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t30)
  store i32 0, ptr @"?log@@3HA", align 4
  %t32 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m2, ptr @"?c@?$Ob@UA@@@@2UA@@B")
  %t33 = load i32, ptr @"?log@@3HA", align 4
  %t34 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t33)
  store i32 0, ptr @"?log@@3HA", align 4
  %t35 = call ptr @"?m@?$Ob@UA@@@@SA$$QEAUA@@XZ"()
  %t36 = call ptr @"??0A@@QEAA@$$QEAU0@@Z"(ptr %m3, ptr %t35)
  %t37 = load i32, ptr @"?log@@3HA", align 4
  %t38 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t37)
  store i32 0, ptr @"?log@@3HA", align 4
  %t39 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m4, ptr @"?x@?$Ob@UA@@@@2UA@@A")
  %t40 = load i32, ptr @"?log@@3HA", align 4
  %t41 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t40)
  store i32 0, ptr @"?log@@3HA", align 4
  %t42 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m5, ptr @"?c@?$Ob@UA@@@@2UA@@B")
  %t43 = load i32, ptr @"?log@@3HA", align 4
  %t44 = call i32 (ptr, ...) @"printf"(ptr @.str.25, i32 %t43)
  store i32 0, ptr @"?log@@3HA", align 4
  %t45 = call ptr @"?m@?$Ob@UA@@@@SA$$QEAUA@@XZ"()
  %t46 = call ptr @"??0A@@QEAA@$$QEAU0@@Z"(ptr %m6, ptr %t45)
  %t47 = load i32, ptr @"?log@@3HA", align 4
  %t48 = call i32 (ptr, ...) @"printf"(ptr @.str.26, i32 %t47)
  store i32 0, ptr @"?log@@3HA", align 4
  %t49 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t50 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %t49, ptr @"?x@?$Ob@UA@@@@2UA@@A")
  %t51 = load i32, ptr @"?log@@3HA", align 4
  %t52 = call i32 (ptr, ...) @"printf"(ptr @.str.27, i32 %t51)
  ret void
}

$"??$test@UA@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$test@UB@@@@YAXPEBD@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.15, ptr %t0)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UB@@@G@@SAXAEBUB@@@Z"(ptr @"?x@?$Ob@UB@@@@2UB@@A")
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t2)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UB@@@G@@SAXAEBUB@@@Z"(ptr @"?c@?$Ob@UB@@@@2UB@@B")
  %t4 = load i32, ptr @"?log@@3HA", align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t4)
  store i32 0, ptr @"?log@@3HA", align 4
  %t6 = call ptr @"?m@?$Ob@UB@@@@SA$$QEAUB@@XZ"()
  call void @"?g@?$O@UB@@@G@@SAX$$QEAUB@@@Z"(ptr %t6)
  %t7 = load i32, ptr @"?log@@3HA", align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t7)
  store i32 0, ptr @"?log@@3HA", align 4
  %t9 = call ptr @"??0B@@QEAA@XZ"(ptr %m0)
  call void @"?g@?$O@UB@@@G@@SAX$$QEAUB@@@Z"(ptr %m0)
  %t10 = load i32, ptr @"?log@@3HA", align 4
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t10)
  store i32 0, ptr @"?log@@3HA", align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.17)
  store i32 0, ptr @"?log@@3HA", align 4
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.18)
  store i32 0, ptr @"?log@@3HA", align 4
  %t14 = call ptr @"?m@?$Ob@UB@@@@SA$$QEAUB@@XZ"()
  call void @"?i@?$O@UB@@@G@@SAX$$QEAUB@@@Z"(ptr %t14)
  %t15 = load i32, ptr @"?log@@3HA", align 4
  %t16 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t15)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UB@@@G@@SAXAEAUB@@@Z"(ptr @"?x@?$Ob@UB@@@@2UB@@A")
  %t17 = load i32, ptr @"?log@@3HA", align 4
  %t18 = call i32 (ptr, ...) @"printf"(ptr @.str.20, i32 %t17)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UB@@@G@@SAXAEBUB@@@Z"(ptr @"?c@?$Ob@UB@@@@2UB@@B")
  %t19 = load i32, ptr @"?log@@3HA", align 4
  %t20 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t19)
  store i32 0, ptr @"?log@@3HA", align 4
  %t21 = call ptr @"?m@?$Ob@UB@@@@SA$$QEAUB@@XZ"()
  call void @"?j@?$O@UB@@@G@@SAX$$QEAUB@@@Z"(ptr %t21)
  %t22 = load i32, ptr @"?log@@3HA", align 4
  %t23 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t22)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?k@?$O@UB@@@G@@SAXAEAUB@@@Z"(ptr @"?x@?$Ob@UB@@@@2UB@@A")
  %t24 = load i32, ptr @"?log@@3HA", align 4
  %t25 = call i32 (ptr, ...) @"printf"(ptr @.str.23, i32 %t24)
  store i32 0, ptr @"?log@@3HA", align 4
  %t26 = call ptr @"?m@?$Ob@UB@@@@SA$$QEAUB@@XZ"()
  call void @"?k@?$O@UB@@@G@@SAX$$QEAUB@@@Z"(ptr %t26)
  %t27 = load i32, ptr @"?log@@3HA", align 4
  %t28 = call i32 (ptr, ...) @"printf"(ptr @.str.24, i32 %t27)
  store i32 0, ptr @"?log@@3HA", align 4
  %t29 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m1, ptr @"?x@?$Ob@UB@@@@2UB@@A")
  %t30 = load i32, ptr @"?log@@3HA", align 4
  %t31 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t30)
  store i32 0, ptr @"?log@@3HA", align 4
  %t32 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m2, ptr @"?c@?$Ob@UB@@@@2UB@@B")
  %t33 = load i32, ptr @"?log@@3HA", align 4
  %t34 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t33)
  store i32 0, ptr @"?log@@3HA", align 4
  %t35 = call ptr @"?m@?$Ob@UB@@@@SA$$QEAUB@@XZ"()
  %t36 = call ptr @"??0B@@QEAA@$$QEAU0@@Z"(ptr %m3, ptr %t35)
  %t37 = load i32, ptr @"?log@@3HA", align 4
  %t38 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t37)
  store i32 0, ptr @"?log@@3HA", align 4
  %t39 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m4, ptr @"?x@?$Ob@UB@@@@2UB@@A")
  %t40 = load i32, ptr @"?log@@3HA", align 4
  %t41 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t40)
  store i32 0, ptr @"?log@@3HA", align 4
  %t42 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m5, ptr @"?c@?$Ob@UB@@@@2UB@@B")
  %t43 = load i32, ptr @"?log@@3HA", align 4
  %t44 = call i32 (ptr, ...) @"printf"(ptr @.str.25, i32 %t43)
  store i32 0, ptr @"?log@@3HA", align 4
  %t45 = call ptr @"?m@?$Ob@UB@@@@SA$$QEAUB@@XZ"()
  %t46 = call ptr @"??0B@@QEAA@$$QEAU0@@Z"(ptr %m6, ptr %t45)
  %t47 = load i32, ptr @"?log@@3HA", align 4
  %t48 = call i32 (ptr, ...) @"printf"(ptr @.str.26, i32 %t47)
  store i32 0, ptr @"?log@@3HA", align 4
  %t49 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t50 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t49, ptr @"?x@?$Ob@UB@@@@2UB@@A")
  %t51 = load i32, ptr @"?log@@3HA", align 4
  %t52 = call i32 (ptr, ...) @"printf"(ptr @.str.27, i32 %t51)
  ret void
}

$"??$test@UB@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$test@UC@@@@YAXPEBD@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.15, ptr %t0)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UC@@@G@@SAXAEBUC@@@Z"(ptr @"?x@?$Ob@UC@@@@2UC@@A")
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t2)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UC@@@G@@SAXAEBUC@@@Z"(ptr @"?c@?$Ob@UC@@@@2UC@@B")
  %t4 = load i32, ptr @"?log@@3HA", align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t4)
  store i32 0, ptr @"?log@@3HA", align 4
  %t6 = call ptr @"?m@?$Ob@UC@@@@SA$$QEAUC@@XZ"()
  call void @"?g@?$O@UC@@@G@@SAX$$QEAUC@@@Z"(ptr %t6)
  %t7 = load i32, ptr @"?log@@3HA", align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t7)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @"?g@?$O@UC@@@G@@SAX$$QEAUC@@@Z"(ptr %m0)
  %t9 = load i32, ptr @"?log@@3HA", align 4
  %t10 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t9)
  store i32 0, ptr @"?log@@3HA", align 4
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.17)
  store i32 0, ptr @"?log@@3HA", align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.18)
  store i32 0, ptr @"?log@@3HA", align 4
  %t13 = call ptr @"?m@?$Ob@UC@@@@SA$$QEAUC@@XZ"()
  call void @"?i@?$O@UC@@@G@@SAX$$QEAUC@@@Z"(ptr %t13)
  %t14 = load i32, ptr @"?log@@3HA", align 4
  %t15 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t14)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UC@@@G@@SAXAEAUC@@@Z"(ptr @"?x@?$Ob@UC@@@@2UC@@A")
  %t16 = load i32, ptr @"?log@@3HA", align 4
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.20, i32 %t16)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UC@@@G@@SAXAEBUC@@@Z"(ptr @"?c@?$Ob@UC@@@@2UC@@B")
  %t18 = load i32, ptr @"?log@@3HA", align 4
  %t19 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t18)
  store i32 0, ptr @"?log@@3HA", align 4
  %t20 = call ptr @"?m@?$Ob@UC@@@@SA$$QEAUC@@XZ"()
  call void @"?j@?$O@UC@@@G@@SAX$$QEAUC@@@Z"(ptr %t20)
  %t21 = load i32, ptr @"?log@@3HA", align 4
  %t22 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t21)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?k@?$O@UC@@@G@@SAXAEAUC@@@Z"(ptr @"?x@?$Ob@UC@@@@2UC@@A")
  %t23 = load i32, ptr @"?log@@3HA", align 4
  %t24 = call i32 (ptr, ...) @"printf"(ptr @.str.23, i32 %t23)
  store i32 0, ptr @"?log@@3HA", align 4
  %t25 = call ptr @"?m@?$Ob@UC@@@@SA$$QEAUC@@XZ"()
  call void @"?k@?$O@UC@@@G@@SAX$$QEAUC@@@Z"(ptr %t25)
  %t26 = load i32, ptr @"?log@@3HA", align 4
  %t27 = call i32 (ptr, ...) @"printf"(ptr @.str.24, i32 %t26)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 @"?x@?$Ob@UC@@@@2UC@@A", i64 4, i1 false)
  %t28 = load i32, ptr @"?log@@3HA", align 4
  %t29 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t28)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 @"?c@?$Ob@UC@@@@2UC@@B", i64 4, i1 false)
  %t30 = load i32, ptr @"?log@@3HA", align 4
  %t31 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t30)
  store i32 0, ptr @"?log@@3HA", align 4
  %t32 = call ptr @"?m@?$Ob@UC@@@@SA$$QEAUC@@XZ"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %t32, i64 4, i1 false)
  %t33 = load i32, ptr @"?log@@3HA", align 4
  %t34 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t33)
  store i32 0, ptr @"?log@@3HA", align 4
  %t35 = call i32 (ptr, ...) @"printf"(ptr @.str.28)
  store i32 0, ptr @"?log@@3HA", align 4
  %t36 = call i32 (ptr, ...) @"printf"(ptr @.str.29)
  store i32 0, ptr @"?log@@3HA", align 4
  %t37 = call i32 (ptr, ...) @"printf"(ptr @.str.30)
  store i32 0, ptr @"?log@@3HA", align 4
  %t38 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t38, ptr align 4 @"?x@?$Ob@UC@@@@2UC@@A", i64 4, i1 false)
  %t39 = load i32, ptr @"?log@@3HA", align 4
  %t40 = call i32 (ptr, ...) @"printf"(ptr @.str.27, i32 %t39)
  ret void
}

$"??$test@UC@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$test@UD@@@@YAXPEBD@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.15, ptr %t0)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UD@@@G@@SAXAEBUD@@@Z"(ptr @"?x@?$Ob@UD@@@@2UD@@A")
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t2)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UD@@@G@@SAXAEBUD@@@Z"(ptr @"?c@?$Ob@UD@@@@2UD@@B")
  %t4 = load i32, ptr @"?log@@3HA", align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t4)
  store i32 0, ptr @"?log@@3HA", align 4
  %t6 = call ptr @"?m@?$Ob@UD@@@@SA$$QEAUD@@XZ"()
  call void @"?g@?$O@UD@@@G@@SAX$$QEAUD@@@Z"(ptr %t6)
  %t7 = load i32, ptr @"?log@@3HA", align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t7)
  store i32 0, ptr @"?log@@3HA", align 4
  %t9 = call ptr @"??0D@@QEAA@XZ"(ptr %m0)
  call void @"?g@?$O@UD@@@G@@SAX$$QEAUD@@@Z"(ptr %m0)
  %t10 = load i32, ptr @"?log@@3HA", align 4
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t10)
  store i32 0, ptr @"?log@@3HA", align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.17)
  store i32 0, ptr @"?log@@3HA", align 4
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.18)
  store i32 0, ptr @"?log@@3HA", align 4
  %t14 = call ptr @"?m@?$Ob@UD@@@@SA$$QEAUD@@XZ"()
  call void @"?i@?$O@UD@@@G@@SAX$$QEAUD@@@Z"(ptr %t14)
  %t15 = load i32, ptr @"?log@@3HA", align 4
  %t16 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t15)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UD@@@G@@SAXAEAUD@@@Z"(ptr @"?x@?$Ob@UD@@@@2UD@@A")
  %t17 = load i32, ptr @"?log@@3HA", align 4
  %t18 = call i32 (ptr, ...) @"printf"(ptr @.str.20, i32 %t17)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UD@@@G@@SAXAEBUD@@@Z"(ptr @"?c@?$Ob@UD@@@@2UD@@B")
  %t19 = load i32, ptr @"?log@@3HA", align 4
  %t20 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t19)
  store i32 0, ptr @"?log@@3HA", align 4
  %t21 = call ptr @"?m@?$Ob@UD@@@@SA$$QEAUD@@XZ"()
  call void @"?j@?$O@UD@@@G@@SAX$$QEAUD@@@Z"(ptr %t21)
  %t22 = load i32, ptr @"?log@@3HA", align 4
  %t23 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t22)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?k@?$O@UD@@@G@@SAXAEAUD@@@Z"(ptr @"?x@?$Ob@UD@@@@2UD@@A")
  %t24 = load i32, ptr @"?log@@3HA", align 4
  %t25 = call i32 (ptr, ...) @"printf"(ptr @.str.23, i32 %t24)
  store i32 0, ptr @"?log@@3HA", align 4
  %t26 = call ptr @"?m@?$Ob@UD@@@@SA$$QEAUD@@XZ"()
  call void @"?k@?$O@UD@@@G@@SAX$$QEAUD@@@Z"(ptr %t26)
  %t27 = load i32, ptr @"?log@@3HA", align 4
  %t28 = call i32 (ptr, ...) @"printf"(ptr @.str.24, i32 %t27)
  store i32 0, ptr @"?log@@3HA", align 4
  %t29 = load i32, ptr @"?log@@3HA", align 4
  %t30 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t29)
  store i32 0, ptr @"?log@@3HA", align 4
  %t31 = load i32, ptr @"?log@@3HA", align 4
  %t32 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t31)
  store i32 0, ptr @"?log@@3HA", align 4
  %t33 = call ptr @"?m@?$Ob@UD@@@@SA$$QEAUD@@XZ"()
  %t34 = load i32, ptr @"?log@@3HA", align 4
  %t35 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t34)
  store i32 0, ptr @"?log@@3HA", align 4
  %t36 = load i32, ptr @"?log@@3HA", align 4
  %t37 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t36)
  store i32 0, ptr @"?log@@3HA", align 4
  %t38 = load i32, ptr @"?log@@3HA", align 4
  %t39 = call i32 (ptr, ...) @"printf"(ptr @.str.25, i32 %t38)
  store i32 0, ptr @"?log@@3HA", align 4
  %t40 = call ptr @"?m@?$Ob@UD@@@@SA$$QEAUD@@XZ"()
  %t41 = load i32, ptr @"?log@@3HA", align 4
  %t42 = call i32 (ptr, ...) @"printf"(ptr @.str.26, i32 %t41)
  store i32 0, ptr @"?log@@3HA", align 4
  %t43 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t44 = load i32, ptr @"?log@@3HA", align 4
  %t45 = call i32 (ptr, ...) @"printf"(ptr @.str.27, i32 %t44)
  ret void
}

$"??$test@UD@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$test@UE@@@@YAXPEBD@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.15, ptr %t0)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UE@@@G@@SAXAEBUE@@@Z"(ptr @"?x@?$Ob@UE@@@@2UE@@A")
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t2)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UE@@@G@@SAXAEBUE@@@Z"(ptr @"?c@?$Ob@UE@@@@2UE@@B")
  %t4 = load i32, ptr @"?log@@3HA", align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t4)
  store i32 0, ptr @"?log@@3HA", align 4
  %t6 = call ptr @"?m@?$Ob@UE@@@@SA$$QEAUE@@XZ"()
  call void @"?g@?$O@UE@@@G@@SAX$$QEAUE@@@Z"(ptr %t6)
  %t7 = load i32, ptr @"?log@@3HA", align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t7)
  store i32 0, ptr @"?log@@3HA", align 4
  %t9 = call ptr @"??0E@@QEAA@XZ"(ptr %m0)
  call void @"?g@?$O@UE@@@G@@SAX$$QEAUE@@@Z"(ptr %m0)
  %t10 = load i32, ptr @"?log@@3HA", align 4
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t10)
  store i32 0, ptr @"?log@@3HA", align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.17)
  store i32 0, ptr @"?log@@3HA", align 4
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.18)
  store i32 0, ptr @"?log@@3HA", align 4
  %t14 = call ptr @"?m@?$Ob@UE@@@@SA$$QEAUE@@XZ"()
  call void @"?i@?$O@UE@@@G@@SAX$$QEAUE@@@Z"(ptr %t14)
  %t15 = load i32, ptr @"?log@@3HA", align 4
  %t16 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t15)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UE@@@G@@SAXAEAUE@@@Z"(ptr @"?x@?$Ob@UE@@@@2UE@@A")
  %t17 = load i32, ptr @"?log@@3HA", align 4
  %t18 = call i32 (ptr, ...) @"printf"(ptr @.str.20, i32 %t17)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UE@@@G@@SAXAEBUE@@@Z"(ptr @"?c@?$Ob@UE@@@@2UE@@B")
  %t19 = load i32, ptr @"?log@@3HA", align 4
  %t20 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t19)
  store i32 0, ptr @"?log@@3HA", align 4
  %t21 = call ptr @"?m@?$Ob@UE@@@@SA$$QEAUE@@XZ"()
  call void @"?j@?$O@UE@@@G@@SAX$$QEAUE@@@Z"(ptr %t21)
  %t22 = load i32, ptr @"?log@@3HA", align 4
  %t23 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t22)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?k@?$O@UE@@@G@@SAXAEAUE@@@Z"(ptr @"?x@?$Ob@UE@@@@2UE@@A")
  %t24 = load i32, ptr @"?log@@3HA", align 4
  %t25 = call i32 (ptr, ...) @"printf"(ptr @.str.23, i32 %t24)
  store i32 0, ptr @"?log@@3HA", align 4
  %t26 = call ptr @"?m@?$Ob@UE@@@@SA$$QEAUE@@XZ"()
  call void @"?k@?$O@UE@@@G@@SAX$$QEAUE@@@Z"(ptr %t26)
  %t27 = load i32, ptr @"?log@@3HA", align 4
  %t28 = call i32 (ptr, ...) @"printf"(ptr @.str.24, i32 %t27)
  store i32 0, ptr @"?log@@3HA", align 4
  %t29 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %m1, ptr @"?x@?$Ob@UE@@@@2UE@@A")
  %t30 = load i32, ptr @"?log@@3HA", align 4
  %t31 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t30)
  store i32 0, ptr @"?log@@3HA", align 4
  %t32 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %m2, ptr @"?c@?$Ob@UE@@@@2UE@@B")
  %t33 = load i32, ptr @"?log@@3HA", align 4
  %t34 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t33)
  store i32 0, ptr @"?log@@3HA", align 4
  %t35 = call ptr @"?m@?$Ob@UE@@@@SA$$QEAUE@@XZ"()
  %t36 = call ptr @"??0E@@QEAA@$$QEAU0@@Z"(ptr %m3, ptr %t35)
  %t37 = load i32, ptr @"?log@@3HA", align 4
  %t38 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t37)
  store i32 0, ptr @"?log@@3HA", align 4
  %t39 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %m4, ptr @"?x@?$Ob@UE@@@@2UE@@A")
  %t40 = load i32, ptr @"?log@@3HA", align 4
  %t41 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t40)
  store i32 0, ptr @"?log@@3HA", align 4
  %t42 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %m5, ptr @"?c@?$Ob@UE@@@@2UE@@B")
  %t43 = load i32, ptr @"?log@@3HA", align 4
  %t44 = call i32 (ptr, ...) @"printf"(ptr @.str.25, i32 %t43)
  store i32 0, ptr @"?log@@3HA", align 4
  %t45 = call ptr @"?m@?$Ob@UE@@@@SA$$QEAUE@@XZ"()
  %t46 = call ptr @"??0E@@QEAA@$$QEAU0@@Z"(ptr %m6, ptr %t45)
  %t47 = load i32, ptr @"?log@@3HA", align 4
  %t48 = call i32 (ptr, ...) @"printf"(ptr @.str.26, i32 %t47)
  store i32 0, ptr @"?log@@3HA", align 4
  %t49 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t50 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %t49, ptr @"?x@?$Ob@UE@@@@2UE@@A")
  %t51 = load i32, ptr @"?log@@3HA", align 4
  %t52 = call i32 (ptr, ...) @"printf"(ptr @.str.27, i32 %t51)
  ret void
}

$"??$test@UE@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$test@UF@@@@YAXPEBD@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.15, ptr %t0)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UF@@@G@@SAXAEBUF@@@Z"(ptr @"?x@?$Ob@UF@@@@2UF@@A")
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t2)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?g@?$O@UF@@@G@@SAXAEBUF@@@Z"(ptr @"?c@?$Ob@UF@@@@2UF@@B")
  %t4 = load i32, ptr @"?log@@3HA", align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t4)
  store i32 0, ptr @"?log@@3HA", align 4
  %t6 = call ptr @"?m@?$Ob@UF@@@@SA$$QEAUF@@XZ"()
  call void @"?g@?$O@UF@@@G@@SAX$$QEAUF@@@Z"(ptr %t6)
  %t7 = load i32, ptr @"?log@@3HA", align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t7)
  store i32 0, ptr @"?log@@3HA", align 4
  %t9 = call ptr @"??0F@@QEAA@XZ"(ptr %m0)
  call void @"?g@?$O@UF@@@G@@SAX$$QEAUF@@@Z"(ptr %m0)
  %t10 = load i32, ptr @"?log@@3HA", align 4
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t10)
  store i32 0, ptr @"?log@@3HA", align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.17)
  store i32 0, ptr @"?log@@3HA", align 4
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.18)
  store i32 0, ptr @"?log@@3HA", align 4
  %t14 = call ptr @"?m@?$Ob@UF@@@@SA$$QEAUF@@XZ"()
  call void @"?i@?$O@UF@@@G@@SAX$$QEAUF@@@Z"(ptr %t14)
  %t15 = load i32, ptr @"?log@@3HA", align 4
  %t16 = call i32 (ptr, ...) @"printf"(ptr @.str.19, i32 %t15)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UF@@@G@@SAXAEAUF@@@Z"(ptr @"?x@?$Ob@UF@@@@2UF@@A")
  %t17 = load i32, ptr @"?log@@3HA", align 4
  %t18 = call i32 (ptr, ...) @"printf"(ptr @.str.20, i32 %t17)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?j@?$O@UF@@@G@@SAXAEBUF@@@Z"(ptr @"?c@?$Ob@UF@@@@2UF@@B")
  %t19 = load i32, ptr @"?log@@3HA", align 4
  %t20 = call i32 (ptr, ...) @"printf"(ptr @.str.21, i32 %t19)
  store i32 0, ptr @"?log@@3HA", align 4
  %t21 = call ptr @"?m@?$Ob@UF@@@@SA$$QEAUF@@XZ"()
  call void @"?j@?$O@UF@@@G@@SAX$$QEAUF@@@Z"(ptr %t21)
  %t22 = load i32, ptr @"?log@@3HA", align 4
  %t23 = call i32 (ptr, ...) @"printf"(ptr @.str.22, i32 %t22)
  store i32 0, ptr @"?log@@3HA", align 4
  call void @"?k@?$O@UF@@@G@@SAXAEAUF@@@Z"(ptr @"?x@?$Ob@UF@@@@2UF@@A")
  %t24 = load i32, ptr @"?log@@3HA", align 4
  %t25 = call i32 (ptr, ...) @"printf"(ptr @.str.23, i32 %t24)
  store i32 0, ptr @"?log@@3HA", align 4
  %t26 = call ptr @"?m@?$Ob@UF@@@@SA$$QEAUF@@XZ"()
  call void @"?k@?$O@UF@@@G@@SAX$$QEAUF@@@Z"(ptr %t26)
  %t27 = load i32, ptr @"?log@@3HA", align 4
  %t28 = call i32 (ptr, ...) @"printf"(ptr @.str.24, i32 %t27)
  store i32 0, ptr @"?log@@3HA", align 4
  %t29 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m1, ptr @"?x@?$Ob@UF@@@@2UF@@A")
  %t30 = load i32, ptr @"?log@@3HA", align 4
  %t31 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t30)
  store i32 0, ptr @"?log@@3HA", align 4
  %t32 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m2, ptr @"?c@?$Ob@UF@@@@2UF@@B")
  %t33 = load i32, ptr @"?log@@3HA", align 4
  %t34 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t33)
  store i32 0, ptr @"?log@@3HA", align 4
  %t35 = call ptr @"?m@?$Ob@UF@@@@SA$$QEAUF@@XZ"()
  %t36 = call ptr @"??0A@@QEAA@$$QEAU0@@Z"(ptr %m3, ptr %t35)
  %t37 = load i32, ptr @"?log@@3HA", align 4
  %t38 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t37)
  store i32 0, ptr @"?log@@3HA", align 4
  %t39 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m4, ptr @"?x@?$Ob@UF@@@@2UF@@A")
  %t40 = load i32, ptr @"?log@@3HA", align 4
  %t41 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t40)
  store i32 0, ptr @"?log@@3HA", align 4
  %t42 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m5, ptr @"?c@?$Ob@UF@@@@2UF@@B")
  %t43 = load i32, ptr @"?log@@3HA", align 4
  %t44 = call i32 (ptr, ...) @"printf"(ptr @.str.25, i32 %t43)
  store i32 0, ptr @"?log@@3HA", align 4
  %t45 = call ptr @"?m@?$Ob@UF@@@@SA$$QEAUF@@XZ"()
  %t46 = call ptr @"??0A@@QEAA@$$QEAU0@@Z"(ptr %m6, ptr %t45)
  %t47 = load i32, ptr @"?log@@3HA", align 4
  %t48 = call i32 (ptr, ...) @"printf"(ptr @.str.26, i32 %t47)
  store i32 0, ptr @"?log@@3HA", align 4
  %t49 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t50 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %t49, ptr @"?x@?$Ob@UF@@@@2UF@@A")
  %t51 = load i32, ptr @"?log@@3HA", align 4
  %t52 = call i32 (ptr, ...) @"printf"(ptr @.str.27, i32 %t51)
  ret void
}

$"??$test@UF@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UA@@@G@@SAXAEBUA@@@Z"(ptr %a0) comdat {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UA@@@G@@SAXAEBUA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?m@?$Ob@UA@@@@SA$$QEAUA@@XZ"() comdat {
L0:
  ret ptr @"?x@?$Ob@UA@@@@2UA@@A"
}

$"?m@?$Ob@UA@@@@SA$$QEAUA@@XZ" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UA@@@G@@SAX$$QEAUA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?m@?$Ob@UD@@@@SA$$QEAUD@@XZ"() comdat {
L0:
  ret ptr @"?x@?$Ob@UD@@@@2UD@@A"
}

$"?m@?$Ob@UD@@@@SA$$QEAUD@@XZ" = comdat any

define linkonce_odr dso_local void @"?i@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?i@?$O@UA@@@G@@SAX$$QEAUA@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UA@@@G@@SAXAEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UA@@@G@@SAXAEAUA@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UA@@@G@@SAXAEBUA@@@Z"(ptr %a0) comdat {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UA@@@G@@SAXAEBUA@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UA@@@G@@SAX$$QEAUA@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UA@@@G@@SAXAEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UA@@@G@@SAXAEAUA@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UA@@@G@@SAX$$QEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UA@@@G@@SAX$$QEAUA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 6
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UB@@@G@@SAXAEBUB@@@Z"(ptr %a0) comdat {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UB@@@G@@SAXAEBUB@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?m@?$Ob@UB@@@@SA$$QEAUB@@XZ"() comdat {
L0:
  ret ptr @"?x@?$Ob@UB@@@@2UB@@A"
}

$"?m@?$Ob@UB@@@@SA$$QEAUB@@XZ" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UB@@@G@@SAX$$QEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UB@@@G@@SAX$$QEAUB@@@Z" = comdat any

define linkonce_odr dso_local void @"?i@?$O@UB@@@G@@SAX$$QEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?i@?$O@UB@@@G@@SAX$$QEAUB@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UB@@@G@@SAXAEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UB@@@G@@SAXAEAUB@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UB@@@G@@SAXAEBUB@@@Z"(ptr %a0) comdat {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UB@@@G@@SAXAEBUB@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UB@@@G@@SAX$$QEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UB@@@G@@SAX$$QEAUB@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UB@@@G@@SAXAEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UB@@@G@@SAXAEAUB@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UB@@@G@@SAX$$QEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UB@@@G@@SAX$$QEAUB@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 6
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UC@@@G@@SAXAEBUC@@@Z"(ptr %a0) comdat {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UC@@@G@@SAXAEBUC@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?m@?$Ob@UC@@@@SA$$QEAUC@@XZ"() comdat {
L0:
  ret ptr @"?x@?$Ob@UC@@@@2UC@@A"
}

$"?m@?$Ob@UC@@@@SA$$QEAUC@@XZ" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UC@@@G@@SAX$$QEAUC@@@Z"(ptr %a0) comdat {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UC@@@G@@SAX$$QEAUC@@@Z" = comdat any

define linkonce_odr dso_local void @"?i@?$O@UC@@@G@@SAX$$QEAUC@@@Z"(ptr %a0) comdat {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?i@?$O@UC@@@G@@SAX$$QEAUC@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UC@@@G@@SAXAEAUC@@@Z"(ptr %a0) comdat {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UC@@@G@@SAXAEAUC@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UC@@@G@@SAXAEBUC@@@Z"(ptr %a0) comdat {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UC@@@G@@SAXAEBUC@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UC@@@G@@SAX$$QEAUC@@@Z"(ptr %a0) comdat {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UC@@@G@@SAX$$QEAUC@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UC@@@G@@SAXAEAUC@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UC@@@G@@SAXAEAUC@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UC@@@G@@SAX$$QEAUC@@@Z"(ptr %a0) comdat {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UC@@@G@@SAX$$QEAUC@@@Z" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UD@@@G@@SAXAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UD@@@G@@SAXAEBUD@@@Z" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UD@@@G@@SAX$$QEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UD@@@G@@SAX$$QEAUD@@@Z" = comdat any

define linkonce_odr dso_local void @"?i@?$O@UD@@@G@@SAX$$QEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?i@?$O@UD@@@G@@SAX$$QEAUD@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UD@@@G@@SAXAEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UD@@@G@@SAXAEAUD@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UD@@@G@@SAXAEBUD@@@Z"(ptr %a0) comdat {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UD@@@G@@SAXAEBUD@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UD@@@G@@SAX$$QEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UD@@@G@@SAX$$QEAUD@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UD@@@G@@SAXAEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UD@@@G@@SAXAEAUD@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UD@@@G@@SAX$$QEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UD@@@G@@SAX$$QEAUD@@@Z" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UE@@@G@@SAXAEBUE@@@Z"(ptr %a0) comdat {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UE@@@G@@SAXAEBUE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?m@?$Ob@UE@@@@SA$$QEAUE@@XZ"() comdat {
L0:
  ret ptr @"?x@?$Ob@UE@@@@2UE@@A"
}

$"?m@?$Ob@UE@@@@SA$$QEAUE@@XZ" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UE@@@G@@SAX$$QEAUE@@@Z"(ptr %a0) comdat {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UE@@@G@@SAX$$QEAUE@@@Z" = comdat any

define linkonce_odr dso_local void @"?i@?$O@UE@@@G@@SAX$$QEAUE@@@Z"(ptr %a0) comdat {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?i@?$O@UE@@@G@@SAX$$QEAUE@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UE@@@G@@SAXAEAUE@@@Z"(ptr %a0) comdat {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UE@@@G@@SAXAEAUE@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UE@@@G@@SAXAEBUE@@@Z"(ptr %a0) comdat {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UE@@@G@@SAXAEBUE@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UE@@@G@@SAX$$QEAUE@@@Z"(ptr %a0) comdat {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UE@@@G@@SAX$$QEAUE@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UE@@@G@@SAXAEAUE@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UE@@@G@@SAXAEAUE@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UE@@@G@@SAX$$QEAUE@@@Z"(ptr %a0) comdat {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UE@@@G@@SAX$$QEAUE@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0E@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 6
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0E@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0F@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UF@@@G@@SAXAEBUF@@@Z"(ptr %a0) comdat {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UF@@@G@@SAXAEBUF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?m@?$Ob@UF@@@@SA$$QEAUF@@XZ"() comdat {
L0:
  ret ptr @"?x@?$Ob@UF@@@@2UF@@A"
}

$"?m@?$Ob@UF@@@@SA$$QEAUF@@XZ" = comdat any

define linkonce_odr dso_local void @"?g@?$O@UF@@@G@@SAX$$QEAUF@@@Z"(ptr %a0) comdat {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?g@?$O@UF@@@G@@SAX$$QEAUF@@@Z" = comdat any

define linkonce_odr dso_local void @"?i@?$O@UF@@@G@@SAX$$QEAUF@@@Z"(ptr %a0) comdat {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?i@?$O@UF@@@G@@SAX$$QEAUF@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UF@@@G@@SAXAEAUF@@@Z"(ptr %a0) comdat {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UF@@@G@@SAXAEAUF@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UF@@@G@@SAXAEBUF@@@Z"(ptr %a0) comdat {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UF@@@G@@SAXAEBUF@@@Z" = comdat any

define linkonce_odr dso_local void @"?j@?$O@UF@@@G@@SAX$$QEAUF@@@Z"(ptr %a0) comdat {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?j@?$O@UF@@@G@@SAX$$QEAUF@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UF@@@G@@SAXAEAUF@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UF@@@G@@SAXAEAUF@@@Z" = comdat any

define linkonce_odr dso_local void @"?k@?$O@UF@@@G@@SAX$$QEAUF@@@Z"(ptr %a0) comdat {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret void
}

$"?k@?$O@UF@@@G@@SAX$$QEAUF@@@Z" = comdat any

@llvm.global_ctors = appending global [10 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?x@?$Ob@UA@@@@2UA@@A@@YAXXZ", ptr @"?x@?$Ob@UA@@@@2UA@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?c@?$Ob@UA@@@@2UA@@B@@YAXXZ", ptr @"?c@?$Ob@UA@@@@2UA@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?x@?$Ob@UD@@@@2UD@@A@@YAXXZ", ptr @"?x@?$Ob@UD@@@@2UD@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?c@?$Ob@UD@@@@2UD@@B@@YAXXZ", ptr @"?c@?$Ob@UD@@@@2UD@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?x@?$Ob@UB@@@@2UB@@A@@YAXXZ", ptr @"?x@?$Ob@UB@@@@2UB@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?c@?$Ob@UB@@@@2UB@@B@@YAXXZ", ptr @"?c@?$Ob@UB@@@@2UB@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?x@?$Ob@UE@@@@2UE@@A@@YAXXZ", ptr @"?x@?$Ob@UE@@@@2UE@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?c@?$Ob@UE@@@@2UE@@B@@YAXXZ", ptr @"?c@?$Ob@UE@@@@2UE@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?x@?$Ob@UF@@@@2UF@@A@@YAXXZ", ptr @"?x@?$Ob@UF@@@@2UF@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?c@?$Ob@UF@@@@2UF@@B@@YAXXZ", ptr @"?c@?$Ob@UF@@@@2UF@@B" }]

@llvm.used = appending global [10 x ptr] [ptr @"?x@?$Ob@UA@@@@2UA@@A", ptr @"?c@?$Ob@UA@@@@2UA@@B", ptr @"?x@?$Ob@UD@@@@2UD@@A", ptr @"?c@?$Ob@UD@@@@2UD@@B", ptr @"?x@?$Ob@UB@@@@2UB@@A", ptr @"?c@?$Ob@UB@@@@2UB@@B", ptr @"?x@?$Ob@UE@@@@2UE@@A", ptr @"?c@?$Ob@UE@@@@2UE@@B", ptr @"?x@?$Ob@UF@@@@2UF@@A", ptr @"?c@?$Ob@UF@@@@2UF@@B"], section "llvm.metadata"

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"B\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"C\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"D\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"E\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"F\00", align 1

@.str.6 = private unnamed_addr constant [17 x i8] c"%d O::g({Q::x})\0A\00", align 1

@.str.7 = private unnamed_addr constant [17 x i8] c"%d O::g({Q::c})\0A\00", align 1

@.str.8 = private unnamed_addr constant [19 x i8] c"%d O::g({Q::m()})\0A\00", align 1

@.str.9 = private unnamed_addr constant [14 x i8] c"%d A({Q::x})\0A\00", align 1

@.str.10 = private unnamed_addr constant [9 x i8] c"plain D\0A\00", align 1

@.str.11 = private unnamed_addr constant [14 x i8] c"%d X({Q::x})\0A\00", align 1

@.str.12 = private unnamed_addr constant [14 x i8] c"%d X({Q::c})\0A\00", align 1

@.str.13 = private unnamed_addr constant [16 x i8] c"%d X({Q::m()})\0A\00", align 1

@.str.14 = private unnamed_addr constant [14 x i8] c"%d X{{Q::x}}\0A\00", align 1

@.str.15 = private unnamed_addr constant [4 x i8] c"%s\0A\00", align 1

@.str.16 = private unnamed_addr constant [16 x i8] c"%d O::g({X()})\0A\00", align 1

@.str.17 = private unnamed_addr constant [17 x i8] c"no O::i({Q::x})\0A\00", align 1

@.str.18 = private unnamed_addr constant [17 x i8] c"no O::i({Q::c})\0A\00", align 1

@.str.19 = private unnamed_addr constant [19 x i8] c"%d O::i({Q::m()})\0A\00", align 1

@.str.20 = private unnamed_addr constant [17 x i8] c"%d O::j({Q::x})\0A\00", align 1

@.str.21 = private unnamed_addr constant [17 x i8] c"%d O::j({Q::c})\0A\00", align 1

@.str.22 = private unnamed_addr constant [19 x i8] c"%d O::j({Q::m()})\0A\00", align 1

@.str.23 = private unnamed_addr constant [17 x i8] c"%d O::k({Q::x})\0A\00", align 1

@.str.24 = private unnamed_addr constant [19 x i8] c"%d O::k({Q::m()})\0A\00", align 1

@.str.25 = private unnamed_addr constant [14 x i8] c"%d X{{Q::c}}\0A\00", align 1

@.str.26 = private unnamed_addr constant [16 x i8] c"%d X{{Q::m()}}\0A\00", align 1

@.str.27 = private unnamed_addr constant [18 x i8] c"%d new X({Q::x})\0A\00", align 1

@.str.28 = private unnamed_addr constant [14 x i8] c"no X{{Q::x}}\0A\00", align 1

@.str.29 = private unnamed_addr constant [14 x i8] c"no X{{Q::c}}\0A\00", align 1

@.str.30 = private unnamed_addr constant [16 x i8] c"no X{{Q::m()}}\0A\00", align 1

define linkonce_odr dso_local void @"??__E?x@?$Ob@UA@@@@2UA@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr @"?x@?$Ob@UA@@@@2UA@@A")
  ret void
}

$"??__E?x@?$Ob@UA@@@@2UA@@A@@YAXXZ" = comdat any

$"?x@?$Ob@UA@@@@2UA@@A" = comdat any

@"?x@?$Ob@UA@@@@2UA@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?c@?$Ob@UA@@@@2UA@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr @"?c@?$Ob@UA@@@@2UA@@B")
  ret void
}

$"??__E?c@?$Ob@UA@@@@2UA@@B@@YAXXZ" = comdat any

$"?c@?$Ob@UA@@@@2UA@@B" = comdat any

@"?c@?$Ob@UA@@@@2UA@@B" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?x@?$Ob@UD@@@@2UD@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?x@?$Ob@UD@@@@2UD@@A")
  ret void
}

$"??__E?x@?$Ob@UD@@@@2UD@@A@@YAXXZ" = comdat any

$"?x@?$Ob@UD@@@@2UD@@A" = comdat any

@"?x@?$Ob@UD@@@@2UD@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?c@?$Ob@UD@@@@2UD@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?c@?$Ob@UD@@@@2UD@@B")
  ret void
}

$"??__E?c@?$Ob@UD@@@@2UD@@B@@YAXXZ" = comdat any

$"?c@?$Ob@UD@@@@2UD@@B" = comdat any

@"?c@?$Ob@UD@@@@2UD@@B" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?x@?$Ob@UB@@@@2UB@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0B@@QEAA@XZ"(ptr @"?x@?$Ob@UB@@@@2UB@@A")
  ret void
}

$"??__E?x@?$Ob@UB@@@@2UB@@A@@YAXXZ" = comdat any

$"?x@?$Ob@UB@@@@2UB@@A" = comdat any

@"?x@?$Ob@UB@@@@2UB@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?c@?$Ob@UB@@@@2UB@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0B@@QEAA@XZ"(ptr @"?c@?$Ob@UB@@@@2UB@@B")
  ret void
}

$"??__E?c@?$Ob@UB@@@@2UB@@B@@YAXXZ" = comdat any

$"?c@?$Ob@UB@@@@2UB@@B" = comdat any

@"?c@?$Ob@UB@@@@2UB@@B" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?x@?$Ob@UC@@@@2UC@@A" = comdat any

@"?x@?$Ob@UC@@@@2UC@@A" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?c@?$Ob@UC@@@@2UC@@B" = comdat any

@"?c@?$Ob@UC@@@@2UC@@B" = linkonce_odr dso_local constant [4 x i8] c"\00\00\00\00", comdat, align 4

define linkonce_odr dso_local void @"??__E?x@?$Ob@UE@@@@2UE@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0E@@QEAA@XZ"(ptr @"?x@?$Ob@UE@@@@2UE@@A")
  ret void
}

$"??__E?x@?$Ob@UE@@@@2UE@@A@@YAXXZ" = comdat any

$"?x@?$Ob@UE@@@@2UE@@A" = comdat any

@"?x@?$Ob@UE@@@@2UE@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?c@?$Ob@UE@@@@2UE@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0E@@QEAA@XZ"(ptr @"?c@?$Ob@UE@@@@2UE@@B")
  ret void
}

$"??__E?c@?$Ob@UE@@@@2UE@@B@@YAXXZ" = comdat any

$"?c@?$Ob@UE@@@@2UE@@B" = comdat any

@"?c@?$Ob@UE@@@@2UE@@B" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?x@?$Ob@UF@@@@2UF@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0F@@QEAA@XZ"(ptr @"?x@?$Ob@UF@@@@2UF@@A")
  ret void
}

$"??__E?x@?$Ob@UF@@@@2UF@@A@@YAXXZ" = comdat any

$"?x@?$Ob@UF@@@@2UF@@A" = comdat any

@"?x@?$Ob@UF@@@@2UF@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

define linkonce_odr dso_local void @"??__E?c@?$Ob@UF@@@@2UF@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0F@@QEAA@XZ"(ptr @"?c@?$Ob@UF@@@@2UF@@B")
  ret void
}

$"??__E?c@?$Ob@UF@@@@2UF@@B@@YAXXZ" = comdat any

$"?c@?$Ob@UF@@@@2UF@@B" = comdat any

@"?c@?$Ob@UF@@@@2UF@@B" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

