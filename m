Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4DF606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k2+IWHWj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxfQ-0006Sb-Gu; Tue, 22 Dec 2026 06:04:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxfJ-0005hd-0n
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:04:21 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxfF-00023j-PV
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:04:20 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38af265f23cso1047087eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937456; x=1798542256; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yH7gJ0ZxUpRRY+9a1H7Mt0dIhOKoK2NyfV348aXHojY=;
 b=k2+IWHWjThoLRwOxQ2Zcv2+k7OARu/UEaSyKcJXCNSnvedSefppGtMMmopADzd22NT
 2T43lF2vlGiUWhLU2x75gbPjpHjV8NGA+0XOnQlK+6QKZZzaWK9ipA0IyqwcPYlookJ2
 rQb/OC8uIOUqpgV7GfKSZ7SJROC6QZtGm5m2vT5r5dbVnwnOmKB80mN3o5X4i8EgZ4hX
 lxW7AyrptRJKSBmEtzBfsg1CwByEYBLYmpSPqEcws8PxoFu3Lp6dNfN/z6xBf4yw8CmW
 sbwcHTh2VEBDwgULD+WaluxLuHlUwRUWL4e6uuZmUWIZ2f13GNsuqJuaMqZwPBYqJkin
 YIeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937456; x=1798542256;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yH7gJ0ZxUpRRY+9a1H7Mt0dIhOKoK2NyfV348aXHojY=;
 b=CrJKJWxThqraTsXOquxGk2DGICbfS1SVxF8RJJjBI+6oiGrekeG75F6zfkLS5jzfHU
 JVXh0hlbVyEsqkO6U/ZMCFDAA5QHiguK1vqxBgTa/zbAWaWe2WTHU6jUClMbn+VIDSkG
 jyxStbYiq8ZahxwCWCQExQTbZbJzyx5oAWWk/NPqXCbJzn8F//YqItDjOf4myJ3xD6EL
 /Koe+frNtuSkut0PKmL15rgxRd2gYup8ELheQrnakg7U2tG89Zz0PQFxN0DbBqtDifV6
 U29sR90HglIKQGxLog0LnHpH6oqxiLK/qktwyjj7JUfeZKtTt88PX7PW59i2NH5x86W2
 W5Xg==
X-Forwarded-Encrypted: i=1;
 AL+hErGlNxWCAti9RCIYi2FGXcAggkTIt2IcJMIwXLRtxiC4wAbA5jEuQqnUn9J0PKv1QpQq87LxvSLRNecr@nongnu.org
X-Gm-Message-State: AB4q+uHFtgGuJ3uuVYS7vkVUqL8BVDgnixnSOIgkGuxyO6GRgPd+qpqy
 EJWkgZbRgT9GSjXQm+/wIFQQRyiTw7VVVhkMU/6mVDWIrAvldS3Kha/K+L1go8NTgK0=
X-Gm-Gg: AZFdTZfq8WRYnmi09iq6U+p6cyTX8wb6g7R4FiQhOPA3rADsW83vV9xiOgpa92SGssQ
 6sWQ49bpmpOckqXg/xNu34U/6mKhyKC4lm3INpNyFGJLWf26Np5FyAY4q40OwYP55OfsKHWnPDP
 pmhEDEap0gTHtV/U+F58lbJA/pwu+tfxc9BwUDAfF0/iNLECyEmTjNt/qblkGtHWsYhBnmkD1ZA
 Iakyosy23VsCcBmLqdUktWpV4CKN1sw24fASmCow2llgPswdRl7nSjtJ2GhiXAjprRZ09K1yhL4
 N9rlVthsjGZbKo2cauoa3HADAIi5ov++C2oktUFgZgz7L84j3YSZupJmgzMrMgJZPwfcyrR4mCQ
 nGaDHSZn9mKmW7LP5T6AHryDK4a0ZFarNX2YBI98rqHO68bUZPsUVFejgjGe7Oa5mrL+CQ6PUkV
 UER4BCpeJ8CPK0VmpuaZEq5jSo4tRh7eJwRVJgzSuXqMQKg5MD1wwPkl1jw+Okbj8IRk1FkPwpM
 VtrU9cwsIBR2EML5ID6X4FLnUOCYUpxc+krLN0evHGkUKSYNBelk7ULhCY16j7CszERQ8C1hWG8
 C7iQ80g37a8NEOdUIhMk05dqo3WKMnyxfLSrSUF1ScLlehho7UQRv1A=
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id
 5a478bee46e88-38b27837dc3mr2579268eec.27.1797937455872; 
 Tue, 22 Dec 2026 03:04:15 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.04.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:04:15 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 39/52] target/riscv: Merge riscv_cpu_debug_check_{break,
 watch}point
Date: Tue, 22 Dec 2026 22:01:22 +1100
Message-ID: <20261222110135.3769238-40-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These functions are identical.  Rename to
riscv_cpu_debug_check_bp_wp and install in both target hooks.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.h   |  3 +--
 target/riscv/tcg/debug.c   | 12 +-----------
 target/riscv/tcg/tcg-cpu.c |  4 ++--
 3 files changed, 4 insertions(+), 15 deletions(-)

diff --git a/target/riscv/tcg/debug.h b/target/riscv/tcg/debug.h
index 03cc6740a4..063e508dab 100644
--- a/target/riscv/tcg/debug.h
+++ b/target/riscv/tcg/debug.h
@@ -148,8 +148,7 @@ void tdata_csr_write(CPURISCVState *env, int tdata_index, target_ulong val);
 target_ulong tinfo_csr_read(CPURISCVState *env);
 
 void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit);
-bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
-bool riscv_cpu_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp);
+bool riscv_cpu_debug_check_bp_wp(CPUState *cs, CPUBreakpoint *bp);
 
 void riscv_trigger_realize(CPURISCVState *env);
 void riscv_trigger_unrealize(CPURISCVState *env);
diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 282478554d..1886fa2d97 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1023,7 +1023,7 @@ void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
     do_trigger_action(env, DBG_ACTION_BP);
 }
 
-bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
+bool riscv_cpu_debug_check_bp_wp(CPUState *cs, CPUBreakpoint *bp)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
@@ -1033,16 +1033,6 @@ bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
     return trigger_common_match(env, trigger_type, i);
 }
 
-bool riscv_cpu_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp)
-{
-    RISCVCPU *cpu = RISCV_CPU(cs);
-    CPURISCVState *env = &cpu->env;
-    int i = wp->id;
-    trigger_type_t trigger_type = get_trigger_type(env, i);
-
-    return trigger_common_match(env, trigger_type, i);
-}
-
 void riscv_trigger_realize(CPURISCVState *env)
 {
     int i;
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 5834ec1524..86a22da0bd 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -312,8 +312,8 @@ const TCGCPUOps riscv_tcg_ops = {
     .do_transaction_failed = riscv_cpu_do_transaction_failed,
     .do_unaligned_access = riscv_cpu_do_unaligned_access,
     .debug_excp_handler = riscv_cpu_debug_excp_handler,
-    .debug_check_breakpoint = riscv_cpu_debug_check_breakpoint,
-    .debug_check_watchpoint = riscv_cpu_debug_check_watchpoint,
+    .debug_check_breakpoint = riscv_cpu_debug_check_bp_wp,
+    .debug_check_watchpoint = riscv_cpu_debug_check_bp_wp,
 #endif /* !CONFIG_USER_ONLY */
 };
 
-- 
2.53.0


