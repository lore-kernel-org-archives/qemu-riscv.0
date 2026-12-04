Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8941606A33D
	for <qemu-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 05:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x0SbSQ5O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZLxK-0001DK-UB; Fri, 04 Dec 2026 00:35:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwv-0000yl-K7
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:13 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwt-00022F-4p
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 00:35:13 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so403930b3a.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 21:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362509; x=1796967309; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MEa2djwsu1GTvxpeuNtsbfGFl2D42YuF/PbMaSIOv3A=;
 b=x0SbSQ5OM2mGcNxPmpVmKyXqlQtt6gBfovE/Y1LJYGbJtegbGBc3/0mN5i2PL29SXI
 Joqe0Fh7ZvDp1RZa2jIcPrlIEmXpTfBK1Fnt3RXrMGzy2Kb5RLoN1pHAGSW7AKKXC4bM
 KHhnQRgnuZUBLRmZ/Y7H0tt/RAMYJ7zBKsLh1+bGzrE/m64n0I0D20daqaulD0bwiiv7
 BBcNuLITvTJboTT/QD+xW+w1jXXuNhXgnKg+WxSyzkIYe/ps6k0hnAcJshq+PNsXP/nd
 dHX6dCgIBpTrvofmKmbS3UUI1ljTlZ1FgcfcN9J+ZQwIcKc7R/vMpmKlHM1J/EvAVACJ
 tBRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362509; x=1796967309;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MEa2djwsu1GTvxpeuNtsbfGFl2D42YuF/PbMaSIOv3A=;
 b=dHO++LPcRHdr1nPWLv1UNIy6KWMwPp0MFsijifIXoSc+a27cMHiUzXLF6A+T7uinm8
 MDwypbvzBhtGWqlqpXZSuEwPkp89MumNu/t8rY5pIdD7Cxe89UrlJ0ibpEChTR7say0E
 7v74MnP05DfBOHjT/KpFQDYwfowbO4oVjUmnGZh6Rb5UgtcyC6nUICM+lO9io4WK13ew
 rXeDCNm5wg1JLV2EL+4xDUVbYy0350si3d2yL5Bvdzin97JOEQ8Io2pvwXSBShvihJiB
 il0ZrCIQuF5cotcK4wH8zOec3ay6Flxa5z+aAsaKDj6qpz2cRo4YCN34Dac4S6eh7fze
 R2NQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH4HhMkKSgOs7zv6tqARWy14QWBZLnVNn+E6355lIEsFFFIGdg4eO4P/gWzPFTjQEDrGUTVHR2f6YnW@nongnu.org
X-Gm-Message-State: APuU4Z+Dg2a17fREeHf0qOcQF0GWaUuj35eV9onAqeSAM+68mYWHMTn7
 4BLCpwrMpR4L5ghtsFkj/iMAJiO6/ok0RMnNAMY3p2A/tmBPcLG7R772
X-Gm-Gg: AZFdTZcVp8Hq2eJpKEs7KLYqhWuRouSFab0I55V4kXGwA8mq3ywnCjuo9MCHlVssJqz
 mrAoyM0p6NcJ1pwl0ITk/asq5AE1v7pINIutJdiJoaHBL6huNf38yk3WmRy3IvdhY/w1eLpfBg4
 U+H3ggpIm0c7ZIxNW/FZAUwBvjnwGWJ3jrfBkmqLCHYSJgZqPKhCzUro66ohUtjzguz8hVAUll9
 9rrD10CulcWyeI1mwqPfnhJ2QR2kmS0cidjcZygpn1TOck4pKksUSx//ze5iF0cIA56dLa8vGEV
 Mh3KJZ4X5UKxZJIgEtpOunJ5gdV1BBq9Qkjdw1+BxOFek4jLi4pZSnBap9kH7v3QnMuBYTVsx5n
 d4O7SxXpRV0/wpJk57zg1vOvQs5z1Pcp/S/GTGDzd11mi2kC5YluBwDBNTc+91CjlJxw3HMqOnj
 N722MsV8gvjSWqd0Kj+lBpHuz4jD6HQdTK78M3jwcJ5dn8cbGK4Tho4tcQMiwKvHDZKkDZfdG90
 2872o3DH+WUgnUUVBC9X9SCnLHBJDdGfzcFXpz3WjUNqg+OEj2DypU3Ld+SKgt+pJUNo+BHa5Rx
 U2i7K8V9Q0QKKCW/RR9s5EWxFGE3bBGto5GKnAutef4IDltAsqF2d5FojSTSBuDL72Ckm4P3T/Y
 EXmcva39F/rkbvQoT00kf/ykeD40u8aw=
X-Received: by 2002:aa7:9a84:0:b0:89a:19ae:10e9 with SMTP id
 d2e1a72fcca58-8de2d816391mr1045749b3a.38.1796362509463; 
 Thu, 03 Dec 2026 21:35:09 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:08 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:35:02 +0000
Subject: [PATCH 7/7] hw/misc/msf2-sysreg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-7-76f33ab672c5@gmail.com>
References: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
In-Reply-To: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/msf2-sysreg.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/msf2-sysreg.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/msf2-sysreg.c b/hw/misc/msf2-sysreg.c
index 90c786e95a..393bd1f3da 100644
--- a/hw/misc/msf2-sysreg.c
+++ b/hw/misc/msf2-sysreg.c
@@ -29,9 +29,9 @@ static inline int msf2_divbits(uint32_t div)
     return (div < 8) ? r : r + 1;
 }
 
-static void msf2_sysreg_reset(DeviceState *d)
+static void msf2_sysreg_hold_reset(Object *obj, ResetType type)
 {
-    MSF2SysregState *s = MSF2_SYSREG(d);
+    MSF2SysregState *s = MSF2_SYSREG(obj);
 
     s->regs[MSSDDR_PLL_STATUS_LOW_CR] = 0x021A2358;
     s->regs[MSSDDR_PLL_STATUS] = 0x3;
@@ -139,9 +139,10 @@ static void msf2_sysreg_realize(DeviceState *dev, Error **errp)
 static void msf2_sysreg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_msf2_sysreg;
-    device_class_set_legacy_reset(dc, msf2_sysreg_reset);
+    rc->phases.hold = msf2_sysreg_hold_reset;
     device_class_set_props(dc, msf2_sysreg_properties);
     dc->realize = msf2_sysreg_realize;
 }

-- 
2.53.0


