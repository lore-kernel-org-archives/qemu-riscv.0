Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82394606A31D
	for <qemu-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 23:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ogB5QZ7S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeKng-0003w5-UN; Thu, 17 Dec 2026 18:22:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnd-0003tg-AZ
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 18:22:13 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnY-0008PO-IC
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 18:22:12 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso1062884f8f.2
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 15:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549727; x=1798154527; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OqyQu2Fv9Em+eGVjXKj0arSVkLQJYOTreCi+6kEFl7U=;
 b=ogB5QZ7SbgaJYnXudk9zvTtph0Kz6iWkbybbGi2Twr9J9YPCZLFetqxeWbXyhNl6ZO
 abTq10tzLYTqbJ0ufwjEexlFd4fxCe3KmWKh4M5wDPcdDeggPNKAaWlvCK9pLi7hSKBk
 Bnzu2+a7cTGqnr17yPp4nDjNScFVibN04RZAz+OgmbTZW/egbko7dV8IMLson10k6fSS
 riwwKTegcd1bU+xOIypQMgwMADvuqHf7azWmq1IOwMwPternyIcV7L/yXxyNbFM5TbQW
 bIj32Bbg71SR72Iws5lI58SdC8Ra2E5MClLzlwY3OfIt9/+0MXb+UV37yvtnUyGQWGEB
 5eYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549727; x=1798154527;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OqyQu2Fv9Em+eGVjXKj0arSVkLQJYOTreCi+6kEFl7U=;
 b=M83Qa6vzqxdni0yYPKjQwzYdkvZXg4TuQleQx59VKNGyeCCULkTtQUTsjKa1ysL90T
 SntneQncUpmyPK/T3lBkXHXj+H3zIAybUq5xhuRmIEr/9zAuioo4iR0LZnBLRdckRSkJ
 BVTfLUT8cylhsruzJ8Sbknm8cSlfVzz2Sq8PlV1A1R7Er0me9FGHdiwzul7EEspbO7OG
 0MeX0eCAWjiv+6ozuwqq+qGyFlZd+0k85sF8BwxOrjBkjXOy4kbVjk1ZaAhK/6h3rr9I
 vuKRuLy5QBFNQvDbF4lAfxEW7r3OlpmrXEQN1hJEKP4vjtsJDar3Ii7+2XV/hwQcJ9ZX
 q/mw==
X-Forwarded-Encrypted: i=1;
 AL+hErFTOowCkVzHzliLlFM/J+U6G6tArcPXWV3NP04p4dVGYG/4Q0kIePjTG39G++V5qPDJtfsge0xI5Ti0@nongnu.org
X-Gm-Message-State: AB4q+uF5YExGW1HZGnRPjUXKxHHiscDI3vrW0VW7VvH9UQX1eZylLow5
 332gOLv9SPoJLF7/PdDGvRM31oFj+QXqAJowHyGTdVdvZq31vKZJ5gVL7L0QiosKRjY=
X-Gm-Gg: AZFdTZdclUAjke39DAnxweBImybH29PybYJX/MT0Susk8hUs/mdoLksi99JG3nLo7gG
 X2ExL9rIb3tw5ejCJS4APUYgBr3YK950qg5Z4/88kOq71i6IVbS8LTEr9frwCN/v3KXNwiGav+k
 4W0uNSKFrcVfP7GMksM1eZI2jajMg40q/cIppk5wPTk6pimHAri2PuEgPrlL9nnp26Y6UzZ3hlZ
 GGFkP+2x/vANyc9td7386I3TTkKKCbjgKk5IamwQtvOBUJaQvVzhTWsh+pkRZpf1z/dM6mKty3N
 Emu2dLeR1xOEARAePTL87wh2+fKbc7rQvdgnYUha0/KlsH+5YTiBSalIva6RgeE1V9BWX9a+w2Q
 AoAtx5FYBFCHOkLdhL2U2pbEMvoquBP5tGvbtH/Lw3gzSRF0Gycfl38s/W00WqEyuwl6it+rsp6
 Dp7fLb8JZZqZWJdEPtZqHZhrcm1IIm9m05tXtlv/UUPUEO/MESH4chHFG/4Epmv91CK72BgNU9c
 /TRJ8h8/stb1kw0r29d2c7MB8uy31ryD61TZh8dvRmXxALIY850J7iYUKAYShqhv/Ju6lckhB0x
 TynWK0HTt2PY5AqmqRGdFkEcZiPtcrRTmNjm5HoL9hr+9KwcLg==
