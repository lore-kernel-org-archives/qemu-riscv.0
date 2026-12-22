Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDD2606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kp1v8dQs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxdy-0002z3-Rn; Tue, 22 Dec 2026 06:02:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxde-0002DH-Tb
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:46 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdR-000766-JW
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:28 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-386bd881d39so1327939eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937344; x=1798542144; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RTMA0a/BAtvahv2qB6w/NkUriKJXIWTb1jGZ/93XjpA=;
 b=kp1v8dQsRqvoZBtrTFobxTmjAuiO6I7NefZbTWcHF/4zmGMsqx/u2BMd7lWIUWZ0Dt
 4jEkaRvquyF282ZVt9WNykVyfO8invnz3DTSJDTBvU5jcUk77gwVHIA1+gHFXSJpqh4o
 a5mQKN1gZPJMs+4WRGC6zHLLjuiv9rvdOU+ZtE0Y16hbdRTdutFlJKSa6bvKNS/vLBcM
 T/hzzRBNTJiv7XwU+T5TwON1oOWuReeAtuCPYkb9rspJD8+w/6k901h95GqnVo7uNsMG
 edeeUYaN6EE5etzynTLAYjmdeG4Pg16vD5U0BJSzgFL/0/ASNzxc4J7e07gIU95fBnqI
 8SxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937344; x=1798542144;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RTMA0a/BAtvahv2qB6w/NkUriKJXIWTb1jGZ/93XjpA=;
 b=F4H+OOggFhgvcCSnvAiscHedGdZl0vK3ro0P2xge31YHEcEbwseKU9c2DM8I+OTrrl
 vu5+k4N0rYkySOpsdnQSY/4Hy6Q81yZJr91c75RVO44RoMN676ZJiEfuVM50NF9bX6XC
 QAnI0d4S8vJbbo5Tz0sEK8WN8J6XwckRzSjS0UDeZ4Nvg810FBbyWIDD88ePmBiGTqrM
 0+/2dqoeHAqyFjMKR3ilOU6ZVni3Pk6HpIfkIn+fLMZIWfBQGTgW0CBeZggeP9ESt0IA
 sglVEjH8fjFqcdjmzWLvDFa6W1P0IYWpwgT8HS4GbMC42uy0oPmEdFcITyh7Sb6eZv0t
 kTrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFKUeR2KyFitcnDuwuanw/jBTWgS1c/BR322UL0diiXmkC7fF+gtGBVy3qNasEiv7KUYcfP6HQC644/@nongnu.org
X-Gm-Message-State: AB4q+uFmC528xEtof+o1cno9OF5zeVc3qMuL4doY88erWXHy5/xIswJa
 YC5JyvpWm1KUCmQorgZQHiUCnaCICGPEK1U7uGYjx9H8I4tIfUBmSYe+NOCvPt0w31U=
X-Gm-Gg: AZFdTZfHrYtoqcfjbg5zVCWOB8X7EMpBzT4WPEibWOalxuWLf9uuLx6FvnQR5bvCXRX
 qIftTua1wl3Cc0WD6vyAi3qkBPPWuuHBKuO8iEo3rH3WOh10Lbz0Qhu8EgsZTwZLuvXlA8FJW2f
 HA/v1uOtdlxB4man8S/quPv00Nmtk24KY3o+yVlapsttWKPYyED62mEYCi+wKaL0rZZF4pgp0Xp
 tSI6MHFzncayeyGhyXZtoylZyvdyM5x+nSMNQXxXjB5JAbSybeuYlCD+814N9D9fOMFbBh2hxLs
 RvzVSn7woyLWn2jgYu1DpUzqug9BB0mLnn0UbQUvP4Yov+3ZCRvQQGr5rNNCpopB8ncaaVHD3mM
 Y76nQ49J0gVrrXWmevjA3ps5WY0deQ+fjsZxeoKyX+DdhZxVjo5ywQkJFutE0ap21Geaz8SYFPB
 Xw+HeOwE9wsfDcHPL3jrONN3P4SOcZ2TjuuQLZ7YUNB1ovQxgI8U5EWmjF6aEfmi/kOa8Q4xw8b
 eE6/f6c3JWhVJSKrI5+XdVVuQjeKqPOfVgI3vPeVO6BcvfvcLDiZi2Z0Sw2PeyIKr/+W9Q1Yb3f
 AiG4ItJAAXGscBt3s3PDkIoiL4sVKVCsb4dCuKTrknjp3Ss9Wa5+vfg=
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id
 5a478bee46e88-38b2789b702mr2486182eec.17.1797937343555; 
 Tue, 22 Dec 2026 03:02:23 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 10/52] target/arm: Split is_wp out of bp_wp_matches
