Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D1D606A320
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 01:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=bes6RzJK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYD64-0001Bv-GF; Mon, 30 Nov 2026 20:55:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD63-0001BP-07
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 20:55:55 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD61-0002hy-2g
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 20:55:54 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8cd33518d5eso27911b3a.1
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 17:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796090151; x=1796694951; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g1xZjlOoObqTqZJBp8CTgGXkclzOvSIWrk3IU+dpmso=;
 b=bes6RzJKpqrEZe4tMhTehioGubpkei2i3E0qNrtgx1+0cd6B07e5eukjFqQG3mNNB9
 RAhF7BXxh47M5nsq1rLfK3kpPoi1t1iffzyFcLSPvj1nJXxe7v2QIIE4D4Y3igrKfTIr
 A2l8FQ/eRbTU4AAMseVX9r8dsuRvmlZ+7NzyNlFfTA3BYSh4a9SMDj4vu9IIDZl8paYt
 o8PGtxsRkeVBC10puFJIPOSeBjdy3KfLxF7CgsP6MvNx2Jfq6Rdnwo7SvYXAUtDY2mmt
 VaPVSzNIsg1X11bN2uMv8MEeEUIeslGb0h+TZ3uwjEcqBaCkDrzOeoqAhfkVO7FcnGLB
 tqEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090151; x=1796694951;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g1xZjlOoObqTqZJBp8CTgGXkclzOvSIWrk3IU+dpmso=;
 b=lDBpcbrLMWu1Zc6c6W7A5Sphb5NqFyOCtoN1XP3IOo9D6u+UkUO4LCqYVSwhaRMoMi
 Y7vKI5vPjz5ApBC+cZSEOjQVOi90aAVaDqHwxeAVhmtmkM60x0g4tAfLJZ2zt6URRQsq
 0ZVL6Ey5bFjbCLV9KrY9HaVqPQBRVXtICy3rkxbTrjDGLmdvBTBPDRPsDYkwjqU2GC0f
 qQtLLN4GsDiBrI8Y/b7IkPB08TQe52ynPwGw5RxL3iHjFElL25iGlAdZlTYbn72z7mSP
 tu5015pxk9H4Q7tprcT6CFa8Xffbj8G0dwvqcMSDodi+U7saESY6wM/kyerVSjasaTcY
 2Tog==
X-Forwarded-Encrypted: i=1;
 AL+hErEPn6l+UsyATknCVeN7gHOWpHNYv+++b1jN1hA2s353klonnjZrqkn8rtO8AnnpHKKgUZ+Nrxe9FPlP@nongnu.org
X-Gm-Message-State: APuU4Z/9tb7asOd4B4TnpT9PVLBIgcrEz19Ta6aN3BGpDj2pLUgzBQmi
 QPb5Dx28dRAjBTW7DEmTKNRDpi2OUwCa92LrOWTRF5hfCHXnh9vuJM2TrcxTcC22v/M=
X-Gm-Gg: AZFdTZccW6KIvDN7l+n0RbrLg8jCD70HTkBYR39Z4zGn8UomtW75CtTBsdUqY5CPG58
 SkINtG/BuW8RTYCn0Ef+NLXCJSvhbdUQ4RDw56N+YH1+iWdiuoj8QUeseX/cOv4alusxCvQEO/m
 Vx216PaMWjQyLb8SVDLesnPTE4eqNf2xUvvkrXq2pPk1rGeMvzQA0VTlvE2P5cWl5UJdBOgr+Dq
 HTxOuS17MBz2/WlobCMBLcyqgg8aCX3NPoCQCPwPTm0QZSkU/VQpYwovr7tDlu9ixjQvLbxvBHU
 fNgnp4TnoJqckmCOGEUIaZ98OMZqbrwVoveQ2OkDjuPiEqNOFdOiUSjEBySrHjPWlK7He3wEqhJ
 DXTvc1WSLVFSiSPXUJApybqUXZGJUDPzmolMKT9eiGqshWFYEvCQ6dEjgTidogG/qcpKZHo42zn
 yc8anajEHLbw8DSRxIp6JxpIAZ61Ks+BQI+U44oGzTSDnU0hU9SUNQjym6cJUz84SNV+pglK/pA
 IgmlTki3GlksvJZW3K6b6jtkytt6UIhzd37BNycNIhCERLroBlXlKYNtUiDYqEuPl5Fq4DhEe2b
 gd3xNOUnI5nAeUWacdlzGjmZ30JO7k1AttDfaH6yh7Oe3z5Q8+I+47aWUXG3wGdSLDD/GWvSIdX
 D8iGsB6OH
X-Received: by 2002:aa7:84ce:0:b0:8c4:a587:e56c with SMTP id
 d2e1a72fcca58-8c8794b6ad8mr39641976b3a.1.1796090151633; 
 Mon, 30 Nov 2026 17:55:51 -0800 (PST)
Received: from lima-default.local.tenstorrent.com ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87353b333sm18566573b3a.40.2026.11.30.17.55.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 17:55:51 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-riscv@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Michael Ellerman <mpe@kernel.org>, Joel Stanley <joel@jms.id.au>
Subject: [PATCH v4 8/8] docs/atlantis: Update Atlantis documentation to
 include the RCPU
