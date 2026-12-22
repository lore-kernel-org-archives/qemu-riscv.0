Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE59606A333
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GHBRzsgx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxe5-0003N6-6G; Tue, 22 Dec 2026 06:03:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxds-0002ib-AS
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:52 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-000076-A2
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:02:52 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38d01d7e090so121396eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937362; x=1798542162; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=q31OpDR153C5gSuEDX2evbji2uAq0yDJHKt7+XXeNtE=;
 b=GHBRzsgxt6549C3pD/X2EDK4cy4ui0syYU7pXFjHGrpW+lF4uWHnmmLWvi61tMto2L
 MmNudSuigQ/mXdPnH9OR9XHHx9qy/0lvIAw45VQjT3mzOUlf9Q2gARjqCrnYNPbcVdR1
 rla1hrHeycA9OIELFPWpT7yVJP1dP4uA0tV2N0n58QHiDNWBk+V95vyQw+ANXIsgmZb9
 0cVVjskoMjxeu21cor+22dp9+zyHBemTeb8P0V/RPcEOY80Qi/gN+r/MZFym/s3kjhXf
 ULE7kQJUxTNikV/eQyWIVqDgm5euBEGf//n1l82mRtO9MWkVOAUCROuqedMzpts8kDzI
 8avg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937362; x=1798542162;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q31OpDR153C5gSuEDX2evbji2uAq0yDJHKt7+XXeNtE=;
 b=jDZgoqzfVgS+mXOPuZBz5ddCsrAtbtLEBVHajR9OqVLVoh08Mn77tr7+RI/dLMaRDN
 n7LOO8I3VZ6j4BxcouNZvm3xVtA/dJo8hWhifnO8gbcmhbif+j1TBBsCkrpGjFFIxm/w
 zEcjpb6mkqrlG9y2S/ntfYkkVYJYsR4qj3c5hX5ele/wmNPj2pDPnkTkLovCugEjigEN
 vhp7vo5CNqpXOU9+CHJ9juU3ZbIEtw1mL0y0U7zDfLCarSdy/MkJ4hQtOAq5QNlcOyk+
 W2LEgph13mGQdMkE5p/T6YddsWbNu187/X+/leivCosCZOncRZJbLrk79/9UrKApYVmJ
 Ny8A==
X-Forwarded-Encrypted: i=1;
 AL+hErEdIrCi6iY68q7Mt2tuH96zaFW/6SWHkjRgyP0ZU1WVRVoizPJJ8ZvLSYbKrJH2FV9WZD5CM4xsCpFZ@nongnu.org
X-Gm-Message-State: AB4q+uF6hXsP8IfT+KbmpPEt40tSObdpvjqRmdwmGs+WeecgWgfmv6Ht
 T77e28TsNW6QIIz2aHZBDZ5fq+gJZgA0zCySewwvk9f+yQKx1mJwyXqO4TpaWq/DhZQ=
X-Gm-Gg: AZFdTZchay92fQnFlt2SSUVzT9kMNMtC1Sza/0b208zrdnkD+I0s6glEz1GGhbY7/QZ
 KMBLKf1eBZDHMROimA9OdRg6p/WJvHAsX+BaNPzmowFmiuu4NvuPllSKg0dOZVZfBF5TjtDrb4a
 fCeOk72OoBCjuCENgy2qVyXN6Oy9jENs1nlQrbVaU4bmnXaiG5LvDkg4WXJfCjjYqISmn6BNDuo
 8UbkiBNiMpGgWiYObOOqnQV0bwAOcR6N7squo+P/pmdOahS63447BSeXb2T0+3CIk9Tk9GQUqhK
 HJcwxfqpaXzzPyNtHNdWBDSYxnqq4iQjZfbAqf50k9WlbxSjnzakpr5FL5nJvJAR1YYyz1HdiSd
 vBqDgrX3lILXgevKhHd0yH6h0jZ9R6h2K19GF2SDzj+nDxFx1/8imHh1ly80JEISk4O1X0QrELG
 ctbBblmlnPq9pUx3YEHSAYr7dW/4MsSND3tJa+f1E8nlAnNNnMOQzzKwqrvn7TPy3WBsy4dtvcW
 lh5TovY4pG5PIAzKfLCSaTSONMDVHsWYsEe1e7+jkSQrH8NShiJ/5DAmE3/TzSWFrzYjq39tqAS
 X9hW14q69Up75Jvra9NRobxYQgf0hKT1/nxs8y9xzDlLNm4u9dm1y5g=
X-Received: by 2002:a05:693c:87d9:10b0:386:b4f1:dab0 with SMTP id
 5a478bee46e88-38ad483713fmr2951379eec.1.1797937361924; 
 Tue, 22 Dec 2026 03:02:41 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:41 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 15/52] target/xtensa: Use bp argument in
 xtensa_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:00:58 +1100
Message-ID: <20261222110135.3769238-16-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1329.google.com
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

Use the ID of the breakpoint instead of a loop over all.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/dbg_helper.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/target/xtensa/dbg_helper.c b/target/xtensa/dbg_helper.c
index 557a7852c8..b08bd03435 100644
--- a/target/xtensa/dbg_helper.c
+++ b/target/xtensa/dbg_helper.c
@@ -67,18 +67,11 @@ void HELPER(wsr_ibreaka)(CPUXtensaState *env, uint32_t i, uint32_t v)
 bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
     CPUXtensaState *env = cpu_env(cs);
-    unsigned int i;
 
     if (xtensa_get_cintlevel(env) >= env->config->debug_level) {
         return false;
     }
-    for (i = 0; i < env->config->nibreak; ++i) {
-        if (env->sregs[IBREAKENABLE] & (1 << i) &&
-            env->sregs[IBREAKA + i] == env->pc) {
-            return true;
-        }
-    }
-    return false;
+    return (env->sregs[IBREAKENABLE] >> bp->id) & 1;
 }
 
 static void set_dbreak(CPUXtensaState *env, unsigned i, uint32_t dbreaka,
-- 
2.53.0


