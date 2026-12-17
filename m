Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0AE606A31D
	for <qemu-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 23:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J32gg00U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeKnw-00043z-ET; Thu, 17 Dec 2026 18:22:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnh-0003xG-4u
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 18:22:18 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnZ-0008TM-I7
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 18:22:15 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so862178f8f.3
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 15:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549728; x=1798154528; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=A5mF1RNyXtkwcGzzarS6SulbL1t1UipzvviUFb+s9dQ=;
 b=J32gg00U3/t6jtxT8cvVLmFVYjcw1t3BQOQRDcdddN2Eh2aduHUmBP7zX+6hfkMSmn
 2C+ecUZL9nYmvASwfINx9Z8cu73v9YLPCWsDVgcZIon4RylyHkeJ2M94z92rYEGue4Ut
 hAQgSmFFfZDbErLz/XMRU5DhTAyENnAx5MbYDtwJLXu0uJGTyLxvNndhOhx2Zb1PDxvz
 Ostm2LzXXyp7/n5oK3x7txTt6qLx4WNGcvyWgUen06GV6j9MzDzr+vyCgkkz8CI7tVsg
 q7cwE7t5gPZheGny0Mxtc6jazA/zZORjzvTHaHrSLZTdDzeqdDg10lGFy+oDepMnjz4W
 LcQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549728; x=1798154528;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=A5mF1RNyXtkwcGzzarS6SulbL1t1UipzvviUFb+s9dQ=;
 b=XVARaYGh5djYYiQxaThqaOnideFXg06cwz/n5/LXzRi3Z7P2krdmGNoNUwnmi8Fvpt
 cW0bGS6YZUhRlrkx76oQbvupdFIJlL1XZkhWWIGmo0Q92MgDw2o7CXt6vSefUmK9hj2a
 55M92xjMRgg7CBoG5LfF+IY6UBzE+GM2dUtgan7bZUCFQVSL/VU2Hb3Pty9vOrSPkdR9
 klrhFYLGwUgFjK/PWYPFDr5uPYkXJXsSg4VCMC5xKCBSUP40YwgWikRhBZBYFEYDBCD8
 jQgvLquDEXnmeutRaRplYTKivpdvijjCoq3G5M/DO5WsW9lbY9z+Z2RXFfqyojJVz7/3
 ImCw==
X-Forwarded-Encrypted: i=1;
 AL+hErHPDHMomkZ7bTiixkI80JrxC6Zc83UhwTTeDTDRHF2MotqBJBGzpcn/nE7PNf1tzIaJxaxe336a0VoL@nongnu.org
X-Gm-Message-State: AB4q+uE++lI9HFHDhIg/0ZgnWUAF/YFAWSctGCuyRYvEOw6xkW9kRka7
 M/U+l+KjSPAtEB1QY3htDjWnb2+l5gc/kFQVSvju0Mwst0qudzyiEJn+9+gScT5NQLM=
X-Gm-Gg: AZFdTZf0/i79y7Y8mTR/uW0ZmghVk/cSGRtmJwwG7iIWMhcQ8nkOFpa6VMaNG8co7bl
 BCTsYTopIJwcFTXicevyN9RR/ZVoOLJKI23xVWMorzC4+B6N5dbTF4FvDlpqwdInpeChwUM6bFg
 D7GqQibh2Yhy5N0bjb6cq+m6GSRdzwH71Zb0CVCucenGo2K1/RjqQcNZAJxyNjmiuHcwzLyAstB
 BQQ1c7U+X+oYGo9aBby4GMKs778rufL/qEfeeL5KCmLLRrd/UZ9tc1X89baqSazo/Xm+500WipZ
 9RFZqpDZht89OtrdFgVoAdAsbM0aFRXwLKXlQigvY6WYTMvt4xL6fpGhWcchztL9m3qQWzWkOka
 EsFW45+rHrvZNqus5cwRse2REBrg7WK7P/Ilp9bf8Ty3LxvvV9BbAT8BhO5w4lihyytvQPEw0se
 PYBnEloF3o6HKlHANt0667ZPE6n9uyNY/fpmgciidFl8aulE+qilBjLk1L4Z5OFQGBZ6JBJLdht
 q8mRovSDLF6dCGl0+ukW76HjEql5DhK1GmUKyiZioHj8lQxsvXZVNBHrLMp0zIkuJKHvU40k9Vr
 fy9YM/Uvmsb8+9quhh/m2MhP4j8NMsXTBmckLJEW/FuPtX3DQQ==
X-Received: by 2002:a05:6000:2302:b0:4ed:26c0:d5c2 with SMTP id
 ffacd0b85a97d-4ed26c0d9b4mr1221612f8f.12.1797549727716; 
 Thu, 17 Dec 2026 15:22:07 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm15238037f8f.31.2026.12.17.15.22.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:05 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id BF2765F957;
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
Subject: [PATCH 2/9] accel/tcg: move page lock fail out-of-line
Date: Thu, 17 Dec 2026 23:21:55 +0000
Message-ID: <20261217232203.679653-3-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42b.google.com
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

Both failure legs trigger an unlock/relock dance. Move the reset logic
out-of-line and just make the retry start the loop again.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 accel/tcg/tb-maint.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/accel/tcg/tb-maint.c b/accel/tcg/tb-maint.c
index 2085cbe3580..a1469cad7cf 100644
--- a/accel/tcg/tb-maint.c
+++ b/accel/tcg/tb-maint.c
@@ -618,6 +618,17 @@ static struct page_collection *alloc_page_collection(void)
     return set;
 }
 
+/*
+ * Unlock and relock page in order, for when we've failed to lock a
+ * page. TODO: explain the rationale for drop all locks, and reacquire
+ * in order
+ */
+static void page_collection_reset_and_relock(struct page_collection *set)
+{
+    q_tree_foreach(set->tree, page_entry_unlock, NULL);
+    q_tree_foreach(set->tree, page_entry_lock, NULL);
+}
+
 static struct page_collection *page_collection_lock(tb_page_addr_t start,
                                                     tb_page_addr_t last)
 {
@@ -630,8 +641,6 @@ static struct page_collection *page_collection_lock(tb_page_addr_t start,
     g_assert(start <= last);
 
  retry:
-    q_tree_foreach(set->tree, page_entry_lock, NULL);
-
     for (index = start; index <= last; index++) {
         TranslationBlock *tb;
         PageForEachNext n;
@@ -641,7 +650,7 @@ static struct page_collection *page_collection_lock(tb_page_addr_t start,
             continue;
         }
         if (page_trylock_add(set, index << TARGET_PAGE_BITS)) {
-            q_tree_foreach(set->tree, page_entry_unlock, NULL);
+            page_collection_reset_and_relock(set);
             goto retry;
         }
         assert_page_locked(pd);
@@ -649,8 +658,7 @@ static struct page_collection *page_collection_lock(tb_page_addr_t start,
             if (page_trylock_add(set, tb_page_addr0(tb)) ||
                 (tb_page_addr1(tb) != -1 &&
                  page_trylock_add(set, tb_page_addr1(tb)))) {
-                /* drop all locks, and reacquire in order */
-                q_tree_foreach(set->tree, page_entry_unlock, NULL);
+                page_collection_reset_and_relock(set);
                 goto retry;
             }
         }
-- 
2.47.3


