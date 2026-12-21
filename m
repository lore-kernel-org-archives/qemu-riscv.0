Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0D7606A330
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 22:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Wm78UpHz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfla7-0000py-E2; Mon, 21 Dec 2026 17:10:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xfla5-0000ml-MR
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 17:10:09 -0500
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xfla1-0000pv-9N
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 17:10:09 -0500
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b7a47e4595so2152227b3.0
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 14:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797891004; x=1798495804; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xeyAQdNqMqkJ/Lw1s8ibmefT/O8ClhmvlYKoaur7rHU=;
 b=Wm78UpHzaN2C/5P8EUgKYXeM3Qf/9mWNZlZCVaRYEsTjIZUEisHzpB2ox+l12LNohF
 zOElbNGVbC+klbvCIxMN4Mtzq847LuxHr9ByG0lMrNKYe10sRM+DWaeNl+XjE2kpUbIN
 UFGdwVUHvs4Yn8+U2qlAdjoKzLynCkjvElzV0ZwnRIxNc2gdU+Y8ZKrStLma2mzgzFU8
 MZgKxTAokBLiDTYXcApDmaePMhB4V1Mcx0FgDkFpvPVc2xoBG14mu5nAP35ddlFMCnIy
 b3K6Wrn0CYAQpe3+g3YjmjtlXYxXl6TO2+Zg4n4GWQ12P21d1E2oksVtpYKZiTsR3U5I
 RXcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797891004; x=1798495804;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xeyAQdNqMqkJ/Lw1s8ibmefT/O8ClhmvlYKoaur7rHU=;
 b=ZIkKmVGRTAZMA045kdXI44bcgQhBmbRfXyZ2xzMFdxLJ1YwLC/NcSIvIT7IcmOvGqN
 mGQ+GzpeZbje6ClT/Fy6sT+24gXAEQ/jBOUj+Cmgps5/bwe4kifqGsHOQArGxBAGRdKo
 snKi52EmNzJ2puDf+4zAEmn7bd9NS+M/JsZmRXkT4lFXpRceWEYmd3nLtjB3u6yUO2aW
 D1jg7Aw4ka9Bx427OrMIwHPcvdnA75aG7ycJLw9P3Ky30buE5fTkVTmtq3GjY5bek5cf
 GCbG2i+H6cyxtegXVUISSAWMRjCKK+N5lS0pOfaDBpbYPaluS1hGcMvJZjD/5uk0ra1L
 QM0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEzf0UOBnO/0ob2nNbjfgyAUs347bKnQcf3TWKR3vogGwQElr+AEZ8U9UV6HTmnH3C9lfeGIG/QCBss@nongnu.org
X-Gm-Message-State: AB4q+uFrcSJDeF52LXZIn1rrGCC5/ze6z4CWVRAXTkSbnXkrw56+EgJb
 xcKIIIuTbWC15a4xXP1zwRzi7NPoh90AB9DloqiwMVlVb/od1GC+bGOs545c9e1cljs=
X-Gm-Gg: AZFdTZcFtVLPgCDqe5XQxp1IuHnxLAHo3ZrlLl6Gvp//GnSaBP++ZC1ayqsHl3ENRN6
 Nr74uPP44Z2uRHWAcz4cANvRFJ/2OfNXmJTHgwuwS9Ms6KJdDECM0Da8y3aia2c3myRtge8lYGU
 q5oqxvkYrdQqlgYUI/4daUhVns0eLcaA/LucfcxIu9SOO811VuuWjbCNiOrJ+/SE2pJYhFaWznM
 A/FEx+0ouboJnGa3e9LzeicMu4U03GR8ITUC7uWGadbtZjcj3DCjPUO87ji3OT/rk5YiXafdbry
 23QiVBp+M7rynRWQaumXU8Yb0Xc4JzBQXH+EZZ4tiXQwZW2zdQb+gNhckJSHIFehDfm0rodZ8Up
 gw5paGh1vG4pETkoJNOtu3T8gMRJ8CEqsZO53FLDTdB5oheL3Cmptclok4KOgj3WKND9WQB/iw/
 DmK+uGkdKW8mxP+VwFT52LsV/pBsxZlNUfpCB9M02yHrLgDKpOAXOauY1fQl9fCgjj4jbV7t/V9
 3l+FshYNX1HKcb4vFYIgzAFTl7eNeWu9cqeqpDNta0EgkRvLvqyLoNJsxNc4xJN2FJPURVqKMUP
 +kbr3JFJq48pWeouXTJzd1WFhRQGuhLdaqD4OlqUzzdUrl2V7UaEe8e+28kDFWNVNfeGK2DBJS/
 iAVPo2hC0UUabGDrBcF1vTCspiu6fRLo=
