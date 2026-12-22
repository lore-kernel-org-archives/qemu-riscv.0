Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AD3606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VDdROsSF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxfR-0006Y0-In; Tue, 22 Dec 2026 06:04:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeg-0004hi-Lr
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:48 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxef-0001tJ-0k
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:42 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-386bd881d39so1329809eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937419; x=1798542219; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=22UyXJOsDRY+LxKL6tCdWL+6sSHktlyta45xhMwHiFI=;
 b=VDdROsSF1DTwouK6w3sPImEoLt8KbmvJqrbUhrdkHA+59muvIPMyn7skXrzYOE0XbB
 Nlt3hKxiXuQAX51G3TWPVoMOr6zC+1iUunwhZf3X/nSFO+mpy7IdweQu+URhtif4tTxd
 4UuWL/0zjo0W47r0RmPEwi2r/Xbpfcp7zRBPiOH1tqW1InhE6edo5G+l0v32LWRRBXvm
 o+0ZZG6MxAvPyEHzExeTWCNoRl9V78gZuEaXAKiFsZkKivjzXRiuua4E6dWtoyDGgar2
 dlmBzGm6pPYALECxRTM3MApk39mIn4EhJ9+N27shkiUeePtRIPf/upRqAd6B2WtkqPFF
 lgAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937419; x=1798542219;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=22UyXJOsDRY+LxKL6tCdWL+6sSHktlyta45xhMwHiFI=;
 b=U8+L0DQNmuoBxupbu1AxCln3QbChtpZn69a26iOTubFZ8R5Fv1FYwXDO9hnf4wbqZo
 icPuyJgDXFX52+KCBZNCGr86HYyvexIcO61Cb5iBWb2GmBDmH1J3mWDNxTNQrBQzKbRJ
 0/HB7O9gCA+KuD7VouNG64w2+PE1OUMUdyeWP/Ao7gqNGjuyekqcJsHTstOccz7Z7vMv
 45EsVcwLf7Kgno5yJBPG5IovpIYVCcUxc1hyf9jAmSIuxxIbbgagbnd8L08Xg27Udy+l
 z2oFhRPO7WWM1AfajYkFKzf4ohfg3qhgtIY634rrdsAOEAfnpPEKurFMGoiCzDCT+YDl
 ShWA==
X-Forwarded-Encrypted: i=1;
 AL+hErH9E0MORJjyzjHiTY5LSPNiMs8sghsGNSESLN4R3HFXDldWmkH4KFm16LMFx8Dopsgs6CZpSte7T6yQ@nongnu.org
X-Gm-Message-State: AB4q+uEK/oyqKnlZFWfIcRstpo5A+6kWhiSxUIdYkdjo7ApfXk6HqF1/
 JbI4hP/DBn5DE2KKoqowe+PDdgE8Jr92EOS5rtMiGCrICvIj97UNyZMRrE8LDgszLSs=
X-Gm-Gg: AZFdTZdxqu5OSWuWJQj3HzasoYUWv6FCQfDBgEFJUjyQ9RoUIVv84hPJ0KOuanTob/+
 6mdBCGDFbNML6Fc6C/RsT9vncEETKMs6QHFax3i5H3+aqLcSnf4bZRrHerK7zPtzO9iZOaeYw2S
 T8uTaV8pWcKtAqS2NMjoSdf2tbvi23T2S2lPNp8samC3kyE/A8qU/wTd/EFpMde3xqxJAViD1x9
 v/5Qh1zNTi9ReDC/VzASsWYt5iZAonkGcp8ArmzG6qSkxYtjQLnyTx6aBuzdHVwZaRtv2WSXf/b
 DYnaHt64BU+TTAapO3OvYm+BV2ytzSGGphSTIcjs00uMc4mJYYnjZ+BmfuDJoc6vqIvVRXNLafX
 9pl7zg3DNHMV1IRIArDEearIw9hQ2zkIvxx/FE8ayaJPse85ABBHZ0Il3Uv64aCm0I2NO+dh+h+
 89Xftpkqw57+iAc8YwoGEUP87sDerZ5Uq+sxEQExUqxuT/CLxBxSVKt7AtmlZuQgEa8PbTmrqx0
 GNBufI9Dg31dj/e1GrJXv98RQW0kkTWRXEigTwHjJLzKJJ9NDGmPZeRnfKsMXG6ST4ciVRsgJXl
 d1A8Xh3gCOWMeUdrRRBx/4ZHmn68BH2aC29YTMIFbDZIzTCpigZFBgDF
X-Received: by 2002:a05:7300:a947:b0:387:4d80:eebf with SMTP id
 5a478bee46e88-38b2785aaaamr2613129eec.5.1797937418397; 
 Tue, 22 Dec 2026 03:03:38 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:38 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 29/52] target/arm: Use CPUBreakpoint arg in
 arm_debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:12 +1100
Message-ID: <20261222110135.3769238-30-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We no longer need to search for a matched breakpoint or test for BP_CPU.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/debug.c | 35 +++++++++++------------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index fe8513a5de..ca9380e395 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -422,42 +422,29 @@ void arm_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
      */
     ARMCPU *cpu = ARM_CPU(cs);
     CPUARMState *env = &cpu->env;
-    CPUBreakpoint *wp_hit = cs->watchpoint_hit;
+    uint32_t excp, syndrome;
 
-    if (wp_hit) {
-        if (wp_hit->flags & BP_CPU) {
-            bool wnr = (wp_hit->flags & BP_WATCHPOINT_HIT_WRITE) != 0;
+    if (hit->flags & BP_MEM_ACCESS) {
+        bool wnr = hit->flags & BP_WATCHPOINT_HIT_WRITE;
+        syndrome = syn_watchpoint(0, 0, wnr);
+        excp = EXCP_DATA_ABORT;
 
-            cs->watchpoint_hit = NULL;
+        cs->watchpoint_hit = NULL;
 
-            env->exception.fsr = arm_debug_exception_fsr(env);
-            env->exception.vaddress = wp_hit->hitaddr;
-            raise_exception_debug(env, EXCP_DATA_ABORT,
-                                  syn_watchpoint(0, 0, wnr));
-        }
+        env->exception.vaddress = hit->hitaddr;
     } else {
-        uint64_t pc = is_a64(env) ? env->pc : env->regs[15];
+        syndrome = syn_breakpoint(0);
+        excp = EXCP_PREFETCH_ABORT;
 
-        /*
-         * (1) GDB breakpoints should be handled first.
-         * (2) Do not raise a CPU exception if no CPU breakpoint has fired,
-         * since singlestep is also done by generating a debug internal
-         * exception.
-         */
-        if (cpu_breakpoint_test(cs, pc, BP_GDB)
-            || !cpu_breakpoint_test(cs, pc, BP_CPU)) {
-            return;
-        }
-
-        env->exception.fsr = arm_debug_exception_fsr(env);
         /*
          * FAR is UNKNOWN: clear vaddress to avoid potentially exposing
          * values to the guest that it shouldn't be able to see at its
          * exception/security level.
          */
         env->exception.vaddress = 0;
-        raise_exception_debug(env, EXCP_PREFETCH_ABORT, syn_breakpoint(0));
     }
+    env->exception.fsr = arm_debug_exception_fsr(env);
+    raise_exception_debug(env, excp, syndrome);
 }
 
 /*
-- 
2.53.0


