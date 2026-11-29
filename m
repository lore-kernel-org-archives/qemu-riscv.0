Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500D2606A323
	for <qemu-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=JEXxALFG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xXiPw-000156-UL; Sun, 29 Nov 2026 12:10:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPc-00010j-CC
 for qemu-riscv@nongnu.org; Sun, 29 Nov 2026 12:10:05 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPZ-00060O-Jh
 for qemu-riscv@nongnu.org; Sun, 29 Nov 2026 12:10:04 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b30cbfa628so68703477b3.0
 for <qemu-riscv@nongnu.org>; Sun, 29 Nov 2026 09:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1795972200; x=1796577000; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EoT8/yqsIC9hyrQypInsbd4E61Ihmbu1JikCW6Lo03U=;
 b=JEXxALFGauds3RAc/4/IK1R1NKqyW1c/X+iNupmI6SVE1UCUKv5AlKN0qZLPF8mKcO
 cK3cGNeg1YXfpUpTQHmH4xjhIYWH2Q0m+teZesIOile+6qScqBgLl2WjyrW6J04kiz3n
 ld2jVyTyoRhF9t44K7esY3rnoJzbYti5M11rmwJKD2XMrTnzfdXGdrnwMjRReXqUkFF0
 iek7Cqz2c2gltF8YUye1QdfMSk3BNCm4QCK3gRb0G4IGAcGzzSw+TXnQEwzwv9AXpZD6
 pMciQIdkRPPrPr1GlgfFMgKIbHPlQSIVVgCMKhInbVhxejGHprKILyog5HR5FvCgHyia
 zDOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972200; x=1796577000;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EoT8/yqsIC9hyrQypInsbd4E61Ihmbu1JikCW6Lo03U=;
 b=S0KhmUqAgfDTfYUOJ+75v6SK4PSDl8SizgZYL+0ZDJYNgZHvSsT/iWWUqRtyd5nM/d
 D4Fe/mKAttneMdsA/e9XfDrnlQAjRf1IFKv95GPwSw626zInHOB9MFEzWWJGonKLEFmF
 Z3/6T7RVXhnI213nR+A7+26MOfqVJVd77oKxU3x3fsVmMVolAviZXQGEYVkMI5b+J84H
 o7HYdRqr6DYLh6ihiozSGuRuqpCpX0fybwPh58orCCFcN/2Id90iOpw0Rag60M7y+ZnR
 Ehj6Md7na61OylrpmjPhwS0XeIQq9+NoLr436zTxquPCA8kEghdrOUtUiw4VqCWTXiFB
 Sq7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEbROfwqAWRwtfUVWbBm1TML2KrDyoxLQ4cH6ps0iGC8ASW14wOtTjCqpVs342oAqTyEll6tAhRq5cb@nongnu.org
X-Gm-Message-State: APuU4Z86aPQOBCQYpDeqE5aLWENq2LyBgWGH5nBIlQiCPNugx5wb+0ZZ
 0+djKZ/i784xSEv4tMvOZl/7HobK0hlIhyG2T1Eg691N8rU1nL9XyD95FYMAg+D61s0=
X-Gm-Gg: AZFdTZeXr9T70OMnBleReoEym7iWImU/bwWvXhFe9P3GfItb1oYJ6S6QiTKFZjf3GP7
 GC2xBGTotSGvg+Yeg5oOF7jt3B1eixrMlHDYetcpJ/JuGBkV0dJFYMCGH/E8E9wj7R+uuGDdg+Y
 bafTXEIZ0bZ46up1sJ43BLEb2mXBqRBxNRUJbZ+oi3KVIn+f+bx95lszWfq5ofE+4AFgt8PJUCV
 2UxIOloWO9A+mUp1oPett8VeV37j6euhW45qXOsdTlCO2kdNcugvG/akBMRMxF0orYIkMefmm5k
 hjFNcaVwE2MkaXkDOpLYeqTbkFWxKPZ9oHqsLT+g1VLOlWV9bizX9xcukyT5Ca4vi96pqIxmaZJ
 CDPpZWjsSLbWrUxjHd4c0hTDaLYUbsWDtqyc0gL9R8xv0wbvhap+wJwHU1O0tdrO5x9t6Ka6c4H
 dU1btNJZKuR+Rotd7GEEWQfXOwYSuydSE2AAXOr7o3eLV4CtHqL/vR72H3sSWSQBDdbayoJ3qcz
 3oYKC8NZg/TnoGYi0INoYDHsVVI9FHZTu/qxwa3gukpPjtlozxuVqXAjGSeTyOtupvRJWBVBfXi
 ocSmJG1x280jBW4IrU5vlyI51ZyfOmgQlP+5J380JttbRR++fv94V46vTeEzsnqY8rFXMF92V56
 iVT1nYxDH
