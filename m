Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD12606A31D
	for <qemu-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 23:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E6rVBBY7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeKni-0003xI-JP; Thu, 17 Dec 2026 18:22:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKne-0003v9-Jm
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 18:22:14 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnZ-0008RX-5O
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 18:22:14 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so10511205e9.0
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 15:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549727; x=1798154527; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4VIP8UhO9R/7gCPUiy4sXocy092nQEVTDHMQi1rw8vE=;
 b=E6rVBBY7Iz+5YqAmgDZeXSuiWxcDajPRHUhmC2IGUOL0/jHdZWyiD3c9QOvuzr6jne
 apaZBe4aCCNgqrNmmJDOJ2yhGeILcNQHufEVUJ84FInt6rKL3MlTURoexCeEJnvFbnRe
 yZshY8c8skeMLlhmUhAsCBtrzEb5+ns1tysyPkzQ+OM4mp8bJq9Ld+dUlAvtm65aFlkd
 DrUDIrXJhIv7vi0bE/abve5d34Kz2CfvQnF/KuhvcQmQ3FNXcFNp4falO5ANqdTgsQi7
 TxXI+gU8f4EL2Sr7CbDoDEKGwjGBhVQH/v1N5g0U31xTF08NwpdJ9RL5nszJ5jUiIc27
 B/HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549727; x=1798154527;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4VIP8UhO9R/7gCPUiy4sXocy092nQEVTDHMQi1rw8vE=;
 b=kBf77zBNVae85KtehCebYmvovumYgasl38QRojT3D5z5z8Nb8FEdA5lbuCCBIEVyy3
 g1c5eaHYnVclgLLTzz+vEyqxO1RKjOMthjkVHq4Ypx1GEvLbqT7vYuLaMftPzJaSOlj7
 7ggXy1zsctmihTATwzpGddUOBCCO+69T/H4iEa5u5eow+CNSxNwsjp5EeFB9P7UWCQOn
 cxS4ebYKU/zXG+HWef2+Y3rcMg0r5HSf3H5YMLZqEQZQ6AZyCuXZZx+VNXV/Xgch/bMi
 Vv+vXPNiuoIfA/xv1t4/WDRMwkczcvGipc8Ku2x0fJD4jfvcFlXKoSETrogmUH7H8zPf
 Mrow==
X-Forwarded-Encrypted: i=1;
 AL+hErFvSspXbfiu3fsh8IESsC8OYV4DTyk1c9avs7FWlJOoCuboKcIB/fvtsjAZv7OwfAqGHD0u9FWuHo+O@nongnu.org
X-Gm-Message-State: AB4q+uGSicq+qy/eE2iPYZS5fXW2FmaQo+CZmCmiMrxPWjLkoyfAs1XE
 wLm/Nj9QPwSLskygAnjZBzfk6lxv0eAybTQcNeLEbh+J4XP8N8PCa7EX+Cs3Fdg/ouo=
X-Gm-Gg: AZFdTZfgM4R7wCf+4VFRLXOqw5XBJHJ6iooQ/YfoL/BkV01N96m8PMIQRMi6TUIR3Xg
 xC7vTiPYobbV+8nC9Ll2bR+RXgufLVXZPJAaTwvZcvSOCs0ej+1Cuf3ZvxfcxTemVT3njaZjBTD
 lgbDXBghi2s7rJjfZVHxJT+k8GfauBaXJ0/evPSVBj/wfjb4ALo7VisTNflJOk3mRpxhSQ2zHJ3
 R3b12bssIlmEmalkTdUyGHjkfYS0Pc2MfH8wkU21vjQ/UdlOvEiFqS/b3zOyA5EmXv+tGVmOHiQ
 qMN/vwz87Yyq8H221tb33FGVOYV+cv5hkEUd5jgRap9YrjPgmQ9dLSwhlGuhHhtghdS34Vy2sSD
 GEGeD1prF9XmNul7ea/bWnZd5rX9KyBTqgJudBT1LolTQ9gbqmCnw394lLYSZkjEGOEFjj3R9MC
 /5dK+1mrVqqhDqby512+/a4YuHdjVxa+qrC8/iFYIZFsCXWPOGw1sFFjeVXvqQkIUFJAK5tPNLB
 I7D1z17AAAG92WNjLkyzdVaBqTKnREJiBJyX8+d5HTlSCI5bXVcYxIdelU3FlUOz/XGpe5v6gJD
 93IHUimd54x5mjDp1DNruxwbvMRHabeoNu/ID3ciWZbdhfVvHg==
X-Received: by 2002:a05:600c:3146:b0:4bd:8ecf:55b1 with SMTP id
 5b1f17b1804b1-4bd9e0c02f9mr66153465e9.24.1797549727320; 
 Thu, 17 Dec 2026 15:22:07 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5bf52882sm15730685f8f.32.2026.12.17.15.22.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:05 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id A9C435F913;
 Thu, 17 Dec 2026 23:22:03 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Song Gao <17746591750@163.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 1/9] accel/tcg: factor out allocation of page collection
Date: Thu, 17 Dec 2026 23:21:54 +0000
Message-ID: <20261217232203.679653-2-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32c.google.com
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

We will soon want to allocate only if we don't already have a set.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 accel/tcg/tb-maint.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/accel/tcg/tb-maint.c b/accel/tcg/tb-maint.c
index 4313864d2c5..2085cbe3580 100644
--- a/accel/tcg/tb-maint.c
+++ b/accel/tcg/tb-maint.c
@@ -606,10 +606,22 @@ static gint tb_page_addr_cmp(gconstpointer ap, gconstpointer bp, gpointer udata)
  * intersecting TBs.
  * Locking order: acquire locks in ascending order of page index.
  */
+
+static struct page_collection *alloc_page_collection(void)
+{
+    struct page_collection *set = g_malloc(sizeof(*set));
+    set->tree = q_tree_new_full(tb_page_addr_cmp, NULL, NULL,
+                                page_entry_destroy);
+    set->max = NULL;
+    assert_no_pages_locked();
+
+    return set;
+}
+
 static struct page_collection *page_collection_lock(tb_page_addr_t start,
                                                     tb_page_addr_t last)
 {
-    struct page_collection *set = g_malloc(sizeof(*set));
+    struct page_collection *set = alloc_page_collection();
     tb_page_addr_t index;
     PageDesc *pd;
 
@@ -617,11 +629,6 @@ static struct page_collection *page_collection_lock(tb_page_addr_t start,
     last >>= TARGET_PAGE_BITS;
     g_assert(start <= last);
 
-    set->tree = q_tree_new_full(tb_page_addr_cmp, NULL, NULL,
-                                page_entry_destroy);
-    set->max = NULL;
-    assert_no_pages_locked();
-
  retry:
     q_tree_foreach(set->tree, page_entry_lock, NULL);
 
-- 
2.47.3


