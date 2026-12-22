Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01BF606A682
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b3smZFQF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxiR-0005Ir-0z; Tue, 22 Dec 2026 06:07:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiJ-0004uk-SW
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:07:28 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiG-0006BK-W9
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:07:27 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso1275757eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937643; x=1798542443; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mojZwA/zP2Zv5G0+Bw9v7LSnB4/OVr6BU6rYFA4nD1E=;
 b=b3smZFQFYOM2/JJGnKkkVxwWOH0YGW5gR7muPufsizi4zdOVkddsXrZVxPSAhp1OX5
 WsN3/1Cbzvl7Rgwgd6GLqD5WILvHAIRLHR9bpGENNGabDiWlJOXo39AqRCMAig3xh/9b
 if2k+//Y6KXeTTzF7ajUDUVOP9OOQs3ThEz8uePG8bx3W3KZp3y3axMHHLXqQE3THpGR
 wnv5/IhmYHdwO2JBKQG0ZaN874VrKjTW3vVKHCWHUf5slEyLPeHgAfwiNRruSqBdxogM
 QAE+QkahOPiR5unjAZmQMl7r0e8PqP3+QndR93GsLwPwlNSHFbbo9XaKhgdWyZ7ULmFs
 8b0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937643; x=1798542443;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mojZwA/zP2Zv5G0+Bw9v7LSnB4/OVr6BU6rYFA4nD1E=;
 b=JNpWzlNEpclO/ohr98dLwvxRlfysVTJm4B5eZaaWvN4bwZxtioA9uc7WVpfanzRWz5
 pULdJA+Wd0GBjvQAVOAHcczsaxRiIM1mbZGxiO5klN/dO52MAFVUAyJ45H9bbckL4M5h
 YInhvB55SeuLaVY2QXhqHKSTsawhLEMoE6QrP/rTH5MNulYn3Uho9j/zv2KQTmUTvC+/
 55qsWGDhYIU5fUAUn1xvFjURYp2jHLN9UiHYBgbjOOUpgYkKBtrWmqgiDKTwT21bRWh5
 v4rFKkIacQnaBLwjLtWHTEOXLB1E6LwbELtqha+Sj/1oHtqrULeRAbheiPUi4qw334Ac
 aT0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGZ3b0NZ+kKNpw4i4dMfhPue9Cg5bT7BgHl54uVMpeJsACSBbbd1/WmpIO4PD/C94aH3LDVsLn8nIzo@nongnu.org
X-Gm-Message-State: AB4q+uEVaILfe6Am+io/VsbjLLLDQjHMIWfkQFKEfFDSzMaRQZ6EzBre
 sjo1SxTGBeRmDP2Ojuau00o4hhN3BqEvWwk/ayzzNRu3Xe+NJXUIic0sJRhtc4BJzcA=
X-Gm-Gg: AZFdTZczofDQ8T2k1pJQN3sacKj+ooiio7W1LwXVLf/WDyr2FVHW+gHOI8CRGFbvYFU
 zTlndB2soQanQwa6LckuCsgbdJyfNKSl3rohTuTgKaFAc3c8DAVY7lbO09tRsBVvPi5eZSViVjj
 cLVNBLKhPF/JX/q9/RpeBnnJP1WezJn6S6U4VpN3HNvRnaF09NefM6uXRB1S+EtkS35SUDO8GC4
 35VYrFtnPOIWE4AowhT+MHN9kQRowgTL8sSLvnZqPrGWmjfVwngl98mGbZME1TsFVNvymAN6t1t
 eXzkwFttpNwJpO0gmExEIAzpVFEG8d9j8v8PNLY05g2SeugqWMMs0qr36IBpag6+NTfM4nJweNi
 GvHYtRGfi9webKhNHDPSjURybiERx7eio68bhnH3YU2R+hDZc9BjrFjafuxLEeARJvKv+aE99U2
 F7Ps7zq48a8A6I8iix8kpqclBVeAaeaWntZII1Wfq5rUIbVa8+2zYAFb0poWiiz9cGDr0fwQ+v7
 PUwaxY2bDkdZEy3hNiGrR+g/EEH/wtHPEFZ9L65Wxvj9zNWhdxJS58p3Y+PcnCnVEK/MY69hxph
 iruI5IP7M4cuSm9S5smp+mAN+bZcHHu27OxlCjCXh4oRyiYR5NIRFPk=
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id
 5a478bee46e88-38b181e6c60mr2111980eec.2.1797937643353; 
 Tue, 22 Dec 2026 03:07:23 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 40/52] target/xtensa: Restrict xtensa_breakpoint_handler to
 system mode