X-Received: by 2002:a05:690c:3084:b0:8b3:3854:c294 with SMTP id
 00721157ae682-8b5204e44d8mr125075107b3.46.1795972200279; 
 Sun, 29 Nov 2026 09:10:00 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:c9dd:5601:d0c8:5eb6])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028d160sm120348927b3.10.2026.11.29.09.09.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:09:59 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sun, 29 Nov 2026 11:09:25 -0600
Subject: [PATCH v2 6/9] hw/riscv/spacemit-k3: Load next stage from boot
 media if bootrom is not supplied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-spacemit_k3-v2-6-462c078463e9@oss.tenstorrent.com>
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
In-Reply-To: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1134.google.com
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the bootrom is not supplied via -bios, simulate the bootrom's
loading of the next stage from appropriate boot media based on the
boot selection pins. A boootinfo block is read from a fixed address on
boot media to determine the offset to load the next boot stage from.
A CRC check is done on the loaded boot stage, and compared to a value
stored on boot media. If this check fails, or the boot media is unable
to be read, the next boot media as per the boot mode order is chosen.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/misc/spacemit_k3_syscon.c         |  37 +++++++
 hw/riscv/spacemit_k3.c               | 197 ++++++++++++++++++++++++++++++++++-
 include/hw/misc/spacemit_k3_syscon.h |  11 ++
 3 files changed, 242 insertions(+), 3 deletions(-)

diff --git a/hw/misc/spacemit_k3_syscon.c b/hw/misc/spacemit_k3_syscon.c
index 8761fd3a9a..6565e08b28 100644
--- a/hw/misc/spacemit_k3_syscon.c
+++ b/hw/misc/spacemit_k3_syscon.c
@@ -30,8 +30,14 @@
 #define BOOT_MODE_VALUE_USB 0x10001000
 #define BOOT_MODE_VALUE_UART 0x10001800
 
+#define SELECTED_BOOT_MODE_VALUE_EMMC 0xb00
+#define SELECTED_BOOT_MODE_VALUE_NOR 0xb01
+#define SELECTED_BOOT_MODE_VALUE_UFS 0xb03
+#define SELECTED_BOOT_MODE_VALUE_SD 0xb10
+
 /* CPU Config register offsets */
 #define BOOT_PIN_SELECT 0x20
+#define BOOT_DEV_FLAG_REG 0x110
 
 /* Syscon APMU register offsets */
 #define APMU_RCPU_CLK_RES_CTRL 0x14c
@@ -183,6 +189,31 @@ static uint32_t spacemit_k3_boot_mode_value(int boot_mode)
     return boot_mode_values[boot_mode];
 }
 
