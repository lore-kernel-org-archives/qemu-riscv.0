Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9676C606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ku9YhLaF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxe0-000321-2t; Tue, 22 Dec 2026 06:03:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-0002KT-QG
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:46 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxde-0007Of-Jj
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:44 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-33fb4680717so1656351eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937348; x=1798542148; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0rr/45fmM3fff2gJJ+KvyG8w37MFM51K06BK3UCWfso=;
 b=Ku9YhLaFJCl4rRvCiMZ5N0pP+7vrnzz0Ot60yn1Wfi75Nr5DxlUcYL0uJDGpF/IRom
 EjHADN7C3Ts74Yxi2Zt22CNK+IOVhybH8asO+ywTK74d87S/jBdezwUACESivSyFQYId
 UYqskHXlkmaS9Ibpaag22XisE1Nzu3hRSMI5qInyXp9BqiAkTiFd/H5cAZt/6WkO2wMp
 Qrb0gVmlZBQYGFM3CM9f0boZZSVGfqaheDwZRDRzf5celYxxtEcwIFBnVTAR3aYaWzPw
 o6oaDTNOVXBnyqvLuUZv79/Ptdzzc52LsvBJEn6x9iOCxVemiOIxcKmvQAqsYvGOqlEG
 7PJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937348; x=1798542148;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0rr/45fmM3fff2gJJ+KvyG8w37MFM51K06BK3UCWfso=;
 b=HkFCBVo6uPcVgt9aLPEktlqfndR28dokFexgEsKBoxjntAxjnRKhs2hoZnSR3+CBFQ
 bs1Pl6lan84a1AfEuB3z18hQ98XIN9EZvgSmG4Skl4b/Uh7biNraNkYV8XUgu6EPLLNz
 D/9BjMCjjhcW7huJ4eIpvWIvdDaRKFrwAeJUSb2DqsmfzaSeSxx6fDVY0zRvFBNf0p56
 9xkdgm7O2kNWYvVK2jI+Fgi/yISV8HpgYuXzEis7V4YsgDoFti7RfWkfD5d/Tz1+WS+N
 QOqC1SvCnXP+cGNfts6J1VKe/WdHsdHpi/PKjJWSgTZmTsiy8X3ho2ScwVC437sjXPbq
 KIqw==
X-Forwarded-Encrypted: i=1;
 AL+hErGzYJU59efLjuV+ksfGDBsEFX/+9oO02AlIOZV0WSuSI4Us+03ajlAd6qt6Eb9Od8DsudWJmNG0soCH@nongnu.org
X-Gm-Message-State: AB4q+uFy3KUwEo3/SIBsu/tfscX9NMEPglgxPQODFOKio6u8bj3+O2m1
 urWhK3qvpVMP/4un5m6E+lDxUFy6pih5EfDa7HA9Idm4svr3FZsarn+ef3tlkmEemVs=
X-Gm-Gg: AZFdTZcMAPVCJcoWM+/QZAKuuCoIqldZ9sEQM8/G4LfR8vOBs+UsazPI0kZvVTT3cD1
 6BB6u1sB9VljA7FD9dHxIJZggxX1aPqp0LyQ3RSe19LIXK8YPud1dUAsfXtYSiN/z2sFbIco1WP
 g0wcHYKrazpcCBfuVPNrSCq3OlYICXfrsrfBJTRxfs3UEodf2bILCFDS9sPARCvZMEgsKVgInzM
 CG4oB8jUJW7UW49xExgrJ/zFQGh/X+0NHpqBCWuA/URa6SG/oSVLIKfTe5KzV2mbWqUQtA7fZL3
 ghTSns8cpsYwDIZFQ+I/utALq9VwfPAQd6fUJHz+8YVqyfCq7gUWPH9SncMegSPvnX+J1dh7X/y
 fnI22H4VuzUFp4OR9pzVfFtgznpoNNvu2GiCM3WvktfNZGQTr/pgKa4alJxZBpn5Zs3vmZXtCY1
 Z5ndFWk6/mGuUepUtHlaToAP6qdeEfcZ9JfdtlmVvr5gCV14wNXZIdVkzRNgB5zaxiltqPBu6xy
 kNCtj3bXwPSVIuwEp6cwmL9cIqSP/bunNCX9/wwTxoPQmM1O48iQ1nsuPeoKnNtvxK9FaDdPzv7
 guAXblmq+9pX0s3EwwjzGUYsh6Al2f2X8obAIcN61d5g4+AL6g9oR7Y=
X-Received: by 2002:a05:7300:434b:b0:386:ad3b:a48a with SMTP id
 5a478bee46e88-38b278cf54fmr2533808eec.5.1797937347726; 
 Tue, 22 Dec 2026 03:02:27 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:27 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 11/52] target/arm: Use bp argument in
 arm_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:00:54 +1100
Message-ID: <20261222110135.3769238-12-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1332.google.com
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

Use the matched breakpoint instead of looping over all.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/debug.c | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index 519a06fbc7..2389830b2a 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -331,7 +331,6 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
     ARMCPU *cpu = ARM_CPU(cs);
     CPUARMState *env = &cpu->env;
     vaddr pc;
-    int n;
 
     /*
      * If breakpoints are disabled globally or we can't take debug
@@ -363,15 +362,7 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
      * TODO: We would need to look up the page for PC and verify that
      * it is present and executable.
      */
-
-    for (n = 0; n < ARRAY_SIZE(env->cpu_breakpoint); n++) {
-        if (env->cpu_breakpoint[n] &&
-            env->cpu_breakpoint[n]->pc != pc &&
-            bp_wp_matches(cpu, env->cp15.dbgbcr[n], arm_current_el(env))) {
-            return true;
-        }
-    }
-    return false;
+    return bp_wp_matches(cpu, env->cp15.dbgbcr[bp->id], arm_current_el(env));
 }
 
 bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *ignore)
-- 
2.53.0