Date: Tue, 22 Dec 2026 22:01:23 +1100
Message-ID: <20261222110135.3769238-41-richard.henderson@linaro.org>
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/cpu.h    | 2 +-
 target/xtensa/cpu.c    | 2 +-
 target/xtensa/helper.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index 7e1f10366d..5ed070657b 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -594,6 +594,7 @@ void xtensa_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
                                       MemTxResult response, uintptr_t retaddr);
 hwaddr xtensa_cpu_get_phys_addr_debug(CPUState *cpu, vaddr addr);
 bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
+void xtensa_breakpoint_handler(CPUState *cs, CPUBreakpoint *hit);
 #endif
 void xtensa_cpu_dump_state(CPUState *cpu, FILE *f, int flags);
 void xtensa_count_regs(const XtensaConfig *config,
@@ -623,7 +624,6 @@ void xtensa_translate_init(void);
 void xtensa_translate_code(CPUState *cs, TranslationBlock *tb,
                            int *max_insns, vaddr pc, void *host_pc);
 void **xtensa_get_regfile_by_name(const char *name, int entries, int bits);
-void xtensa_breakpoint_handler(CPUState *cs, CPUBreakpoint *hit);
 void xtensa_register_core(XtensaConfigList *node);
 void xtensa_sim_open_console(Chardev *chr);
 void check_interrupts(CPUXtensaState *s);
diff --git a/target/xtensa/cpu.c b/target/xtensa/cpu.c
index c193396928..ba8ed91e6d 100644
--- a/target/xtensa/cpu.c
+++ b/target/xtensa/cpu.c
@@ -339,7 +339,6 @@ static const TCGCPUOps xtensa_tcg_ops = {
 
     .initialize = xtensa_translate_init,
     .translate_code = xtensa_translate_code,
-    .debug_excp_handler = xtensa_breakpoint_handler,
     .get_tb_cpu_state = xtensa_get_tb_cpu_state,
     .restore_state_to_opc = xtensa_restore_state_to_opc,
     .mmu_index = xtensa_cpu_mmu_index,
@@ -353,6 +352,7 @@ static const TCGCPUOps xtensa_tcg_ops = {
     .do_transaction_failed = xtensa_cpu_do_transaction_failed,
     .do_unaligned_access = xtensa_cpu_do_unaligned_access,
     .debug_check_breakpoint = xtensa_debug_check_breakpoint,
+    .debug_excp_handler = xtensa_breakpoint_handler,
 #endif /* !CONFIG_USER_ONLY */
 };
 
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 02627ada7c..aa012068de 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -206,6 +206,7 @@ void xtensa_register_core(XtensaConfigList *node)
     g_free((gpointer)type.name);
 }
 
+#ifndef CONFIG_USER_ONLY
 static uint32_t check_hw_breakpoints(CPUXtensaState *env)
 {
     unsigned i;
@@ -249,7 +250,6 @@ void xtensa_breakpoint_handler(CPUState *cs, CPUBreakpoint *hit)
     }
 }
 
-#ifndef CONFIG_USER_ONLY
 void xtensa_cpu_do_unaligned_access(CPUState *cs,
                                     vaddr addr, MMUAccessType access_type,
                                     int mmu_idx, uintptr_t retaddr)
-- 
2.53.0


