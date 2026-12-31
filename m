Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2066606A31F
	for <qemu-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 04:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=LaAF+JAI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xj7TU-0004sD-2g; Wed, 30 Dec 2026 23:09:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xj7TS-0004rl-4P
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 23:09:10 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xj7TP-0007US-1f
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 23:09:09 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so61873115e9.3
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 20:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798690144; x=1799294944; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GylOCewTdPqZj1TSyhqKtr/i/r3gDit1Qq6mGi4BVCQ=;
 b=LaAF+JAIweE6fdpmmA9ntSmdp7GysFpjkOTUuTgFMiuVld3E5KWDJNrnV91EmYE+Gd
 TQOJsUTaC2hq7adIGLIloZ6FbLCztaiK19kQjXrO3uJ+r+EHFIxibpnVy7MKg91JD4Uv
 P5cvDkl9Mk0mtRkKLg13jbgwLIUfh7CmYVmfYUnxoDuu63JD5HqAR5g3yvDfcPpL3Pdx
 9W7huE73LWK9SBsjlenVnnoUcFGQLvDvgvUwTpsaRmbzt+Ta3Lvf2Q5yP9ody/RHOuC/
 tmE/MJVBnrn+my+16IWcuN5XtVsQeMRpszf6z4VzIa6cDoqQzUaW6FwiNVd8qzw/lI2F
 +AGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798690144; x=1799294944;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GylOCewTdPqZj1TSyhqKtr/i/r3gDit1Qq6mGi4BVCQ=;
 b=qmxcmTBfhrKCW65+oMGvPCEJHKh7P2v5TgLn4VUbdYOeU7CKpuBWBEAKRZbkgfUa0q
 vhGe/pZfnqmYADwYKTQl345PgfgUtsgTDgh2YNsvLO9hVUw/MSOr+QGcUQSxd0tB/ibD
 9hGOK/bNX57P5gqvTLfj/7GHhkWpc+acpe4Lzp5A4dJf44AsHzJ3QuI3XZLSpbZ9OL/x
 fm+HRLmw1dBibuFzU3WHloSDOMoLK9in9lUBcI478TwXNvTdTYB4+CXm5nkNDlVP2NK1
 oWQkVVAJwBT9rrk7DyeX90lGZjYv3JIL6NEmUzcCLqx6EpqOLZbgxazP9CYMUZqojyjG
 iYwQ==
X-Gm-Message-State: AB4q+uFhRnQNFnHJFo0SbOJJe8oPzzCTBuwvZ/43v8sVqFvp3vz/IIfk
 Wv5kplJHUtGH1boMjactuS0JBGaX0HKBrO1PazMbRN4J2QFU3mRyNAZInhuCmYn28Vg=
X-Gm-Gg: AZFdTZcGxC9KIbUssMafYvPVG0vfr+yXoVdWF3wzC38+Upxs+EAil6zBp49URIvQaY1
 YZ1Wjz7gAGMoChnw0DAODGAVZ3eBuatgP4KtLKGb1TwT4dmIS1n4BDcRpKBi7UXIM0HjnUL1CKO
 flPHcMRdYShGPOfiCZS/b7Ua2zQOKQZKuZj0i00ZmSxn1bnMyIp+ECgj2j/xpLY5o9t7CYkAZZW
 YddcSpQC5f7uaHMBJrTxR286SHWMITKL15maytZfPzNPBEtCCZOHeHRl2lNNx3gOB2t0p6NFabX
 BL1rReeHQt6u9JWVnPiU7GsRQg8Lt7PcX01RatMZfw6l+yhTCACeeLAyseAuvYYZ8FYuQ0qdQaM
 oqnicYca/dSpjGWExY5sWWBscMGHpaqDnCqmjm4ZOz29+CqvDbe6eUayZuVAZ8j4n5p2vre6GyG
 R9g3rMIEBIVJ1HXIvkPYKwHmA7rsu2oUiqi/kvUTcZmrJ8nWt2gxJKiUsFsaWxq7QuW2V0kGB1s
 YbNysYap6iteJ77jLVNFT+OMM06zBLiNh4Etns+ix5KoT4OwweH/GOaFmYBybirjC+RJGRoAcl3
 39FBDGHOAD+Pa29KDhdznE7XNFyD5i5fUWWWZYxVnLx+5c/B5SAzc01oxMncJw==
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id
 5b1f17b1804b1-4bdcf8bea62mr429376345e9.32.1798690144482; 
 Wed, 30 Dec 2026 20:09:04 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aee05fsm628235795e9.4.2026.12.30.20.09.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:09:04 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: make mstatus.TW read-only zero without S and U
 modes
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Thu, 31 Dec 2026 09:09:01 +0500
Message-ID: <179869014111.1168044.5422428448342972401@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x330.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The priv spec says "TW is read-only 0 when there are no modes less
privileged than M; otherwise, it must be writable."

