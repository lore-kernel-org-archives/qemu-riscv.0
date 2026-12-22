Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D65606A333
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OPubo3NL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxdo-0002Un-Tq; Tue, 22 Dec 2026 06:02:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdF-00027l-My
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:20 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdB-00051l-0Q
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:13 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-33fb4680717so1655487eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937315; x=1798542115; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kYhLEDAuKzWLbbBGa1zkrif+0gq/EdjdaaXehm1D5fM=;
 b=OPubo3NLtMh+AeBGk3QtxbIs7l/bwPPs5x/p787pDML1AHXRjq/cd6VV16D63P4FUT
 xV8d5qFZwJvcZH/o5hnQr3zldl+IcjgWYAIqgr2MWbYsdXAoTbzig4MAD580K6RZIqpM
 ehaQN23UOxvPQYeNLRXiaRiodWIEW+BM2OIZFJZ406//3q04G7A3pa/eP3qAKg3uVS6A
 x44FIhLPJNNDgtBSoh8ztuJ6mE/5IPfW+BC5RqA86fDvZNxl6ihE9klvXfBk1cZWqiCs
 +uKZHL/L596qySB/0VDDfbmfen1HOziSFEk++6ksJ6q3soqHa/QeJRAq222yLpg2gYt1
 s0ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937315; x=1798542115;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kYhLEDAuKzWLbbBGa1zkrif+0gq/EdjdaaXehm1D5fM=;
 b=tNy5NB7jusogInSrrs8B207bulBDADjk9yrG3ylddfmoyhDLwxA/uyel44F7NaO36B
 rOAFUWxezE0VGqZV/cBCGnloPPONWWAIr+scWLv19ooI22+QbbOiZaxSkKhE+vLJjo5v
 VKrqOYqtLqLYOoZ5gspduwsPM/G+NH3E9H7ivR5X6Wfs7bUQbxjKtaFOCRPWQPaVgkF8
 b3HCggqbRqKzskHeMnHdFXcMvZXNvhD7KXDmM+R9WE+MO6SQb4VsK/aapLtNImOwbhqj
 8KDo6lCptYoxb+A1kIPoE0JzGJwWCOfMa8pP+6YoQLr1trnZAXlIVYBIwnZtYXiW20di
 g4hg==
X-Forwarded-Encrypted: i=1;
 AL+hErGomZzDIE+qn9s2Y8h54gFioaFv4AEyuTiNZLopaMO7RUKYW/Hzb0JCZ87z/dLUIh5hsHTqsEWIFyxi@nongnu.org
X-Gm-Message-State: AB4q+uHyobOqRpzQlOd3yy5irltjXb6bkkTOzgPMc7u4cnIGBv6wqMOW
 Lsb8s0nVZ9uG8prI5KwMFPd73N2sCyHUSwi/r1xcmQ6vvysvAjTuPCK5etx4IA1j4Ns=
X-Gm-Gg: AZFdTZdki/YIC/SukpojRxv4LeGs6CBfCm1aMcaL2Sx3d533Ehf5WG3XX8+Vj+kkPm4
 AcSvg6fqgZQMjj/O9/ckd4e4CoJIKLcJ1LVDwtrl96gsNQsOfeq6/SHEmr7OG/+K48iXvN6vlvN
 Pew3pkRSrDiwNcZIwZRC9xyyMIfNQu29CF7PvuaM7JHb4uYrXzcia0KhNFmiDHVcdEqsbS6rEHV
 mU1pYe3H2wcfO2JwYCOQa3C1UsViwNZQruWVdXB+EyBALvTYZ9sKOqbzv0f7JU6FwkJvGD9e0S8
 wjqkosrqRkOoEtdgyP2eW08b4NGM3XUQNh46h3N6/kGr0dGcQOsYWjZM5Q+yQOsbHF0HFpRfcaJ
 XixTNzrOfJURNUdhn9v8EFDL5LKKjvo5oATgOhb05ao3wukUqZHknZ0SP/x6FEf+zgfr05z7msS
 kvkfDZhvBP8L8LRdf/1tHxdaanYTR/51Sk66rYWgcUUCv1RY0gf/Q1WhWUqm3BA1lQbjCMEguHX
 PD/QrOIMiqFpmZTjwsKXRBdn/CP9fICj1150iGNgoI1C6AZLx0Mda8vehBLrx3fC3/pBQ1Mr7DH
 dtusGpmWiTFg4XSF26im8n/5cr6POUt4R7jd3pDpA5TCl4xPgWCqBtA=
X-Received: by 2002:a05:693c:2d8a:b0:38a:c23c:300b with SMTP id
 5a478bee46e88-38b27aa673amr2284939eec.24.1797937314560; 
 Tue, 22 Dec 2026 03:01:54 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.01.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:01:54 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 03/52] exec/breakpoint: Merge watchpoint.h
