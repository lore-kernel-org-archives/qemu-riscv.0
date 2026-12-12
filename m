Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5982E606A327
	for <qemu-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 18:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfFdNJjQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xcRZo-0002Yk-9q; Sat, 12 Dec 2026 13:12:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZn-0002Xa-F5
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:12:07 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZl-0005Nr-Aw
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:12:07 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8e10f298b25so105825b3a.2
 for <qemu-riscv@nongnu.org>; Sat, 12 Dec 2026 10:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797099119; x=1797703919; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=041sxNbzEXflegpS72kuuRHK/+USZSmWJI3Y4miBseQ=;
 b=cfFdNJjQrqpcDw0RG+AT/c4rHRlGGvG5WsKy6Kd9QP4bEti5tQqMSYgsK8GllCTsQV
 h36y3Mu3c/y7392diR4mmKdVA1X5GklOFgO9mNrtm0EJdnjwRGetA8338Ov5HjDXTq7W
 OqvP0mlTRYO+kcjfqBJmv90ddlfI0opN9cEBsgtWSHnulTfpqXdC8ANCbWUf9Sxm+9Cp
 BRLJ0H7nb/gnFuLwsioEnGky+kMLPukBMK32WXkTTkm+yFJ8dcjaYeoc+WwxqViRWkIm
 sdUTwbnsEImOK369nztaIs5OGv6grtl31GdDD+b3/Gtag9gEz+mFTAQYxpFkcN7zfAmV
 /VJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797099119; x=1797703919;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=041sxNbzEXflegpS72kuuRHK/+USZSmWJI3Y4miBseQ=;
 b=R8oIs2T9qH1HRazl9Rx+FNa8H0qqCWojHCVrK/SwomggMEYC8FgXFXaId88g+9AOal
 O4mBT0MLxv13zjXvU/MIX8x6Gkl4hnrsZtd5+rJ3OmIAVOXx8bPvN5uJnUmDtENaWRq3
 aPHdwC3e5jaZV9UjIoD48ElHYWcXJmGyRi7o80grZYHKSNxtU6FJLcuKSYygDOsit+B1
 Z0qZXpXKRXcwct74HQ1fkzlxvyuVjauMfrMt71CUIoTvnoyIxiuok3/6gu89Wbtn+JJF
 VD5qf3a550pSTt26yiZOH39aE1KpIhYphKurf1UzPqK046Wx3kD0t7qkzQDD+JmJ34o5
 ovSA==
X-Forwarded-Encrypted: i=1;
 AL+hErGiPALFRvvFxf3IWDJq7WL54PRzCvlouSHMaqqA18arDcwWJ3U9XTWovJvcV3u/qIw022TImvoaA7ER@nongnu.org
X-Gm-Message-State: AB4q+uHQNlRfUQNZslgIC8IkSF1kGhpvmTn9UZ5bGPLx/jWtRWo9IkwH
 S13BmwbyOi/Za3ATxNP66uOTmlL2MO0VZnCos0S9V1/FDJmyibzEAyo6
X-Gm-Gg: AZFdTZe3G/cnBtjogcscjbWcmDHLl7AhAWl+DxESTXlN7iyAADDImdOUuAN0m4W8jsK
 Y39X93iwCoQf6seDAs/NjM8lLeaTLUitlYy1YRmZmGL5TD8k3ZlUWEbPd800zSOW8S7EkbmdWQh
 18CQfEa1T7+Ue9MII5icU7L9xtai2ERJYWWwysPMoV7NAYCNYaWqLCeazoAnPfHaNMoCb9dWMnx
 CtpPNatbju/z/p+XXbrSGNwjnC9M3LiuWgVv77o8SQ5JgsqyT7eY+Kfj3W5WvJwmg2E8zps7q7A
 hIYiILcaFl+HKMknxpi+7mUGNCdqTaJXVeY4eEPQCHyooj368Uf/b52FhuDW5mPIppVFZ/nm4sF
 51QCSVUf4zCTUx06BXU6O342ktD1sX3+aRy1f9+gS/ACcL2ilGEWtaQ+jhsCcNIaBgdYbijCgmf
 PbVCl+VPbtaF4yIHtC40YiJzwimyPiDI0EGwH+qMIMtVROd5uyBNlaNVLP4RAusDwLt4cUTTgDa
 vdyipEd8LIA6xrLyngRKOkAdr0sSXIaqIxRYcRUpBN+oWJvAtp1fvEUaB1Q0q3+/gcXLdaeWb9S
 UnDHVF1CxR2/Zx2ErywqD9lgafFURDZxQEooKRV/4F4LSeakhpxVI//6BhgYDtkQyBqAQTno2zS
 D9pu0NITTGd53QRPR1t8KtP0G50IY+SnGvor4pcVPT+Bs/PaSGJSlqV4nlk5qN4+KbCUBPTTeIL
 /VwclcD5BusL3b0LjXajuMydhkmd6m+QYfuQ==
