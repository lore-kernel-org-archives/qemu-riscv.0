Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC63606A32D
	for <qemu-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 02:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnQOwXm/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xekF5-0004UN-QW; Fri, 18 Dec 2026 21:32:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekF3-0004Ty-Ht
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 21:32:13 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekF1-0003lY-JC
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 21:32:13 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f55f911e36so8686765ad.0
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 18:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797647530; x=1798252330; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=neHBVqLapZfgugu5NSbKfJ0WixzelLg718lARmMPn4w=;
 b=DnQOwXm/V3wo8MmiogYoTndJNymlL1S3tSOqAtyHXWIphN8DU9U4nDx/dPjIPzo/HG
 LSHh7GMWL6bMusSZw7QMs7GAu2tRbUTI6s87lDzsx3KjNSuLcG3x62Hn5qp3iCgYnWQ0
 hBgpuC/0BfavOG/i6bnCbT/f35ijqkk0/RouEEONuWH7iX+SO8MpZTz4oB4ZD3G8vFDC
 CIjLMcFq3SeBYnlPUSnYL3L6v/oobZyHWq8nY3eIB+uNBboulEFA+SR2ke/jSaY7BC9m
 nhkXYNPDZgGT3tdF6q3rVyuTwz4B2Pnl953hVNpwPf9UJ1TGQk8MqVKWzLr7amAKMMDY
 vFdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797647530; x=1798252330;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=neHBVqLapZfgugu5NSbKfJ0WixzelLg718lARmMPn4w=;
 b=n6tCMjKdg4Y3h04O+HP7im7RsLe7Kdymw3kOoKuk/KkFa4w0XFdcwl1dnOSMWhjaGF
 vqdzinPL6JHQp+n3xiU8l18JT3e9thVf7CwMMs5q9Zzhm7t3kQuU/43dZFGUkEWFWain
 7XgbgTx8TGl9elygM+JUCrQaWSpRC1zzO2jzdFtRzBgKIQdqmrqqG8tylbOGitTPz/0I
 hLVcYld9nj1NBfX/NAdYL2eYDkQia4Yf/AN0cTQ0sp3qExDCUT/UNXkpuaPvWG0+PPN6
 qr3YTghgNTxi/eHJPdVH54uzsNTe5lElMH//i6tK7pLgU5ONVy4bJ8nytq+9S2KcCg2R
 RPxA==
X-Forwarded-Encrypted: i=1;
 AL+hErHbog42lws7ShpkFu+G15lNAMQsXT97NOKa0QuR79vp6TG5zWgqyVcOrD46+SdHpBrQVFSHjONxJ/mF@nongnu.org
X-Gm-Message-State: AB4q+uGaxF+IzjAV0BG8zzxyY83iiU8YRQk0B8J2vOFW8x4+/FmdH2gx
 ZgCuzlqWhTUDvwe9mVqfKakMgFw7KyL7mq8eU4UEOaiplL+6GW2y57S0
X-Gm-Gg: AZFdTZenIRyRMQUQZ3UcDCFwcahRCiG5qPq81Z5dV3BLrezYWI9+bAT2KPAvfkY+Bft
 9+F/2cLq4D67OLZE54Y9OajIn34eh8pOZgW0rphV02dzxab7FJuv94J2CqqPvlpoMI3ykASMX0g
 /INmXOXJPNucz0UylSV2YxuKVLYOT8Xroe5MxdPnEOZc/4vJgElUs1v7HaPgp2xxNEYOr23bvPO
 SXhatzWyzCC8jquODpHgM013Cz5Rz8TvmNxA1jvHrFw1HX+fA7Eosr6KD380ckGHNLIdv06gd0Z
 uRjUp+hT3/pfWG5L2sSbdzG2aBiFlRhz+Fsc79BtJ/DIm/Wlrg/5WCw9MwZCTjUbcHbgqDiXgUx
 LFjMDT3OHXH7fWRkPJ5FnwXgncLknosklbFRo+Ex5EvvbHYubS/tZdEvhm8mGIXlY3v22LzJDsv
 15QCIjVgn4p2LYvcl08QKsG+0ZQO1bJlKE0I2eBJGcbwgfJszup+V0yeICs4KOA3par+Fbz5ycq
 9Dq8+7qX2YQIQcTcSmi4BwT+afDpvkw1SEi+Q6Hf45Sbk2uZSGT5MOxTPhN0GQYSI4z/daMg32E
 luf1KMyaqkplrUOE/wAEG82tfzbDzs36JM4D5T37Dnq6VTC9
