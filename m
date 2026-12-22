Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22110606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 11:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f1U+NSRK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfxfa-0007kB-Lp; Tue, 22 Dec 2026 06:04:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxer-0004s5-BZ
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:53 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeo-0001vp-Re
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 06:03:52 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38ab8092b33so1068076eec.1
 for <qemu-riscv@nongnu.org>; Tue, 22 Dec 2026 03:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937429; x=1798542229; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kwt/vqbaja4c9nmCdoUFtIkChgZw1AxTXuqyw7HOi8I=;
 b=f1U+NSRKQnk2jC24rlP9NMKS1eRJmdN7f/X5j7EPF45j9rUnHC8g+888gD27qrSqbq
 V88YuqjlwJbgPf6yVAQ1roNMq/4X9sW3r7DxpyDf5TqsZQ4nKyk2b6uqHZJnrcPia3P7
 4pPO7GLow4/dLM4uokZE+kAH8sYcm3bOJ7U0bFuHMWyZVblS8RnhtQVp0GaXtOvWsKxt
 ILwlQ/0/B9vgkU7QfI1dNfGjqFImOE4gPOpJkuFKabUtzSt81xxWhdavnY2fwd1d+0aX
 YhAnXYPVRBqqoN2PXeq4RpAPf9yyBebXZ+Qa0jnTfPnmeH3TiQXoGqVrFe0BcfifmmbU
 qlow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937429; x=1798542229;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kwt/vqbaja4c9nmCdoUFtIkChgZw1AxTXuqyw7HOi8I=;
 b=prrILuLxaPC/F8HV41nmU86K1atkGGMiE7sLF5YVNyM/EJ1iabf/lKbcZ2xOyDdeNq
 p7GN1KIItEXYURcl4amM0cLFgU2Kt4EOIL+u/1P7eQ3G42oHYNKD+/mSfxCh81c+CbKK
 /sgLEqSvoD2sAbllEyWUU+7KaY8MBPpTSnjN5cxF+Il9XPdf8LzY6dtUhWnDNsqJMvFs
 w4Jg0jKG3u2hEJy/CB/hwosUstl1+Z0wbDCEwWRher1TMkFfULsK+LJ/4IQu0P2OLOd+
 WHI08P2ljHJy+/3P74F+t+HBfAdOYBq+o+hIviY8Ka8F7as/NXqfN7+gQogXMO68nPhY
 kvKA==
X-Forwarded-Encrypted: i=1;
 AL+hErF5v1xpShQyQFDaCLXC+ZbZGC/PgFVtxOBSpZkTEKn1dSSc8pF/WeCG2LywC01am61XieD/1pUFwebq@nongnu.org
X-Gm-Message-State: AB4q+uE8ESmu2//xGU2HN2hvUBoWohpbtoiZpxqgdm8lFRnYTvVuyWm4
 dCHUlMVBpbOLGrHoXTe/1PV0eyHb2OQhaaS2m5GLaI9bOY9y6K1UnJaTN+qHqdM4QAs=
X-Gm-Gg: AZFdTZc/dkMW3xGX/uOWWTgX5Ut1bfa7Si6SEmEaAxtH/qFSRTMWKhm2WP/Ik/N697g
 v2t+kcdextob5ga5rQIK+48X6l+qNhk65ePvdgYkw9J7gPxpMvmSFY5kQJT6l//hwuQwmODy+4F
 ho9OwwmaApGKi18hqqimyWwXE2aIz/xKteVtE0P0BUNkg1/9LkX0iqByC2th+Kl4PmdAttP0UPg
 JeUlHwKRqYeAOmYg/CN6TvrWB3p9TZLnjjaDhFFaYI23rSYJWKzA0tcnPbf/eTXombCVVZ5zEZD
 QnulUw4XyMTrZT/0smHkQF1PI1B2m45tmmWhDcHxjUS/1XRyr7pBwTWvl4b6qltSn4wzYGY+MWd
 j2cS+NK1zyQz2ReWctaUVL0BFP5YR6UQvA/0ejYtj8ywC0JVHmldm7RYVefmWrF/1KWFwN0pV5U
 hH8pbGyX1xCi11aDVLFJQ8+0tNnINEwB9drf1YLiMerItE4sMXiKpaK5AKYO/i4jpx9wPp+OSA3
 3LoGutQF2g5W0aSCzxtiF73UmcnF/BIlQ/AyZhZREjyG2xmwVPg1q6ICy5o9Casq69G0iS9NJ7k
 h6XxuQUQFESSDAg/5tXv/cRr//CiZR3DrO1T1yNbYSfrz4YSx0MkMsw=
X-Received: by 2002:a05:7300:80d5:b0:386:548e:e533 with SMTP id
 5a478bee46e88-38b278b7c7emr2218793eec.18.1797937429126; 
 Tue, 22 Dec 2026 03:03:49 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:48 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 32/52] target/ppc: Use CPUBreakpoint arg in
 breakpoint_handler
Date: Tue, 22 Dec 2026 22:01:15 +1100
Message-ID: <20261222110135.3769238-33-richard.henderson@linaro.org>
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
We no longer need to check BP_CPU.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/ppc/tcg-excp_helper.c | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index 0d0d8b9f29..02289889ac 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -314,19 +314,15 @@ void ppc_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
 #if defined(TARGET_PPC64)
     CPUPPCState *env = cpu_env(cs);
 
-    if (env->insns_flags2 & PPC2_ISA207) {
-        if (cs->watchpoint_hit) {
-            if (cs->watchpoint_hit->flags & BP_CPU) {
-                env->spr[SPR_DAR] = cs->watchpoint_hit->hitaddr;
-                env->spr[SPR_DSISR] = PPC_BIT(41);
-                cs->watchpoint_hit = NULL;
-                raise_exception(env, POWERPC_EXCP_DSI);
-            }
-            cs->watchpoint_hit = NULL;
-        } else if (cpu_breakpoint_test(cs, env->nip, BP_CPU)) {
-            raise_exception_err(env, POWERPC_EXCP_TRACE,
-                                PPC_BIT(33) | PPC_BIT(43));
-        }
+    if (hit->flags & BP_MEM_ACCESS) {
+        /* watchpoint */
+        env->spr[SPR_DAR] = hit->hitaddr;
+        env->spr[SPR_DSISR] = PPC_BIT(41);
+        cs->watchpoint_hit = NULL;
+        raise_exception(env, POWERPC_EXCP_DSI);
+    } else {
+        /* breakpoint */
+        raise_exception_err(env, POWERPC_EXCP_TRACE, PPC_BIT(33) | PPC_BIT(43));
     }
 #endif
 }
-- 
2.53.0


