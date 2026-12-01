Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1302C606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 11:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IpzQ/2m3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYM4S-000510-9H; Tue, 01 Dec 2026 06:30:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3w-0004eS-EY
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 06:30:20 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3o-0000N1-M1
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 06:30:20 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so8395309f8f.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 03:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124610; x=1796729410; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eU7RzUmiPFHoA3aTQIynLI0QFxMVsI0TArE5qrIIku8=;
 b=IpzQ/2m3kyF7cd0EJThvN/iFd9rZY18WgMKw0RGBOHdyytIfKZWwRdVrjdtYwLNIFs
 yJe/D8QkXu1IYz7UKcWXM8b95wy8gdKHGtPsBxIasF8VCg6xirL77xNV3VD71Ef7nCIW
 Zv9Z49D+f9qPTL/Al442fCfdjYQm2ozpfi/X7ei2XEhV2H4nzqDRVGzxw98fu3tPk2AA
 kpgnlzmC+AiGihnVjc7Z+zmG6pmhE8I7EFnrqAoKE9UbnzaTYQl9pdVEjYY9rM8aFbMI
 Jz0V+DDcBSLWynkqHYc9sDnFjRb7NqR0e16zEi20Y2aZ2b+i2h5piVdZITKI1nSa9iXl
 4wGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124610; x=1796729410;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eU7RzUmiPFHoA3aTQIynLI0QFxMVsI0TArE5qrIIku8=;
 b=FS/5oCl6P10XPYigPPC+hbfkuQKqvTJfm+iC2NOO1Y4BijWi/nhHykbIyMawPtGw+p
 WzhsevEixhNXAAYAcZI2rsajxarmKiV6EIONgcWeMkiJNSXURKI1a0MSO826zvxtteby
 w7iPRjtIuhprP+4yFbhTBzqRETzUKUm1+o3pwjr8fTA0ehKGnPTj97mv7t9VmVE7U6vf
 wBQGC1+lKOTsW8B0wGArX19w3G7fcFeHplJFYDD+brWpXxnalUM6PDQ0JD/MSIXuuQlW
 BqLaNOTXZLeKFy2DmbXrTvetD+4aJBR8EJJPa6dUYa5qVvIKBdfldVKNTuLKtC2q5kUH
 IVRA==
X-Forwarded-Encrypted: i=1;
 AL+hErFK10AaodJ5Zz6h1ik1Im3zwvH3wZC/+eqQP4rBIDE9yshxESbZIFqL5WIMBGE1dtTlfBruYF+//JQe@nongnu.org
X-Gm-Message-State: APuU4Z8osyW7jJzEnE4SKb1Nl+5jMqjwKyA5h3jbq4eGmZjPgqyC0KT0
 JondiiGXNiekUpoRw+LpY9KsnCu21rQwlk0iKF6g+MWwfQufVv38P9uvXTUR1AlHl38=
X-Gm-Gg: AZFdTZfuVotiXHP6N6QmjDtkqbNgE9vxB/tCdDVQkPvEhziMn3G1EnyZ/gjOE5J2tP/
 prWstHVET2dM5Q/jHnK4blV35Bmlfrt1mTZY5sYJbdSz3EQTlCc0UtycQd5cpWpNmwjFJc091w7
 rX0QNLVVgpyMjpIg4rSxWqsw3pAun6EEwf6cW36F4+vW9MIgcTyvS3cRf1CU8EJOg2Vpi077rhe
 B28IaOd52/ZK2QiNVST52DybTB1YnINMPVmA5wEiWQ6pg9GmUnHxDa8tSGIIn63flx6Jz3WZxXI
 QpIdz0Bj6DfWGENDXuAt/kNxKqry87cyhkipmoqwwW9oSVtJp5Lwcm478XUrGDnYOdl/P14x0Pa
 36kKESKcc+2/b9rzHp7KJNF8Dq+cBLqalUkboTqJttcq3Gm5D97u0Mk7vEwcRYcpMtTy+Y/iRDK
 K+/AbaC3FKr86PWwiiCl5+zCJdRGXRIUKKD173NiZRiRmo15Loq/iQuateJNeYILEQKx8yw+YbC
 xw+cUjHGQy+0o6zV0lgKMRcaZILzKj3qlIPtTo99mHrO72kE5DIdOkmIpswMOtGOWvFqufgy/4A
 5MYj18elcHifpw==
