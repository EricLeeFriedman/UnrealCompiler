target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?made@n0@@3HA" = dso_local global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0A@n1@@QEAA@XZ"(ptr @"?g@n1@@3UB@1@A")
  ret void
}

@"?g@n1@@3UB@1@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  call void @"??$p@U?$B@UA@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$B@UA1@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$B@UA2@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$B@VA3@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$B@UA4@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$B@UA5@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$B@UA6@n0@@@n0@@@n0@@YAXXZ"()
  %t0 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  call void @"??$p@U?$C@UA@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$C@UA1@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$C@UA2@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$C@VA3@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$C@UA4@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$C@UA5@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$C@UA6@n0@@@n0@@@n0@@YAXXZ"()
  %t1 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  call void @"??$p@U?$D@UA@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$D@UA1@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$D@UA2@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$D@VA3@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$D@UA4@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$D@UA6@n0@@@n0@@@n0@@YAXXZ"()
  %t2 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  call void @"??$p@U?$E@UA@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$E@UA1@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$E@UA2@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$E@UA4@n0@@@n0@@@n0@@YAXXZ"()
  %t3 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  call void @"??$p@UF@n0@@@n0@@YAXXZ"()
  call void @"??$p@UG@n0@@@n0@@YAXXZ"()
  call void @"??$p@UH@n0@@@n0@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v144 = alloca [4 x i8], align 4
  %v145 = alloca [4 x i8], align 4
  %v146 = alloca ptr, align 8
  %v147 = alloca [4 x i8], align 4
  %v148 = alloca [12 x i8], align 4
  %v149 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0A@n1@@QEAA@XZ"(ptr %v144)
  %t1 = call ptr @"??0A@n1@@QEAA@XZ"(ptr %v145)
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t3 = call ptr @"??0A@n1@@QEAA@XZ"(ptr %t2)
  store ptr %t2, ptr %v146, align 8
  %t4 = call ptr @"??0A@n1@@QEAA@XZ"(ptr %v147)
  %t5 = call ptr @"??0A@n1@@QEAA@XZ"(ptr %v148)
  %t6 = getelementptr inbounds i8, ptr %v148, i64 4
  %t7 = call ptr @"??0A@n1@@QEAA@XZ"(ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %v148, i64 8
  store i32 1, ptr %t8, align 4
  %t9 = call ptr @"??0A@n1@@QEAA@XZ"(ptr %v149)
  %t10 = load i32, ptr @"?g@n1@@3UB@1@A", align 4
  %t11 = load i32, ptr %v149, align 4
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v148, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = load i32, ptr %v147, align 4
  %t17 = load ptr, ptr %v146, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = load i32, ptr %v145, align 4
  %t20 = load i32, ptr %v144, align 4
  %t21 = call i32 @"??$printf@HHHHHHH@n1@@YAHPEBDHHHHHHH@Z"(ptr @.str.1, i32 %t20, i32 %t19, i32 %t18, i32 %t16, i32 %t15, i32 %t11, i32 %t10)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v151 = alloca i32, align 4
  store i32 7, ptr %v151, align 4
  %t0 = load i32, ptr %v151, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v151, align 4
  %t4 = load i32, ptr %v151, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v151, align 4
  %t8 = load i32, ptr %v151, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v151, align 4
  %t12 = load i32, ptr %v151, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v151, align 4
  %t16 = load i32, ptr %v151, align 4
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0A@n1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@n1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$B@UA@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$B@UA@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  store ptr %t2, ptr %v109, align 8
  %t3 = load i32, ptr @"?made@n0@@3HA", align 4
  %t4 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t3)
  ret void
}

$"??$p@U?$B@UA@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$B@UA1@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$B@UA1@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %v108)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %t3)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$B@UA1@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$B@UA2@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$B@UA2@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A2@n0@@QEAA@H@Z"(ptr %v108, i32 0)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A2@n0@@QEAA@H@Z"(ptr %t3, i32 0)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$B@UA2@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$B@VA3@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$B@VA3@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A3@n0@@IEAA@XZ"(ptr %v108)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A3@n0@@IEAA@XZ"(ptr %t3)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$B@VA3@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$B@UA4@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$B@UA4@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  store i32 3, ptr %v108, align 4
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  store i32 3, ptr %t2, align 4
  store ptr %t2, ptr %v109, align 8
  %t3 = load i32, ptr @"?made@n0@@3HA", align 4
  %t4 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t3)
  ret void
}

