Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0D1606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 01:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=SEHapMUH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfocK-00064t-73; Mon, 21 Dec 2026 20:24:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobu-0005b1-5o
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:24:21 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobr-0000j0-Mt
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:24:13 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-89d3a4c9fe6so34800b3a.1
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 17:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902650; x=1798507450; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3MSMM6Gstc3HtcVafNUg0Trpm4l3ZyEAdsrYY93/zBY=;
 b=SEHapMUH0ns1th41I+4HvkgIrX2Wb94JzU93Ozcq7UxXFN9RdMssggJAVEL8s6clDt
 4yyoITcbR0CBAtG6pwUtsDvBDuW4nw5uFoDvOXNNfKBK4oz7/diicUrkj7j/j81ALnUu
 opESR16wwxt/CwfFoMc3D44P2Nm3e1oglRBQ8GfAsFLgLOw1vjIa6SlJwjPBjbgGz4q3
 moJhEU0tFMzCQH5uI0NlK6rwcP+Lz8sZ9fZDWt3CZHzcI5TsUq7T8wOjeEGRE4jhhlIL
 Mk5afJJVtQS4/1KTikt7AdQbHGYVXEFaQ7fzCB+igWvFQoxTGMd8GetNMjYolmA5XeHD
 6hZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902650; x=1798507450;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3MSMM6Gstc3HtcVafNUg0Trpm4l3ZyEAdsrYY93/zBY=;
 b=wFdo/t1Vd+WD6pONC4PuKR3A6FgiuOdm6g4J2CgIlN1Sh3J3iiu3wIwLYckiefZ6U/
 fcMp2PaUlLFCOzsDujjHCJbCC7Yvr8BJKBwaV0o7KASCcV2AL+yW3o4/h6NyRP+DxT41
 n9iM6lYIsHhN55IYJFa01R/8EmNZLiXTU3gvkXn3+VYajs0JYWUGHrBPR0ij8f8TriHn
 jSbDKzgtmktZiqcTDPafOqv+8GOjyefdgJe2K7gdf3c5ODPlmYheOYHP0keTfKQRFTdP
 cmrj0+M6QgWWjtiNpfPF0QGEEat69gfCZs04Nh8BxSmB/xGnRQwbq46ao8jydl5f7VGB
 1rgg==
X-Forwarded-Encrypted: i=1;
 AL+hErEgbO5+7qu/PKWqGI2N96Cr9tL0Gv7bItjLycjVvox94hk5iHoTp5kdnBF3+lpwC8LO88hPaS+NU2tb@nongnu.org
X-Gm-Message-State: AB4q+uEMZHlSnM2r2pPdDjkBBcgtjiwa0lqC3z+k1ZG7hwemO7XFWVoC
 KM+TYMZYOJh8bft6IcqMTDaUG89WZVkLX4t5qBE4rwU8TTfbVCI3SIhvcit/3xDSHnk=
X-Gm-Gg: AZFdTZdkRXn0TNhHfEMFKvWvysmH2ilfC8zd9BrO2dD668oIoa5kTyNyfsUNvABLedM
 NXf/gA/nZ4XwTFqVN8rdPcBjF4MaL3HMMnWtN6noOj3alFKEUIFnrS192K9yGTad99Y9bljfkBE
 PYGeMMGxo0SXiQnXp8jaIHoorsaQmF5xek6MAG//WwNkmxMPteJiTJYA5hdpwZzb35SRXcrxkCv
 U1nRGuZD4oh6ur4bk2pRmUITP51vqqV3/N32hu8860RGDm+xo/IEUGhUOfYEcAp+C1GSZ70yzi1
 chwDBhnEcNbAnEBUMzXEI4mchmUgNGvM+9pl5P//oQtdWZ3Pbn0YAzZKxxPT5KJiBOAQqMs4l2o
 7ZqiPyPvK/suBiCNuVl9DhMKPQBQOIbdzaQzXaVBjipuqk46rglk1780Bfuidv+tbnI82TKkI0I
 OSA+rYIDqTGbxThLHmUwCv7f9bXeBHbfARwEMbeIVIXOod3Ya7cBaCywLfYaHb8qBOeKUFOD48s
 bT/ptjtZCMv4NmFUG7OFqSl8XHrSm868woZTzJ9qo/Y9acwtfXZnQfkd0ZkG+OO0JLMR/PUyunG
 zRyBliOq6MSE0Jdjn/3PoXgtg/aGec6sBiVB6I86PoOtq5hV0NWoM8z52z/0PXVM4rwETJkq12K
 +Y412qSjseXc=
X-Received: by 2002:a17:90b:4b89:b0:3bb:9904:9a4a with SMTP id
 98e67ed59e1d1-3bbbb41af30mr835859a91.3.1797902650148; 
 Mon, 21 Dec 2026 17:24:10 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.24.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:24:09 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Hanna Reitz <hreitz@redhat.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 qemu-riscv@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH 8/9] docs/atlantis: Update documentation to include flash boot
Date: Tue, 22 Dec 2026 11:23:00 +1000
Message-ID: <20261222012301.201324-9-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=portias@tenstorrent.com; helo=mail-pf1-x42f.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Atlantis machine supports attaching a NOR flash and specifying the
boot-mode. Update the documentation to reflect this.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 docs/system/riscv/tt_atlantis.rst | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/docs/system/riscv/tt_atlantis.rst b/docs/system/riscv/tt_atlantis.rst
index 5a74cc4303..1254f9e4ef 100644
--- a/docs/system/riscv/tt_atlantis.rst
+++ b/docs/system/riscv/tt_atlantis.rst
@@ -16,6 +16,7 @@ tt-atlantis QEMU model features
 * RISC-V compliant Advanced Interrupt Architecture
 * DW8250 compatible UART x5
 * 4 PRCMs (Clock and Reset Controllers)
+* QSPI controller with a 16 MB SPI-NOR boot flash
 
 Boot options
 ------------
@@ -28,6 +29,10 @@ Boot options
   when ``x-rcpu=on`` only 7 Ascalon cores are enabled. The user must specify
   ``-smp cpu=9`` in order to have 8 Ascalon cores.
 
+* ``boot-mode`` the boot media the RCPU bootrom loads its firmware from, as
+  read from the boot mode register in the RCPU PRCM: ``nor`` (the default),
+  ``sd`` or ``uart``. ``invalid`` sets the reserved value of the register.
+
 * ``-smp cpus=`` The smp cpu field is the total number of harts in the system.
   By default, the smp count is the number of Ascalon harts. If the RCPU is
   enabled, via the ``x-rcpu`` option, the smp count is the number of Ascalon harts
@@ -60,6 +65,16 @@ a file, rcpu-console.log:
 
 
 
+Attaching a NOR flash
+---------------------
+
+The QSPI controller is connected to a SPI-NOR flash, the Macronix
+MX25L12833F (16MB). An image for it is attached as the ``mtd`` drive:
+
+.. code-block:: bash
+
+  -drive file=nor.img,format=raw,if=mtd
+
 Known limitations
 -----------------
 
-- 
2.43.0


