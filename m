Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A6C606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 08:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=Dxe9aFAr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xipCB-00089U-Fu; Wed, 30 Dec 2026 03:38:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipBu-00087c-IR
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 03:37:51 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xipBs-0005TL-0E
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 03:37:50 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so43972195e9.1
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 00:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798619865; x=1799224665; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mkcwmsp1eLw4quTp9FMo7R2YwdpdktCAmW6iS59Tmmc=;
 b=Dxe9aFArFUWXlDyL8WV9CS2NhgyAPMh6P41b65v260/oEFFO0LqIEmq2PpSeb3CD4t
 2mjziCDAmnhlSvz0slOvqgj1WFz9Zu88drnPqrF8G13AQAGw79QynI6SLgnn2yFNgUQ1
 m5XI1Y0WtokeT+5axyjtDZ+rT8YnPNVSNwBuTStPSUZ8SEwv2cCHgnZnf4FQwMk1Nhxj
 ZY/C2RJ6jfukaz05nya06iklh7gg7dgCrES55aZuhCz5p4L1SXpAEiGnnYgbXmbiTvaA
 jnhce/lT7MhoFQyhfomAlLeK9ll56+H9paTXe/890oU4x+Ztf+LBXiPcaXNKXeXQgZop
 TlFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798619865; x=1799224665;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mkcwmsp1eLw4quTp9FMo7R2YwdpdktCAmW6iS59Tmmc=;
 b=QtRgzJ6O+eABLMHtE8HO5Sm1JCxxiTZv+Vl3xixUrXIuvJ0lJfGp3VAybh8dtiAogq
 k/1T5LnzZhG4Orn4L5z7bSy3RDbfS/hLqBNUxxT5XWFqxkTAqCvcM9/5NKZwnSz00ysM
 XxPnK7oTeZteXe/Jd9CEX7K+q9a1KFuDb7hT8GM06NCoX9GJtujEKpy4j/BaEqSi0FIQ
 tO9QS69lJnrKjw9WIcwLyNtYLfhkHLteddAp72PAD5B2uI6XuVKe534/zE/ehCnIkwBm
 II+U3G0nwaLpW76VPZocsG9Ak4JzsXesdbfpBO9naAOF/wdVpiEJElGSCSljpMQTQjr0
 7rGg==
X-Gm-Message-State: AB4q+uF5TXnQCOJPQ9kVKzXvSodt9tVHkCvxt/dMlhEoq0DciJJ5mwpy
 KmFXaIuT5bs7oTdYFe5VuwWN3EHcCSfUxYJAQr4pxhHGnLByUIHEtZLhVd0AJtXcgUc=
X-Gm-Gg: AZFdTZdGYqb25jPjblJaaQ8zjbMi71I44sk6RMoUT8yfKQcvSyZTcV3LmVwS0NJ36l2
 0WNKsoX4Krd8rFjzAQ3MCo+Q5W2M0Oksavm+jwUt0BuNNQv/gfgxWciemJr3+iGj7nQ1k7yupBO
 zFsSUyPD0rmzXQ4dEUmx0ZsCM1yMF144YbSeqSasbxZDP6mGJ90oqGVbpp+2BA72Sbu7aAYcSzU
 G/2KsvvSSV+vb0Bx4b3xASyJ2vB6zUDoHQm9W6rIEH0PCWL+xGmCN/+07rBZzlvCeBZ2997oPlf
 njU5b5oQSOOwT7MyK8fvX9x7y7Q27KG3P18ZCW4j17DPRf1T6WDp1t/Co3pMW1xC7DOBQc3j9p5
 Tp2dfyhUcx48k2MyerCmoMvnFoQBos8woYq//GgAy44rXvf9lYpbDJQAjgsVPopfsEQvG8LMu2W
 Ph36bqgnvv1MRaSsgiPJhSXNhUlFlGeVDz9d+aowdmPhZeFkAwaR7HrPvAi8uNmqkruFK0ZYjoH
 yE2m/n4biKacbujVBZFIrQwon0mRSINPNzbL9b+jmwFOtOO7dHAWoR0LTHo+yRNA28XKtJ+ud8L
 kylxURdi0r2Tu3UiAlJw9+ZFa37aDqM5i0AlhYE86DM+hJN/WgNt0BYwJWnk
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id
 5b1f17b1804b1-4bdcf8aaeb5mr434972375e9.12.1798619864456; 
 Wed, 30 Dec 2026 00:37:44 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm1025137435e9.2.2026.12.30.00.37.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 00:37:44 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH v2] target/riscv: hard-wire trigger mode bits of absent modes
 to 0
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 13:37:41 +0500
Message-ID: <179861986110.854804.12118161545675352802@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The debug spec says the vs and vu bits of mcontrol6 and icount are
hard-wired to 0 if the hart does not support virtualization mode, and
the s and u bits of mcontrol, mcontrol6 and icount are hard-wired to 0
if the hart does not support S-mode or U-mode.

