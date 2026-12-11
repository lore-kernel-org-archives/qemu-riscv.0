Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86DD606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 19:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kctWdCNl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc5w8-0007ES-JD; Fri, 11 Dec 2026 14:05:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xc5w3-0007Cx-AA
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 14:05:39 -0500
Received: from mail-vs1-xe34.google.com ([2607:f8b0:4864:20::e34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xc5w1-0001cq-Ac
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 14:05:39 -0500
Received: by mail-vs1-xe34.google.com with SMTP id
 ada2fe7eead31-7db1113ab5eso725039137.1
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 11:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797015936; x=1797620736; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tbYWiiR2KVMFdwy+JsgaawC0xVG2ov50rJBe8ATYr5M=;
 b=kctWdCNl5dI3CJA7gJzEQz8tUrcYVkQuExBDGIXCtRZJIEYgbG+jlDA9Xz8F6wNY+a
 EUu5q1oju0fGWRmDXLND2u4c1uuNn68wzG5uaM6DBeHXvB4+zzkjHsEyXDaErIyy+WcI
 HiPL+mgZRa20PNltCyU29aEi/ixo8TnCas71mTvGunCJFVV59YQSCAj4yQVg1qIGGK3B
 mnK/277C7Lttm/0285P/XR8Wsld1i2yQkaKFj7slAvTpikuL0Ojw7XH0IFxQ5QgDyFGw
 dsfrSXDUGZbEHJ49ib7q/ljASU0hn8Dg9unOkFwf+wS7brbbB3i5vH9TJlaIAd8zlWBg
 I6/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015936; x=1797620736;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tbYWiiR2KVMFdwy+JsgaawC0xVG2ov50rJBe8ATYr5M=;
 b=mh2Y6upWKdBQa4t4q8+UMLOZYTkS18uYWYbMOp5KpLNplSGXG/ab9zoUUKaCMVdg0V
 HZYU6/1dG71fel/2HNHzuVkUmjUSiQhGsSAF979zUU1yGvhnM3TERAReSX9prs84fTWh
 OAP39lhWT5TDnAhET+7sly+kejoZtvQfCjjRLh2y/RkhJiUX2plmpE2yYbarDidIjOQ/
 s0I2h8FtTDU1dlbdeZnVlUbbbhZ0zTxrL2FqWjX5jzg1Xw5/PeA5WDXsV6b6tKM+Z2vN
 +Ul/g5jJR+w+XxzqVc7Cw0LEeTGGT+T1PH4OeT+IvuTwYbiVyv/qVYhO2+Q3+KcSpa4S
 5+iA==
X-Forwarded-Encrypted: i=1;
 AL+hErH8iov43GXqxL1Mc45CYlnyszva3Iulw/IuCB1kaw6oGL3ZK6MvuUHtvcZfbhIQmvVLC74463Vgq2tk@nongnu.org
X-Gm-Message-State: AB4q+uExL0bp+zO1be93iIqEt8kjMmTWBVNL4X+4aa2vbHe4f/7HMSRb
 czVIF2zkLrk+V8BUciqa/v7+e61b/zYyTEUWtdXxeCOgCk3mpBPH/6JDr3dbi7LCo7g=
X-Gm-Gg: AZFdTZc/lrhHjSNTcj1LMnLQR2eJfaFQgoB90rg//W8VQ6gDugUevddP26hpC2va9gl
 5DCy9NG6JMMx/cv0j7rE5hd4SPsjFFkcgOLu45ezno3LnqwomO8a9vuAxgMvvfZvm7lHOMcKtUQ
 1GT4Dnj4/CUR34P3HRX/QD62THxshEtpUozK86wmSmXgwrWf33mhZfv9Eac6SAd/WTCT9mouofD
 5OvqfeeiPGIvZRr2306jnPdDzHyfT9mMZfasYXkS16BFcEBeBiv9niY2edPjBpulMpM7eGWQE4o
 MEEcN84Q9HaqV+kAqxiX+NybbqWxr0+/vacIQh30NeIs06CR7devh8V560WrenoRW9mx+6x0of0
 LRaR++xKJQmBzMVMaj4TBl4LMhHs8Ry44OLM76z91qqyosuHsASBOwtJ4z1uhqMqM6RdtYk29h7
 m2LC7Y2sbZ5SaoLYwoXYJk9GocteYYMXSmmCfpPy77prNqLifppSmEgWWh6soDFTqRDg1Wm0zMr
 EYyIOTAAJvOia2dOfMtYrlaahltB6NShCq6KtgX0qnp7DZ7Ld2J6UshGFiw/e3f/xgXLXBjer/R
 r0U5z65VeWBz6BMMqz3Lyno/GkrMi3BaWLpCMOKr2T61dxl1ISTchznX20oxMH2o+ze68wI=
X-Received: by 2002:a05:6102:3911:b0:7cb:bc5e:7d9f with SMTP id
 ada2fe7eead31-7db73234299mr3251300137.11.1797015936174; 
 Fri, 11 Dec 2026 11:05:36 -0800 (PST)
Received: from [100.86.14.21] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7db72d5b798sm1406329137.3.2026.12.11.11.05.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 11:05:35 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Fri, 11 Dec 2026 14:05:14 -0500
Subject: [PATCH v3 2/3] target/riscv: extract check_sfence_vma() from
 tlb_flush helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-riscv_tlb_page_flush-v3-2-1b9a6475d9ad@baylibre.com>
References: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
In-Reply-To: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
To: qemu-devel@nongnu.org
Cc: Trevor Gamblin <tgamblin@baylibre.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797015925; l=1856;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=IR6FPbhxcav0nMpp5tkB6RvcVncLzZR42XXUHLT3mqk=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QDkdw8cu6i0S4Q6UcXVcOxDzER6KTrDDqos+fFLQS/p9buGxzaG1aNVUBtvacRzLX1+YnCvsVVi
 isv9FqJea+As=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::e34;
 envelope-from=tgamblin@baylibre.com; helo=mail-vs1-xe34.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create a new function to encapsulate the privilege/hypervisor checks
performed inside the tlb_flush helper. The idea is to pass GETPC() as an
argument directly to it inside the helper function. We'll use this
function in the following patch for the new tlb_flush_page helper.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 target/riscv/tcg/op_helper.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index f9c79fe6b9..43192969d4 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -660,21 +660,25 @@ void HELPER(wrs_nto)(CPURISCVState *env)
     }
 }
 
-void HELPER(tlb_flush)(CPURISCVState *env)
+static void check_sfence_vma(CPURISCVState *env, uintptr_t ra)
 {
-    CPUState *cs = env_cpu(env);
     if (!env->virt_enabled &&
         (env->priv == PRV_U ||
          (env->priv == PRV_S && get_field(env->mstatus, MSTATUS_TVM)))) {
-        riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, GETPC());
+        riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, ra);
     } else if (env->virt_enabled &&
                (env->priv == PRV_U || get_field(env->hstatus, HSTATUS_VTVM))) {
-        riscv_raise_exception(env, RISCV_EXCP_VIRT_INSTRUCTION_FAULT, GETPC());
-    } else {
-        tlb_flush(cs);
+        riscv_raise_exception(env, RISCV_EXCP_VIRT_INSTRUCTION_FAULT, ra);
     }
 }
 
+void HELPER(tlb_flush)(CPURISCVState *env)
+{
+    CPUState *cs = env_cpu(env);
+    check_sfence_vma(env, GETPC());
+    tlb_flush(cs);
+}
+
 void HELPER(tlb_flush_all)(CPURISCVState *env)
 {
     CPUState *cs = env_cpu(env);

-- 
2.56.1