X-Received: by 2002:a5d:64c9:0:b0:491:92e5:b5c2 with SMTP id
 ffacd0b85a97d-4abb1baaaa5mr73550726f8f.15.1796124610395; 
 Tue, 01 Dec 2026 03:30:10 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2e6dsm67629552f8f.6.2026.12.01.03.30.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:30:09 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 1433E5FAE4;
 Tue, 01 Dec 2026 11:30:06 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
Subject: [PATCH v2 5/6] fpu: promote force_soft_fma to force_soft_float
Date: Tue,  1 Dec 2026 11:30:03 +0000
Message-ID: <20261201113005.394788-6-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113005.394788-1-alex.bennee@linaro.org>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-riscv@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-riscv.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-riscv>
List-Post: <mailto:qemu-riscv@nongnu.org>
List-Help: <mailto:qemu-riscv-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-riscv>,
 <mailto:qemu-riscv-request@nongnu.org?subject=subscribe>
Sender: qemu-riscv-bounces+qemu-riscv=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rather than only tweaking fma allow any hardfloat test failure in init
to force back the softfloat path. This is going to be used for
testing.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 include/fpu/softfloat.h |  6 ++++++
 fpu/softfloat.c         | 18 +++++-------------
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/include/fpu/softfloat.h b/include/fpu/softfloat.h
index d48fc6b0437..f702ae88b2e 100644
--- a/include/fpu/softfloat.h
+++ b/include/fpu/softfloat.h
@@ -1401,4 +1401,10 @@ MINMAX_2(float128)
 #undef MINMAX_1
 #undef MINMAX_2
 
+/*
+ * When set to true, disable hardfloat optimizations and force all FP operations
+ * to use the software emulation routines.
+ */
+extern bool force_soft_float;
+
 #endif /* SOFTFLOAT_H */
diff --git a/fpu/softfloat.c b/fpu/softfloat.c
index 4531de5e6cf..febc16bd904 100644
--- a/fpu/softfloat.c
+++ b/fpu/softfloat.c
@@ -228,9 +228,11 @@ GEN_INPUT_FLUSH3(float64_input_flush3, float64)
 # define QEMU_SOFTFLOAT_ATTR QEMU_FLATTEN __attribute__((noinline))
 #endif
 
+bool force_soft_float;
+
 static inline bool can_use_fpu(const float_status *s)
 {
-    if (QEMU_NO_HARDFLOAT) {
+    if (QEMU_NO_HARDFLOAT || unlikely(force_soft_float)) {
         return false;
     }
     return likely(s->float_exception_flags & float_flag_inexact &&
@@ -1984,8 +1986,6 @@ float64_muladd_scalbn(float64 a, float64 b, float64 c,
     return pack_raw64(&pr, &float64_params);
 }
 
-static bool force_soft_fma;
-
 float32 QEMU_FLATTEN
 float32_muladd(float32 xa, float32 xb, float32 xc, int flags, float_status *s)
 {
@@ -2007,10 +2007,6 @@ float32_muladd(float32 xa, float32 xb, float32 xc, int flags, float_status *s)
         goto soft;
     }
 
-    if (unlikely(force_soft_fma)) {
-        goto soft;
-    }
-
     /*
      * When (a || b) == 0, there's no need to check for under/over flow,
      * since we know the addend is (normal || 0) and the product is 0.
@@ -2075,10 +2071,6 @@ float64_muladd(float64 xa, float64 xb, float64 xc, int flags, float_status *s)
         goto soft;
     }
 
-    if (unlikely(force_soft_fma)) {
-        goto soft;
-    }
-
     /*
      * When (a || b) == 0, there's no need to check for under/over flow,
      * since we know the addend is (normal || 0) and the product is 0.
@@ -5159,7 +5151,7 @@ static void __attribute__((constructor)) softfloat_init(void)
     uc.s = 0x0020000000000000ULL;
     ur.h = fma(ua.h, ub.h, uc.h);
     if (ur.s != 0x0020000000000001ULL) {
-        force_soft_fma = true;
+        force_soft_float = true;
     }
 
     /*
@@ -5169,6 +5161,6 @@ static void __attribute__((constructor)) softfloat_init(void)
      *   https://sourceforge.net/p/mingw-w64/bugs/848/
      */
     if (fmaf(FLT_MAX, 2.0f, -FLT_MAX) != FLT_MAX) {
-        force_soft_fma = true;
+        force_soft_float = true;
     }
 }
-- 
2.47.3


