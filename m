Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72D3606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHrSKC/7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYzRf-0002RH-Be; Thu, 03 Dec 2026 00:33:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRY-0002Gr-3z
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:20 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRV-0001ry-Cw
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:19 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b0ae87069dso5829473a91.2
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275996; x=1796880796; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/qLgRLqAtzzj7SCwZOKS1JnjP/f/ETAL9PSakTGoNAY=;
 b=eHrSKC/7L4+aB7B/c8RzVGByWjmOKSMKKekmMiKAb3zvDPrgkv43bhKuj2FV+6oGMx
 rXCUmM2Dnpc/9X8w/SC+9hPLg+LW9iAnb67NabDqYFgIMd8cnXBY5k//+smiFmdjROHN
 6TW8GH+BIekEP5k4AOsqF7VFMtK/2OSJt21pcba5zXUa0qH7WpOpbzfwVuMEQNE9KxKc
 y6oWbJRzeil6Bo7eufDt7FfvVV8nVxRIWMgYWK8cp3/GQZ+Dccxl/aXLnUIdw9//F1va
 9Jfev7DfdBTSZGX8gxKMRoagoby3OWDdLYk7Tn0GZklKRQYLq1pR2U3SAfZBFiM2yKjz
 /u+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275996; x=1796880796;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/qLgRLqAtzzj7SCwZOKS1JnjP/f/ETAL9PSakTGoNAY=;
 b=YrmLwwwV7mLSQbevvPorn9HYkgRfddSJmnhdqdij3xUDwEOzo8GyivoINMo1b2Iqhu
 S1hhuVi25Eiu6do5zCi8PgmKZdp5wKKGx/dG2lO0ZnDAV+VyOI/VDDCF1lmp5wbInVxl
 IaDt96vG+SjsEp6HkZKlvVdFeQXedTpYc3DD6XRMzgQotJcWlh8EVbu739eeURIEQfsD
 qI0nTV9xRpdJm1TayiY/ed3y8Im0J0K+WRzTCe/L8It3nBCN2g9u+ITocGEOuXIlWenD
 C1NIadF0F7uOD17/RBrqazHFuiVu4f9GzDSiFJmeXXsKavPZ2VUW5bSaW/QhKeDuoup3
 SR8g==
X-Forwarded-Encrypted: i=1;
 AL+hErHNXj35aA3vhF+Zk0CYhGHLvR0DnoPybrOH8fecrNIizVTjbImIT+/LP6i+kD6oguPKagfsYOkGRili@nongnu.org
X-Gm-Message-State: APuU4Z+cPmZCc6v9hZGS1L7rGabqtiYqpr8RSOgnRrJbiVRFbYBmXHVv
 G4UX0bmhuowgc9D07NwrALUQ18+5T04TlqB5RzMxZkhSQm3VxIpWlJ0L
X-Gm-Gg: AZFdTZdxugiSdRRLNk7GWhl7pQbplu0Q+psbuu/cu2iumwd7pqoIyUdisTZtIVDq7Gj
 PxrSadAqA9RqsuoFJ1DyF1Oohh/0FAumGAQgePkFq6DBeVxvkerCck4A7pU+m9TJ3x9oCCcjhh5
 kxRi4R31vUSDyhJAMgnvr6Mt+6V1DhpkcdH9KOesuRI3KCZJ4ktaJwW5vzSiZm5QbC9mRc2zIgJ
 C0gmxNyUo4RiKrEJWZZQAYkslpZOk4PwenRDyVbOylsSUeNPT9NYwyyiSYpm1t44plm1W9s4Z4Q
 lv49j/gmc/AW9xSUoOQj6dwTS9+/v8mYAY2PkvCceUzCTtVKGPb9dOvB+BjKhHaTBCzj51u252V
 //LWmPh75FXo5q/iWOWwZbnxpv2+qqwa0lDCPELBkDD9LFFZ24dtF4pDBmH71WaZpTs4Ya/FVI4
 FJbGQUtVg33/y6iJlBTFGwQUlQ4ytK1QsYpYVkRaSTUruxeC/bE2rSqSezxsfTnzo2i5d8mmEsL
 c48VlL+/fMV99l9vE7lHHjOILnJDG0RWL40DP+qUqocgLXFXx1lkvo/vlI7ILqJ+2bVEG3AXf2e
 Ss1zw4IDKefNjN3NDkqSXZe0EoFqKUXyW2fgUe3KNQGUt9SXATb3X0MSvm07NKZq+p8Izpq1Kqs
 eaCbYQOiL52zeGCL8AVB7Llg83PW/vUc=
X-Received: by 2002:a17:90b:2cce:b0:3b0:a7b5:c046 with SMTP id
 98e67ed59e1d1-3b41c9759cbmr43852557a91.54.1796275995830; 
 Wed, 02 Dec 2026 21:33:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:10 +0000
Subject: [PATCH 4/7] hw/intc/grlib_irqmp: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-4-d4a494311707@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert grlib_irqmp from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/grlib_irqmp.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/grlib_irqmp.c b/hw/intc/grlib_irqmp.c
index 050be4d462..fbf5a2578d 100644
--- a/hw/intc/grlib_irqmp.c
+++ b/hw/intc/grlib_irqmp.c
@@ -337,9 +337,9 @@ static const MemoryRegionOps grlib_irqmp_ops = {
     },
 };
 
-static void grlib_irqmp_reset(DeviceState *d)
+static void grlib_irqmp_hold_reset(Object *obj, ResetType type)
 {
-    IRQMP *irqmp = GRLIB_IRQMP(d);
+    IRQMP *irqmp = GRLIB_IRQMP(obj);
     assert(irqmp->state != NULL);
 
     memset(irqmp->state, 0, sizeof *irqmp->state);
@@ -383,9 +383,10 @@ static const Property grlib_irqmp_properties[] = {
 static void grlib_irqmp_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = grlib_irqmp_realize;
-    device_class_set_legacy_reset(dc, grlib_irqmp_reset);
+    rc->phases.hold = grlib_irqmp_hold_reset;
     device_class_set_props(dc, grlib_irqmp_properties);
 }
 

-- 
2.53.0