+void spacemit_k3_set_selected_boot_mode(SpacemitK3CPUConfigState *s,
+                                        int selected_boot_mode) {
+    static const uint32_t selected_boot_mode_values[] = {
+      [SPACEMIT_K3_SELECTED_BOOT_MODE_EMMC] =
+          SELECTED_BOOT_MODE_VALUE_EMMC,
+      [SPACEMIT_K3_SELECTED_BOOT_MODE_NOR] =
+          SELECTED_BOOT_MODE_VALUE_NOR,
+      [SPACEMIT_K3_SELECTED_BOOT_MODE_UFS] =
+          SELECTED_BOOT_MODE_VALUE_UFS,
+      [SPACEMIT_K3_SELECTED_BOOT_MODE_SD] =
+          SELECTED_BOOT_MODE_VALUE_SD,
+    };
+
+    if (selected_boot_mode < 0 ||
+          selected_boot_mode >= ARRAY_SIZE(selected_boot_mode_values)) {
+        qemu_log_mask(LOG_GUEST_ERROR, "%s: bad selected boot mode %d\n",
+                      __func__,
+                      selected_boot_mode);
+        return;
+    }
+
+    s->regs[TO_REG(BOOT_DEV_FLAG_REG)] =
+      selected_boot_mode_values[selected_boot_mode];
+}
+
 static const MemoryRegionOps spacemit_k3_syscon_mpmu_ops = {
     .read = spacemit_k3_syscon_mpmu_read,
     .write = spacemit_k3_syscon_mpmu_write,
@@ -262,6 +293,8 @@ static void spacemit_k3_cpu_config_init(Object *obj)
     SpacemitK3CPUConfigState *s = SPACEMIT_K3_CPU_CONFIG(obj);
     SysBusDevice *dev = SYS_BUS_DEVICE(obj);
 
+    s->selected_boot_mode = -1;
+
     memory_region_init_io(&s->mmio, obj, &spacemit_k3_cpu_config_ops, s,
                           TYPE_SPACEMIT_K3_CPU_CONFIG,
                           SPACEMIT_K3_CPU_CONFIG_SIZE);
@@ -290,6 +323,10 @@ static void spacemit_k3_cpu_config_reset_hold(Object *obj, ResetType type)
     memset(s->regs, 0, sizeof(s->regs));
     s->regs[TO_REG(BOOT_PIN_SELECT)] =
         spacemit_k3_boot_mode_value(s->boot_mode);
+
+    if (s->selected_boot_mode >= 0) {
+        spacemit_k3_set_selected_boot_mode(s, s->selected_boot_mode);
+    }
 }
 
 static const Property spacemit_k3_cpu_config_properties[] = {
diff --git a/hw/riscv/spacemit_k3.c b/hw/riscv/spacemit_k3.c
index 04d4d0b368..4054393c55 100644
--- a/hw/riscv/spacemit_k3.c
+++ b/hw/riscv/spacemit_k3.c
@@ -27,10 +27,16 @@
 #include "hw/ssi/ssi.h"
 
 #include "system/system.h"
+#include "system/block-backend-io.h"
+#include "qemu/error-report.h"
+#include <stdint.h>
+#include <zlib.h>
 
 #include "hw/riscv/spacemit_k3.h"
 #include "qemu/cutils.h"
 
+#include "system/qtest.h"
+
 #define SPACEMIT_K3_IRQCHIP_NUM_MSIS       511
 #define SPACEMIT_K3_IRQCHIP_NUM_SOURCES    512
 #define SPACEMIT_K3_IRQCHIP_NUM_PRIO_BITS  3
@@ -44,6 +50,11 @@
 #define SPACEMIT_K3_ACLINT_MTIMECMP      0x4000
 #define SPACEMIT_K3_ACLINT_TIMEBASE_FREQ 24000000
 
+#define SPACEMIT_K3_FSBL_NOR_OFFSET  0x0
+#define SPACEMIT_K3_FSBL_SD_OFFSET   0x100000
+#define SPACEMIT_K3_FSBL_EMMC_OFFSET 0x100000
+#define SPACEMIT_K3_FSBL_UFS_OFFSET  0x100000
+
 static const MemMapEntry spacemit_k3_memmap[] = {
     [SPACEMIT_K3_PCIE] =              {  0x80000000,    0x4000000 },
     [SPACEMIT_K3_ESPI_SLV_MEM] =      {  0x84000000,    0x2000000 },
@@ -93,6 +104,130 @@ static const MemMapEntry spacemit_k3_memmap[] = {
     [SPACEMIT_K3_DRAM] =              { 0x100000000,  0x400000000 },
 };
 
+static int spacemit_k3_load_fsbl(SpacemitK3State *ms, DriveInfo *di,
+                                 uint64_t bootinfo_offset,
+                                 int selected_boot_mode)
+{
+    /* Read Bootinfo block */
+    g_autofree void *bootinfo = g_malloc(0x44);
+    uint32_t spl0_offset, spl_max_size, spl_size, target_crc, computed_crc;
+    if (blk_pread(blk_by_legacy_dinfo(di), bootinfo_offset, 0x44, bootinfo, 0) <
+        0) {
+        error_report("Cannot read bootinfo from boot media");
+        return -1;
+    }
+
+    /* Check CRC of Bootinfo block */
+    target_crc = ldl_le_p(bootinfo + 0x40);
+    computed_crc = crc32(0, bootinfo, 0x40);
+
+    if (target_crc != computed_crc) {
+        error_report("Bootinfo CRC doesn't match");
+        return -1;
+    }
+
+    /* Get SPL Offset and Max Size from bootinfo */
+    spl0_offset = ldl_le_p(bootinfo + 0x20);
+    spl_max_size = ldl_le_p(bootinfo + 0x28);
+
+    if (spl_max_size < 0x1000) {
+        error_report("SPL Max Size value is too small");
+        return -1;
+    }
+
+    /*
+     * Every bootinfo block generated from the vendor
+     * BSP seems to have this as the max value, so
+     * cap it at that.
+     */
+    if (spl_max_size > 0x74000) {
+        error_report("SPL Max Size value is too big");
+        return -1;
+    }
+
+    g_autofree void *fsbl = g_malloc(spl_max_size);
+
+    /* Read SPL */
+    if (blk_pread(blk_by_legacy_dinfo(di), spl0_offset, spl_max_size, fsbl, 0) <
+        0) {
+        error_report("Cannot read FSBL from boot media");
+        return -1;
+    }
+
+    spl_size = ldq_le_p(fsbl + 0xfe0 + 0x8);
+    if (spl_size > spl_max_size - 0x1000) {
+        error_report("SPL Size is too big");
+        return -1;
+    }
+
+    /* Check CRC of SPL*/
+    target_crc = ldl_le_p(fsbl + 0xfe0 + 28);
+    computed_crc = crc32(0, fsbl + 0x1000, spl_size);
+
+    if (target_crc != computed_crc) {
+        error_report("FSBL CRC doesn't match");
+        return -1;
+    }
+
+    rom_add_blob_fixed("spacemit-k3.fsbl", fsbl + 0x1000, spl_size,
+                       ms->memmap[SPACEMIT_K3_SRAM].base + 0x1000);
+
+    /*
+     * Bootrom writes to this register to specify boot medium it picked
+     * Subsequnent stages read this register. Simulate this write
+     */
+    ms->cpu_config.selected_boot_mode = selected_boot_mode;
+    return 0;
+}
+
+static int spacemit_k3_load_fsbl_sd(SpacemitK3State *ms)
+{
+    DriveInfo *sd = drive_get(IF_SD, 0, 0);
+    if (!sd) {
+        error_report("Failed to get sd");
+        return -1;
+    }
+
+    return spacemit_k3_load_fsbl(ms, sd, SPACEMIT_K3_FSBL_SD_OFFSET,
+                                 SPACEMIT_K3_SELECTED_BOOT_MODE_SD);
+}
+
+static int spacemit_k3_load_fsbl_emmc(SpacemitK3State *ms)
+{
+    DriveInfo *emmc = drive_get(IF_SD, 0, 2);
+    if (!emmc) {
+        error_report("Failed to get emmc");
+        return -1;
+    }
+
+    return spacemit_k3_load_fsbl(ms, emmc, SPACEMIT_K3_FSBL_EMMC_OFFSET,
+                                 SPACEMIT_K3_SELECTED_BOOT_MODE_EMMC);
+}
+
+static int spacemit_k3_load_fsbl_ufs(SpacemitK3State *ms)
+{
+    DriveInfo *ufs = drive_get(IF_SCSI, 0, 0);
+    if (!ufs) {
+        error_report("Failed to get ufs");
+        return -1;
+    }
+
+    return spacemit_k3_load_fsbl(ms, ufs, SPACEMIT_K3_FSBL_UFS_OFFSET,
+                                 SPACEMIT_K3_SELECTED_BOOT_MODE_UFS);
+}
+
+static int spacemit_k3_load_fsbl_nor(SpacemitK3State *ms)
+{
+    DriveInfo *nor = drive_get(IF_MTD, 0, 0);
+    if (!nor) {
+        error_report("Failed to get nor flash");
+        return -1;
+    }
+
+    return spacemit_k3_load_fsbl(ms, nor, SPACEMIT_K3_FSBL_NOR_OFFSET,
+                                 SPACEMIT_K3_SELECTED_BOOT_MODE_NOR);
+}
+
 static void spacemit_k3_machine_done(Notifier *notifier, void *data)
 {
     SpacemitK3State *s = container_of(notifier, SpacemitK3State,
@@ -104,9 +239,65 @@ static void spacemit_k3_machine_done(Notifier *notifier, void *data)
 
     riscv_boot_info_init(&boot_info, &s->soc);
 
-    riscv_find_and_load_firmware(machine, &boot_info,
-                                 firmware_name,
-                                 &start_addr, NULL);
+    /*
+     * Load bootrom supplied via -bios.
+     * If no file is supplied, load next stage from supplied images
+     * exactly as how bootrom would.
+     */
+    if (machine->firmware && strcmp(machine->firmware, "default") &&
+        strcmp(machine->firmware, "none")) {
+        riscv_find_and_load_firmware(machine, &boot_info, firmware_name,
+                                     &start_addr, NULL);
+    } else {
+        switch (s->boot_mode) {
+        case SPACEMIT_K3_BOOT_MODE_NOR:
+            if (spacemit_k3_load_fsbl_sd(s) < 0) {
+                error_report("Booting from SD failed, trying NOR");
+                if (spacemit_k3_load_fsbl_nor(s) < 0) {
+                    error_report("Booting from NOR Failed");
+                    if (qtest_enabled()) {
+                        return;
+                    }
+                    exit(1);
+                }
+            }
+            break;
+        case SPACEMIT_K3_BOOT_MODE_EMMC:
+            if (spacemit_k3_load_fsbl_sd(s) < 0) {
+                error_report("Booting from SD failed, trying EMMC");
+                if (spacemit_k3_load_fsbl_emmc(s) < 0) {
+                    error_report("Booting from EMMC Failed");
+                    if (qtest_enabled()) {
+                        return;
+                    }
+                    exit(1);
+                }
+            }
+            break;
+        case SPACEMIT_K3_BOOT_MODE_UFS:
+            if (spacemit_k3_load_fsbl_sd(s) < 0) {
+                error_report("Booting from SD failed, trying UFS");
+                if (spacemit_k3_load_fsbl_ufs(s) < 0) {
+                    error_report("Booting from UFS Failed");
+                    if (qtest_enabled()) {
+                        return;
+                    }
+                    exit(1);
+                }
+            }
+            break;
+        case SPACEMIT_K3_BOOT_MODE_NAND:
+        case SPACEMIT_K3_BOOT_MODE_USB:
+        case SPACEMIT_K3_BOOT_MODE_UART:
+            error_report("Supply bootrom via -bios to use these boot methods");
+            if (qtest_enabled()) {
+                return;
+            }
+            exit(1);
+        }
+        s->soc.harts[0].env.resetvec =
+            s->memmap[SPACEMIT_K3_SRAM].base + 0x1000;
+    }
 }
 
 static void spacemit_k3_machine_init(MachineState *machine)
diff --git a/include/hw/misc/spacemit_k3_syscon.h b/include/hw/misc/spacemit_k3_syscon.h
index 873f2c08e1..aa19d4df51 100644
--- a/include/hw/misc/spacemit_k3_syscon.h
+++ b/include/hw/misc/spacemit_k3_syscon.h
@@ -66,6 +66,7 @@ struct SpacemitK3CPUConfigState {
     MemoryRegion mmio;
     uint32_t regs[SPACEMIT_K3_CPU_CONFIG_SIZE >> 2];
     int boot_mode;
+    int selected_boot_mode;
 };
 
 enum {
@@ -77,4 +78,14 @@ enum {
     SPACEMIT_K3_BOOT_MODE_UART,
 };
 
+enum {
+    SPACEMIT_K3_SELECTED_BOOT_MODE_EMMC,
+    SPACEMIT_K3_SELECTED_BOOT_MODE_NOR,
+    SPACEMIT_K3_SELECTED_BOOT_MODE_UFS,
+    SPACEMIT_K3_SELECTED_BOOT_MODE_SD,
+};
+
+void spacemit_k3_set_selected_boot_mode(SpacemitK3CPUConfigState *s,
+                                        int selected_boot_mode);
+
 #endif /* HW_MISC_SPACEMIT_K3_SYSCON_H */

-- 
2.43.0


