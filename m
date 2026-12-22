Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478EA606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WRPFx7xa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxeC-0003tN-Vk; Tue, 22 Dec 2026 06:03:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeA-0003h1-6s
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:10 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxe8-0001jT-GW
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:09 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1325322eec.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937387; x=1798542187; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AQBY/Q/v1YZZ/dPjDYYQkTdEAh/PtQYoffno6zIne/Y=;
 b=WRPFx7xaKFFCf+CJVx8e2eyCI2PwwsLw+zr0dDO26Qea9G7rsI3Ocp6f2yjyIZ+RIO
 agrLsbSioD9bRoOT6P/518OIt7RAWOWaOZdT+FTAJFBddLz1x9mi6mlsB3jAvXMy72Fs
 LyMND75oUm7I0ywK0g2bf4DnnyMU1CyHNX0KCLzJUcvFKUfJOhrvTFkLxu/KW6kXTJZY
 3wcQwpjKOAFsRQWEUu0ytzSQH9AvoxxFgcHv9Igy5l6QDy1LB3ZvrtRwb5lO95F9zKqW
 5yGH1pv1xlaWUAszhSQajjWC8Jrc+o/Bj2j+nVcXcYrsh+hogxwrX+6ejgWw+3XPod5E
 +bDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937387; x=1798542187;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AQBY/Q/v1YZZ/dPjDYYQkTdEAh/PtQYoffno6zIne/Y=;
 b=dcE39bTHE1G+ot99tXjvq+WrNygT4vEiDmmt6Rq5Q5P6cz2f+DMu6rcLCBUTweuLOh
 JbCsnMFhRVVMmMCtA9/7F2trcbY95e4KpSpUNauS/+xiglWcm3ugmaYg+TZoVsNeyWDs
 mmIb1xxi4tMX3gopj8hKzfw18XtrRcowHXYvsIQBu3oPcWFVDC8zZWsemFIyKEWouZxk
 KkQTA3ZbR2HTrWhuRbtuRHG8JvZaewfukNk1BvPy6DyAH6JQwFJEXPijWr17+Y9Gun06
 SYiYDLx9kx9LIut0UhFyMRia0AGcF8TO0PQXWviJsWxJ/6zGJ2SFlq8YY4apAaE5gzw3
 b3Nw==
X-Forwarded-Encrypted: i=1;
 AL+hErEKQ7wdzkBhTJLu7LBl43zHIy5uv9maZvzimR9tc62FT3K3uritH2ez4e+eN2LcUZbDaItDmhEVGRCM@nongnu.org
X-Gm-Message-State: AB4q+uFKfoeh3sTQLDqGHM9Uq8fJNQjnK4cMdaUxk1s/+dNufGbzzNYS
 +Dm9WCQmzf/7FcUw0r8PfMopcEvhvR1H2tVNa9YR9Z7ffamUC+SpvRFuE/+E2+Y7YvI=
X-Gm-Gg: AZFdTZc9fc/Ua4u23O+SB1pO/T5tz6l86+KlQdJLWduVyjE11YDcVybcCXWN4DY8DmT
 VPjaIG2J238BFQ1g6IX0rDJoyqEpWMb42kT/66lNpPoqN5gyYddyTNdQDNWMnefW7V4lr7yRp68
 hcHZT8MxsXupzzKdnqb2copNxPfsi3dodNexAGdVrXNwE0hPaB/cfvb+JZWXdt2yFfdVpOPFxnc
 PEiVEwbWPWjao6D8JvYBq56me1Bs3GpeSHf7Dgn4/OOUXzs7gQ/y3RW+mU0tI6NraG+cDvBpu79
 O1hO+ENpZcOAQ41VkOXK2gv0rCv+2gt8j1PDq9Ugzmv634ceZAuyoDxQBrMi73jjfwjqrH9H4MC
 ZKLXmeQ8/RngbmbXGV49BgsiXm6QOWiaI+5vJE8ydVdIvvBQ5OksYOyJWSSJp24qR7aPsQs8Qrs
 b74Mvxs+QH09A9uAoE3g4SA/u2AHXrVuKmJNXhbsWytPE0rC3rwSwGZ2sJYazLfyhboUcDzmjQ4
 rxIOPVND6KD4R+QTt1o/b9KFehFeguoCB0BHrO6NtiOOjgZiuxzr8cZzLD+kW+p2XhxgMEz0vf3
 XZCYTnA8Zo3wJ32TSNhXgrFv9RE+e5zVO0yY78h8k4n1MbQpxgCUml0=
X-Received: by 2002:a05:7300:7256:b0:387:4e5c:397d with SMTP id
 5a478bee46e88-38b2787b77dmr2047658eec.11.1797937386885; 
 Tue, 22 Dec 2026 03:03:06 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:06 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 21/52] system: Remove cpu_watchpoint_insert error return
 path
Date: Tue, 22 Dec 2026 22:01:04 +1100
Message-ID: <20261222110135.3769238-22-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Move the validation of the address range to tcg_insert_breakpoint,
which has to deal with gdbstub inputs.  Leave assertions behind
in cpu_watchpoint_insert, but no error return path.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/tcg-accel-ops.c | 3 +++
 system/watchpoint.c       | 9 ++-------
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/accel/tcg/tcg-accel-ops.c b/accel/tcg/tcg-accel-ops.c
index 6f81bab68f..2501138ced 100644
--- a/accel/tcg/tcg-accel-ops.c
+++ b/accel/tcg/tcg-accel-ops.c
@@ -144,6 +144,9 @@ static int tcg_insert_gdbstub_breakpoint(CPUState *cs, GdbBreakpointType type,
     case GDB_WATCHPOINT_WRITE:
     case GDB_WATCHPOINT_READ:
     case GDB_WATCHPOINT_ACCESS:
+        if (len == 0 || addr + (len - 1) < addr) {
+            return -EINVAL;
+        }
         CPU_FOREACH(cpu) {
             err = cpu_watchpoint_insert(cpu, addr, len,
                                         xlat_gdb_type(cpu, type), 0, NULL);
diff --git a/system/watchpoint.c b/system/watchpoint.c
index f8e433de09..303acba372 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -18,7 +18,6 @@
  */
 
 #include "qemu/osdep.h"
-#include "qemu/error-report.h"
 #include "exec/cputlb.h"
 #include "exec/target_page.h"
 #include "exec/breakpoint.h"
@@ -33,12 +32,8 @@ int cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
     vaddr last = addr + len - 1;
     vaddr in_page;
 
-    /* forbid ranges which are empty or run off the end of the address space */
-    if (len == 0 || last < addr) {
-        error_report("tried to set invalid watchpoint at %"
-                     VADDR_PRIx ", len=%" VADDR_PRIu, addr, len);
-        return -EINVAL;
-    }
+    assert(len != 0);
+    assert(last >= addr);
 
     wp = g_new0(CPUWatchpoint, 1);
 
-- 
2.53.0


