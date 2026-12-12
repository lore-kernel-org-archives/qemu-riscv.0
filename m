Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE60606A31D
	for <qemu-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 18:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlnzPqhW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xcRZu-0002dL-LH; Sat, 12 Dec 2026 13:12:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZq-0002a6-NK
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:12:10 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <caojunze424@gmail.com>)
 id 1xcRZn-0005PX-QS
 for qemu-riscv@nongnu.org; Sat, 12 Dec 2026 13:12:09 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b40a522c00so206783a91.3
 for <qemu-riscv@nongnu.org>; Sat, 12 Dec 2026 10:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797099126; x=1797703926; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bqY21gEnRV4oCnKrpuAXrkN48Z7DGX9GXapuwZ/3Pog=;
 b=vlnzPqhWQeUZfG3Tw7FDTAbzvskV0VzQbBMTD2aa2eVO5IH8N7lc/XDNLCaohzN88B
 MFbWHQlYAMPR0Ondkg4uZPz7t5qMkHhIY8yyucrtc6olRFb5se8/CwlThg7DLrq7aJhO
 kxqbFjipQDCc0TdcpqxXMS4xVkQzTEgKgdHgabzXUiB90jOzlgBz7zMaXOPV8O3xZ2Vh
 OeWnZdH24I4HMjezo4LXM8yQ0rHDPgFUGVXJjQvEyEHgl0avePUnC+eXDlv4IpgW4Jf8
 uAYBOrpxQh4tYTOBIZMTwKfCksT/768JrDq64VsUsqYgMz0S6yOqfmhPHAw9N8IirO2t
 7Z7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797099126; x=1797703926;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bqY21gEnRV4oCnKrpuAXrkN48Z7DGX9GXapuwZ/3Pog=;
 b=JBrdP+PjC0I4T4fhB8O9NuZZwxMHR/EJK7+9cr1T8XPfsD7edXgbFVSs4kkrl9XB03
 3XoI5lTgY0N1Vr5xKLqk0X0hGz6Mrg2ToVFhao36rCUiJOBKyHdBwPKTdAsSyBjNnHjk
 bABHeALSiDdTSyfG8OZ2WEdzU+D/hHFwUWdUU9bm1A69W2W+OFTVTkKQLWTCH4oB7pMF
 eT+56QfAcBJH4Juv57TBjgTQy8t823q42zk20FilLBWjwRc5rDCN7pHY4Qb0HN3n84N8
 w2YZgdRBzXm1UBiwLKj+7pSowIEU7HaU4EbI+CHn+Tc/3rEQ2UrpcQU8es3WAJiwd2FO
 OmUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEGuiXPqbvQ5TubUFlwBvFTzI3qqf6NWaGl7Gi1qu7PygM8zoiQejmrY/IRqdtCpArmAufj0fMYljFx@nongnu.org
X-Gm-Message-State: AB4q+uHax3xsXUbrAyW1CmGTh/1U/4mRuojkm+Mq/mEpFjGzzLi2RHgc
 BWQQQLfbBINobbTcD2RepNy/ggbAAtQodcGjtWSCxgJ5C7p5peQGQtC1
X-Gm-Gg: AZFdTZeYzlWBmi7cVHMb4HygFuoTf3HAtBAt1zTUA5ejQL9UeTzTXbnUz4vJ0J7yQaV
 YlVe5nzY1oLgm2G8+2suF2t4ILWBFv7p8pJpbTiUxt/igv2y5HqUlKElNmMdLRJyprna9ALVn5g
 hpVPCbCLUbeyVt4RdNGzVv+3YDVr6QYHt6ar8XwapDTRGLXkWqW5IaAxLB6cYdpQRpDQWi/e6sc
 +xA0cTxK2nTAzWQVf2jfOFeLzBsKFPMRLwo0fqDiJxOsnO5TPxCPUX0otWXORVX5rHQOUDO0rLM
 p6pMOapvr+VZ474UQl9gkZRYfcZv93iSoaYWvJBOS1JtA1shpHv5rGC0AG0PL6bGBzrZKAg3/9s
 AONB1SLCo7QKh46sZP0obaQSKjAAN6ALVrmX9KH/tDN5JZXZtefqF5si0LhknLsmADkjeFxb5nM
 Iy46pRlHi2pihvFPco/mo+EEPw4s17NGO2tL6nBQMjwrEqzt6N9QE8xkAZbEoDM3sGA1rEFw43X
 iT5M+q+Mf1SzxqgzNEpuQN0KC47OkMtZZ63Wu9W51ny4P3iWBRRgbgLHae9o/KhJnsHKOoSodok
 mktuzill+jTVutR4hZyCW7kdTkdgXs2Jr2NTnsJdeXpFvpZCis0ukjcTMGmAFtwKLJv992vAtrf
 wKLsgZjvpleRbuBlNXY70lakLROMH+TTGoAFJ9oCeet4E9oDnD1g0KFArRhn5Di8KPRjuTsCwRU
 FQpgtZTbc9dkQ2+u7LxQEew83fP8MNemooOw==
