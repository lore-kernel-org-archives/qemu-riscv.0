Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB356606A686
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 05:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPqNEbGW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYzRa-0002JB-KT; Thu, 03 Dec 2026 00:33:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRW-0002Fg-Kv
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:18 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRT-0001rC-AM
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 00:33:18 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so4091156a91.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 21:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275994; x=1796880794; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6TGCwE4nJYFab3tMRG/cFuihdciu8jghHoalZ66ml0k=;
 b=fPqNEbGWW4+3C/2c5YOoRpPAvuOwu6bUXl41HDLYVFAJlb45bu5Firqz2RvqBVXdld
 sr2fC6BZVAVxxVlA/auA209O9QUe541kPtlYrx6aKbe2ZAv81pNUBItydNVqML07srxG
 BY3150TOBBUpJyfj1QnfwRt2OAxPg5j4Km9T0WqyLmsG6v/f4jiZtbXuzuLiu6kS+AKc
 /QsZE3nKgPHz047JaETBFKmBlwJxiqwPh2uSOLJrVU/8PXBBisJ3BAWS2MAKIu7qoRAt
 h7vc26S6ldjlYTrePHju0C3KkJH1Mz/hYcgt3Gi9/bWr5IKDYfEib0G4nchoWycJ7MFN
 gYLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275994; x=1796880794;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6TGCwE4nJYFab3tMRG/cFuihdciu8jghHoalZ66ml0k=;
 b=foJUDZ3k+kMLwS9bCdVSfDafPDAeZzwx1lb/1hlK5Md6gRKJDs3cNY9urdk1W91f0W
 glewQ0UjDRfo+VTiN1fdWSY6FdH0PpjD9EP/G4Ne8R2V+kgSmbfHLfLjV9QFjaKXL0mg
 WsZ3ofiNunYvqn3P4iVYJGgSi3VWbOmmjtWljoS9Pi747bmYsElEA+qJ9dr6VUJOcuHZ
 i0BuEkiRnq2cWx6geF+mOfcYX2Tuf4cnurX7FAZKExyxU0phWoofeDxaQi1H9hsRH1Ta
 OvN7kgwJf2A26ZWF3OT9cjVN+mDJQdYLmf7obHEePCcbPT4Fp0Ub/FAESWq6wvOFd1uw
 Qsxw==
X-Forwarded-Encrypted: i=1;
 AL+hErGkw7MWrQN0JqEvWJITatCUMRRZVjRiX2HzNFaWW7hSVd7hrvAY07YV2H2eE08SHBWt7tSh7A5Oh7wT@nongnu.org
X-Gm-Message-State: APuU4Z+2EntqTUkVC5a/4SbXyYC93zG0/S8MQqG/7zDkeXM50vOgwslg
 tcRheEljBHQWhKu3HLy2ix/+YD0be5wA4RhMUv/s5MPw4pcwTMUlWAQo
X-Gm-Gg: AZFdTZcBzHGmqWVNvFgV4sCYyeYR4Muvi+twhx6DxlMEbt0oiv6EyuizlyRR36j0FbE
 AsJV6AThUC1XhSU+ZujYtzk0SOuYnX4G2HGzG/mPWy5V8tvmLdjKkN4V1IWP1xUsCuetAgCXo7H
 8u/GhOqNxAG9yB8fJfW3TCeaJ4AlEnfs1iqvQotsEQ4R4hHvy0NCWW0kK7V75epcpAKyJ0c0sNH
 x6rpVY3K7xEXvz7LxrxH2uyfYo55ZTjgCYpnH9OC5cm3EfJ06MSsKXbU8uhcQ0m5gfl6FJroKq3
 okMFiiSZWUfUEPTEDixe+nFfqPU5LtCFIA7wRr5txUOanxQWHLTjg6DJpojRbEGOnS2R7M4fhL6
 5CkunMhMEaB5hVjYsuMXELA4dcp/ndoUdfG2ZtfyesQyBGuGi/7iPh+Tp4zSKXsFfUSxoyOu0Ae
 2wNMrh6jP2WQEFBgDukLKdg+/m94Q1G7jXjmcpVrphv8lofJVlQ4x0EWS3F59rSiT4f99xaFy9e
 pMsKmd/sYkfZTJedYVC+TF871mjkieKbkr0zQHowrL3eOKj3qrbdkrLEBmymctyy+QKEVgoEuIa
 jRwRDUV4Voh4jj9W4HZ+euHPpBORBP6Iory6iDycqd9dJ+balpwoEnZ77y0uzY+Vz+M0PJHk99v
 WLUWv5Hb0iH9BfWYOxsoqtnw1jO2lgtQ=
X-Received: by 2002:a17:90b:1344:b0:3b5:9d6a:ff85 with SMTP id
 98e67ed59e1d1-3b59d6affefmr10838530a91.60.1796275993911; 
 Wed, 02 Dec 2026 21:33:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:08 +0000
Subject: [PATCH 2/7] hw/intc/s390_flic_kvm: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-2-d4a494311707@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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

Convert s390_flic_kvm from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/s390_flic_kvm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/s390_flic_kvm.c b/hw/intc/s390_flic_kvm.c
index 63c6ce81d9..2e1e1ad8c4 100644
--- a/hw/intc/s390_flic_kvm.c
+++ b/hw/intc/s390_flic_kvm.c
@@ -638,9 +638,9 @@ static void kvm_s390_flic_realize(DeviceState *dev, Error **errp)
                                             KVM_HAS_DEVICE_ATTR, &test_attr);
 }
 
-static void kvm_s390_flic_reset(DeviceState *dev)
+static void kvm_s390_flic_hold_reset(Object *obj, ResetType type)
 {
-    KVMS390FLICState *flic = KVM_S390_FLIC(dev);
+    KVMS390FLICState *flic = KVM_S390_FLIC(obj);
     S390FLICState *fs = S390_FLIC_COMMON(dev);
     struct kvm_device_attr attr = {
         .group = KVM_DEV_FLIC_CLEAR_IRQS,
@@ -675,13 +675,14 @@ static void kvm_s390_flic_reset(DeviceState *dev)
 static void kvm_s390_flic_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     S390FLICStateClass *fsc = S390_FLIC_COMMON_CLASS(oc);
     KVMS390FLICStateClass *kfsc = KVM_S390_FLIC_CLASS(oc);
 
     device_class_set_parent_realize(dc, kvm_s390_flic_realize,
                                     &kfsc->parent_realize);
     dc->vmsd = &kvm_s390_flic_vmstate;
-    device_class_set_legacy_reset(dc, kvm_s390_flic_reset);
+    rc->phases.hold = kvm_s390_flic_hold_reset;
     fsc->register_io_adapter = kvm_s390_register_io_adapter;
     fsc->io_adapter_map = kvm_s390_io_adapter_map;
     fsc->add_adapter_routes = kvm_s390_add_adapter_routes;

-- 
2.53.0


