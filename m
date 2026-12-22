Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E71606A333
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dOfVjy14
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxfl-0000Xt-HE; Tue, 22 Dec 2026 06:04:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxfG-0005df-0p
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:04:18 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxfB-00022f-NT
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:04:16 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1592951eec.0
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937452; x=1798542252; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kRzkXvNvnFV9RvM1EL2qrng7yj9m7YYnM6IkrXudX48=;
 b=dOfVjy14F0aa25Fk+JuCnWW2Z8FeAgyGxEc725sInq9fRoUb7ylElZ47O+3+grXcPK
 IyRJ3FfSwoAExZSmTsVwZkDu0VdihJ/WoGAiNOLqxpY5XG0v8iPiIYo5uLRKiASGmHd9
 s4EcQ/caGatrZ6jFScH8eecPdUARyzNU55BSIdwiBA6uXCNF61Sl9rtDqklSpoGs/ob8
 JnDeIpYxM7kXB6zxbrQl3Rk5YHKYJxvtfXlNNVVfk7pmTENet/uQkVIPlqaKXwbWSScH
 yC7hPjrj0Jy92gOoQqUyRbNKd8+oOlQGzUFcKF5WRuH9QTJlM0QOcnwe0Q/9YRJV1G1v
 119w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937452; x=1798542252;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kRzkXvNvnFV9RvM1EL2qrng7yj9m7YYnM6IkrXudX48=;
 b=yLwi+SwLB5NIehOkXBoHhvj7y46NCh1zIM2vI4mDuVMgzr3Hqg8ovaVsX5ZqES6DM1
 UAK6sFW/uuT8HS1B7JBbSR1SckjT5Fc4tdcTE8IOZ2eV96qX1kDb3rMacNKaSA2PkIpP
 cHvCYlNWIX4XoP8eC1048AtLzHv2ghGs0VadwXpyF+LU852noZRhKVcWWScryZO2JOTp
 G2TwNXZZiLeX+fCqSp8M3B1V1zGPA0U399Wl7rrEafBGkyG6CmVtSCz7Y0RbABfBAsNS
 c0rUXS7AYO1QzfqGyLc41L5wNjybwQMxjaideAwVmsH2NKDAvHH8nfa9sBXfG5eiF9t4
 mKBg==
X-Forwarded-Encrypted: i=1;
 AL+hErGDy1wEeXskOH22Iy8AGSiJRem5QqXx15oyXCBlTDv0PlDqo8TaNlPqLKM44H/Z43fB4p5fHBPSsKAD@nongnu.org
X-Gm-Message-State: AB4q+uFLsS2oUGar1qFzKuL8wRcDPKQnjLAbvQ2tEnEwI+NUKVL2RRMO
 KcRsaLs50gAqXdZbKrFoCv1iOwDScaG2ioI8sQStSdF7VhLPdPN23I1cirT0xotx4MR7++rymld
 zwFCXnFk=
X-Gm-Gg: AZFdTZfgFdKrh84XpPRowPT6vEyGe+bCjq7e5O+BFQ9hNKgAFcRoM8V/I2a6Jt5HJ3a
 EFT3XOkaO7b/licB++EX9dIWllEtL3ZevHLrwhXon8vyFzylIB4eVQzbCIfzQgw2909mL8qoatR
 7Hd84naT0D5Inqugy7/gYTbC50UpOLWJ26HR/um3cDYzUPeKCiiWwWRyMuQTHlzVox/tC51//fH
 D2be9f3CSugswKVrYgmnXfGESvJsyaeFLNdZAD6sSrFwltt66LM9vXIdTLZxXpO/Bavbr0Yychx
 WdnitViCzDne9XEOrTTYjSXkTG7hBPeRCenZYNyb9rqYXreCfv1O2f1Z2N9O8Spl7V4wvw1uSoE
 L3DztnAkPeR4KZL6u4ve2gBYfpqd/zwMtdpLdmZTm8FyX0c5s0Kn9sMZWNBaDWV2hMyOK9XzwtO
 IgMgFGX9ECofF8AZWtPCPSYCfYt4SkpJDJhGGBIFObIf94IE5r5ukVTBcW4LiQjlzG/0SpS+TxQ
 uwFb5VAzJhAr6Kbtk54fCXeZxVXbPh5PeLcgopzCiK8LmsRyRx1R/2fphWgeNywEQkZq1QB5/83
 7AQPiCS4vfDP1GbEgg6hEuFagv8Aazs+oTuJgyOZ0On0bdTaA4dJfpOrhKVQFfp3NYnaMwGs3jv
 K
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id
 5a478bee46e88-38b2785a3c2mr2465447eec.7.1797937451969; 
 Tue, 22 Dec 2026 03:04:11 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.04.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:04:11 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 38/52] target/riscv: Set badaddr in
 riscv_cpu_debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:21 +1100
Message-ID: <20261222110135.3769238-39-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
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

Setting badaddr in riscv_cpu_debug_check_breakpoint was a minor
buglet as that function should only be testing if the breakpoint
should trigger.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/cpu_helper.c | 4 ----
 target/riscv/tcg/debug.c      | 9 +++------
 2 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 68dcc065d5..dff47a7d8e 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2264,10 +2264,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
             break;
         case RISCV_EXCP_BREAKPOINT:
             tval = env->badaddr;
-            if (cs->watchpoint_hit) {
-                tval = cs->watchpoint_hit->hitaddr;
-                cs->watchpoint_hit = NULL;
-            }
             break;
         case RISCV_EXCP_SW_CHECK:
             tval = env->sw_check_code;
diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 4f29be571a..282478554d 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1018,6 +1018,8 @@ void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
 
+    env->badaddr = hit->hitaddr;
+    cs->watchpoint_hit = NULL;
     do_trigger_action(env, DBG_ACTION_BP);
 }
 
@@ -1028,12 +1030,7 @@ bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
     int i = bp->id;
     trigger_type_t trigger_type = get_trigger_type(env, i);
 
-    if (trigger_common_match(env, trigger_type, i)) {
-        env->badaddr = env->tdata2[i];
-        return true;
-    }
-
-    return false;
+    return trigger_common_match(env, trigger_type, i);
 }
 
 bool riscv_cpu_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp)
-- 
2.53.0