$"??$p@U?$B@UA4@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$B@UA5@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$q@U?$B@UA5@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  ret void
}

$"??$p@U?$B@UA5@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$B@UA6@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$B@UA6@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??$?0$$V@A6@n0@@QEAA@XZ"(ptr %v108)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??$?0$$V@A6@n0@@QEAA@XZ"(ptr %t3)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$B@UA6@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v18, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n0@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$p@U?$C@UA@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$C@UA@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  store ptr %t2, ptr %v109, align 8
  %t3 = load i32, ptr @"?made@n0@@3HA", align 4
  %t4 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t3)
  ret void
}

$"??$p@U?$C@UA@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$C@UA1@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$C@UA1@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %v108)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %t3)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$C@UA1@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$C@UA2@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$C@UA2@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A2@n0@@QEAA@H@Z"(ptr %v108, i32 0)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A2@n0@@QEAA@H@Z"(ptr %t3, i32 0)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$C@UA2@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$C@VA3@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$C@VA3@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A3@n0@@IEAA@XZ"(ptr %v108)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A3@n0@@IEAA@XZ"(ptr %t3)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$C@VA3@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$C@UA4@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$C@UA4@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  store i32 3, ptr %v108, align 4
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  store i32 3, ptr %t2, align 4
  store ptr %t2, ptr %v109, align 8
  %t3 = load i32, ptr @"?made@n0@@3HA", align 4
  %t4 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t3)
  ret void
}

$"??$p@U?$C@UA4@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$C@UA5@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$q@U?$C@UA5@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  ret void
}

$"??$p@U?$C@UA5@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$C@UA6@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$C@UA6@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??$?0$$V@A6@n0@@QEAA@XZ"(ptr %v108)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??$?0$$V@A6@n0@@QEAA@XZ"(ptr %t3)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$C@UA6@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$D@UA@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$D@UA@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  store i32 4, ptr %v108, align 4
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  store i32 4, ptr %t2, align 4
  store ptr %t2, ptr %v109, align 8
  %t3 = load i32, ptr @"?made@n0@@3HA", align 4
  %t4 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t3)
  ret void
}

$"??$p@U?$D@UA@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$D@UA1@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$D@UA1@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %v108)
  store i32 4, ptr %v108, align 4
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t4 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %t3)
  store i32 4, ptr %t3, align 4
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$D@UA1@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$D@UA2@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$D@UA2@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A2@n0@@QEAA@H@Z"(ptr %v108, i32 0)
  store i32 4, ptr %v108, align 4
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t4 = call ptr @"??0A2@n0@@QEAA@H@Z"(ptr %t3, i32 0)
  store i32 4, ptr %t3, align 4
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$D@UA2@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$D@VA3@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$D@VA3@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A3@n0@@IEAA@XZ"(ptr %v108)
  store i32 4, ptr %v108, align 4
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t4 = call ptr @"??0A3@n0@@IEAA@XZ"(ptr %t3)
  store i32 4, ptr %t3, align 4
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$D@VA3@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$D@UA4@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [8 x i8], align 4
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$D@UA4@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  store i32 3, ptr %v108, align 4
  %t2 = getelementptr inbounds i8, ptr %v108, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 4, ptr %t4, align 4
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$D@UA4@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$D@UA6@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$D@UA6@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??$?0$$V@A6@n0@@QEAA@XZ"(ptr %v108)
  store i32 4, ptr %v108, align 4
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t4 = call ptr @"??$?0$$V@A6@n0@@QEAA@XZ"(ptr %t3)
  store i32 4, ptr %t3, align 4
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$D@UA6@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$E@UA@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$E@UA@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  store ptr %t2, ptr %v109, align 8
  %t3 = load i32, ptr @"?made@n0@@3HA", align 4
  %t4 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t3)
  ret void
}