X-Received: by 2002:a17:90a:e7c1:b0:3b0:9a3e:bf8b with SMTP id
 98e67ed59e1d1-3b8c96848c4mr7643469a91.6.1797099126375; 
 Sat, 12 Dec 2026 10:12:06 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([123.116.41.212]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea89b082bbsm174690b3a.29.2026.12.12.10.12.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:12:06 -0800 (PST)
From: Junze Cao <caojunze424@gmail.com>
Date: Sun, 13 Dec 2026 02:11:35 +0800
Subject: [PATCH 4/4] hw/riscv/k230: Adjust minimum and maximum RAM size limits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-k230-sysctl-boot-v1-4-403581f08b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=caojunze424@gmail.com; helo=mail-pj1-x102f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align the K230 RAM size limits with the K230 TRM 128 MiB minimum,
2 GiB maximum and distinguish the minimum requirement between the two
boot modes:

- Firmware boot: 128 MiB to 2 GiB.
- Direct boot: 256 MiB to 2 GiB, because OpenSBI, the kernel, and the
  DTB are loaded at fixed addresses 0x08000000..0x0a000000. Keeping
  the minimum at 128 MiB would exceed the available RAM.

AI-used-for: tests
Signed-off-by: Junze Cao <caojunze424@gmail.com>
---
 docs/system/riscv/k230.rst |  4 ++++
 hw/riscv/k230.c            | 38 +++++++++++++++++++++++++++++---------
 2 files changed, 33 insertions(+), 9 deletions(-)

diff --git a/docs/system/riscv/k230.rst b/docs/system/riscv/k230.rst
index 112ad2c..5631f57 100644
--- a/docs/system/riscv/k230.rst
+++ b/docs/system/riscv/k230.rst
@@ -37,6 +37,10 @@ value exposed by the K230 System Control Boot device (``0`` = SPI NOR Flash,
 The DDRC CFG and DDR PHY models allow the K230 SDK U-Boot SPL to complete DDR
 initialization before loading the next boot stage.
 
+The ``k230`` machine defaults to 2 GiB of DDR and accepts ``-m`` sizes from
+128 MiB up to 2 GiB for firmware boot, or from 256 MiB up to 2 GiB for direct
+Linux boot (additional RAM is required when passing ``-initrd``).
+
 K230 SDK Linux kernels use T-HEAD C9xx private MAEE page table attributes. QEMU
 does not implement MAEE in the generic RISC-V MMU, so such kernels need to be
 built with standard RISC-V PTE bits before they can boot under QEMU.
diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
index a98960b..aa4818d 100644
--- a/hw/riscv/k230.c
+++ b/hw/riscv/k230.c
@@ -17,6 +17,7 @@
 #include "cpu-qom.h"
 #include "qemu/cutils.h"
 #include "qemu/error-report.h"
+#include "qemu/units.h"
 #include "qapi/error.h"
 #include "qapi/qapi-builtin-type-infos.h"
 #include "qapi/visitor.h"
@@ -34,9 +35,12 @@
 #include "hw/misc/unimp.h"
 
 /* Align K230_SDK k230_canmv_defconfig */
-#define K230_DIRECT_OPENSBI_ADDR 0x8000000
-#define K230_DIRECT_KERNEL_ADDR  0x8200000
-#define K230_DIRECT_DTB_ADDR     0xa000000
+#define K230_DIRECT_OPENSBI_ADDR        0x8000000
+#define K230_DIRECT_KERNEL_ADDR         0x8200000
+#define K230_DIRECT_DTB_ADDR            0xa000000
+
+#define K230_FIRMWARE_BOOT_MIN_RAM_SIZE (128 * MiB)
+#define K230_DIRECT_BOOT_MIN_RAM_SIZE   (256 * MiB)
 
 static const MemMapEntry memmap[] = {
     [K230_DEV_DDRC] =         { 0x00000000,  0x80000000 },
@@ -463,6 +467,16 @@ static void k230_direct_boot(K230MachineState *s, MachineState *machine)
 
     qemu_fdt_add_path(machine->fdt, "/chosen");
 
+    if (machine->initrd_filename) {
+        hwaddr initrd_start = K230_DIRECT_KERNEL_ADDR +
+                              MIN(machine->ram_size / 2, 512 * MiB);
+        if (initrd_start >= machine->ram_size) {
+            error_report("K230 direct boot with -initrd requires more RAM "
+                         "to place the initrd within DDR");
+            exit(EXIT_FAILURE);
+        }
+    }
+
     riscv_boot_info_init(&boot_info, &s->soc.c908_cpu);
     riscv_load_kernel(machine, &boot_info, K230_DIRECT_KERNEL_ADDR, true, NULL);
     kernel_entry = boot_info.image_low_addr;
@@ -519,14 +533,20 @@ static void k230_machine_done(Notifier *notifier, void *data)
 
 static void k230_machine_init(MachineState *machine)
 {
-    MachineClass *mc = MACHINE_GET_CLASS(machine);
     K230MachineState *s = RISCV_K230_MACHINE(machine);
     MemoryRegion *sys_mem = get_system_memory();
-
-    if (machine->ram_size < mc->default_ram_size) {
-        char *sz = size_to_str(mc->default_ram_size);
-        error_report("Invalid RAM size, should be %s", sz);
-        g_free(sz);
+    ram_addr_t min_ram_size = machine->kernel_filename ?
+                              K230_DIRECT_BOOT_MIN_RAM_SIZE :
+                              K230_FIRMWARE_BOOT_MIN_RAM_SIZE;
+    ram_addr_t max_ram_size = memmap[K230_DEV_DDRC].size;
+
+    if (machine->ram_size < min_ram_size ||
+        machine->ram_size > max_ram_size) {
+        g_autofree char *min_sz = size_to_str(min_ram_size);
+        g_autofree char *max_sz = size_to_str(max_ram_size);
+        error_report("Invalid RAM size%s, must be between %s and %s",
+                     machine->kernel_filename ? " for direct boot" : "",
+                     min_sz, max_sz);
         exit(EXIT_FAILURE);
     }
 

-- 
2.53.0