X-Received: by 2002:a05:6000:1a89:b0:4a3:8b21:51c1 with SMTP id
 ffacd0b85a97d-4ec1efc049emr4962395f8f.53.1797549726863; 
 Thu, 17 Dec 2026 15:22:06 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0681b1f9sm7711978f8f.55.2026.12.17.15.22.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:05 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id D80BB5F9DA;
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
Subject: [PATCH 3/9] accel/tcg: move tb lock cleanup code into tb-maint
Date: Thu, 17 Dec 2026 23:21:56 +0000
Message-ID: <20261217232203.679653-4-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42d.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for having even more clean-up to handle factor out the
clean-up code into tb-maint. While we are at it we can move the
assertion as its a NOP for user-mode anyway.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 accel/tcg/tb-internal.h |  9 +++++++++
 accel/tcg/cpu-exec.c    | 21 +++------------------
 accel/tcg/tb-maint.c    | 14 ++++++++++++++
 3 files changed, 26 insertions(+), 18 deletions(-)

diff --git a/accel/tcg/tb-internal.h b/accel/tcg/tb-internal.h
index 40439f03c3a..9c0bf2aaea5 100644
--- a/accel/tcg/tb-internal.h
+++ b/accel/tcg/tb-internal.h
@@ -47,6 +47,15 @@ void tb_unlock_pages(TranslationBlock *);
 #ifdef CONFIG_SOFTMMU
 void tb_invalidate_phys_range_fast(CPUState *cpu, ram_addr_t ram_addr,
                                    unsigned size, uintptr_t retaddr);
+
+/**
+ * tb_cleanup_page_locks() - perform page lock clean-up
+ *
+ * This should only be called when we exit the run-loop via a long
+ * jump and the normal unlocking isn't done.
+ */
+void tb_cleanup_page_locks(void);
+
 #endif /* CONFIG_SOFTMMU */
 
 bool tb_invalidate_phys_page_unwind(CPUState *cpu, tb_page_addr_t addr,
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 44977014866..9b9e8d4c619 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -524,29 +524,14 @@ static void cpu_exec_longjmp_cleanup(CPUState *cpu)
     }
 #else
     /*
-     * For softmmu, a tlb_fill fault during translation will land here,
-     * and we need to release any page locks held.  In system mode we
-     * have one tcg_ctx per thread, so we know it was this cpu doing
-     * the translation.
-     *
-     * Alternative 1: Install a cleanup to be called via an exception
-     * handling safe longjmp.  It seems plausible that all our hosts
-     * support such a thing.  We'd have to properly register unwind info
-     * for the JIT for EH, rather that just for GDB.
-     *
-     * Alternative 2: Set and restore cpu->jmp_env in tb_gen_code to
-     * capture the cpu_loop_exit longjmp, perform the cleanup, and
-     * jump again to arrive here.
+     * For softmmu we need to release any page locks held for:
+     *  - a tlb_fill fault during translation
      */
-    if (tcg_ctx->gen_tb) {
-        tb_unlock_pages(tcg_ctx->gen_tb);
-        tcg_ctx->gen_tb = NULL;
-    }
+    tb_cleanup_page_locks();
 #endif
     if (bql_locked()) {
         bql_unlock();
     }
-    assert_no_pages_locked();
 }
 
 void cpu_exec_step_atomic(CPUState *cpu)
diff --git a/accel/tcg/tb-maint.c b/accel/tcg/tb-maint.c
index a1469cad7cf..316c3f14131 100644
--- a/accel/tcg/tb-maint.c
+++ b/accel/tcg/tb-maint.c
@@ -1237,4 +1237,18 @@ void tb_invalidate_phys_range_fast(CPUState *cpu, ram_addr_t start,
     }
 }
 
+/*
+ * In system mode we have one tcg_ctx per thread and this is only
+ * called from a vCPU run loop that has longjmp'ed out.
+ */
+
+void tb_cleanup_page_locks(void)
+{
+    if (tcg_ctx->gen_tb) {
+        tb_unlock_pages(tcg_ctx->gen_tb);
+        tcg_ctx->gen_tb = NULL;
+    }
+    assert_no_pages_locked();
+}
+
 #endif /* CONFIG_USER_ONLY */
-- 
2.47.3