Date: Tue, 22 Dec 2026 22:00:46 +1100
Message-ID: <20261222110135.3769238-4-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132b.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the contents of watchpoint.h into breakpoint.h.
Adjust all users of exec/watchpoint.h.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/breakpoint.h           |  7 +++++++
 include/exec/watchpoint.h           | 20 --------------------
 accel/tcg/tcg-accel-ops.c           |  2 +-
 accel/tcg/user-exec-stub.c          |  2 +-
 system/watchpoint.c                 |  2 +-
 target/arm/debug_helper.c           |  2 +-
 target/arm/tcg/debug.c              |  2 +-
 target/i386/cpu.c                   |  2 +-
 target/i386/machine.c               |  2 +-
 target/i386/tcg/system/bpt_helper.c |  2 +-
 target/ppc/cpu.c                    |  2 +-
 target/ppc/cpu_init.c               |  2 +-
 target/riscv/tcg/debug.c            |  2 +-
 target/s390x/helper.c               |  1 -
 target/s390x/tcg/debug.c            |  1 -
 target/xtensa/dbg_helper.c          |  2 +-
 16 files changed, 19 insertions(+), 34 deletions(-)
 delete mode 100644 include/exec/watchpoint.h

diff --git a/include/exec/breakpoint.h b/include/exec/breakpoint.h
index e6aa630d17..c886f3afb7 100644
--- a/include/exec/breakpoint.h
+++ b/include/exec/breakpoint.h
@@ -50,4 +50,11 @@ void cpu_breakpoint_remove_by_ref(CPUState *cpu, CPUBreakpoint *breakpoint);
 void cpu_breakpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
 bool cpu_breakpoint_test(CPUState *cpu, vaddr pc, BreakpointFlags mask);
 
+int cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
+                          BreakpointFlags flags, CPUWatchpoint **watchpoint);
+int cpu_watchpoint_remove(CPUState *cpu, vaddr addr,
+                          vaddr len, BreakpointFlags flags);
+void cpu_watchpoint_remove_by_ref(CPUState *cpu, CPUWatchpoint *watchpoint);
+void cpu_watchpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
+
 #endif
diff --git a/include/exec/watchpoint.h b/include/exec/watchpoint.h
deleted file mode 100644
index a09daf47f1..0000000000
--- a/include/exec/watchpoint.h
+++ /dev/null
@@ -1,20 +0,0 @@
-/*
- * CPU watchpoints
- *
- * Copyright (c) 2012 SUSE LINUX Products GmbH
- * SPDX-License-Identifier: LGPL-2.1-or-later
- */
-
-#ifndef EXEC_WATCHPOINT_H
-#define EXEC_WATCHPOINT_H
-
-#include "exec/breakpoint.h"
-
-int cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
-                          BreakpointFlags flags, CPUWatchpoint **watchpoint);
-int cpu_watchpoint_remove(CPUState *cpu, vaddr addr,
-                          vaddr len, BreakpointFlags flags);
-void cpu_watchpoint_remove_by_ref(CPUState *cpu, CPUWatchpoint *watchpoint);
-void cpu_watchpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
-
-#endif /* EXEC_WATCHPOINT_H */
diff --git a/accel/tcg/tcg-accel-ops.c b/accel/tcg/tcg-accel-ops.c
index 9ab216bf46..f952a7e289 100644
--- a/accel/tcg/tcg-accel-ops.c
+++ b/accel/tcg/tcg-accel-ops.c
@@ -39,7 +39,7 @@
 #include "exec/hwaddr.h"
 #include "exec/tb-flush.h"
 #include "exec/translation-block.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "gdbstub/enums.h"
 
 #include "hw/core/cpu.h"
diff --git a/accel/tcg/user-exec-stub.c b/accel/tcg/user-exec-stub.c
index a10ff03922..973bdbcd7a 100644
--- a/accel/tcg/user-exec-stub.c
+++ b/accel/tcg/user-exec-stub.c
@@ -2,7 +2,7 @@
 #include "hw/core/cpu.h"
 #include "accel/tcg/cpu-ops.h"
 #include "exec/replay-core.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "internal-common.h"
 
 void cpu_resume(CPUState *cpu)
diff --git a/system/watchpoint.c b/system/watchpoint.c
index 3785ffff46..67e4560e78 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -21,7 +21,7 @@
 #include "qemu/error-report.h"
 #include "exec/cputlb.h"
 #include "exec/target_page.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "hw/core/cpu.h"
 
 /* Add a watchpoint.  */
