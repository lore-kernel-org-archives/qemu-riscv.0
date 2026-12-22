Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0BD606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 01:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=d9/PU615
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfobS-000585-7D; Mon, 21 Dec 2026 20:23:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobG-00053g-Lj
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:23:39 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobA-0007Ws-Hu
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:23:33 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f75d3d46d5so217635ad.1
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 17:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902607; x=1798507407; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6huADCciBCHPtrXAwypaRldA8873hdm+OK22jTvSnXU=;
 b=d9/PU615AF3ZjVn7OWwc/vKs9yoNVnZ8NNjGCycJ69kW39j1rxYJjhNxl4VNI4wqb1
 Tfy9VwhSBdHn6iljVDzldZAfVpj93nY7WNmF19pLPa/HIV5M3SL8AjyA+ClHBIBpiera
 Pk1o93jH44wRDUT/AwQwU3qsrxQD7T6qQKdsfb5/fBcHOVmrKeHxkDRKfsbLBf3aKUam
 IVCzsEBJrXykqwWD7DlZYXBnfQg0LXxZ7DFibni7VIPP5BVsPc3jMQL24EpgNeMpb7iD
 IxqfBw8kzFVN0li8IvDLiEN66Ra5L5vaiqe/vzMYj5CUIxYjQn4gpgK+Q9+BVOoeyPno
 DT4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902607; x=1798507407;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6huADCciBCHPtrXAwypaRldA8873hdm+OK22jTvSnXU=;
 b=ENsaQH1ZFa4+IZ8nGsac7zdXyLpYGETbsp/N/+tXR7qb+y4i0bB1BOLnd7o2CzNbzH
 B4RToxTlTFuPNDhwJa76C7eMjO5RXWYDLbAZaBXA6TTTKK/JKOsA09hQ2uTEKJkhGzRe
 VewezOL9zOLFF1T5TSA1Ru9YaeH6vxHxAXQ1o3M5K4ztAag+0Yd8IZwA+h/ZXeQH7Y+Y
 WosRYdFbHaZF0vGAM3DyPOVhH2B97o6DwINhuHbmfjChcMlppMfLyw7YiB+6wNOUB7vT
 szwOQAvSGpTn/0MUtha8Q7paWwTiYgB0Syj7jkYaFvhyYonyRHUV/tPFHIKagoGFm5J8
 DoTw==
X-Forwarded-Encrypted: i=1;
 AL+hErGdZ+2VRpzcC5izw2YbtVoVwEU9fE2e344Opg8T3cbOiew76K+gHF/JLu7s7kcZBEsQ4tOGfkFhHMcc@nongnu.org
X-Gm-Message-State: AB4q+uFodfWLrILpwNFrHSrP9Lmr03zxO7TWqfiRgFAkrAu+Pv88rRDD
 QcZh7gNTDPk/PmoFq6N4QWBlqBL1vBf6sBEEPAXf600Fq4aOYUbVGTLOdZ4kROMFXh0=
X-Gm-Gg: AZFdTZcxOdRT7LQhV8/liUpjw4gydd1KzZyRCVBtTZ/HmUWKDZtuNr2PBRBJoO356/R
 tCRjzzq34M2yZBvSq8od00UKMqnI/XbeJ4Nw/+vuz/vM6lxgo5HcAri/Q4wtmPLdgddNvQr/r0H
 5VkBAUVN/16HUAqnWwDbM/8tfeMFc8dPWitFh8+sYjMDKe82JZRDTNAvB53FR1L47vWFWE9ebaC
 SgpoOcOBu8UAw/ja5rSwmU6pDatzwN/J6rm4DFm3PUjL2cM5A9XfsotNDOPpcTxueUSoYAQpH5x
 lVaGJ7jG5aCuHI2vGPJvj8zVrjiG0Hqeh71YC7OJjXaivlBt/OW9ovc6OffYpGt77N/a9Pz2sve
 h1u2UykA6fJp2TwiZ/qtyJn45IyWi27naxqrF4VCvZIOMBD5VJZP3XVKr9NpUi2L+TuXiWjgdGo
 BMATBGw/FYdlcNF45e9M6tEi8sWIrsMsxtSEQO4J053ho+qiP1gdTVc+pdzV964gNPtlnl/4lZj
 Pi+3TjoAb4bRA81Fxm4beiWWA6zz6W+WiY4uBvm8YvueWPSJmL0GaPB2VcC9HFMsG+uOb7v550u
 JCt6bAkBkVAm0mpuXExmgoqLtoG95cMWRDj+HzDW+nlvQfqxcyiUJig+qwzVXpYeAYZVi/NmGpq
 19eRfDSHt3vQ4JdEtSYeE9A79OQU8PNqu
X-Received: by 2002:a17:90b:1c86:b0:3bb:98ef:916c with SMTP id
 98e67ed59e1d1-3bbbae4f6a8mr857606a91.0.1797902606919; 
 Mon, 21 Dec 2026 17:23:26 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:26 -0800 (PST)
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
Subject: [PATCH 2/9] hw/ssi/dwc_ssi: Add support for inst and addr commands in
 Standard SPI
Date: Tue, 22 Dec 2026 11:22:54 +1000
Message-ID: <20261222012301.201324-3-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=portias@tenstorrent.com; helo=mail-pl1-x632.google.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read only transfers can start with an optional instruction and address.
The lengths are specified through the spi_ctrlr0.addr_l and
spi_ctrlr0.inst_l fields. The instruction is a single FIFO entry and an
address can be 1 or, if greater than 32 bits, 2 entries. There
is no public driver support for addresses greater than 32 bits and it is
not supported in this model.

This change adds support for using instruction and address commands in
read-only transfer mode.

