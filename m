Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD7E606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zdg99TNU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxdt-0002mi-LE; Tue, 22 Dec 2026 06:02:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxde-0002DE-SV
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:46 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdP-0006oz-V9
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:28 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso646535eec.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937340; x=1798542140; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+s2pnyOepaHOcBlaL3c4QqVcg+/+TUqWC/J/ELul/WI=;
 b=Zdg99TNUA4J3mDwroNCk8YF7q/xvc4QqdottTT7mZKL1yrUgMk2KxZWYkUJrl6Hx2E
 zpXo4vVLxad7rQAR7B4jAC76vsfGvtBEisV7ICLU/JMQdlAfiYi9YxgxStoWXDdu0VPX
 p6xjqHsD18YbuSVW/k4yG94TZiuvNvT7i0nX9PW58dnmNjpSf+gcVvlIdBFf3Mt8wqv6
 yx4avQUv2Gt9TB1AOtMASsHH5t9SHHgExVbsYcxEWoaSHtmhAzl2b0JB7OVh0xIrwUQK
 xr/i/Yvb0JdqvD05obIZUFSwmN92zJqvfKEYhXcazDGBEOWOPHXyomVtm3aBbkbntaLR
 qBNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937340; x=1798542140;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+s2pnyOepaHOcBlaL3c4QqVcg+/+TUqWC/J/ELul/WI=;
 b=0xJ54/zPtvfLC5U/+tPSSl2VbMMy1kVACNAIQjqske5p4dDADg89DA+W/4+Mn2IiIx
 5iI8coFjQjAp9GsIP3FAC606oDpizrtQCLM/D6YaJKv4Aa7Hi20hQVC7gCf0Hml/17vQ
 JTYKgXqqx8TlyEfShB/rCDNXTbMWioADr20hbfT7fVz1lLvduWsJQVzPX4EskiISc29s
 gocGI9LXJM/LsdtGxUS4xvZXff79taJmNdgFWDNMJk71Td71ejTGgDyHPQaivq/C5+WK
 pHVFKgjXUBHeZ0MN/mW8znd2v8SI7XeNYsYsyHsJIowxo543GSkZHaPM82mLbZPjjYZF
 UCNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFXF5CQ5P1zTUKhMhQiMF6BDBxvQ+jNCJFfgNa8ENQjaSurjH74S6IjrGMbV1TlkMAHYhcc02rU+QwD@nongnu.org
X-Gm-Message-State: AB4q+uG8fD+z+CC2KhvynlOf4HcSs8sjwyZ3l5xvBqsDvGNVtzZiWhu8
 5D1HNfOxhJXNjvuOJpvcTQceeokzxoU16fbQUa2WWfR9j5PsriqSXDh6AaNt25lkODc=
X-Gm-Gg: AZFdTZdtHwL/9cNEhsZATewP4Hyln4UIgqt55idpKx5jRcqGOBk6dJQu7GSpYNOKHU2
 gFIXwq4GN1W4s3DmmGSACZ6XZGLI/U0MLj0F/kCCOqAFuDsfZlBJcPnx6O4/3FHMwjQUU6cEJ+7
 YPEPluGmDX86HGqjw/bmG9qew6RVAoooYGSdi+tLwQ6gsvO6mY5OUdWjma5eUSQH55gzx4V+jl9
 +824BzJ8rXjr72s/Iqg4lO+vR+lil3fQcRrY5BZDBNfn9Z6j9QFQXsu0uMbnoA7hENBD/NQoR+b
 //OgU1ROGRRb6FH0FHyRPbCwyeFrjWOurDpAObKAEDUZj30FJpGuSnOq+Y2JuIw/mKUzR2VSQhv
 PNN1cXJHHk/pz2NMwjEzbK+utuxjC14KOyfvrx2sLd8MGajhR+6NOI25XDLfh5ZjIdupiiJS623
 Zemk91kXlHENg6qFP6vhT+TtI11qb3Tiz/SCsVsWqnYFCAIu0+89Zp3r/wpRlk26V3gpyhlYIOe
 qCRgoofKQ+14OjUu/z4+g4h7qJBXyc7A9Jwwf/tn4RttHKJyHKVpbUInpHz3r69SVx2ikTec+3+
 gBkeW7GeXYIh/RRqPpSFyFrjx3TooTs0o2E9UdSEP/D94lepNs6idxpN
X-Received: by 2002:a05:693c:88c8:20b0:387:13e7:d0bf with SMTP id
 5a478bee46e88-38b182a903fmr1346504eec.12.1797937340108; 
 Tue, 22 Dec 2026 03:02:20 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:19 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 09/52] accel/tcg: Pass CPUBreakpoint to
 debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:00:52 +1100
Message-ID: <20261222110135.3769238-10-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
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

Add the argument and ignore it so far in all targets.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/accel/tcg/cpu-ops.h  | 2 +-
 target/arm/internals.h       | 2 +-
 target/ppc/internal.h        | 2 +-
 target/riscv/tcg/debug.h     | 2 +-
 target/xtensa/cpu.h          | 2 +-
 accel/tcg/cpu-exec.c         | 2 +-
 target/arm/tcg/debug.c       | 2 +-
 target/i386/tcg/tcg-cpu.c    | 2 +-
 target/ppc/tcg-excp_helper.c | 2 +-
 target/riscv/tcg/debug.c     | 2 +-
 target/xtensa/dbg_helper.c   | 2 +-
 11 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/include/accel/tcg/cpu-ops.h b/include/accel/tcg/cpu-ops.h
