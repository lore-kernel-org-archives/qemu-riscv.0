Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B060C606A322
	for <qemu-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 16:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=BwvLQ10Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xhUZ6-0006Q4-4B; Sat, 26 Dec 2026 11:24:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xhUUR-0005Vm-Nl
 for qemu-riscv@nongnu.org; Sat, 26 Dec 2026 11:19:27 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xhUUP-0007VZ-Sd
 for qemu-riscv@nongnu.org; Sat, 26 Dec 2026 11:19:27 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so34074395e9.3
 for <qemu-riscv@nongnu.org>; Sat, 26 Dec 2026 08:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798301964; x=1798906764; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TdcWoX0JhyexX0u+VEEQwVt3aD4IWpOi/wE4EJZe6uw=;
 b=BwvLQ10ZT01RBO+7fVHaL0XYmjz2VICaLICvwBNgw+ZHxyDL0QefFEmilsQ4xqMXO+
 GxJ9WOsXDgwHIvFjR54EnAQjVO9omcwHU0Mm3RnM0GWlJP1KvGb7ymjtWebHZB8Zy6Nq
 UxcT1e637RP4UQ3NUuInOTLIyKJMtU/ja9mLwzu/K+mLW5/mC1JQAVs1bVjrpbgFTkc+
 Dv/eYpfxsoJ5Vwi3NjXkYTMNOS7mmCFHsMU6IFbGAFlZQhwsn+2np+whvD+o3Nucoc1/
 g+/+s2lYxZ2Sccxvtu5/pDLq7+cCPZrxqAYtkFsqJ/B9+aKMfDdZkJS2WeoXoTPvofVT
 PE2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798301964; x=1798906764;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TdcWoX0JhyexX0u+VEEQwVt3aD4IWpOi/wE4EJZe6uw=;
 b=t8wiL+RskAkSiOpV+yDjO2o+koF6KiXzK9rwXh0YZKuGpr0KvJrWN8CSEhNdWA6prz
 WI0VE+JPbKi/vFoqJcjSzKkaa8O7K8bHzTjeQOQe/Ioq7HFc/IFWRruPVo6SXWg+4osP
 srjFV2uIEX50DEyrupxPxSe2QP95YmxMi9tmvhfJUkz5571n9V2N86E4LslvMrwWKtp/
 q/ln3RZmX5eP9HKroj0FWsEuUe8f7WIUiI6rcu4RGwLfPqdugLGHW2n73+YfONaxvr8I
 9ytO+W7hOEj6KM/uCYdo92stD8WGznWieG6w/PvWR0JjwWE1K6wMI2jyLjfYffQqaATB
 KxSg==
X-Gm-Message-State: AB4q+uGNSqOm+fCoZmNfEcWTbLjrVvV2RFayMYnbnCGevPKt9dglpd26
 RCF/jLvigdc39L7M0luTVNpCHuE1gwmNHIkDgYh+tIHR1d/IgFebjVf/XNDw1K3jBbo=
X-Gm-Gg: AZFdTZf/oORqDYmHhoHjUVmacXOi3nklw3M1HiGCHhayQBagrLMkL1R4KMKf3z5REgl
 p37SoJNqGYUoKn78+9BHXScummEcpWwOtnDw2R4jh5wW/XPfqIv2uHicij5+t/6JtYgBnRzZJa5
 FC9oFgFBxxgdcOLBl6PGQHPnqNJiy7wnSXpcLZt0e/Ckzf1an1H540HCTE1gTrVbsSMBGSkGVjp
 uYrER5kqP9KKTAci2Y6OCzivNwsQ355HSSD3aN1biQWDLUyOl5aF2qFyVKaa+mdIqeFupQYDA8I
 QfLZZAQpRMTLy/K4gEXBNf4CF6LU1U/tZkpsL+DcZyU/Tk9unANXn91/9Ul9HW7mk5RkFbVYhLF
 ESlghcZcREag/+C0CVAM2Ruxdqlb/oQOry+k/sy+FbF1GygqZveWY1rWIYH6WHalV7UUKBsL3iq
 Ij3gi8Ev1JYxS1cks7AJTkhCmgQVVCuOTxa72lPJIqzcJYth3PP2sbGVzy03HTkN2hZKVk4r3aN
 mU9/s8dFqD0W4QT6fuCQbXhpta5TPYufK4RGKXjxMTgse6M+i4Fp7vghJnblVAt6Kn7bEyw9cSk
 6hbeFKJ8PpCKg1OF7ZKYT0JLIDAcAH3QFuUaA4h6/1s9ed43OTzlqiVYyU021xnVt/joK0cpurp
 fsdDdrw==
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id
 5b1f17b1804b1-4bdcf85c5cdmr241170845e9.4.1798301963793; 
 Sat, 26 Dec 2026 08:19:23 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e47cc58sm23932027f8f.36.2026.12.26.08.19.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:19:22 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: compare only the low bits of mcontext with
 mhvalue
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Sat, 26 Dec 2026 21:19:19 +0500
Message-ID: <179830195973.2625966.17574994830182029947@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 26 Dec 2026 11:24:14 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

With textra mhselect = 4, the debug spec says the trigger only matches
if the low bits of mcontext/hcontext equal mhvalue. mhvalue is 6 bits
on RV32 and 13 bits on RV64, but with the H extension mcontext is
wider (7 and 14 bits). trigger_textra_match() compares the whole
mcontext with mhvalue, so a trigger does not fire when mcontext has a
bit set above the mhvalue width, even if the low bits match.

Mask mcontext to the mhvalue width before the compare.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5269
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/tcg/debug.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 988bc81..3e75b0c 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -395,7 +395,7 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
                                  int trigger_index)
 {
     target_ulong textra = env->tdata3[trigger_index];
-    target_ulong mhvalue, mhselect;
+    target_ulong mhvalue, mhselect, mhvalue_mask;
 
     if (type < TRIGGER_TYPE_AD_MATCH || type > TRIGGER_TYPE_AD_MATCH6) {
         /* textra checking is only applicable when type is 2, 3, 4, 5, or 6 */
@@ -406,11 +406,13 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
     case MXL_RV32:
         mhvalue  = get_field(textra, TEXTRA32_MHVALUE);
         mhselect = get_field(textra, TEXTRA32_MHSELECT);
+        mhvalue_mask = MCONTEXT32;
         break;
     case MXL_RV64:
     case MXL_RV128:
         mhvalue  = get_field(textra, TEXTRA64_MHVALUE);
         mhselect = get_field(textra, TEXTRA64_MHSELECT);
+        mhvalue_mask = MCONTEXT64;
         break;
     default:
         g_assert_not_reached();
@@ -422,7 +424,7 @@ static bool trigger_textra_match(CPURISCVState *env, trigger_type_t type,
         break;
     case MHSELECT_MCONTEXT:
         /* Match if the low bits of mcontext/hcontext equal mhvalue. */
-        if (mhvalue != env->mcontext) {
+        if (mhvalue != (env->mcontext & mhvalue_mask)) {
             return false;
         }
         break;
-- 
2.43.7