Date: Tue,  1 Dec 2026 11:54:35 +1000
Message-ID: <20261201015436.3443-9-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201015436.3443-1-portias@oss.tenstorrent.com>
References: <20261201015436.3443-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=portias@tenstorrent.com; helo=mail-pf1-x435.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This updates the Atlantis documentation to include new machine
properties for running the RCPU.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 docs/system/gdb.rst               |  2 +
 docs/system/riscv/tt_atlantis.rst | 65 ++++++++++++++++++++++++++++++-
 2 files changed, 65 insertions(+), 2 deletions(-)

diff --git a/docs/system/gdb.rst b/docs/system/gdb.rst
index b6d8f8e77d..3777630337 100644
--- a/docs/system/gdb.rst
+++ b/docs/system/gdb.rst
@@ -79,6 +79,8 @@ debug some interaction between kernel and user-space you are better
 off running your guest program with gdb either in the guest or using
 a gdbserver exposed via a port to the outside world.
 
+.. _GDB multicore:
+
 Debugging multicore machines
 ============================
 
diff --git a/docs/system/riscv/tt_atlantis.rst b/docs/system/riscv/tt_atlantis.rst
index d94d064f4f..5a74cc4303 100644
--- a/docs/system/riscv/tt_atlantis.rst
+++ b/docs/system/riscv/tt_atlantis.rst
@@ -12,10 +12,54 @@ tt-atlantis QEMU model features
 -------------------------------
 
 * 8-core Ascalon-X CPU Cluster
+* RV32 Real-time CPU (RCPU)
 * RISC-V compliant Advanced Interrupt Architecture
 * DW8250 compatible UART x5
 * 4 PRCMs (Clock and Reset Controllers)
 
+Boot options
+------------
+
+* ``x-rcpu`` enables the RCPU model to run alongside the Ascalon cluster and is
+  disabled by default. When the RCPU is enabled, ``UART0``, the RCPU's console,
+  will be mapped to the second -serial on the command line. TCG requires that
+  all cores are included in the smp count. When the RCPU is enabled, the smp
+  count is the number of Ascalon harts + 1. Since the default smp count is 8,
+  when ``x-rcpu=on`` only 7 Ascalon cores are enabled. The user must specify
+  ``-smp cpu=9`` in order to have 8 Ascalon cores.
+
+* ``-smp cpus=`` The smp cpu field is the total number of harts in the system.
+  By default, the smp count is the number of Ascalon harts. If the RCPU is
+  enabled, via the ``x-rcpu`` option, the smp count is the number of Ascalon harts
+  + 1. At least 1 Ascalon core must be enabled, so if the RCPU is enabled the
+  minimum smp count is 2.
+
+* ``-device loader`` The RCPU bootrom is loaded through the generic device
+  loader. The firmware needs to be loaded into the RCPU memory view so the
+  cpu-num must be specified. The RCPU is always the last cpu in a zero index
+  list, so the ``cpu-num`` is ``-smp cpus`` - 1. In the normal case, when the
+  RCPU is enabled with 8 Ascalon cores, ``cpu-num`` is 8.
+
+* ``-serial`` The Ascalon console is always on serial interface 0, if the RCPU
+  is enabled, the RCPU console will be on serial interface 1.
+
+To run with only one Ascalon hart and no RCPU:
+
+.. code-block:: bash
+
+  -M tt-atlantis -smp cpus=1
+
+
+To run with RCPU enabled, the Ascalon console to stdio and the RCPU console to
+a file, rcpu-console.log:
+
+.. code-block:: bash
+
+  -M tt-atlantis,x-rcpu=on -smp cpus=9 -device loader,file=hilt-rom.elf,cpu-num=8
+  -serial mon:stdio -serial file:rcpu-console.log
+
+
+
 Known limitations
 -----------------
 
@@ -25,8 +69,9 @@ real platform. Notably:
 * There is no PCI host bridge, so virtio-pci devices cannot be
   attached. Boots that need block storage must use ``-initrd`` with
   an initramfs.
-* The Atlantis platform has 5 UARTs but only ``UART1`` is currently exposed
-  on the command line serial interface. ``UART1`` is the Ascalon console.
+* The Atlantis platform has 5 UARTs but only ``UART1`` and, optionally,
+  ``UART0`` are currently exposed on the command line serial interface.
+  ``UART1`` is the Ascalon console and ``UART0`` is the RCPU console.
 
 Supported software
 ------------------
@@ -39,3 +84,19 @@ and Linux with default configurations.
 The development board hardware will require some implementation
 specific setup in firmware which is being developed and may
 become a requirement or option for the tt-atlantis machine.
+
+The RCPU will run `HILT <https://github.com/tenstorrent-riscv-software/hilt>`_,
+the Tenstorrent SMC bootloader.
+
+Debugging
+----------
+
+Ascalon and RCPU are on separate CPUClusters which allows gdb to put Ascalon
+and RCPU on separate inferiors. This prevents issues with switching between
+RV32 (RCPU) and RV64 (Ascalon) targets.
+
+By default, gdb will connect to inferior 1, the Ascalon cluster and the RCPU
+will be on inferior 2.
+
+gdb does not handle multiple inferiors by default, see :ref:`gdb multicore`
+for how to connect to inferior 2.
-- 
2.43.0