index ce219c91cf..cfb90725be 100644
--- a/include/accel/tcg/cpu-ops.h
+++ b/include/accel/tcg/cpu-ops.h
@@ -268,7 +268,7 @@ struct TCGCPUOps {
      * @debug_check_breakpoint: return true if the architectural
      * breakpoint whose PC has matched should really fire.
      */
-    bool (*debug_check_breakpoint)(CPUState *cpu);
+    bool (*debug_check_breakpoint)(CPUState *cpu, CPUBreakpoint *bp);
 
     /**
      * @io_recompile_replay_branch: Callback for cpu_io_recompile.
diff --git a/target/arm/internals.h b/target/arm/internals.h
index 0b7966737b..394cf1c189 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -692,7 +692,7 @@ void hw_breakpoint_update(ARMCPU *cpu, int n);
 void hw_breakpoint_update_all(ARMCPU *cpu);
 
 /* Callback function for checking if a breakpoint should trigger. */
-bool arm_debug_check_breakpoint(CPUState *cs);
+bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
 
 /* Callback function for checking if a watchpoint should trigger. */
 bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp);
diff --git a/target/ppc/internal.h b/target/ppc/internal.h
index 8ba12eb63d..a358a6d037 100644
--- a/target/ppc/internal.h
+++ b/target/ppc/internal.h
@@ -309,7 +309,7 @@ void ppc_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr,
                                    int mmu_idx, MemTxAttrs attrs,
                                    MemTxResult response, uintptr_t retaddr);
 void ppc_cpu_debug_excp_handler(CPUState *cs);
-bool ppc_cpu_debug_check_breakpoint(CPUState *cs);
+bool ppc_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
 bool ppc_cpu_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp);
 
 G_NORETURN void powerpc_checkstop(CPUPPCState *env, const char *reason);
diff --git a/target/riscv/tcg/debug.h b/target/riscv/tcg/debug.h
index fcd92b768c..095d624f53 100644
--- a/target/riscv/tcg/debug.h
+++ b/target/riscv/tcg/debug.h
@@ -148,7 +148,7 @@ void tdata_csr_write(CPURISCVState *env, int tdata_index, target_ulong val);
 target_ulong tinfo_csr_read(CPURISCVState *env);
 
 void riscv_cpu_debug_excp_handler(CPUState *cs);
-bool riscv_cpu_debug_check_breakpoint(CPUState *cs);
+bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
 bool riscv_cpu_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp);
 
 void riscv_trigger_realize(CPURISCVState *env);
diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index 8e7f338529..191b0a6af7 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -593,7 +593,7 @@ void xtensa_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
                                       int mmu_idx, MemTxAttrs attrs,
                                       MemTxResult response, uintptr_t retaddr);
 hwaddr xtensa_cpu_get_phys_addr_debug(CPUState *cpu, vaddr addr);
-bool xtensa_debug_check_breakpoint(CPUState *cs);
+bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
 #endif
 void xtensa_cpu_dump_state(CPUState *cpu, FILE *f, int flags);
 void xtensa_count_regs(const XtensaConfig *config,
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 74f724ec5d..7c947628e3 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -328,7 +328,7 @@ static bool check_for_breakpoints_slow(CPUState *cpu, vaddr pc,
 #else
                 const TCGCPUOps *tcg_ops = cpu->cc->tcg_ops;
                 assert(tcg_ops->debug_check_breakpoint);
-                match_bp = tcg_ops->debug_check_breakpoint(cpu);
+                match_bp = tcg_ops->debug_check_breakpoint(cpu, bp);
 #endif
             }
 
diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index 50b90ad675..306106b7e8 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -351,7 +351,7 @@ static bool bp_wp_matches(ARMCPU *cpu, int n, bool is_wp)
     return true;
 }
 
-bool arm_debug_check_breakpoint(CPUState *cs)
+bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
     ARMCPU *cpu = ARM_CPU(cs);
     CPUARMState *env = &cpu->env;
diff --git a/target/i386/tcg/tcg-cpu.c b/target/i386/tcg/tcg-cpu.c
index 167ff7695a..7c92a29ca4 100644
--- a/target/i386/tcg/tcg-cpu.c
+++ b/target/i386/tcg/tcg-cpu.c
@@ -134,7 +134,7 @@ static int x86_cpu_mmu_index(CPUState *cs, bool ifetch)
 }
 
 #ifndef CONFIG_USER_ONLY
-static bool x86_debug_check_breakpoint(CPUState *cs)
+static bool x86_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
     X86CPU *cpu = X86_CPU(cs);
     CPUX86State *env = &cpu->env;
diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index 6ff24e8b71..8fa2cf5cd5 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -331,7 +331,7 @@ void ppc_cpu_debug_excp_handler(CPUState *cs)
 #endif
 }
 
-bool ppc_cpu_debug_check_breakpoint(CPUState *cs)
+bool ppc_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
 #if defined(TARGET_PPC64)
     CPUPPCState *env = cpu_env(cs);
diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 60dc17b44f..c8959a6389 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1040,7 +1040,7 @@ void riscv_cpu_debug_excp_handler(CPUState *cs)
     }
 }
 
-bool riscv_cpu_debug_check_breakpoint(CPUState *cs)
+bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *ignore)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
diff --git a/target/xtensa/dbg_helper.c b/target/xtensa/dbg_helper.c
index 20ddc527f8..557a7852c8 100644
--- a/target/xtensa/dbg_helper.c
+++ b/target/xtensa/dbg_helper.c
@@ -64,7 +64,7 @@ void HELPER(wsr_ibreaka)(CPUXtensaState *env, uint32_t i, uint32_t v)
     env->sregs[IBREAKA + i] = v;
 }
 
-bool xtensa_debug_check_breakpoint(CPUState *cs)
+bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
     CPUXtensaState *env = cpu_env(cs);
     unsigned int i;
-- 
2.53.0


