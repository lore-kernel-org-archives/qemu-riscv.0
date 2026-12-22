Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A79B606A334
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 01:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=YjOQuBty
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfobL-00053e-3X; Mon, 21 Dec 2026 20:23:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfob6-00051m-2E
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:23:24 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfob3-0006wJ-9I
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 20:23:23 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8ef47d9a135so27431b3a.1
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 17:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902600; x=1798507400; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3cJ7bXhwV2rU+EZyitBlgro7LBm/AP3H8Vodi8Y5Y8E=;
 b=YjOQuBtyfzfrHUPE8nwZP/YGPIiJqZ4m8y9L2Y9bAR6jvDlzLZXxYcBx+k0r/3MkrC
 DuCb1MMuf7w2a/fpfVskaFbKjCouQ+tXs+GUi/86mXcdjluItQkTh+XPfIAgZL2xYC0I
 NL/xb7hLZtxMtpL8NkEl9eXDuFd4a+yOkPIrvQQSODIkDyuJes8rUM0m2TFpaJPFq1Sn
 cFcJSF7mNZZjHoSwEaCMRVxbFY39NxqPFA4DNSW1smXD1kB7BD3TV8U28Cvh57ZmCN6k
 VKf8iA9CvV+x+8Ts5pbyLKyrxPHTXlCbui8tj7BWcMG9zNz1cJXwBDG6pqg8/TEOkpM2
 RuUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902600; x=1798507400;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3cJ7bXhwV2rU+EZyitBlgro7LBm/AP3H8Vodi8Y5Y8E=;
 b=EOCyisQWJPlRz/jWNFD6zAOLbLWopTGUzbQkuclwbZBTs7PqqQlDrvdIgVbEAGhKo1
 +oqEpXes5c2s22mtCUDp/M4t2tosJPS1XlkcTSgugqdwqBX1mXDCnTSHd8+QK2Meudq0
 gy8srvw34MzDUpyGP80/T58KJv+3UxNozdDeprTT+JEl+4OPk1X/cZ1YQVusQIdCZySY
 oEN1nSUXCvsvcr8K3MRUTfwz8xvdHSHpqzRD4MsKpQf/F78n3yaLFJxceEMoyAPr5q6C
 dSgPd8V3Ng5l/pJW1toky/dkdIh1t9qdaM7gnUQcwgeA4I/EcqQFav/Tq2z/h8N5CFE2
 F1sQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFoTwfrAeTd7U4mlC9R96anUg7+rYpkmXLk6VwBPKFJWhWYBSdlMTynitSEbcbAl2U+7K/f9AM5vQvm@nongnu.org
X-Gm-Message-State: AB4q+uFsFJeoOtd69LFsm7a/vkTszrKhaIuZ78r9qvVrthxp8o8zfDly
 048hXO65d8UI44ZvmjfbGueBVj7CycMvwSr0PS1ThtexXFhYHA0LoqNfRo/FaJiKhFE=
X-Gm-Gg: AZFdTZe0bjCtdepSHxyNX0M8PphnAqGMT9xcn3Gk2Wp8syFdh3ZjeQZ1KfO3eBt1xKk
 NGv3LIMb9EFbLKimKKzencILNxT+JXwUJiliXnoQKyIMkSuE8il9GPEcb/j2Gni27ghVSK3SMtT
 lutQSP3vOiVdLQx5Dc9hJZr9YvwJ4Vr29+Y9KFcXU+2G7i0/EYbG1+lzsCD1Xd5hJx36bZuhmLm
 RSbQESwYTPN3v9fq9jKp9rZ1tlEVy8ckwUBEDdWcvYFvuGevbm1rPRtbGamdlKC0nupNixZcZJE
 B5i0ER1q+g24kre8H1i9s3DDnVuFehHiMKoz91gpme3dp4uTlllmprWg3ASzfTfbAvazhck5rUL
 VftuEXFO5cL3Mk/RaeDgZzekv7vgHPq2IemqD7Uw13mSaH+db4U5Jxfx83VBl9HjiycwVtEOPOI
 AcELv4t4ItP10fQlw1hIqdu2eqi2FiO8k5IC1V0CrIss/EgJa11f6NsDxbNYpsyce418ufRZPdq
 ToGJGC55A80Q9YRC4xd1FG6Lm9weVFUinVI6Iu/LNIZuHZ2avRp5OCJP+5WqRcehOCP01VqbeSq
 Hd2gu4V6dJNp6ZBNJNwHYIAwDlVRA+78BBt7N85Rkm5Z7sgVHD9RFAk7UrHRWzqTASzzUJ6cMoC
 SuEdKQ6OT4YBc5R5IXuFfldz48Ue0fKmR
X-Received: by 2002:a17:90b:4a01:b0:3b9:7f98:ba06 with SMTP id
 98e67ed59e1d1-3bbbb47ccccmr770620a91.3.1797902599701; 
 Mon, 21 Dec 2026 17:23:19 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:19 -0800 (PST)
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
Subject: [PATCH 1/9] hw/ssi/dwc_ssi: Add support for varying frame width
Date: Tue, 22 Dec 2026 11:22:53 +1000
Message-ID: <20261222012301.201324-2-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dwc_ssi supports varying data frame size by setting the ctrlr0.dfs
field. It supports frames that are 4 bits through 32 bits. The frame size,
in bits, is the DFS field + 1, so DFS==3 is a 4-bit transfer and DFS==15
is a 16-bit transfer.

ssi_transfer takes a 32-bit value but the transfer functions called by
ssi_transfer all drop the upper 24 bits and only perform a single byte
transfer. In order to support frame widths greater than 8, ssi_transfer
must be called for each byte to be transferred. The number of bytes
transferred is the frame width rounded up to the next byte.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 hw/ssi/dwc_ssi.c | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/hw/ssi/dwc_ssi.c b/hw/ssi/dwc_ssi.c
index b5cc6d614c..a84266c10c 100644
--- a/hw/ssi/dwc_ssi.c
+++ b/hw/ssi/dwc_ssi.c
@@ -424,25 +424,20 @@ static uint32_t dwc_ssi_send_frame(DwcSsiState *s,
                                    uint32_t tx)
 {
     uint32_t mask = dwc_ssi_frame_masked(s);
-    uint32_t rx;
+    uint32_t dfs = FIELD_EX32(s->regs[R_CTRLR0], CTRLR0, DFS);
+    uint32_t frame_bytes = DIV_ROUND_UP(dfs + 1, 8);
 
-    tx &= mask;
+    uint32_t rx = 0;
 
-    /*
-     * For frame widths greater than 8 bits, 8-bit device models such as
-     * m25p80 consume only the lower 8 bits; the upper bits are ignored.
-     */
-    if (mask > 0xff) {
-        qemu_log_mask(LOG_UNIMP,
-                      "%s: frames wider than 8 bits are passed to the "
-                      "bus as-is; 8-bit peripherals drop the high bits\n",
-                      DEVICE(s)->canonical_path);
-    }
+    tx &= mask;
 
     if (FIELD_EX32(s->regs[R_CTRLR0], CTRLR0, SRL)) {
         rx = tx;
     } else {
-        rx = ssi_transfer(s->spi, tx);
+        for (int i = frame_bytes - 1; i >= 0; i--) {
+            rx = (rx << 8) |
+                 (ssi_transfer(s->spi, (tx >> (i * 8)) & 0xff) & 0xff);
+        }
     }
 
     return rx & mask;
-- 
2.43.0