X-Received: by 2002:a05:6a00:c24b:10b0:8e3:a783:7df8 with SMTP id
 d2e1a72fcca58-8e890421947mr4565295b3a.1.1797099118667; 
 Sat, 12 Dec 2026 10:11:58 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([123.116.41.212]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea89b082bbsm174690b3a.29.2026.12.12.10.11.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:11:58 -0800 (PST)
From: Junze Cao <caojunze424@gmail.com>
Date: Sun, 13 Dec 2026 02:11:33 +0800
Subject: [PATCH 2/4] hw/riscv: Add K230 sysctl-boot to k230 board with four
 boot modes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-k230-sysctl-boot-v1-2-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
In-Reply-To: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Junze Cao <caojunze424@gmail.com>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=caojunze424@gmail.com; helo=mail-pf1-x430.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

1. Add the K230 sysctl-boot device to the k230 board.
2. Forward the 'boot-mode' property to sysctl-boot via
   object_property_add_alias().
3. Update the k230 documentation to describe the boot modes.

AI-used-for: tests
Signed-off-by: Junze Cao <caojunze424@gmail.com>
---
 docs/system/riscv/k230.rst |  5 ++++
 hw/riscv/Kconfig           |  1 +
 hw/riscv/k230.c            | 57 ++++++++++++++++++++++++++++++++++++++++++++--
 include/hw/riscv/k230.h    |  3 +++
 4 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/docs/system/riscv/k230.rst b/docs/system/riscv/k230.rst
index 237611e..112ad2c 100644
--- a/docs/system/riscv/k230.rst
+++ b/docs/system/riscv/k230.rst
@@ -21,6 +21,7 @@ The ``k230`` machine supports the following devices:
 * 2 K230 Watchdog Timer
 * 5 UART
 * K230 DDRC CFG and DDR PHY
+* K230 System Control Boot
 * System Direct Memory Access (SDMA)
 * GZIP Decompress Engine (Decomp_gzip)
 
@@ -29,6 +30,10 @@ Boot options
 The ``k230`` machine supports K230 SDK boot through M-mode U-Boot, which then
 starts OpenSBI/Linux with ``bootm``. It also supports direct Linux boot.
 
+The ``boot-mode`` machine property selects the hardware ``BOOT[1:0]`` strap
+value exposed by the K230 System Control Boot device (``0`` = SPI NOR Flash,
+``1`` = SPI NAND Flash, ``2`` = eMMC, ``3`` = SD card; default ``3``).
+
 The DDRC CFG and DDR PHY models allow the K230 SDK U-Boot SPL to complete DDR
 initialization before loading the next boot stage.
 
diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index 807fcaa..f26d698 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -187,6 +187,7 @@ config K230
     select K230_WDT
     select K230_GSDMA
     select K230_DECOMP_GZIP
+    select K230_SYSCTL_BOOT
 
 config SOPHGO_CV1800B
     bool
diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
index 1e4ca38..1fd7d3e 100644
--- a/hw/riscv/k230.c
+++ b/hw/riscv/k230.c
@@ -18,6 +18,8 @@
 #include "qemu/cutils.h"
 #include "qemu/error-report.h"
 #include "qapi/error.h"
+#include "qapi/qapi-builtin-type-infos.h"
+#include "qapi/visitor.h"
 #include "system/device_tree.h"
 #include "system/system.h"
 #include "system/memory.h"
@@ -113,6 +115,10 @@ static void k230_soc_init(Object *obj)
     object_initialize_child(obj, "ddr-phy", &s->ddr_phy,
                             TYPE_K230_DDR_PHY);
     s->ddr_cfg.phy = &s->ddr_phy;
+    object_initialize_child(obj, "sysctl-boot", &s->sysctl_boot,
+                            TYPE_K230_SYSCTL_BOOT);
+    object_property_add_alias(obj, "boot-mode", OBJECT(&s->sysctl_boot),
+                              "boot-mode");
     object_initialize_child(obj, "k230-wdt0", &s->wdt[0], TYPE_K230_WDT);
     object_initialize_child(obj, "k230-wdt1", &s->wdt[1], TYPE_K230_WDT);
     object_initialize_child(obj, "k230-gsdma", &s->gsdma, TYPE_K230_GSDMA);
@@ -178,6 +184,12 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
     sysbus_mmio_map(SYS_BUS_DEVICE(&s->ddr_phy), 0,
                     memmap[K230_DEV_DDR_PHY].base);
 
+    if (!sysbus_realize(SYS_BUS_DEVICE(&s->sysctl_boot), errp)) {
+        return;
+    }
+    sysbus_mmio_map(SYS_BUS_DEVICE(&s->sysctl_boot), 0,
+                    memmap[K230_DEV_BOOT].base + K230_SYSCTL_BOOT_REG_OFFSET);
+
     c908_cpus = s->c908_cpu.num_harts;
 
     /* SRAM */
@@ -313,8 +325,8 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
     create_unimplemented_device("rmu", memmap[K230_DEV_RMU].base,
                                 memmap[K230_DEV_RMU].size);
 
-    create_unimplemented_device("boot", memmap[K230_DEV_BOOT].base,
-                                memmap[K230_DEV_BOOT].size);
+    create_unimplemented_device("pll", memmap[K230_DEV_BOOT].base,
+                                K230_SYSCTL_BOOT_REG_OFFSET);
 
     create_unimplemented_device("pwr", memmap[K230_DEV_PWR].base,
                                 memmap[K230_DEV_PWR].size);
@@ -527,6 +539,7 @@ static void k230_machine_init(MachineState *machine)
     /* Initialize SoC */
     object_initialize_child(OBJECT(machine), "soc", &s->soc,
                             TYPE_RISCV_K230_SOC);
+    qdev_prop_set_uint32(DEVICE(&s->soc), "boot-mode", s->boot_mode);
     qdev_realize(DEVICE(&s->soc), NULL, &error_fatal);
 
     /* Data Memory */
@@ -537,8 +550,41 @@ static void k230_machine_init(MachineState *machine)
     qemu_add_machine_init_done_notifier(&s->machine_done);
 }
 