When an address or instruction length is set in spi_ctrlr0, the transfer
does not begin until the address and instruction have been read from the
FIFO. This updates the idle state of read-only to read and transfer
any provided instruction and address before beginning the read transfer.
Address lengths greater than 32 bits are rejected. Without a public
datasheet, the order of the address words in the FIFO is not clear.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 hw/ssi/dwc_ssi.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 54 insertions(+), 2 deletions(-)

diff --git a/hw/ssi/dwc_ssi.c b/hw/ssi/dwc_ssi.c
index a84266c10c..2d7b282b02 100644
--- a/hw/ssi/dwc_ssi.c
+++ b/hw/ssi/dwc_ssi.c
@@ -218,6 +218,8 @@ REG32(XIP_WRITE_CTRL, 0x148)
     (R_IMR_TXEIM_MASK | R_IMR_TXOIM_MASK | R_IMR_RXUIM_MASK | \
      R_IMR_RXOIM_MASK | R_IMR_RXFIM_MASK | R_IMR_MSTIM_MASK | \
      R_IMR_TXUIM_MASK)
+#define DWC_SSI_SPI_CTRLR0_WRITABLE_MASK \
+    (R_SPI_CTRLR0_ADDR_L_MASK | R_SPI_CTRLR0_INST_L_MASK)
 #define DWC_SSI_RX_SAMPLE_DELAY_WRITABLE_MASK \
     (R_RX_SAMPLE_DELAY_RSD_MASK | R_RX_SAMPLE_DELAY_SE_MASK)
 
@@ -512,7 +514,43 @@ static void dwc_ssi_run_transfer(DwcSsiState *s)
             if (fifo32_is_empty(&s->tx_fifo)) {
                 break;
             }
-            s->dummy_frame = fifo32_pop(&s->tx_fifo);
+
+            uint32_t inst_l =
+                FIELD_EX32(s->regs[R_SPI_CTRLR0], SPI_CTRLR0, INST_L);
+            uint32_t addr_l =
+                FIELD_EX32(s->regs[R_SPI_CTRLR0], SPI_CTRLR0, ADDR_L);
+
+            if (inst_l == 0 && addr_l == 0) {
+                s->dummy_frame = fifo32_pop(&s->tx_fifo);
+            } else {
+                uint32_t inst_words = inst_l ? 1 : 0;
+                uint32_t addr_words = addr_l ? 1 : 0;
+
+                if (fifo32_num_used(&s->tx_fifo) < inst_words + addr_words) {
+                    break;
+                }
+                if (inst_l) {
+                    /* Read the instruction off the FIFO */
+                    uint32_t inst_bytes = inst_l == 3 ? 2 : 1;
+                    uint32_t inst = fifo32_pop(&s->tx_fifo);
+
+                    /* Transfer it MSB first */
+                    for (int i = inst_bytes - 1; i >= 0; i--) {
+                        ssi_transfer(s->spi, (inst >> (i * 8)) & 0xff);
+                    }
+                }
+
+                if (addr_l) {
+                    uint32_t addr_bytes = DIV_ROUND_UP(addr_l * 4, 8);
+                    uint32_t addr = fifo32_pop(&s->tx_fifo);
+
+                    /* Transfer it MSB first */
+                    for (int i = addr_bytes - 1; i >= 0; i--) {
+                        ssi_transfer(s->spi, (addr >> (i * 8)) & 0xff);
+                    }
+                }
+                s->dummy_frame = 0;
+            }
             s->phase = DWC_SSI_PHASE_RX_ONLY;
             s->remaining_frames = FIELD_EX32(s->regs[R_CTRLR1], CTRLR1,
                                               NDF) + 1;
@@ -527,6 +565,8 @@ static void dwc_ssi_run_transfer(DwcSsiState *s)
             }
             if (s->remaining_frames == 0) {
                 s->phase = DWC_SSI_PHASE_IDLE;
+                dwc_ssi_deselect(s);
+                dwc_ssi_update_cs(s);
             }
             break;
         }
@@ -581,7 +621,6 @@ static bool dwc_ssi_is_unsupported_offset(hwaddr addr)
 {
     switch (addr) {
     /* Enhanced SPI extensions */
-    case A_SPI_CTRLR0:
     case A_DDR_DRIVE_EDGE:
 
     /* XIP extensions */
@@ -626,6 +665,7 @@ static bool dwc_ssi_write_requires_disabled(hwaddr addr)
     case A_CTRLR1:
     case A_MWCR:
     case A_BAUDR:
+    case A_SPI_CTRLR0:
         return true;
     default:
         return false;
@@ -684,6 +724,7 @@ static uint64_t dwc_ssi_read(void *opaque, hwaddr addr, unsigned int size)
     case A_RXFTLR:
     case A_IMR:
     case A_IDR:
+    case A_SPI_CTRLR0:
     case A_SSIC_VERSION_ID:
         value = s->regs[addr / sizeof(uint32_t)];
         break;
@@ -881,6 +922,17 @@ static void dwc_ssi_write(void *opaque, hwaddr addr,
     case A_IDR:
     case A_SSIC_VERSION_ID:
         break;
+    case A_SPI_CTRLR0:
+        /* Addresses greater than 32 bits are not supported in the model */
+        if (FIELD_EX32(value, SPI_CTRLR0, ADDR_L) > 8) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "%s: addr_l must be less than or equal to 8\n",
+                          DEVICE(s)->canonical_path);
+            break;
+        }
+        dwc_ssi_write_masked(s, R_SPI_CTRLR0, value,
+                             DWC_SSI_SPI_CTRLR0_WRITABLE_MASK);
+        break;
     default:
         if (addr >= DWC_SSI_REGS_SIZE || (addr & 0x3) != 0) {
             qemu_log_mask(LOG_GUEST_ERROR,
-- 
2.43.0