X-Received: by 2002:a05:690c:47c6:b0:8b9:130a:c1a1 with SMTP id
 00721157ae682-8b9130ac475mr3196577b3.32.1797891004128; 
 Mon, 21 Dec 2026 14:10:04 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:ab11:99cd:85e4:d8b2])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm26919177b3.8.2026.12.21.14.10.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 14:10:03 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Mon, 21 Dec 2026 16:09:41 -0600
Subject: [PATCH v3 9/9] tests/functional/riscv64: Add spacemit-k3 tests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-spacemit_k3-v3-9-aa515cbd887b@oss.tenstorrent.com>
References: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
In-Reply-To: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1133.google.com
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tests for the spacemit-k3 machine that test SD/NOR boot, Linux boot
with SMP and the UFS controller.

Tested-by: Milan P. Stanić <mps@arvanta.net>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Tested-by: Zixin Wang <w1355457260@gmail.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS                                  |   1 +
 tests/functional/riscv64/meson.build         |   1 +
 tests/functional/riscv64/test_spacemit_k3.py | 140 +++++++++++++++++++++++++++
 3 files changed, 142 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 259632492e..99592b37d4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1876,6 +1876,7 @@ F: include/hw/misc/spacemit_*.h
 F: include/hw/riscv/spacemit_*.h
 F: include/hw/ssi/fsl_qspi.h
 F: target/riscv/tcg/spacemit_csr.c
+F: tests/functional/riscv64/test_spacemit_*.py
 
 Tenstorrent Machines
 M: Joel Stanley <joel@jms.id.au>