+static void k230_machine_get_boot_mode(Object *obj, Visitor *v,
+                                       const char *name, void *opaque,
+                                       Error **errp)
+{
+    K230MachineState *s = RISCV_K230_MACHINE(obj);
+    uint32_t value = s->boot_mode;
+
+    visit_type_uint32(v, name, &value, errp);
+}
+
+static void k230_machine_set_boot_mode(Object *obj, Visitor *v,
+                                       const char *name, void *opaque,
+                                       Error **errp)
+{
+    K230MachineState *s = RISCV_K230_MACHINE(obj);
+    uint32_t value;
+
+    if (!visit_type_uint32(v, name, &value, errp)) {
+        return;
+    }
+
+    if (value > K230_BOOT_MODE_SD) {
+        error_setg(errp, "Invalid K230 boot-mode %u (expected 0..3: "
+                   "0=NOR, 1=NAND, 2=eMMC, 3=SD)", value);
+        return;
+    }
+
+    s->boot_mode = value;
+}
+
 static void k230_machine_instance_init(Object *obj)
 {
+    K230MachineState *s = RISCV_K230_MACHINE(obj);
+
+    s->boot_mode = K230_BOOT_MODE_SD;
 }
 
 static void k230_machine_class_init(ObjectClass *oc, const void *data)
@@ -550,6 +596,13 @@ static void k230_machine_class_init(ObjectClass *oc, const void *data)
     mc->default_cpus = 1;
     mc->default_ram_id = "riscv.K230.ram"; /* DDR */
     mc->default_ram_size = memmap[K230_DEV_DDRC].size;
+
+    object_class_property_add(oc, "boot-mode", "uint32",
+                              &uint32_type_info,
+                              k230_machine_get_boot_mode,
+                              k230_machine_set_boot_mode, NULL, NULL);
+    object_class_property_set_description(oc, "boot-mode",
+        "Hardware BOOT[1:0] strap mode (0=NOR, 1=NAND, 2=eMMC, 3=SD)");
 }
 
 static const TypeInfo k230_machine_typeinfo = {
diff --git a/include/hw/riscv/k230.h b/include/hw/riscv/k230.h
index 8679d09..6f169de 100644
--- a/include/hw/riscv/k230.h
+++ b/include/hw/riscv/k230.h
@@ -21,6 +21,7 @@
 #include "hw/watchdog/k230_wdt.h"
 #include "hw/dma/k230_gsdma.h"
 #include "hw/misc/k230_decomp_gzip.h"
+#include "hw/misc/k230_sysctl_boot.h"
 
 #define C908_CPU_HARTID   (0)
 
@@ -37,6 +38,7 @@ typedef struct K230SoCState {
 
     K230DDRCfgState ddr_cfg;
     K230DDRPhyState ddr_phy;
+    K230SysctlBootState sysctl_boot;
     K230WdtState wdt[2];
     K230GSDMAState gsdma;
     K230DecompGzipState decomp_gzip;
@@ -57,6 +59,7 @@ typedef struct K230MachineState {
     /*< public >*/
     K230SoCState soc;
     Notifier machine_done;
+    uint32_t boot_mode;
 } K230MachineState;
 
 enum {

-- 
2.53.0