write_mstatus() always has MSTATUS_TW in the write mask, so on a hart
with only M-mode, TW can be set and reads back as 1. Spike and Sail
read it as 0. Commit 6ff57ae57e8e did this for SXL, UXL, TSR, TVM and
MPRV, but TW was left out.

Only allow TW writes when S-mode or U-mode is implemented, the same
check that is used for MPRV.

Add a test that sets TW on an M-mode-only CPU and checks that it reads
back as 0.

Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
 target/riscv/tcg/csr.c                    |  4 +-
 tests/tcg/riscv64/system/meson.build      |  5 +++
 tests/tcg/riscv64/test-mstatus-tw-monly.S | 52 +++++++++++++++++++++++
 3 files changed, 59 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-mstatus-tw-monly.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index c6e63d67..eaf941af 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2117,14 +2117,14 @@ static RISCVException write_mstatus(CPURISCVState *env, int csrno,
         tlb_flush(env_cpu(env));
     }
     mask = MSTATUS_SIE | MSTATUS_SPIE | MSTATUS_MIE | MSTATUS_MPIE |
-        MSTATUS_SPP | MSTATUS_SUM | MSTATUS_MPP | MSTATUS_MXR | MSTATUS_TW;
+        MSTATUS_SPP | MSTATUS_SUM | MSTATUS_MPP | MSTATUS_MXR;
 
     if (riscv_has_ext(env, RVF)) {
         mask |= MSTATUS_FS;
     }
 
     if (riscv_has_ext(env, RVS) || riscv_has_ext(env, RVU)) {
-        mask |= MSTATUS_MPRV;
+        mask |= MSTATUS_MPRV | MSTATUS_TW;
     }
 
     if (riscv_cpu_cfg(env)->ext_zve32x) {
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index f3e3a90e..fd5780a3 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -122,6 +122,11 @@ tests += {
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
 
+  'test-mstatus-tw-monly.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'rv64i,zicsr=true,pmp=true', qemu_args],
+  },
+
   'test-amocas-x0.S': {
     'cflags': cflags + ['-march=rv64gc'],
     'qemu_args': ['-cpu', 'max', qemu_args],
diff --git a/tests/tcg/riscv64/test-mstatus-tw-monly.S b/tests/tcg/riscv64/test-mstatus-tw-monly.S
new file mode 100644
index 00000000..45422095
--- /dev/null
+++ b/tests/tcg/riscv64/test-mstatus-tw-monly.S
@@ -0,0 +1,52 @@
+/*
+ * On a hart with only M-mode, mstatus.TW is read-only 0.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* Try to set mstatus.TW (bit 21), it must read back as 0 */
+	li	t0, 1
+	slli	t0, t0, 21
+	csrs	mstatus, t0
+	csrr	s0, mstatus
+	and	s0, s0, t0
+	bnez	s0, _fail
+
+	li	a0, 0
+	j	_exit
+
+_fail:
+	li	a0, 1
+	j	_exit
+
+trap:
+	# Any trap is a fail code 1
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
2.43.7


