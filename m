Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888BA606A31D
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZBPZdrn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdhap-0008SH-Dr; Wed, 16 Dec 2026 00:30:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xdhao-0008Po-Gd
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 00:30:22 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xdham-0008N0-Px
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 00:30:22 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e060f22dc2so867063b3a.0
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 21:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797399019; x=1798003819; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kvseOW1Y/leY5yDNLLXkgri1fMvQnBcek8acSqv8Nig=;
 b=GZBPZdrn+Zv+/YLOiCnZVGvoCpzfyZclaQ57uR+2PSIm+LDtJMSnnj8cODeO3Z8hsX
 tmqSwbYOL0rteR4bIrG3yStIeT4w6r6Oa0Dk987PJT9+QhKGYwsIgVe4ckyKui4cOATq
 nMqlfcB5iJFZ1mWCf9Emxk7etniEqcA0IRskuU+A71jDIpCLnOw8RejHcyhNaI/WVGYw
 85vZT7jIQyR1RO6QruyQHAHelqjA0EZb0CWWF0hvrFpRL313fpgHVx2w/J43qZ4UpC1Y
 1tYD0AudxWn8/2eJ+jC5u016XyMiEX/sGxVXSU5vHQrcRvLHEQ9GPbu7zOcNIwuZWrJk
 Sapw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797399019; x=1798003819;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kvseOW1Y/leY5yDNLLXkgri1fMvQnBcek8acSqv8Nig=;
 b=eumiFOSxksSnAil0qWvFLDemzI2mewIpmgetSzzk9gd8lO8J31wjg0o+bac6fmMKhg
 nYU803I6aleG9ISQkmW0CZ/rzUSsghZoac5XITT74BiMlJMR/GQ4o/qiD4k2/PbwA/lg
 /KJk/in673mAnrm7xSJS2b/lJmvhZoP7hhqCNT0C1ojWcMAbVQjgdU0iqJ1zY7Xd/xrJ
 OP1E4Pe3zG7D7w5fvn8BauuQycP6mhVvAqP9OlsAoN5jhu3KYpKqi5Fa/3Nilf3O6dgF
 iI/xyQ/F0fCbzTnRsuB8/XmO1OxDeO+ion3IwhJrRGV1MnKZFKU4t2Rki8FPGKT7iokr
 Gk4A==
X-Forwarded-Encrypted: i=1;
 AL+hErH5vQnjlsW3jsdR5veG6GEPrbP8AisLFtB8LLpcQoj/EzhlImpEaXy/Bn/1/cGt6DaHnoMiKb2c+QDp@nongnu.org
X-Gm-Message-State: AB4q+uEV3pdgbXRsLxgIQAehydeNweAmgh1Zbw/RCj1Of+tBIV1VmRcr
 cZfz5Ivb30BVJUm87W/WK2e0lV2sxggY99GpJO8amW+IKE1Lf/zCiuON
X-Gm-Gg: AZFdTZdQ/mVqE0I2oCwEwrLZZErL7Zy2UXyOvRPp3u7+pYCj8TvDdWwjeTedgrqXphD
 E5sF9XDRjapHA1KGxkbDnAO/8hq8nYTD8jxsDYrOuqkp+6Nd8goT6C7/IluRio80hKNs3amJlwO
 O9A3jAXIbHlGBPOPQXzz6r4AlTY8tyt5YcyMUQcOPs7Z4x3Wpd3BFrBkQad6ha/eT/orgcoQ7ZB
 Eec+a7B8Bffovs0SSSh+iUhaoR13ilECWCsK5lCw6OhGTM3B9kzRdzszvIeEg3QgJNcBkVoQMKA
 aMa99sjSy1tUCLmKw93c3LKyyYQImH+aAWr6IejwOXy3Jg7PAbYWus8NWLAGxn5/rh2ZTyfCL5B
 jDKGJhc1IK2YUwkUKRtL/rtk6vVHeR/W84d0ppogcqJK+p5PKIHEREOWdOkUKqKSmZ8qCrmCGLh
 JxKW9z/npa17NvaDzKrRiih4o0DIRBIUrSmr5j1v7z+KyTAp/Hz1U/KAgfw1BV6pmVUByFgDa0/
 2UwDKFyHAPp4792rmKtWS748eUGHbb2B6GImarR5SFsdg6sVtAKnjziwcnxx3e7wsIoPxYTqI+L
 +TK7+yXPhcrF053HSnel/Va84NoVMxogCquiHq+YWS1qFjPiVZOOYTxl2GOSNJE5UxEg
X-Received: by 2002:a05:6a00:991:b0:8e3:1598:9ebb with SMTP id
 d2e1a72fcca58-8f08d6c68e5mr1045011b3a.48.1797399019318; 
 Tue, 15 Dec 2026 21:30:19 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703cd4sm3821107b3a.14.2026.12.15.21.30.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 21:30:18 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Subject: [PATCH 2/2] tests/tcg/riscv64: Add a sc.w and lr.w test case
Date: Wed, 16 Dec 2026 15:27:59 +1000
Message-ID: <20261216052759.902340-3-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216052759.902340-1-alistair.francis@wdc.com>
References: <20261216052759.902340-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42b.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alistair Francis <alistair.francis@wdc.com>

This adds a test case to ensure sc.w and lr.w generate the correct
faults.

Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 tests/tcg/riscv64/system/meson.build |  5 ++
 tests/tcg/riscv64/test-sc-w-traps.S  | 80 ++++++++++++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-sc-w-traps.S

diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index c6968dc37a07..4980e2ebf752 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -176,6 +176,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-sc-w-traps.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-sc-w-traps.S b/tests/tcg/riscv64/test-sc-w-traps.S
new file mode 100644
index 000000000000..53816b83ce9b
--- /dev/null
+++ b/tests/tcg/riscv64/test-sc-w-traps.S
@@ -0,0 +1,80 @@
+/*
+ * Test that lr.w and sc.w correctly generate faults.
+ * Derived from Gitlab 4100.
+ *
+ * Copyright (c) 2026 Western Digital
+ * Author:  Alistair Francis <alistair.francis@wdc.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap_load_fault
+	csrw	mtvec, t0
+
+	li	x8, 0x100
+	li	x15, 0xADDEDCAB
+	li	x14, 0xBAD
+
+	lr.w	x14, (x8)       # should raise load access fault
+
+_fail_load:
+	li	a0, 1
+	j	_exit
+
+	addi	x6, x0, -1107
+
+	lla	t0, trap_store_fault
+	csrw	mtvec, t0
+
+	sc.w	x6, x15, (x8)   # should raise store/AMO access fault
+
+_fail_store:
+	li	a0, 1
+	j	_exit
+
+trap_load_fault:
+	csrr	t0, mcause
+	li	t1, 5		/* Load access fault. */
+	bne	t0, t1, trap_fail
+
+	/* Skip next two instructions in _fail_load */
+	csrr	t0, mepc
+	addi	t0, t0, 12
+	csrw	mepc, t0
+	mret
+
+trap_store_fault:
+	csrr	t0, mcause
+	li	t1, 7		/* Store/AMO access fault. */
+	bne	t0, t1, trap_fail
+
+	li	a0, 0
+	j	_exit
+
+trap_fail:
+	li	a0, 1
+
+# Exit code in a0
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	# ADP_Stopped_ApplicationExit
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	# TARGET_SYS_EXIT_EXTENDED
+
+	# Semihosting call sequence
+.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
-- 
2.56.1


