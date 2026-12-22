Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B03606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xeIfOpq+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxfX-0007Ht-9z; Tue, 22 Dec 2026 06:04:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf6-0005Vr-9E
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:04:14 -0500
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf3-00020U-JK
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:04:08 -0500
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so612830c88.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937444; x=1798542244; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nV4/mgKQ45M2pbZL1bYKl8N7+WBOTFFnKfJOjOyk2Rk=;
 b=xeIfOpq+pp2bI0DUf6yzKUlUa4TZ685UWk1N9PaeMFZ++XSWjFBAW//B9MkYi431V8
 UcOqBSQGvKTfuJ6cBmzTSfjpZXoKuypS8DTEwGEGVNescAd2aZN4A8tjVVRZUOaPu9r/
 OgFc4tINgkiHcAwBeAIgIwj07Qq8uaoqHiFVPjriay2RDyzTkaxO8tskcRGHccnqf83e
 PrwGLx9UX/oQX4nDAVj830SKKCbqI3bfDcvnuSDlDFvTD/GKwziHjE4+Bf1JkCUbr/SL
 WCtfZDYb0YJIaKuVWaz4vJmdB91cJNUa7h5NvbkmSUoBCYJIwJQLNXowVZOUzmXdz5Bi
 SYZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937444; x=1798542244;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nV4/mgKQ45M2pbZL1bYKl8N7+WBOTFFnKfJOjOyk2Rk=;
 b=bBkiCQ+8qsZHgKVrlrfohJktt3RG7zGKleB5QQZzQ2FVrwX4lSH8RQdL4MZg40KAZe
 kcDqo3f+H+lIzZ8juLMj4Vtw13Yb7FOWkNnyWDPfPN8bhu02ubXJmi+EIbYGfcy7/+ii
 T1PTx6ANdYHVoL1o0jDhL3NGi/pTi6rwJpctXOqH2zBpTrmtTA093uEjRiC8jExKeV8w
 73PiCCqyV9PPFW+2kXYWtsRRfHU29vvJgGPS7fyxVLJA/oKYi0ngMM8sgmReYMYbpwcE
 sVUGIqnjnagvpIjjgY+aJxDQLmOESRGd6WFrPdumCAhzJhgdqMrQPeSn95sBs76oZF83
 p19w==
X-Forwarded-Encrypted: i=1;
 AL+hErFVUVvXvIBs55WYU6xjjVPRqSGZHutWPX/jch4IrT5W9o3dwON93/Rx5z2Bt3UVV5LYQ76FcW4A7idk@nongnu.org
X-Gm-Message-State: AB4q+uF6/ycQt85wQTFHCUJ707n3nvZqS2nCJ0gdqZHrdhx3rj0BtzCP
 j9pBSodpQFv+w/u2aSbcKvxKZ6Bej2xJCkhojYKLUhMX2FuZ4rFrSOn9ZzlovoJEQRQpBquuUXm
 6KQv7v1k=
X-Gm-Gg: AZFdTZfesqv91z54u+PuwHQt/5ShtqnfIeKPi+QSY0CnAEjgv2LTiYQDLfunQwxrcNn
 167OM4uN8DwGQlQdCv1orQcKvSKjnZJDwhFBWSlavV6ZYDcINCpP1w9UXjs/FBsoO6At3d715CQ
 mFaJbxYbx0GNF9jThEhXb6Ta6CQ1uioMXZ43rcMkEwaWUz3bnjezP3pAF22pUz4ri++tgWLJENH
 NcpnootEpe4a4gGFTJceg/u1BymCJ13dsZ3+um0D8tWn8/ADvBd9zuvX/Kk+ewaXeSzHVTPPhnJ
 TqvkuWAymq2JJofzCcSMrxcLyiRUcGe/z92vOOVkhyBrVG6aONYuHRPGxM72L5UviJMB8Z9Yv9w
 H66HL7w2kEA9zD3zrPH2QdXGZJr+/y2MkzwTF7RM2xKIHIuL46THfUucFqu8bZ3ttoMbz8bf4wz
 gFviv3cGJ//iGNIr2QrRFh46mggiQK8t4FTZDk8E1/cuUvIo4GMMO7ZWwRs6i073pKJVOUSOa9Q
 3qD+XMf5SkXTyxupVNUoGjjyM6hjqQkDNsP8fuwx8gcIlXxP6nsjjNg4+hmyaGSNB35i1SeKlvk
 kMZj0ffwd9/nfsbLYFb+jAwnuNRMwMULBHzMuT3pZi8gdZ9m8gWDJGRDOXwv+THY/gq239f47dF
 9
X-Received: by 2002:a05:7300:dc10:b0:389:aca0:ed41 with SMTP id
 5a478bee46e88-38b27948cd4mr2212213eec.27.1797937443692; 
 Tue, 22 Dec 2026 03:04:03 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.04.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:04:03 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 36/52] target/riscv: Move debug_mode check to
 trigger_common_match
Date: Tue, 22 Dec 2026 22:01:19 +1100
Message-ID: <20261222110135.3769238-37-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x122c.google.com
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

Testing in riscv_cpu_debug_excp_handler is incorrect.
At that point, we've already verified that a hit has
occurred.

According to the comment we need to stop the hit entirely, so
place the check in the common subroutine of
riscv_cpu_debug_check_{watch,break)point.

This will in addition prevent itrigger_match from firing,
which sounds correct, as if we'd missed a check previously.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 8a6eb29002..d5d2ad90de 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -437,6 +437,11 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
 static bool trigger_common_match(CPURISCVState *env, trigger_type_t type,
                                  int trigger_index)
 {
+    /* Triggers must not match or fire while in Debug Mode. */
+    if (env->debug_mode) {
+        return false;
+    }
+
     return trigger_priv_match(env, type, trigger_index) &&
            trigger_textra_match(env, type, trigger_index);
 }
@@ -1013,11 +1018,6 @@ void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
 
-    /* Triggers must not match or fire while in Debug Mode. */
-    if (env->debug_mode) {
-        return;
-    }
-
     if (cs->watchpoint_hit) {
         if (cs->watchpoint_hit->flags & BP_CPU) {
             do_trigger_action(env, DBG_ACTION_BP);
-- 
2.53.0


