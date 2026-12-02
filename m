Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D72606A32F
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOYMfr4Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYgWD-0003h7-4n; Wed, 02 Dec 2026 04:20:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVc-0002IW-Sm
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:20 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVY-00085B-Ii
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 04:20:15 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b3a42a4bcdso5228010a91.0
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 01:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203204; x=1796808004; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DVwpXXUBPNn5h7jbc5VQDHrdocrLgfErZnxvokYDeZQ=;
 b=SOYMfr4YcR02WHkSjvm9aXhBE0axZIO90sp1yTUtiHE3+d7KrMVc3kFodgDP+RMD3F
 Wj2FWR3zZdXE0qOsh5rTDRda3ODy7YNgnWhvqM98UhL4NZo6sOCl9rhU3iz0rRQgbDlb
 SogP8V3NPfjwxffuTP6DojKUIcZt7ndNiuFdUVBoUrRgX0/QEjd5Z2Wu8hBO/jYGfcwY
 5h5Tvc9BnZ0+qg9K6jxEiuZaaVdUMAWj32W4q6Ujy9jp08CSnun2BV51m6oGG8oGoW6D
 MECT9g/9zmzZ+JA5vA9t/YN+6Dik8fIsW+72kLh/nK3jfuTPtC/485gLatr9O7YabfIO
 m3cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203204; x=1796808004;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DVwpXXUBPNn5h7jbc5VQDHrdocrLgfErZnxvokYDeZQ=;
 b=KAy4z6vrUNz5NSIZLZ3vPYjWrZlxhvd2ZMJVjyhreNbOCFBr8q3XcvmdLVhAdSaLqN
 aTDkX3OJVdSSrgEDovrx5cuktBBNigEtv5/8aZCDzhqv65QpbeMj+FroUMgW3SDWjB+/
 B7fUNMj7hky3ntl7pSJN93dFqh59k49N3hDXns7yqpuv0pfAGsc/VhIyHvJV3uOwohrP
 R/+b35kcMNmkBHKMDZcf7hdrxiWkft8onwnKj0tc4AKkyAUXFrhLGzhU57QwySpt5qqe
 R9F0/JSTBc5Htwce9bQFMAN9zGPIAXmo9drLXjX2emnobI1fQkajd4UFDaUaER7/pblL
 OPGA==
X-Forwarded-Encrypted: i=1;
 AL+hErG5fhiPFoit4feGpXDP6q9/+54ZyEWPXviJcqza+gqsUDkuLYw8t2wn/cDT8WcvtDFs3YuXqL66Z4O1@nongnu.org
X-Gm-Message-State: APuU4Z+qcij500vf/C60b2Js9nvUs8IEzstSQ200ErWduGIJKbycRC44
 yQmx3JL2OQYnuvU4oVA3lZaTl3CFV8q0aoP4C2Nkkp8da2hqNneMVN6q
X-Gm-Gg: AZFdTZd+pwe94b+R8iLD+A6oweSChMeS3FUVtVfugbJv4Dbnqwg1FUlnnzoYf0We5Cx
 EMV/pwLyN8ybemPWqE4PHrJltP86/KqyohsJkdH0ig3iJsKbyRyIH10BbwR3ruXV5KSMwd9pFct
 T4KYr1bRiJVFEg10uFbGRgDDDp1iZVSXtUuuQ5fSX1nXS/9t4fVSDKB7m1qzsdzmeOsRnM41/0U
 Zad/HYPyl/JMe39IekzF3o2mplz58at1cUcpC8WoGxmlRH1JyWRulC3JpcjK3TaU+tUCRCNbY4U
 u80ywwK8mfVdTyFNpmXMxkKzfjkSewi+PHt5UeVacZ3kcl5eljmo8MgYE7PN9NtZ2fcaaUHmYZR
 MYWlE/C8NUGIu/nwGjzlWTIdKnkgsOjpSrqIELVy/X5l7+gLvchf6agIJKvQI1kAjKVOKqHJ82u
 10ByX7OVN/0iQ6mvh+iTcH+5ILUgmjMzWFuJqYYNf/LVefP7VDpHPNLA/DEBUubbUz+MKGbNC1V
 HnMuGvHhUmB18dFdNdu8b2XM7p95O2qrsHWcaUlcSjvaEFk8psFPP4x7v3SvXIBUxuiRSI22+sq
 7ap9NJkn56JdHlCDd5WYrodiP5fOPlXTziogyL4dm1mQLaVFhRaSygIDbRKLDKNbFeTkfoNGwMq
 Qddh8eeHvny91uECzVwQibjPrHd5XKug=
X-Received: by 2002:a17:90b:4b05:b0:3a0:516d:9f88 with SMTP id
 98e67ed59e1d1-3b41c911c9emr37015941a91.26.1796203203809; 
 Wed, 02 Dec 2026 01:20:03 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:03 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:58 +0000
Subject: [PATCH 07/11] hw/ssi/sifive_spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-7-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1032.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
sifive_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/sifive_spi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/sifive_spi.c b/hw/ssi/sifive_spi.c
index 2ece780..fc2d8ef 100644
--- a/hw/ssi/sifive_spi.c
+++ b/hw/ssi/sifive_spi.c
@@ -106,9 +106,9 @@ static void sifive_spi_update_irq(SiFiveSPIState *s)
     qemu_set_irq(s->irq, level);
 }
 
-static void sifive_spi_reset(DeviceState *d)
+static void sifive_spi_reset_hold(Object *obj, ResetType type)
 {
-    SiFiveSPIState *s = SIFIVE_SPI(d);
+    SiFiveSPIState *s = SIFIVE_SPI(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
 
@@ -335,9 +335,10 @@ static const Property sifive_spi_properties[] = {
 static void sifive_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, sifive_spi_properties);
-    device_class_set_legacy_reset(dc, sifive_spi_reset);
+    rc->phases.hold = sifive_spi_reset_hold;
     dc->realize = sifive_spi_realize;
 }
 

-- 
2.53.0


