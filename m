Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423A3606A333
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k+etw5br
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxfQ-0006QJ-0a; Tue, 22 Dec 2026 06:04:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxep-0004nh-RH
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:53 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxem-0001vS-Sd
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:51 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38431138772so834719eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937426; x=1798542226; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b3qw151murTePYS3zBvE2iEdLZoHyg8IHbrJEFFPkDo=;
 b=k+etw5brv9ym/M++NOh8aw1tQgqqQaCgkothCjJLS5IcWmHQR5x7tja5KZPV1t187K
 4lM4FJ3sYzmE1+tfoLmX+7YPEuhdckZ0i0pdpmWubnNrxNcaSkmTVQp27uG1aaZI6rSX
 ECQ9GkQPKLTnx2QRSXBWq+ry46sE3cGrTZ+2ka9C8HdQx34621cft2PASbfjncR7hl7a
 waaVkmDgg2ND3DRroHB8VV6Fx74gFcANEXf/oN3qsY4HQHwEeM9+g5X+TeUQcgu01RXl
 iNOW1EwPwbnvAzB+bLdmTfC97kyF3jTy7aHRRR9eY6X3t6+tIVEWuGQE7ohgOXsMTfN7
 dZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937426; x=1798542226;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b3qw151murTePYS3zBvE2iEdLZoHyg8IHbrJEFFPkDo=;
 b=0ij3gWK1TVserk7Y9Ya4gn+M/S+NQ8OG86c1RQfaZvgNyjl577GSkUjbCz5QBOAQyH
 QDNEF3v+MA5zwn0BacINAgX6FMxpkNfL5kFtVpoC3pmk/O634NrFwO8Bg1XGiIVtVC5r
 LxuBzs2o4sBPiY6s1ysjPaQfokwYsZ5uQnMizFnrvMlf7o8UxbuoJFwXaymkT8GQaVwn
 IkVRVXVASKrEN4WX6eb/eO9pW3QDChpUbZaA2pHyeTpoLxmUzDpwGXDbwJm8AT2j3Ld7
 S0/knq+h3y8WobkajW17Cd+JOWtMt7sXzjQxuP38ECB1rgpaosfWoiY1UpaXPPAIwv35
 cSZg==
X-Forwarded-Encrypted: i=1;
 AL+hErHF5/juc3CuX9ic3P6OMXjM06/R8hkMhJZgGEnFgiiUp8GOwLsrEFBlaXJWteqQQr8k65wtPivsWUUx@nongnu.org
X-Gm-Message-State: AB4q+uHNvTj6ao1hKJRUOhsnsNkl7hi+NZqkJshmKyYqjicYZrw70ZGD
 ccSHYs6SwIiVGpQMxPCKyXvJ8ooxGz8Apf+c/O7WYvp+I3z1uaMn3VrL+TtgG7R7/c0=
X-Gm-Gg: AZFdTZffl62Caouq6HnO/ZlSz0Q3h2Ykwb+Ss12KPdNqlIBp2LIedhIDBMelR0MtiMA
 WFkdUUqXwfI1SwwXXQLz618rMznEzjNSV7hds6Ncctx97si2JYj9/RQFmOMtD59EBe9R/32Jz4F
 1xxS2ohT/LhQvA5W9k7/JPu30Q66FjOH0kALgHwsRObnnNVCLVNLNqbO/65A2nLx0NZz0M2wtUp
 kMHmYBIUX+Zr8MS6unUYB/ynOjGnW/MpH9bamKteJGdqifTwROYTPkYfW1n8Knvk3GAbs01usEr
 0esz5Gw1i+orf+vAwngJxuD4RmrewJt3kusE1UaolKTBuAA+P/FOfEGsxzXFwMC1AWl/2PWLkQb
 uk4LCDrlo/9zg7rMkMwjFM7u1bd6dC5cc1DgfKGrnxDJEUFQHbE+LrBtsl+mzAZMuWXKFaHHzDW
 bBZkd1rkHHx78/CMMCtsMeTW+aFkTemgegP7WM++uFPw/uryPyIdl7frbo8llra9eCXJkE4HLUm
 JHf1AmJUP9INoMsTdA6vcQqsRhH6W6mLt7iaWlOcg9g9wdplCbBC5jPmOsIo5N2S8KeSRPVOPkq
 8/AP417tX129dFNf6zMlc5dcBTi1Yjz02RKs16A8oFYj64Cgh7b02WE=
X-Received: by 2002:a05:7301:3f16:b0:387:cb1:2214 with SMTP id
 5a478bee46e88-38b2790d954mr2193085eec.22.1797937425473; 
 Tue, 22 Dec 2026 03:03:45 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:45 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 31/52] target/i386: Use CPUBreakpoint arg in
 breakpoint_handler
Date: Tue, 22 Dec 2026 22:01:14 +1100
Message-ID: <20261222110135.3769238-32-richard.henderson@linaro.org>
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

We no longer need to test for BP_CPU.
Simplify check_hw_breakpoints to return dr6 updated with
all matched hw breakpoints.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/i386/tcg/helper-tcg.h        |  2 +-
 target/i386/tcg/bpt_helper.c        |  3 +-
 target/i386/tcg/system/bpt_helper.c | 68 ++++++++++-------------------
 3 files changed, 24 insertions(+), 49 deletions(-)

