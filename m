Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0749D606A32F
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIyWOMfI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYzRb-0002JY-Pk; Thu, 03 Dec 2026 00:33:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRW-0002Fn-RP
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:19 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRU-0001rS-7a
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:18 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso9623344a91.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275995; x=1796880795; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xgOvkV9EeJX3N7r+DJZBf3f3UBDQrCED3Z0E652Pbv0=;
 b=FIyWOMfIBjdrvyxO8YANjPqBWgYSPKlXtmZ27k4YuM5lLrPBTdnJ1nooyDmprpd4wQ
 gm4THqSu3C3Z33dl68oKaHJOWpaaHRz/P/CaYhpK8Four3b1ZW/smHEW90vBbnzHqbtS
 nAASbWUrAvP7Juo/QbLDD0guKU+tSOhNlkyICGcjXTb0gxQkvRhacYDOAEIwFYuQNLS6
 XzQ65W3oxzYdJXuK5Fzj7HVm3PCL04RydJZAkUM9GgI++fBSv3zr0Zwqa3u78StaF32x
 I1dFTqRk021qpXRF/EbEEzMvSMVseJ4ChFNAvsgS3zhGmVqWF9Hvu0sW8sTi9i2QESxp
 BZCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275995; x=1796880795;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xgOvkV9EeJX3N7r+DJZBf3f3UBDQrCED3Z0E652Pbv0=;
 b=ZZJVVCUkD+swz1fsSqFsSvzA7krRVQKVd8Sf0g3BmzqgQ3AJKxhRo/wXlpC0wGxDVN
 j67gtTtskrf7sxFxw/guqfofhtGdFQahExp4p2y8cVzcM6f1aQulit077XYJGCiW3EEg
 /YvuCoLug55ChysHYoMuiwedc+D0i9naCNFMWfMCwxo8delvSqZq3LOYsYpEoujvxMo8
 6zKTjKLJ53Ih5+yWNcYm8O8VMhk7gKoYjEbbqgKgWm3Fv5PF1C4S3o1rdadb5ttKpXCK
 LoT4Ze9z+qesz78bCFiva7fGBRoXFdjrO2DgEaseXQKGWgLzqqUBqKbKGDisx0WcN70u
 /NFg==
X-Forwarded-Encrypted: i=1;
 AL+hErGgbb8uX4Z52CcG4+KPt8beOi47dH2+R/pOB4tcqvIqTv2RAgunPaTrT5BeIKfyFhK1rYf2QixHUQLD@nongnu.org
X-Gm-Message-State: APuU4Z8u50IqeJLdICBKvWYnacnQLjcG//cuGgeHLFOHY5oFpVnAH7LU
 9OfX0vkUl1/r6TWn8U5oQUYbSbyS5N7pXVDQz+iEnCsTWROJs6znpzM1
X-Gm-Gg: AZFdTZeVvaFDQnSHTKyDjN8G9fIDhMjE2ZL7H4X49Am04UW3YH0vU52tqYBDUtP3wO7
 SU/Pd6rZtZ36H6BIRQHFVIs8IbiBmNdxpdcA4nkU7E2q0EQ6HJa18NlzSbwvNtX9dcubRhpYNhO
 HbA0FxQg3I2MVTVceidHCBPo3YInnRES4NmGz5xQ1NOW7sQWJcJBY1afxeqlQXWbKkECGtxOYjh
 8a+FqTR2xedFfDXWqC3J34uHZjQuXuJwo0uvh0yMZ9tnAHmNZ32TUfHyznwQ3kcEdCOteeSvkol
 QwzmZzW+g0QshtpmPGYsl0x5VExdEz21IXBOhiGItBl3dAH0z/sV1RDVytY/jKGK5XPVHRymYgb
 7nPmzO3ldjC2BH2TH+hjpuJ3N0ICGjRY5cThjhmtvJ0C0XC0VP5D4wfcoyvZdHf9M7ecORsQJtA
 LqrQwihQ3jIcUcSraYOBAAx4Kp9HYzz4QTwbMtNZMVJgls4e6FbvAx1CuOf+9gAvD7Pxq9g8ASC
 vCw6wvzpd8wsilnmQfKuBmBQNNZ5xRZcX7yDz9ETXfaCoKEgzsrvjxlYbw+DAMp/Z+/ZWW7AZY1
 qbImRnDR13fOlC5hZaKfPDpi4yo95IYuu28gEqDu1tvrbKVDVf9gVbFcv9ueHB3EOmfMAPmVNHA
 KvDIDFdnFLc5m/HbNSjMQdgaYjBfAJBg=
X-Received: by 2002:a17:90b:17cd:b0:3ab:3384:1a44 with SMTP id
 98e67ed59e1d1-3b41c8fed6cmr41969618a91.12.1796275994812; 
 Wed, 02 Dec 2026 21:33:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:09 +0000
Subject: [PATCH 3/7] hw/intc/sifive_plic: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-3-d4a494311707@gmail.com>
References: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
In-Reply-To: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 David Hildenbrand <david@kernel.org>, Jason Herne <jjherne@linux.ibm.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert sifive_plic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/sifive_plic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/sifive_plic.c b/hw/intc/sifive_plic.c
index 90f17e6ee7..70907c4742 100644
--- a/hw/intc/sifive_plic.c
+++ b/hw/intc/sifive_plic.c
@@ -270,9 +270,9 @@ static const MemoryRegionOps sifive_plic_ops = {
     }
 };
 
-static void sifive_plic_reset(DeviceState *dev)
+static void sifive_plic_hold_reset(Object *obj, ResetType type)
 {
-    SiFivePLICState *s = SIFIVE_PLIC(dev);
+    SiFivePLICState *s = SIFIVE_PLIC(obj);
     int i;
 
     memset(s->source_priority, 0, sizeof(uint32_t) * s->num_sources);
@@ -449,8 +449,9 @@ static const Property sifive_plic_properties[] = {
 static void sifive_plic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, sifive_plic_reset);
+    rc->phases.hold = sifive_plic_hold_reset;
     device_class_set_props(dc, sifive_plic_properties);
     dc->realize = sifive_plic_realize;
     dc->vmsd = &vmstate_sifive_plic;

-- 
2.53.0