$"??$p@U?$E@UA@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$E@UA1@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$E@UA1@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %v108)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %t3)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$E@UA1@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$E@UA2@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$E@UA2@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A2@n0@@QEAA@H@Z"(ptr %v108, i32 0)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A2@n0@@QEAA@H@Z"(ptr %t3, i32 0)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@U?$E@UA2@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$E@UA4@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@U?$E@UA4@n0@@@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  store i32 3, ptr %v108, align 4
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  store i32 3, ptr %t2, align 4
  store ptr %t2, ptr %v109, align 8
  %t3 = load i32, ptr @"?made@n0@@3HA", align 4
  %t4 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t3)
  ret void
}

$"??$p@U?$E@UA4@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@UF@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  store ptr %t2, ptr %v109, align 8
  %t3 = load i32, ptr @"?made@n0@@3HA", align 4
  %t4 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t3)
  ret void
}

$"??$p@UF@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UG@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@UG@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %v108)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A1@n0@@QEAA@XZ"(ptr %t3)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@UG@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UH@n0@@@n0@@YAXXZ"() comdat {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca ptr, align 8
  %t0 = call i32 @"??$q@UH@n0@@@n0@@YAHXZ"()
  %t1 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t0)
  store i32 0, ptr @"?made@n0@@3HA", align 4
  %t2 = call ptr @"??0A3@n0@@IEAA@XZ"(ptr %v108)
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 1)
  %t4 = call ptr @"??0A3@n0@@IEAA@XZ"(ptr %t3)
  store ptr %t3, ptr %v109, align 8
  %t5 = load i32, ptr @"?made@n0@@3HA", align 4
  %t6 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.3, i32 %t5)
  ret void
}

$"??$p@UH@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHHHH@n1@@YAHPEBDHHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6, i32 %a7) comdat {
L0:
  %v118 = alloca ptr, align 8
  %v153 = alloca i32, align 4
  %v154 = alloca i32, align 4
  %v155 = alloca i32, align 4
  %v156 = alloca i32, align 4
  %v157 = alloca i32, align 4
  %v158 = alloca i32, align 4
  %v159 = alloca i32, align 4
  store ptr %a0, ptr %v118, align 8
  store i32 %a1, ptr %v153, align 4
  store i32 %a2, ptr %v154, align 4
  store i32 %a3, ptr %v155, align 4
  store i32 %a4, ptr %v156, align 4
  store i32 %a5, ptr %v157, align 4
  store i32 %a6, ptr %v158, align 4
  store i32 %a7, ptr %v159, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v118, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v118, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v118, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v153, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v154, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v155, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v156, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v157, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v158, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t13)
  %t14 = load i32, ptr %v159, align 4
  call void @"?say@n1@@YAXH@Z"(i32 %t14)
  ret i32 0
}

$"??$printf@HHHHHHH@n1@@YAHPEBDHHHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$B@UA@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$B@UA@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v153 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v153, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v18, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v153, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n0@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$B@UA1@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$B@UA1@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A1@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@n0@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@n0@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A1@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$B@UA2@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$B@UA2@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A2@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@n0@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@n0@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A2@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$B@VA3@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$B@VA3@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A3@n0@@IEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@n0@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@n0@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A3@n0@@IEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$B@UA4@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$B@UA4@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$B@UA5@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$B@UA5@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$B@UA6@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$B@UA6@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$V@A6@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@n0@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@n0@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0$$V@A6@n0@@QEAA@XZ" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v15, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$q@U?$C@UA@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$C@UA@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$C@UA1@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$C@UA1@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$C@UA2@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$C@UA2@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$C@VA3@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$C@VA3@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$C@UA4@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$C@UA4@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$C@UA5@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$C@UA5@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$C@UA6@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$C@UA6@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$D@UA@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$D@UA@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$D@UA1@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$D@UA1@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$D@UA2@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$D@UA2@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$D@VA3@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$D@VA3@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$D@UA4@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$D@UA4@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$D@UA6@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$D@UA6@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$E@UA@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$E@UA@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$E@UA1@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$E@UA1@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$E@UA2@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$E@UA2@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$E@UA4@n0@@@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@U?$E@UA4@n0@@@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@UF@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@UF@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@UG@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@UG@n0@@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@UH@n0@@@n0@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$q@UH@n0@@@n0@@YAHXZ" = comdat any

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v115 = alloca i32, align 4
  store i32 %a0, ptr %v115, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v115, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.1 = private unnamed_addr constant [21 x i8] c"%d %d %d %d %d %d %d\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"m%d \00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