QEMU keeps these bits as written. On a hart without H, writing
vs|vu|m|s|u|execute to mcontrol6 reads back with vs and vu set, and
on an M-only hart s and u are also set.

Clear the bits for modes the hart does not have.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5284
Fixes: 95799e36c15a ("target/riscv: Add initial support for the Sdtrig extension")
Fixes: c472c142a755 ("target/riscv: debug: Add initial support of type 6 trigger")
Fixes: 2c9d747121aa ("target/riscv: Add itrigger support when icount is not enabled")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
v2: move the clearing into one helper, clear_absent_mode_bits(), as
    suggested by Daniel. It is called at the end of the three validate
    functions instead of from tdata1_validate(), because tdata1_validate()
    returns only the type field (the mode bits are added by the callers
    later), and the bit positions differ between mcontrol, mcontrol6 and
    icount, so each caller passes its own masks.

 target/riscv/tcg/debug.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 988bc815..10e3939e 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -186,6 +186,28 @@ void tselect_csr_write(CPURISCVState *env, target_ulong val)
     }
 }
 
+/*
+ * The mode bits of modes the hart does not have are hard-wired to 0.
+ * Their positions differ between mcontrol, mcontrol6 and icount, so
+ * the caller passes its own masks.
+ */
+static target_ulong clear_absent_mode_bits(CPURISCVState *env,
+                                           target_ulong val,
+                                           target_ulong vs_vu,
+                                           target_ulong s, target_ulong u)
+{
+    if (!riscv_has_ext(env, RVH)) {
+        val &= ~vs_vu;
+    }
+    if (!riscv_has_ext(env, RVS)) {
+        val &= ~s;
+    }
+    if (!riscv_has_ext(env, RVU)) {
+        val &= ~u;
+    }
+    return val;
+}
+
 static target_ulong tdata1_validate(CPURISCVState *env, target_ulong val,
                                     trigger_type_t t)
 {
@@ -510,7 +532,7 @@ static target_ulong type2_mcontrol_validate(CPURISCVState *env,
     val |= (ctrl & (TYPE2_U | TYPE2_S | TYPE2_M |
                     TYPE2_LOAD | TYPE2_STORE | TYPE2_EXEC));
 
-    return val;
+    return clear_absent_mode_bits(env, val, 0, TYPE2_S, TYPE2_U);
 }
 
 static void type2_breakpoint_insert(CPURISCVState *env, target_ulong index)
@@ -655,7 +677,8 @@ static target_ulong type6_mcontrol6_validate(CPURISCVState *env,
     val |= (ctrl & (TYPE6_VU | TYPE6_VS | TYPE6_U | TYPE6_S | TYPE6_M |
                     TYPE6_LOAD | TYPE6_STORE | TYPE6_EXEC));
 
-    return val;
+    return clear_absent_mode_bits(env, val, TYPE6_VU | TYPE6_VS,
+                                  TYPE6_S, TYPE6_U);
 }
 
 static void type6_breakpoint_insert(CPURISCVState *env, target_ulong index)
@@ -901,7 +924,8 @@ static target_ulong itrigger_validate(CPURISCVState *env,
     val |= ctrl & (ITRIGGER_VU | ITRIGGER_VS | ITRIGGER_U | ITRIGGER_S |
                    ITRIGGER_M | ITRIGGER_COUNT);
 
-    return val;
+    return clear_absent_mode_bits(env, val, ITRIGGER_VU | ITRIGGER_VS,
+                                  ITRIGGER_S, ITRIGGER_U);
 }
 
 static void itrigger_reg_write(CPURISCVState *env, target_ulong index,
-- 
2.43.7