Date: Tue, 22 Dec 2026 22:00:53 +1100
Message-ID: <20261222110135.3769238-11-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1332.google.com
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

This function is only called twice, once for each of
breakpoint and watchpoint.  Hoist the separate bp/wp
code into the respective callers.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/debug.c | 49 +++++++++++++++++-------------------------
 1 file changed, 20 insertions(+), 29 deletions(-)

diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index 306106b7e8..519a06fbc7 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -252,41 +252,16 @@ static bool linked_bp_matches(ARMCPU *cpu, int lbn)
     return contextidr == (uint32_t)env->cp15.dbgbvr[lbn];
 }
 
-static bool bp_wp_matches(ARMCPU *cpu, int n, bool is_wp)
+static bool bp_wp_matches(ARMCPU *cpu, uint64_t cr, int access_el)
 {
     CPUARMState *env = &cpu->env;
-    uint64_t cr;
     int pac, hmc, ssc, wt, lbn;
     /*
      * Note that for watchpoints the check is against the CPU security
      * state, not the S/NS attribute on the offending data access.
      */
     bool is_secure = arm_is_secure(env);
-    int access_el = arm_current_el(env);
 
-    if (is_wp) {
-        CPUWatchpoint *wp = env->cpu_watchpoint[n];
-
-        if (!wp || !(wp->flags & BP_WATCHPOINT_HIT)) {
-            return false;
-        }
-        cr = env->cp15.dbgwcr[n];
-        if (wp->hitattrs.user) {
-            /*
-             * The LDRT/STRT/LDT/STT "unprivileged access" instructions should
-             * match watchpoints as if they were accesses done at EL0, even if
-             * the CPU is at EL1 or higher.
-             */
-            access_el = 0;
-        }
-    } else {
-        uint64_t pc = is_a64(env) ? env->pc : env->regs[15];
-
-        if (!env->cpu_breakpoint[n] || env->cpu_breakpoint[n]->pc != pc) {
-            return false;
-        }
-        cr = env->cp15.dbgbcr[n];
-    }
     /*
      * The WATCHPOINT_HIT flag guarantees us that the watchpoint is
      * enabled and that the address and access type match; for breakpoints
@@ -390,14 +365,16 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
      */
 
     for (n = 0; n < ARRAY_SIZE(env->cpu_breakpoint); n++) {
-        if (bp_wp_matches(cpu, n, false)) {
+        if (env->cpu_breakpoint[n] &&
+            env->cpu_breakpoint[n]->pc != pc &&
+            bp_wp_matches(cpu, env->cp15.dbgbcr[n], arm_current_el(env))) {
             return true;
         }
     }
     return false;
 }
 
-bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp)
+bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *ignore)
 {
     /*
      * Called by core code when a CPU watchpoint fires; need to check if this
@@ -417,7 +394,21 @@ bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp)
     }
 
     for (n = 0; n < ARRAY_SIZE(env->cpu_watchpoint); n++) {
-        if (bp_wp_matches(cpu, n, true)) {
+        CPUWatchpoint *wp = env->cpu_watchpoint[n];
+        int access_el;
+
+        if (!wp || !(wp->flags & BP_WATCHPOINT_HIT)) {
+            continue;
+        }
+
+        /*
+         * The LDRT/STRT/LDT/STT "unprivileged access" instructions should
+         * match watchpoints as if they were accesses done at EL0, even if
+         * the CPU is at EL1 or higher.
+         */
+        access_el = (wp->hitattrs.user ? 0 : arm_current_el(env));
+
+        if (bp_wp_matches(cpu, env->cp15.dbgwcr[n], access_el)) {
             return true;
         }
     }
-- 
2.53.0


