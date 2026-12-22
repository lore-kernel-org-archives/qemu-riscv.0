Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2464606A334
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X/3cZlJ7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxdu-0002pA-RS; Tue, 22 Dec 2026 06:02:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdN-00028x-JW
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:27 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdB-0005gL-7f
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:17 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-33fb4680717so1655737eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937323; x=1798542123; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=80y5PTjWhpH38x/tPP8zCp9Uzv/6MiqbXaxip8fLDyg=;
 b=X/3cZlJ7+UOFELE/OUkGqtgRhGElAzmnxQtM8Snc88v3WJtxN0bpsQXIPYPZkPVYEW
 GCjko+t8bt4obYQjczSeTllyIkQ3E/3S5ZyasNVlYEotbb1FV8GXNTC2H9HcMBlUUvAD
 /gXooOzzWQa+8t6AvmpWKWN/2CDeOubvZ1b0T/eMOboOoN9X3VZbu7XtLDq1C4wFpd6k
 c6WRw3QEcNXmwxTVsA3M+whpgRRCC9AKoX84P5Vhoc2AAnHCvZfu56GfIpTqNYAHnN7z
 8PUirGTm6hSg90thmFIbmqeqZpVbbi6+l7BmrIbd09A3Rnnavm70ePgn4DI8b0WSGK65
 QIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937323; x=1798542123;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=80y5PTjWhpH38x/tPP8zCp9Uzv/6MiqbXaxip8fLDyg=;
 b=qJ1FDVjRUTJXY8duq5LM7WFpl5cnZvJUvXHf19FgKFiOS+BvLJEUK3mdiScHpkKPm0
 VohBpvNJzax/9cotzwOa2KuZK5y8XCuu+siZRxLOsr6VCB6PqBChlth+/TLAcgIIzTL6
 6NZBXBEj7W2iK/xptrv6Wu+aP25juNX7leWPbeKHhwluyzt+A3z3IvyTAWDi6pOVG7p8
 vBMChtIbBpXDxf4KJgeNwbXznxqFH5ZTeap8u1MTDGeW1OA/6H4V1GsADgjjWg5cnHmu
 7feRcCb1BkLWHrTMoPOelOmvd733wbhcT9tbEeQfFcmb5TeaqFFsXSOqBR7tC86yxRNq
 f7aQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFplXSAdbcsjTY+lcwQk1t5OjsPhZ0N9SYIS0RhF6WDoCCbx+48TwZcH4CHs3x9MLMQ2iNr6VGe4IW2@nongnu.org
X-Gm-Message-State: AB4q+uGjtqeHSHJAUN5v+ebtxfwHbwQ7sevyhEC4YXDIc1ZGkBnYaZZg
 EvhVHCxd0ToQrJSxNOI0gK92PIfGbkS9Qs8yc9JLGo3kQofLueQDgosK34kgqSHomTg=
X-Gm-Gg: AZFdTZe2JzyUl+xFxeetGnqg+q3fokDBI1QsZo8rBBi3ypgGQIUWUvrScDUI/73rzAI
 yN3kEuNRSrNn8osBUUtvrMkmCPelpue0zRGijKPwhPl2CUT0RSxv0MmX5Vs1ax5Vp8fJie7j+QI
 gHzpiHaVeuZCHdUzdNkVBSCyxJWMrlXxxcTTNAl4Xvp8p0k2OPJqa8Fp8wIwow03O+rOOLKDOPj
 rArRNa9vOiYqz38kU1xyfa2xgrfDwteOk0gydWZygNWC/KtMcBgZjWsnU301mSj8pPxrTfg9P6k
 F8wOmX1jzBkuvAjDClL/EcSMTpEqLRvZtJZGUPAdYvCCtPqagUSz2Advcq0VVfe8ta7l3gbHgYA
 2OiqUw96HQrz61ECUuRAHn+sQWnVDRqikK6WchXWdf4trvxbTT/O5WWEP4Ql0InobmCF3eheEkt
 PevN+I+dTkvu+OPs5/R1MOImNvkrlUeiH6sre8Xo2CdJ6whsrPyEZT25Zw+EanoF5wFWMGKXWtA
 +AE9fV6zQzDDpO+7snFLR/G/UIdJIzE7TKxijFmp0VxT1rli7VnaYhLvpbTqLvGw43NzPYf2hEe
 yGZzr18zLsw3wwe3jaJkrRRS2xj27BqnGg0I9HJyKaBqLqQF/8989co=
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id
 5a478bee46e88-38b27aa668cmr2350343eec.26.1797937322542; 
 Tue, 22 Dec 2026 03:02:02 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.01.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:02 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 05/52] hw/core/cpu: Remove exec/breakpoint.h include