X-Received: by 2002:a17:903:38d0:b0:2f4:dceb:d726 with SMTP id
 d9443c01a7336-2f58ccb018bmr2331475ad.11.1797647530198; 
 Fri, 18 Dec 2026 18:32:10 -0800 (PST)
Received: from [127.0.1.1] ([14.19.74.200]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212a89sm2179295ad.24.2026.12.18.18.32.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:32:08 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Sat, 19 Dec 2026 10:27:15 +0800
Subject: [PATCH 5/5] tests/tcg/riscv64: test Zalasr load release ordering
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-fix-riscv-memory-ordering-20261211-v1-5-f14e5172d1bb@gmail.com>
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
In-Reply-To: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Tao Tang <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797647502; l=5617;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=F3XhgpMFzbJtu6jvYwqkK3h22PgTvs+HHCsxmcAuYQc=;
 b=TtQoWU/SEsEDy8nV5MOQ333/rc/yuHK/Zub0iv+t6ozY3z/aHCC7/M0iUv2WzmG57UrZqHMAV
 2FQkd/QhloBA8BtichziST/0B6k6nQBVmm+Ylyu4ZYpeM1iXoaRRWtc
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x62e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tests for zalasr load release ordering, which requires R->R and
W->R ordering. The corresponding instruction is l{b,h,w,d}.aqrl.
SB(Store Buffering) for W->R.
MP(Message Passing) for R->R.

Run this test on RK3576, Aarch64 Linux 6.1.118, 1000000 iterations.
Here's the result:
        Before fix          After fix
SB      24804 (2.4804%)     0 (0%)
MP        818 (0.0818%)     0 (0%)

AI-used-for: tests
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 tests/tcg/riscv64/meson.build   |   4 ++
 tests/tcg/riscv64/test-zalasr.c | 150 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 154 insertions(+)

diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
index 0eae651d7b91472c323aecfee3faa58a8e28810e..07e695b9fe2b1485c614a7e04381cab8e174c0c9 100644
--- a/tests/tcg/riscv64/meson.build
+++ b/tests/tcg/riscv64/meson.build
@@ -17,6 +17,10 @@ tests += {
     'cflags': ['-nostdlib'],
     'qemu_args': ['-cpu', 'rv64,c=false'],
   },
+  'test-zalasr.c': {
+    'cflags': ['-pthread'],
+    'qemu_args': ['-cpu', 'rv64,zalasr=true,ztso=false'],
+  },
 }
 
 tests += {
diff --git a/tests/tcg/riscv64/test-zalasr.c b/tests/tcg/riscv64/test-zalasr.c
new file mode 100644
index 0000000000000000000000000000000000000000..cb0bea89ecf41282a8acad6d9ed2f9d614ed11e0
--- /dev/null
+++ b/tests/tcg/riscv64/test-zalasr.c
@@ -0,0 +1,150 @@
+/*
+ * Test release ordering of Zalasr loads (RVWMO rule 6).
+ *
+ * Store buffering (W->R): each thread stores 1 to one location and
+ * reads the other with lw.aqrl. Both loads cannot read zero.
+ *
+ * Message passing (R->R): the writer orders its stores to x and y
+ * with fence w,w. If the reader sees y = 1, its subsequent lw.aqrl
+ * must see x = 1.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdio.h>
+#include <assert.h>
+#include <stdint.h>
+#include <pthread.h>
+#include <sched.h>
+
+#define ROUNDS 100000
+
+static _Alignas(128) uint32_t x;
+static _Alignas(128) uint32_t y;
+
+static struct {
+    _Alignas(128) unsigned int seq;
+    uint32_t value;
+} peer[2];
+
+static unsigned int sb_failures, mp_failures;
+
+static void sync_peer(unsigned int thread_id, unsigned int seq)
+{
+    unsigned int spins = 0;
+
+    __atomic_store_n(&peer[thread_id].seq, seq, __ATOMIC_RELEASE);
+    while (__atomic_load_n(&peer[1 - thread_id].seq, __ATOMIC_ACQUIRE) < seq) {
+        /* Let the peer run if both threads share a CPU. */
+        if (++spins == 256) {
+            sched_yield();
+            spins = 0;
+        }
+    }
+}
+
+/*
+ * Delay the first access without changing its address. Keep the
+ * address of the following lw.aqrl independent of the multiplies.
+ */
+static const volatile uintptr_t factor = 1;
+#define DELAY_ADDR ".rept 8\n\t"                    \
+                   "mul %[addr], %[addr], %[k]\n\t" \
+                   ".endr\n\t"
+
+static uint32_t sb_access(const uint32_t *src, uint32_t *dst)
+{
+    uint32_t value;
+
+    /* Encode lw.aqrl %[value], (%[src]) for assemblers without Zalasr. */
+    asm volatile(DELAY_ADDR
+                 "sw %[one], 0(%[addr])\n\t"
+                 ".insn r 0x2f, 2, 0x1b, %[value], %[src], x0"
+                 : [addr] "+&r" (dst), [value] "=r" (value)
+                 : [k] "r" (factor), [one] "r" (1), [src] "r" (src)
+                 : "memory");
+    return value;
+}
+
+static void mp_read(void)
+{
+    uint32_t *addr = &y;
+    uint32_t r0, r1;
+
+    /* The release annotation on lw.aqrl must order the two loads. */
+    asm volatile(DELAY_ADDR
+                 "lw %[r0], 0(%[addr])\n\t"
+                 ".insn r 0x2f, 2, 0x1b, %[r1], %[x], x0"
+                 : [addr] "+&r" (addr), [r0] "=&r" (r0), [r1] "=r" (r1)
+                 : [k] "r" (factor), [x] "r" (&x)
+                 : "memory");
+
+    if (r0 == 1 && r1 == 0) {
+        mp_failures++;
+    }
+}
+
+static void mp_write(void)
+{
+    asm volatile("sw %[one], 0(%[x])\n\t"
+                 "fence w, w\n\t"
+                 "sw %[one], 0(%[y])\n\t"
+                 :
+                 : [one] "r" (1), [x] "r" (&x), [y] "r" (&y)
+                 : "memory");
+}
+
+static void *worker(void *arg)
+{
+    unsigned int id = (uintptr_t)arg;
+    unsigned int seq = 0;
+    uint32_t *src = id ? &x : &y;
+    uint32_t *dst = id ? &y : &x;
+
+    for (int round = 0; round < ROUNDS; ++round) {
+        *src = 0;
+        sync_peer(id, ++seq);
+
+        peer[id].value = sb_access(src, dst);
+
+        sync_peer(id, ++seq);
+
+        if (!id && peer[0].value == 0 && peer[1].value == 0) {
+            sb_failures++;
+        }
+    }
+
+    for (int round = 0; round < ROUNDS; ++round) {
+        *src = 0;
+        sync_peer(id, ++seq);
+        if (id) {
+            mp_read();
+        } else {
+            mp_write();
+        }
+        sync_peer(id, ++seq);
+    }
+    return NULL;
+}
+
+int main(void)
+{
+    pthread_t thread;
+    int ret;
+
+    ret = pthread_create(&thread, NULL, worker, (void *)1);
+    assert(ret == 0);
+    worker(NULL);
+    ret = pthread_join(thread, NULL);
+    assert(ret == 0);
+
+    if (sb_failures) {
+        fprintf(stderr, "Zalasr SB: r1=0, r2=0 in %u of %d samples\n",
+                sb_failures, ROUNDS);
+    }
+    if (mp_failures) {
+        fprintf(stderr, "Zalasr MP: y=1, x=0 in %u of %d samples\n",
+                mp_failures, ROUNDS);
+    }
+    return sb_failures || mp_failures;
+}

-- 
2.48.1


