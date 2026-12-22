Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5CC606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qeEHvmLo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxfd-00082d-Dk; Tue, 22 Dec 2026 06:04:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxev-0005F3-7O
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:57 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxes-0001xF-95
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:56 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-33fb4680717so1658739eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937433; x=1798542233; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TsIUVCfP3UXd8UdGyUNzhffgFbGWHbBzsI+8sgUY1/M=;
 b=qeEHvmLoSmI4VzCWS4FE1umtY2b7FTOKne9WyJh0s8eYzMEgAYOiEE5IfvlD9YrkJz
 GXQrFP26Qb8CZZFbhM+NCYP90IMWdU8upzHYdxP1myhuB2xLVcx7rE7l3N7tV1LKLU6V
 ZtRspV/KOwafVZzQfVslrEpyyz5125lsW8HiVHTgBYPez/fExq1pJlVt1nKvbA4VBPYi
 0/FxvcGoTuR/CDuMnSG0UIh9alrI/Q5CB6nvYzVXX9ibMTBWRr2q0l/A2KPnSQsczlem
 EthXjOb4iaHRdppG3K8jGgFqhExzn1WL1/tZsrID2rBwuZhWOqt6UEFazmPn2su07qYe
 5A0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937433; x=1798542233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TsIUVCfP3UXd8UdGyUNzhffgFbGWHbBzsI+8sgUY1/M=;
 b=LxHrtQERy1Wj8Y+Ih6d2YcWi9H8FkCqD9/S3expsFo3tErUjHv6PLzxZ+pzU+kA35q
 Lu0OsI7UyTViU+/xpSPAkZ5fnluxjx3BETNIHvGnQ+Gtg6kIIskmt1/nT6Q/YrBqhgvL
 uhZPbivLfdy2ZZUUwnbevBX5LDE/L8lcBJ45j2yuCgfsWblhFXpDm4Yb9+OQXTWv9hqN
 TvTjMGUyGE0ImAPtBYs2p1xwapHQrFgN09ObY6b5BomZbdSbqljK1ttf0nvFK6nZnOME
 Anou9euXeT3uE3tvQodHLoWVIoeRtvZodeTI/56oiqQFmTR7iSbru5TZFLTNOtqlhf59
 3kiA==
X-Forwarded-Encrypted: i=1;
 AL+hErE5N2K0JEbsgqsUIO47/YJb65SyyVkzqTV/eRMSFKbrmssT9Xwpxc7pYoktT5QozAYvla983lOMR3Go@nongnu.org
X-Gm-Message-State: AB4q+uEuhI8Ru0+w/EQlsWvXJDyV2KvjRfql1jptj/Iua4I0G9yXokA8
 UXYtu5IVXVEzen8v1xsEF4StJnNBqQEk6/jwTxyDBB2heOMNlIR4JVYQr30ZtFctdbM=
X-Gm-Gg: AZFdTZcM9IyWMfxZ9e5wKhXof4jr+egUjgbzqo5tJYfsr5NWCF2M4b0KcS5kmDSXiap
 6lTiCpNvhUYl+10uh5i1iDRyO1j6tL2jfKE7PPcZ/sWHDJgWDz0jGhkz5y51/OqizLT7Jo/Sq5y
 I7j9ezbvogunCeQKkSATbd+DW+e0+DS8+hEj2iKOqVrGns1saiuZS1s8lw724mvkBcx15Sfk4Bf
 kk2EEDAwbeVic71FkRddIA/mQbPNruCI6talfLD6TIhaB+0rZ+E1E1j2FMyj/xgtNK5ARBTcm5b
 6Yvq5BM0u6F/awQlqVqD/Vy/oHuSGYrgqbnAJ56EfwUog/JTDR5jbl0gib8jN1McONfPLLLTYVP
 WvbkvOEmT5eUW25gDnTqL/ah6TRaKDJF1rb0trQG/XmogMyO52R72VkYz5COS80wxYVIqXQC5X9
 4128pjvktiypnlqk6P7JfGEV75hjuu5p9NT2HEtZ0ZCAddqtGYnK44GX8loh3u4OLnR5XOjItvL
 F4qL2vGip8nWL8lv+Q3moKM2AZ3l2o7pMKUGPp3NeTPwrfJZTAq0o1UExq/72wiT7vPrp2Iwl+T
 zwhL54d5lvkuArX338xE5Gs69nCm8Au/c1vb2Bs8VxpGsl1prPFswwU=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id
 5a478bee46e88-38b278d06afmr2580957eec.8.1797937432641; 
 Tue, 22 Dec 2026 03:03:52 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:52 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 33/52] target/ppc: Simplify ppc_cpu_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:01:16 +1100
Message-ID: <20261222110135.3769238-34-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1333.google.com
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

We don't need to check PPC2_ISA207, because that's already
done starting with register_book3s_207_dbg_sprs().
Replace target_ulong with uint64_t, as we're under TARGET_PPC64.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/ppc/tcg-excp_helper.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index 02289889ac..b7cb813348 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -331,23 +331,19 @@ bool ppc_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
 #if defined(TARGET_PPC64)
     CPUPPCState *env = cpu_env(cs);
+    uint64_t priv = env->spr[SPR_CIABR] & PPC_BITMASK(62, 63);
 
-    if (env->insns_flags2 & PPC2_ISA207) {
-        target_ulong priv;
-
-        priv = env->spr[SPR_CIABR] & PPC_BITMASK(62, 63);
-        switch (priv) {
-        case 0x1: /* problem */
-            return env->msr & ((target_ulong)1 << MSR_PR);
-        case 0x2: /* supervisor */
-            return (!(env->msr & ((target_ulong)1 << MSR_PR)) &&
-                    !(env->msr & ((target_ulong)1 << MSR_HV)));
-        case 0x3: /* hypervisor */
-            return (!(env->msr & ((target_ulong)1 << MSR_PR)) &&
-                     (env->msr & ((target_ulong)1 << MSR_HV)));
-        default:
-            g_assert_not_reached();
-        }
+    switch (priv) {
+    case 0x1: /* problem */
+        return env->msr & (1ull << MSR_PR);
+    case 0x2: /* supervisor */
+        return (!(env->msr & (1ull << MSR_PR)) &&
+                !(env->msr & (1ull << MSR_HV)));
+    case 0x3: /* hypervisor */
+        return (!(env->msr & (1ull << MSR_PR)) &&
+                 (env->msr & (1ull << MSR_HV)));
+    default:
+        g_assert_not_reached();
     }
 #endif
 
-- 
2.53.0