Date: Tue, 22 Dec 2026 22:00:48 +1100
Message-ID: <20261222110135.3769238-6-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is no longer required in the generic header.  Add includes
where required elsewhere in the code base.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h     | 1 -
 accel/tcg/tcg-accel-ops.c | 1 +
 cpu-common.c              | 1 +
 gdbstub/system.c          | 1 +
 gdbstub/user.c            | 1 +
 target/i386/kvm/kvm.c     | 1 +
 target/ppc/kvm.c          | 1 +
 target/s390x/kvm/kvm.c    | 1 +
 target/xtensa/helper.c    | 1 +
 9 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index dd0648d67b..cb869595ca 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -22,7 +22,6 @@
 
 #include "hw/core/qdev.h"
 #include "disas/dis-asm.h"
-#include "exec/breakpoint.h"
 #include "exec/hwaddr.h"
 #include "exec/vaddr.h"
 #include "exec/memattrs.h"
diff --git a/accel/tcg/tcg-accel-ops.c b/accel/tcg/tcg-accel-ops.c
index f952a7e289..c78fba3dad 100644
--- a/accel/tcg/tcg-accel-ops.c
+++ b/accel/tcg/tcg-accel-ops.c
@@ -31,6 +31,7 @@
 #include "accel/tcg/cpu-loop.h"
 #include "system/tcg.h"
 #include "system/replay.h"
+#include "exec/breakpoint.h"
 #include "exec/icount.h"
 #include "qemu/main-loop.h"
 #include "qemu/guest-random.h"
diff --git a/cpu-common.c b/cpu-common.c
index ba2676cbad..af64bb1126 100644
--- a/cpu-common.c
+++ b/cpu-common.c
@@ -20,6 +20,7 @@
 #include "qemu/osdep.h"
 #include "qemu/main-loop.h"
 #include "exec/cpu-common.h"
+#include "exec/breakpoint.h"
 #include "hw/core/cpu.h"
 #include "qemu/lockable.h"
 #include "trace/trace-root.h"
diff --git a/gdbstub/system.c b/gdbstub/system.c
index 8a1cdb11db..15484dee0b 100644
--- a/gdbstub/system.c
+++ b/gdbstub/system.c
@@ -15,6 +15,7 @@
 #include "qemu/error-report.h"
 #include "qemu/cutils.h"
 #include "exec/gdbstub.h"
+#include "exec/breakpoint.h"
 #include "gdbstub/syscalls.h"
 #include "gdbstub/commands.h"
 #include "exec/hwaddr.h"
diff --git a/gdbstub/user.c b/gdbstub/user.c
index 6526200a36..62dffa74ba 100644
--- a/gdbstub/user.c
+++ b/gdbstub/user.c
@@ -14,6 +14,7 @@
 #include "qemu/cutils.h"
 #include "qemu/sockets.h"
 #include "qapi/error.h"
+#include "exec/breakpoint.h"
 #include "exec/hwaddr.h"
 #include "exec/gdbstub.h"
 #include "gdbstub/commands.h"
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 302621f30a..4963e83e41 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -70,6 +70,7 @@
 #include "hw/pci/msi.h"
 #include "hw/pci/msix.h"
 #include "migration/blocker.h"
+#include "exec/breakpoint.h"
 #include "exec/memattrs.h"
 #include "exec/target_page.h"
 #include "trace.h"
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index 626175ec77..d30c91ac2d 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -40,6 +40,7 @@
 #include "system/watchdog.h"
 #include "trace.h"
 #include "gdbstub/enums.h"
+#include "exec/breakpoint.h"
 #include "exec/memattrs.h"
 #include "system/ramblock.h"
 #include "system/hostmem.h"
diff --git a/target/s390x/kvm/kvm.c b/target/s390x/kvm/kvm.c
index 76dd1e67c0..f2917b9007 100644
--- a/target/s390x/kvm/kvm.c
+++ b/target/s390x/kvm/kvm.c
@@ -48,6 +48,7 @@
 #include "hw/s390x/s390-pci-bus.h"
 #include "hw/s390x/ipl.h"
 #include "hw/s390x/ebcdic.h"
+#include "exec/breakpoint.h"
 #include "exec/memattrs.h"
 #include "hw/s390x/s390-virtio-ccw.h"
 #include "hw/s390x/s390-hypercall.h"
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 5a0e865514..0db5502287 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -30,6 +30,7 @@
 #include "cpu.h"
 #include "exec/cputlb.h"
 #include "exec/target_page.h"
+#include "exec/breakpoint.h"
 #include "gdbstub/helpers.h"
 #include "exec/helper-proto.h"
 #include "accel/tcg/cpu-loop.h"
-- 
2.53.0


