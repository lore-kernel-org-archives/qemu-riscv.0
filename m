Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246A6606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mtUDkUms
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxe2-00039f-0V; Tue, 22 Dec 2026 06:03:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdr-0002eA-0k
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:51 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-0008Ea-An
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:50 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-33fb4680717so1656575eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937358; x=1798542158; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QY85tGkDacnOcGhqkOKWHdDk/HWraw6Cq698VMIa4I4=;
 b=mtUDkUmsU1TaHQp75l+a5uaKNRu/RMZ+QDu0yF3QPQ3uu0mtWWZd0LFXVtWO1pJP9/
 H29udXFj6GTZhgF6240srrif6GZ1WIdKQT84+asmXBv3/DFQh7XGa+M7Ok7sDCSU708H
 IJfyBGaW/AOezLlA///Wgs8/2zV+1jW0xuJDhd9yF8aBiEi49U8FzXm9sxmVc7Sh4b2D
 ZqURuN3KagAct3LgT/lK6PdXTIJhxTCI2jNqDPUV7sqQcMXS65J7AChT+XK1hvtMTkWL
 9nQvWTNlAQYGMO3zE3LSX4FqQ19eGf730ZwIGP+WkhhzUoRDLNrXQfJy2AEO8Zw+KD6v
 aIPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937358; x=1798542158;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QY85tGkDacnOcGhqkOKWHdDk/HWraw6Cq698VMIa4I4=;
 b=k2wkhtbhLOGZnw2mxS/c96r5Esi2d29fiOJcgAnsHatVK+cpQjTYGE7zDZAseWiYF5
 uZvSqh/D1bHfTXmmC8DhSe1C650bVtXuyAW53BLDX4FqkT/ZibmTqYaSt13Pyb5c6YlR
 UVOEU8FDoMPGBEtImQ5EX+p/XQ59dkCWG4Y+n0uSfhjqnFfJzLmtyV9jZobRmchqx41t
 0oGZEqeGS0pu+WIvSPLb5ZrFPARXj24g6Jaulf6cIQKcc9GoZ7ODH+njottqaPcKW60k
 KxU7pkwVaqoyiwJPX9gl+efmPOO3EQmQkKgrWvAWAlxQ+rlB5ZtpJuGu8SybTXMjljzr
 KWrg==
X-Forwarded-Encrypted: i=1;
 AL+hErHU+xOyQd2UTB/7HesCPZmJySWGcwd3EySiMWYpR+W3/zalsubmwlM3dZSFrj7IOl5ixyzlhNMeofLe@nongnu.org
X-Gm-Message-State: AB4q+uEP3vxqmwOlo+hR4JHB/ivnfXhhhBOD/bczZ6lUssTXUpHKCsXK
 B4GPXMynM0uaYEb65fLY6WMOR2GLblBGZQfvBgXCAxrH0XNdv22KAAYqIvOXkzufRDEtmU7EH/7
 EpvzgNfA=
X-Gm-Gg: AZFdTZe3ef6aKPszt7Jbr0TMF/0N0NTaIaZEeLMSIQPnoZuLnSWSU7o2ma9j9ZSaSE9
 j+fxP5sez+vEZIIh8koXj08Co0+YkxskKZgWtuAzu/eBaN7rNYqw5YoBUSW2Yj8nB9bKp0MhQA5
 OE6fiMDgk72rZmeAyqwiTHn6LYqVD7spid/uNyVlg7XJMCm8yMvbEUaDRgzmw1Ip/sdeiqdTrCc
 bpV+h3LGAOJfbqSb0dmJ5KTsvJcZhZY+kxs756DLojVxD6TdwCIqzG6Js3u1hVIpKCHGH4vFXy6
 HJC04wAJKcTDV9KOvXDzmqI5q2sJ+9hxxAWspekudFDsfIjS9pgEb2jkb9cxWJGJN7shA3PR+7O
 3gLWWewalA5IOb3j3MBlqUGTv27/lcp/PfA1CX79WnX1CnF9wGx5/q53iutTDy9Cifvtc3acEnb
 QOeC4tNSskDTJ6qo27M08Lszr0uqjcyiT/+Ozb2HU0K9QuQNOXS8vcn42lKpE3L7YJHbU+2hrwh
 LYZF3FZmJTnk6qJVZkhyZcLaRWbFEoS8ng+aKcJIbK9OYnJBZsfJi8lPGnhYBajXpUwrShh+RNH
 7AP03uah9X+rrc0+aQ7lrFxBWFwVJ3NCCLQ8yMR2vsbs462wdN4qClM=
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id
 5a478bee46e88-38b181ea93dmr2524387eec.4.1797937357974; 
 Tue, 22 Dec 2026 03:02:37 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:37 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 14/52] target/riscv: Use bp argument in
 riscv_cpu_debug_check_watchpoint
Date: Tue, 22 Dec 2026 22:00:57 +1100
Message-ID: <20261222110135.3769238-15-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1329.google.com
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

Use the ID of the watchpoint instead of a loop over all.

This fixes a bug in which addr was compared against wp->vaddr,
so that we never recognized watchpoints that didn't trigger at
the start of the region.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.c | 55 +++-------------------------------------
 1 file changed, 3 insertions(+), 52 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 501aad0f15..01fdfb230e 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1059,59 +1059,10 @@ bool riscv_cpu_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
-    target_ulong ctrl;
-    target_ulong addr;
-    int trigger_type;
-    BreakpointFlags flags;
-    int i;
+    int i = wp->id;
+    trigger_type_t trigger_type = get_trigger_type(env, i);
 
-    for (i = 0; i < env->num_triggers; i++) {
-        trigger_type = get_trigger_type(env, i);
-
-        if (!trigger_common_match(env, trigger_type, i)) {
-            continue;
-        }
-
-        switch (trigger_type) {
-        case TRIGGER_TYPE_AD_MATCH:
-            ctrl = env->tdata1[i];
-            addr = env->tdata2[i];
-            flags = 0;
-
-            if (ctrl & TYPE2_LOAD) {
-                flags |= BP_MEM_READ;
-            }
-            if (ctrl & TYPE2_STORE) {
-                flags |= BP_MEM_WRITE;
-            }
-
-            if ((wp->flags & flags) && (wp->vaddr == addr)) {
-                return true;
-            }
-            break;
-        case TRIGGER_TYPE_AD_MATCH6:
-            ctrl = env->tdata1[i];
-            addr = env->tdata2[i];
-            flags = 0;
-
-            if (ctrl & TYPE6_LOAD) {
-                flags |= BP_MEM_READ;
-            }
-            if (ctrl & TYPE6_STORE) {
-                flags |= BP_MEM_WRITE;
-            }
-
-            if ((wp->flags & flags) && (wp->vaddr == addr)) {
-                return true;
-            }
-            break;
-        default:
-            /* other trigger types are not supported */
-            break;
-        }
-    }
-
-    return false;
+    return trigger_common_match(env, trigger_type, i);
 }
 
 void riscv_trigger_realize(CPURISCVState *env)
-- 
2.53.0