diff --git a/target/arm/debug_helper.c b/target/arm/debug_helper.c
index 8477ca5def..2c3a56c7d5 100644
--- a/target/arm/debug_helper.c
+++ b/target/arm/debug_helper.c
@@ -11,7 +11,7 @@
 #include "internals.h"
 #include "cpu-features.h"
 #include "cpregs.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "system/tcg.h"
 
 /*
diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index 7171501d40..f245d5b072 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -12,7 +12,7 @@
 #include "internals.h"
 #include "cpu-features.h"
 #include "cpregs.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "system/tcg.h"
 
 /* Return the Exception Level targeted by debug exceptions. */
diff --git a/target/i386/cpu.c b/target/i386/cpu.c
index ae1ee69b5c..d312ac61ec 100644
--- a/target/i386/cpu.c
+++ b/target/i386/cpu.c
@@ -41,7 +41,7 @@
 #include "standard-headers/asm-x86/kvm_para.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/i386/topology.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #ifndef CONFIG_USER_ONLY
 #include "confidential-guest.h"
 #include "monitor/hmp.h"
diff --git a/target/i386/machine.c b/target/i386/machine.c
index 72eefb6087..42092a0f36 100644
--- a/target/i386/machine.c
+++ b/target/i386/machine.c
@@ -7,7 +7,7 @@
 #include "hw/i386/x86.h"
 #include "kvm/kvm_i386.h"
 #include "hw/xen/xen.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "system/kvm.h"
 #include "system/kvm_xen.h"
 #include "system/mshv.h"
diff --git a/target/i386/tcg/system/bpt_helper.c b/target/i386/tcg/system/bpt_helper.c
index 5ea229d3b3..caab5c9db5 100644
--- a/target/i386/tcg/system/bpt_helper.c
+++ b/target/i386/tcg/system/bpt_helper.c
@@ -21,7 +21,7 @@
 #include "accel/tcg/cpu-loop.h"
 #include "cpu.h"
 #include "exec/helper-proto.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "tcg/helper-tcg.h"
 
 
diff --git a/target/ppc/cpu.c b/target/ppc/cpu.c
index 36e1209119..7ff352b11b 100644
--- a/target/ppc/cpu.c
+++ b/target/ppc/cpu.c
@@ -22,7 +22,7 @@
 #include "cpu-models.h"
 #include "cpu-qom.h"
 #include "exec/log.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "fpu/softfloat-helpers.h"
 #include "mmu-hash64.h"
 #include "helper_regs.h"
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 7f3036d903..1b1f674b6e 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -41,7 +41,7 @@
 #include "disas/capstone.h"
 #include "fpu/softfloat.h"
 #include "exec/page-protection.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "helper_regs.h"
 #include "internal.h"
 #include "spr_common.h"
diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 60f32d5bfa..d2ba73252b 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -31,7 +31,7 @@
 #include "target/riscv/tcg/debug.h"
 #include "trace.h"
 #include "exec/helper-proto.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "system/cpu-timers.h"
 #include "exec/icount.h"
 #include "accel/tcg/cpu-loop.h"
diff --git a/target/s390x/helper.c b/target/s390x/helper.c
index 1a2658eaf9..dabf8571cd 100644
--- a/target/s390x/helper.c
+++ b/target/s390x/helper.c
@@ -27,7 +27,6 @@
 #include "system/memory.h"
 #include "system/runstate.h"
 #include "exec/target_page.h"
-#include "exec/watchpoint.h"
 
 void s390x_tod_timer(void *opaque)
 {
diff --git a/target/s390x/tcg/debug.c b/target/s390x/tcg/debug.c
index d10e9ed892..7a838775ec 100644
--- a/target/s390x/tcg/debug.c
+++ b/target/s390x/tcg/debug.c
@@ -6,7 +6,6 @@
 
 #include "qemu/osdep.h"
 #include "exec/breakpoint.h"
-#include "exec/watchpoint.h"
 #include "accel/tcg/cpu-loop.h"
 #include "target/s390x/cpu.h"
 #include "target/s390x/s390x-internal.h"
diff --git a/target/xtensa/dbg_helper.c b/target/xtensa/dbg_helper.c
index 990012f60e..e180096b42 100644
--- a/target/xtensa/dbg_helper.c
+++ b/target/xtensa/dbg_helper.c
@@ -30,7 +30,7 @@
 #include "cpu.h"
 #include "exec/helper-proto.h"
 #include "qemu/host-utils.h"
-#include "exec/watchpoint.h"
+#include "exec/breakpoint.h"
 #include "system/address-spaces.h"
 
 void HELPER(wsr_ibreakenable)(CPUXtensaState *env, uint32_t v)
-- 
2.53.0


