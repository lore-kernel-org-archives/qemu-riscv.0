Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2445B606A337
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zm79JCBi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxis-0006Re-D5; Tue, 22 Dec 2026 06:08:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiU-0005Sn-C5
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:07:39 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiR-0008NF-Il
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:07:37 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38ab327ff1bso417624eec.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937654; x=1798542454; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BwHVCti2CY6kcAsl2hLGHU8Ois4wC9bSY1afDceqprU=;
 b=Zm79JCBi79PljNPyVgnzohoNcYm7OIzdLAB/Lq7qIWLYehyNLBXqRGnO+4xIjs2Od0
 XQ1ZXhwZfEQti47wNTbs/5/rsIsqr3RG48eTbmcXNMOaCqshY5CDFmw446sQBpu3IHsR
 xVoiR1bYpO0COXLV42ouQs2rgyrejlzYv4/8aQIJuex6nSVI1e3uHuy/VNsu+VtSnRSr
 INoBJCm3GgSOlTCbaYMRxNC14eg8lTif9YwZUmtBz/Oru8HO/hqdlwA8PPNx3OlBQrLL
 Wvz+6/OUwiPkkuvcTpfBHGqzVMIPYWQgLXPNR2eoys2txkI4ZdZFqHNAPOXS3yOI8nGw
 1zvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937654; x=1798542454;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BwHVCti2CY6kcAsl2hLGHU8Ois4wC9bSY1afDceqprU=;
 b=ih1fal/EabdYSxD1pyHUBa/Ub192nlWK/T/n+WbTi+FvEpvnJ0ZbPL6dHGYUp9bF/W
 mSt8hw7Lxs48/0q+ruuTYcgrpU0tjhubLDxLMv2Qr6awJDbcYVuer+TsxacUsyj+u8kB
 ziNjzbYSEfb6pF9QYkT8ipJ3wSxwH1GSLppkktnUHwk7hbvORH0ZoUYxVovy8TCuP9bQ
 0cSvURmbvXkgfgYGOhPC5zL11KysQr5neJPFltA/u02VbhkcpCr85SZY3P7aHn3BNlyZ
 LMF7JMG+KY9G42krVRK74KSw4LEIVJ8LUmRY4o243fjsH+8xrETaGuo7lVJjU29v7Yog
 10JA==
X-Forwarded-Encrypted: i=1;
 AL+hErEIRvuN6mMdrsCJKIvViEVFHWizSCm0kUAiLHnEr9uZ/2tSdW/cylYucUYhTikUclljwVpw18PudyWR@nongnu.org
X-Gm-Message-State: AB4q+uHhRWvOEE/GMMxQIC6SitvB3JxgNrirU1zmK1XVARCqoXLsJF0J
 v9Ev5Bp535kqQbcIDRogeyXBqWwgcBO3ZRcZhImds2Q+tSNDkkMf5A4aalD82oDZIhs=
X-Gm-Gg: AZFdTZdLNO2/QV88hr/MAocicecNxg3NXaSvql+yULtoZhWejX86JnOLh5MOchldn4H
 CREclGYnqm7bPzhykgGkVHJYpQLWuDtLcrRrqc1ul9LS6bV6k8BaVZeKdgC3SU/D+sMdm2QvLGq
 t00b2C6Q79TsiIe0jck/lTeU+j9uwgEXTyGZsa/cSWWL+HLs+LBtJ0ZDs9fU91qfutW+DTKOd+M
 BXzcQdpps6RYISC/rLvR1PHv64TEYJ8Y49GHbaPA0bbMQv3ZSv3aT7lqYtug8qR0f44Nv1XKHuv
 nFrrZMkGPvDgtuIdUr2UsiRA3h05ARwK4ndx06YPioD8+jTnuwKPzMR0n+sdtqQHsHN3WFqhgsE
 Xy2JyLYRZCpbtklop2hQl6EgHXZE0LChNqx5nBIvexmzO4eO5CGG5beTRlqiYS8Ef2m/EXAP3Um
 4+Hnwbw3WDSc9XMDeJdInLhF1jOIu9lgBQilUOn468Vl13ONxFDweWiL4FoHv1CEhIoFNkwQ+47
 kqwFysRfWV8GC7g+9fJW3FpVaR1GP1fhhdqID8vLTWVukYyeO/HL7B7NuxR2uGmv7pC6BGffer2
 tqxP28trzJSU7E0dnwCo31mWuezKqyw/mRzZCD8lwIG57eKLdZfX7DHJyZe0KdQXEnX0DfS0uh9
 C
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr2437767eec.5.1797937653898; 
 Tue, 22 Dec 2026 03:07:33 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:33 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 43/52] target/xtensa: Simplify xtensa_cpu_debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:26 +1100
Message-ID: <20261222110135.3769238-44-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132d.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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

No longer need to check BP_CPU.
Use hit->id instead of a search over ndbreak.
Unify the raising of the exception.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/helper.c | 42 +++++++++++-------------------------------
 1 file changed, 11 insertions(+), 31 deletions(-)

diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 7643e97b2c..c3b271e657 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -207,47 +207,27 @@ void xtensa_register_core(XtensaConfigList *node)
 }
 
 #ifndef CONFIG_USER_ONLY
-static uint32_t check_hw_breakpoints(CPUXtensaState *env)
-{
-    unsigned i;
-
-    for (i = 0; i < env->config->ndbreak; ++i) {
-        if (env->cpu_watchpoint[i] &&
-                env->cpu_watchpoint[i]->flags & BP_WATCHPOINT_HIT) {
-            return DEBUGCAUSE_DB | (i << DEBUGCAUSE_DBNUM_SHIFT);
-        }
-    }
-    return 0;
-}
-
 void xtensa_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
 {
     CPUXtensaState *env = cpu_env(cs);
+    uint32_t cause;
 
-    if (cs->watchpoint_hit) {
-        if (cs->watchpoint_hit->flags & BP_CPU) {
-            uint32_t cause;
-
-            cs->watchpoint_hit = NULL;
-            cause = check_hw_breakpoints(env);
-            if (cause) {
-                debug_exception_env(env, cause);
-            }
-            cpu_loop_exit_noexc(cs);
-        }
+    if (hit->flags & BP_MEM_ACCESS) {
+        /* watchpoint */
+        cs->watchpoint_hit = NULL;
+        cause = DEBUGCAUSE_DB | (hit->id << DEBUGCAUSE_DBNUM_SHIFT);
     } else {
-        if (cpu_breakpoint_test(cs, env->pc, BP_GDB)
-            || !cpu_breakpoint_test(cs, env->pc, BP_CPU)) {
-            return;
-        }
+        /* breakpoint */
         if (env->sregs[ICOUNT] == 0xffffffff &&
             xtensa_get_cintlevel(env) < env->sregs[ICOUNTLEVEL]) {
-            debug_exception_env(env, DEBUGCAUSE_IC);
+            cause = DEBUGCAUSE_IC;
         } else {
-            debug_exception_env(env, DEBUGCAUSE_IB);
+            cause = DEBUGCAUSE_IB;
         }
-        cpu_loop_exit_noexc(cs);
     }
+
+    debug_exception_env(env, cause);
+    cpu_loop_exit_noexc(cs);
 }
 
 void xtensa_cpu_do_unaligned_access(CPUState *cs,
-- 
2.53.0