diff --git a/tests/functional/riscv64/meson.build b/tests/functional/riscv64/meson.build
index 211ea9acfc..8bb89763fe 100644
--- a/tests/functional/riscv64/meson.build
+++ b/tests/functional/riscv64/meson.build
@@ -18,6 +18,7 @@ tests_riscv64_system_thorough = [
   'k230',
   'server_ref',
   'sifive_u',
+  'spacemit_k3',
   'tt_atlantis',
   'tuxrun',
   'milkv_duo',
diff --git a/tests/functional/riscv64/test_spacemit_k3.py b/tests/functional/riscv64/test_spacemit_k3.py
new file mode 100755
index 0000000000..bcefa8f060
--- /dev/null
+++ b/tests/functional/riscv64/test_spacemit_k3.py
@@ -0,0 +1,140 @@
+#!/usr/bin/env python3
+#
+# Functional tests for the Spacemit K3 machine that test
+# boot media, linux boot and the UFS controller
+#
+# Copyright 2026 Tenstorrent
+#
+# Authors:
+#   Anirudh Srinivasan
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+from qemu_test import Asset, QemuSystemTest
+from qemu_test import wait_for_console_pattern
+from qemu_test import exec_command_and_wait_for_pattern
+import os
+
+
+class SpacemitK3Machine(QemuSystemTest):
+    timeout = 180
+
+    ASSET_NOR = Asset(
+        "https://github.com/asrinivasanTT/k3-firmware-images/releases/download/v0.0.1/nor.img",
+        "fec3889477304369047853a2d8a86c2104b4ee9314c810bbff738276756101b9",
+    )
+    ASSET_SD = Asset(
+        "https://github.com/asrinivasanTT/k3-firmware-images/releases/download/v0.0.1/sd.img",
+        "2bc4f2623a22fa63241ec7a9486e381484028c7d18e1ca7a58a1df1ff7e03050",
+    )
+    ASSET_UFS = Asset(
+        "https://github.com/asrinivasanTT/k3-firmware-images/releases/download/v0.0.1/ufs.img",
+        "5d31fb66468c77a8301b826b1a09c111cc6e59738b2345bbc2dbf450ad8eca01",
+    )
+    # Update Kernel and DTB to use tuxboot kernels once a newer version is
+    # available there
+    ASSET_KERNEL = Asset(
+        "https://github.com/asrinivasanTT/k3-firmware-images/releases/download/v0.0.1/Image",
+        "15afb7dec149320352a5bb5e4c6cc038f413a68f658634f501f8d17490f1f615",
+    )
+    ASSET_DTB = Asset(
+        "https://github.com/asrinivasanTT/k3-firmware-images/releases/download/v0.0.1/k3-pico-itx.dtb",
+        "44dfd45e10c42e87326654a5b3b1704da82b32bc9d93514da8b719f8859249a6",
+    )
+    ASSET_ROOTFS = Asset(
+        "https://storage.kernelci.org/images/rootfs/buildroot/buildroot-baseline/20260915.0/riscv/rootfs.cpio.gz",
+        "6c5716ac36b3bc60bcb9d933c1743c3382dde0d3b45a362776172095a4d4ffc9",
+    )
+
+    NOR_DRIVE = "if=mtd,format=raw,snapshot=on"
+    SD_DRIVE = "if=sd,format=raw,index=0,snapshot=on"
+
+    def boot_linux(self, firmware_drive):
+        """
+        Boot the firmware stack (U-Boot SPL, OpenSBI, U-Boot) from specified
+        boot media and then boot into Linux that has been sideloaded into
+        memory.
+        """
+        self.set_machine("spacemit-k3")
+        self.vm.set_console()
+        kernel_path = self.ASSET_KERNEL.fetch()
+        dtb_path = self.ASSET_DTB.fetch()
+        initrd_path = self.ASSET_ROOTFS.fetch()
+        initrd_size = os.path.getsize(initrd_path)
+
+        self.vm.add_args(
+            "-drive",
+            firmware_drive,
+            "-device",
+            f"loader,file={kernel_path},addr=0x180000000",
+            "-device",
+            f"loader,file={dtb_path},addr=0x160000000",
+            "-device",
+            f"loader,file={initrd_path},addr=0x170000000",
+        )
+        self.vm.launch()
+
+        wait_for_console_pattern(self, "U-Boot SPL")
+        wait_for_console_pattern(self, "OpenSBI")
+        wait_for_console_pattern(self, "U-Boot 2022")
+        wait_for_console_pattern(self, "=>")
+
+        exec_command_and_wait_for_pattern(
+            self, 'setenv bootargs "earlycon=sbi console=ttyS0,115200"', "=>"
+        )
+        exec_command_and_wait_for_pattern(
+            self,
+            f"booti 0x180000000 0x170000000:{initrd_size:#x} 0x160000000",
+            "Starting kernel",
+        )
+        wait_for_console_pattern(self, "Linux version")
+        wait_for_console_pattern(self, "smp: Brought up 1 node, 8 CPUs")
+        wait_for_console_pattern(self, "Run /init")
+        wait_for_console_pattern(self, "~ #")
+
+    def scan_ufs(self, firmware_drive):
+        """
+        Boot the firmware stack from the specified boot media up till U-Boot,
+        attach a UFS image, and verify that U-Boot can scan the UFS controller
+        and list the ext4 partition contents.
+        """
+        self.set_machine("spacemit-k3")
+        self.vm.set_console()
+        ufs_path = self.ASSET_UFS.fetch()
+
+        self.vm.add_args(
+            "-drive",
+            firmware_drive,
+            "-drive",
+            f"file={ufs_path},if=scsi,format=raw,snapshot=on",
+        )
+        self.vm.launch()
+
+        wait_for_console_pattern(self, "U-Boot SPL")
+        wait_for_console_pattern(self, "OpenSBI")
+        wait_for_console_pattern(self, "U-Boot 2022")
+        wait_for_console_pattern(self, "=>")
+
+        exec_command_and_wait_for_pattern(self, "scsi scan", "=>")
+
+        exec_command_and_wait_for_pattern(self, "ext4ls scsi 0:1 /",
+                                          "hello.txt")
+
+    def test_spacemit_k3_nor_linux(self):
+        nor_path = self.ASSET_NOR.fetch()
+        self.boot_linux(f"file={nor_path},{self.NOR_DRIVE}")
+
+    def test_spacemit_k3_sd_linux(self):
+        sd_path = self.ASSET_SD.fetch()
+        self.boot_linux(f"file={sd_path},{self.SD_DRIVE}")
+
+    def test_spacemit_k3_nor_ufs(self):
+        nor_path = self.ASSET_NOR.fetch()
+        self.scan_ufs(f"file={nor_path},{self.NOR_DRIVE}")
+
+    def test_spacemit_k3_sd_ufs(self):
+        sd_path = self.ASSET_SD.fetch()
+        self.scan_ufs(f"file={sd_path},{self.SD_DRIVE}")
+
+
+if __name__ == "__main__":
+    QemuSystemTest.main()

-- 
2.43.0