diff --git a/target/i386/tcg/helper-tcg.h b/target/i386/tcg/helper-tcg.h
index 1e30ad01b9..f599b74e7b 100644
--- a/target/i386/tcg/helper-tcg.h
+++ b/target/i386/tcg/helper-tcg.h
@@ -116,7 +116,7 @@ int exception_has_error_code(int intno);
 void do_smm_enter(X86CPU *cpu);
 
 /* system/bpt_helper.c */
-bool check_hw_breakpoints(CPUX86State *env, bool force_dr6_update);
+target_ulong check_hw_breakpoints(CPUX86State *env, CPUBreakpoint *wp_hit);
 
 /*
  * Do the tasks usually performed by gen_eob().  Callers of this function
diff --git a/target/i386/tcg/bpt_helper.c b/target/i386/tcg/bpt_helper.c
index 573f74bcb4..9d351127f0 100644
--- a/target/i386/tcg/bpt_helper.c
+++ b/target/i386/tcg/bpt_helper.c
@@ -25,8 +25,7 @@
 G_NORETURN void HELPER(single_step)(CPUX86State *env)
 {
 #ifndef CONFIG_USER_ONLY
-    check_hw_breakpoints(env, true);
-    env->dr[6] |= DR6_BS;
+    env->dr[6] = DR6_BS | check_hw_breakpoints(env, NULL);
 #endif
     raise_exception(env, EXCP01_DB);
 }
diff --git a/target/i386/tcg/system/bpt_helper.c b/target/i386/tcg/system/bpt_helper.c
index f145e35f50..aa1c4a1031 100644
--- a/target/i386/tcg/system/bpt_helper.c
+++ b/target/i386/tcg/system/bpt_helper.c
@@ -160,46 +160,28 @@ void cpu_x86_update_dr7(CPUX86State *env, uint32_t new_dr7)
     env->hflags = (env->hflags & ~HF_IOBPT_MASK) | iobpt;
 }
 
-bool check_hw_breakpoints(CPUX86State *env, bool force_dr6_update)
+target_ulong check_hw_breakpoints(CPUX86State *env, CPUBreakpoint *wp_hit)
 {
-    target_ulong dr6;
-    int reg;
-    bool hit_enabled = false;
+    target_ulong dr6 = env->dr[6] & ~0xf;
 
-    dr6 = env->dr[6] & ~0xf;
-    for (reg = 0; reg < DR7_MAX_BP; reg++) {
-        bool bp_match = false;
-        bool wp_match = false;
+    for (int reg = 0; reg < DR7_MAX_BP; reg++) {
+        bool match = false;
 
         switch (hw_breakpoint_type(env->dr[7], reg)) {
         case DR7_TYPE_BP_INST:
-            if (env->dr[reg] == env->eip) {
-                bp_match = true;
-            }
+            match = env->dr[reg] == env->eip;
             break;
         case DR7_TYPE_DATA_WR:
         case DR7_TYPE_DATA_RW:
-            if (env->cpu_watchpoint[reg] &&
-                env->cpu_watchpoint[reg]->flags & BP_WATCHPOINT_HIT) {
-                wp_match = true;
-            }
+            match = wp_hit == env->cpu_watchpoint[reg];
             break;
         case DR7_TYPE_IO_RW:
             break;
         }
-        if (bp_match || wp_match) {
-            dr6 |= 1 << reg;
-            if (hw_breakpoint_enabled(env->dr[7], reg)) {
-                hit_enabled = true;
-            }
-        }
+        dr6 |= match << reg;
     }
 
-    if (hit_enabled || force_dr6_update) {
-        env->dr[6] = dr6;
-    }
-
-    return hit_enabled;
+    return dr6;
 }
 
 bool x86_debug_check_bp_wp(CPUState *cs, CPUBreakpoint *hit)
@@ -217,27 +199,21 @@ void breakpoint_handler(CPUState *cs, CPUBreakpoint *hit)
     X86CPU *cpu = X86_CPU(cs);
     CPUX86State *env = &cpu->env;
 
-    if (cs->watchpoint_hit) {
-        if (cs->watchpoint_hit->flags & BP_CPU) {
-            cs->watchpoint_hit = NULL;
-            if (check_hw_breakpoints(env, false)) {
-                /*
-                 * FIXME: #DB should be delayed by one instruction if
-                 * INHIBIT_IRQ is set (STI cannot trigger a watchpoint).
-                 * The delayed #DB should also fuse with one generated
-                 * by ICEBP (aka INT1).
-                 */
-                raise_exception(env, EXCP01_DB);
-            } else {
-                cpu_loop_exit_noexc(cs);
-            }
-        }
-    } else {
-        if (cpu_breakpoint_test(cs, env->eip, BP_CPU)) {
-            check_hw_breakpoints(env, true);
-            raise_exception(env, EXCP01_DB);
-        }
+    if (hit->flags & BP_MEM_ACCESS) {
+        /* watchpoint */
+        cs->watchpoint_hit = NULL;
+
+        /*
+         * FIXME: #DB should be delayed by one instruction if
+         * INHIBIT_IRQ is set (STI cannot trigger a watchpoint).
+         * The delayed #DB should also fuse with one generated
+         * by ICEBP (aka INT1).
+         */
     }
+    /* else breakpoint */
+
+    env->dr[6] = check_hw_breakpoints(env, hit);
+    raise_exception(env, EXCP01_DB);
 }
 
 target_ulong HELPER(get_dr)(CPUX86State *env, int reg)
-- 
2.53.0


