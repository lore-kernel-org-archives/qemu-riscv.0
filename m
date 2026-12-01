Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0228B606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 01:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=JWmS7LDB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYD5z-0001A8-VQ; Mon, 30 Nov 2026 20:55:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD5w-000187-9M
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 20:55:49 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD5t-00023A-3S
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 20:55:47 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8bddb1172a4so1056008b3a.1
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 17:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796090143; x=1796694943; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k4CHS/jiRgJNR0euKVg98jUvQFXWrPC5bCDxa1JZM4w=;
 b=JWmS7LDBNnKmI03h1vH2RVLjZ8yX3bGTII6g3sGL8Z08WLtLXT1FXg09fyrUMyFgMN
 vlbxkKS71k16QKIf0KSqtbsjgxdMD17wGBfHTMdpoXiAWmPE5bXrp/PZ1zTKHbG4qGII
 yUDSV72tFWXko/jNjGTosjMKTpc/Qq0XmB0xtXip5B3LgZQWyzGBiMm4xHVVY2999699
 Z3ox0dZ25oXawFqnQUFaEAMNaKTQU7Xzm+g/72xPaY+G7JhdRdoU/06qYA8H5g/DUFCJ
 Xqj6uT+gPVjFhAjHEiLy3hpDfJ89T2gAZPxuvs1UKlmOBQcyfwZGofN5lK38xhFKT+A2
 R8YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090143; x=1796694943;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k4CHS/jiRgJNR0euKVg98jUvQFXWrPC5bCDxa1JZM4w=;
 b=2wAt0WKSzQtABResSI36xItOT4lUx5PQcrihMZazSMPiEZRBdzKcfncA+mztmDPtV9
 ba9wAR5YB8tjc5MuaqGw0ioBPdsFiGsQEI+a40gVo0E/iWep0tifvG3IIeHJXvU9rCvx
 /YYa1Xu4Wj2EUL/5rN1yRQUcz7TJ+4+WXw0odgW2bvgKZvtVMogJlBQZtnQtAsh/7BoD
 ji0ut0b9CDlLtJ15dBxLclQ12kiB68j/hBBHALA5R6gYEQv/anPfdgv2ZEdlcRd0RwPY
 e3My83ghW9oNz4uHDqnSjvAF266kvLifTCmf3R2U0wUWcZV4v465vze2MRB72N5dJg/6
 OH8w==
X-Forwarded-Encrypted: i=1;
 AL+hErHLE5PuSEH+r7KiPnMuW/bbFPjIGwG6QG4MAhAHKyKCQJqXaSOVpqFzkunvo1yUuF76uIdayH80CUGA@nongnu.org
X-Gm-Message-State: APuU4Z9dmZmiMZmpqFE3YOVu8dcYpj3z9FtczY8OkaAzb1OLxZi6nwD9
 433abNvRvxhD+HYdbut1ToaGT8IzyoLl56g6snzOWjfE2lb5Z9vCT9XvnpJaWSeEQ14=
X-Gm-Gg: AZFdTZefjTvKTlx9sKFW/ndcYMSMJRgO7Aj93T5m18LnxHBjxelhq/ee3Kl4nLzxudm
 2MGUZr3Pxo7BavOo7BZNYg8bszFF6uZXlnTTF73ZDcn/5YZFgcjJfd0yo8EwCXaT/E7tvbvQ6JI
 0INAc0T0z8cdQZO4l7YjydRXS9sZrPKDxngbe5DRYXyb6OOzIvSjKjsDAGBLlIS9wo2pL56bVSs
 nm12ql22j7H4psr35Iq6+ax6QYGWY79rCkNwqIw55KF/vpQO32VGmEICfT3T4F9dGTCLFvldCsv
 jgK3DaWPUK5BX/gEt1pcA5dwEkS5NGpWJGA6+T3KSX0i7gohefVYVP4MByiB/ithlU0EOD8itmC
 RKoIazmqlcKdvRBfjRLREQ0j9urxoH+2/mv5EF6hVl9ua4LIVEvUAxLnDquVbSfDqnBoUrOV99r
 u/AeJBSj7+ycb/2BneqLp2kbYgd7qPhPLCCIn1+Jc8290W6F/n9F3VgM7pr1kW4NjPxIbVOqouG
 XyI3iF1MNQVsYkK9oH5P/OBTNyAkSfAflli4H7nDlAur2BWV9I4gN9LcJOhLheo3lHtR3Porcs6
 wI2tSAfZ+qndKjTtEanrLlGjo9/5/aSqd0jtd4ftL6Q0EJK4QifScZxwluG0Jb8KrUCO4BQ9uVZ
 C2ihwmYIf
X-Received: by 2002:a05:6a20:2d0c:b0:3f8:fc10:f77b with SMTP id
 adf61e73a8af0-4014611917amr61547331637.0.1796090143565; 
 Mon, 30 Nov 2026 17:55:43 -0800 (PST)
Received: from lima-default.local.tenstorrent.com ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87353b333sm18566573b3a.40.2026.11.30.17.55.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 17:55:43 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-riscv@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Michael Ellerman <mpe@kernel.org>, Joel Stanley <joel@jms.id.au>
Subject: [PATCH v4 7/8] tests/functional/riscv64: Add RCPU to tt-atlantis tests
Date: Tue,  1 Dec 2026 11:54:34 +1000
Message-ID: <20261201015436.3443-8-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201015436.3443-1-portias@oss.tenstorrent.com>
References: <20261201015436.3443-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=portias@tenstorrent.com; helo=mail-pf1-x42d.google.com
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This updates the tt_atlantis tests to test Ascalon boot with the RCPU
enabled and disabled, to ensure the RCPU modeling or firmware does not
break Ascalon. It also adds a test that the RCPU boots the bootrom image.
Both tests pull in the bootrom image built from HILT[1], the firmware
project for the RCPU on Atlantis.

[1] https://github.com/tenstorrent-riscv-software/hilt

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 tests/functional/riscv64/test_tt_atlantis.py | 36 ++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/tests/functional/riscv64/test_tt_atlantis.py b/tests/functional/riscv64/test_tt_atlantis.py
index 48abd5cd27..9e32967b6d 100755
--- a/tests/functional/riscv64/test_tt_atlantis.py
+++ b/tests/functional/riscv64/test_tt_atlantis.py
@@ -21,9 +21,33 @@ class TTAtlantis(LinuxKernelTest):
          '9819da19e6eef291686fdd7b029ea00e764dc62f/rootfs/riscv64/'
          'rootfs.ext2.gz'),
         'b6ed95610310b7956f9bf20c4c9c0c05fea647900df441da9dfe767d24e8b28b')
+    ASSET_HILT = Asset(
+        ('https://github.com/tenstorrent-riscv-software/hilt/releases/'
+         'download/v0.0.1-alpha/hilt-rom.elf'),
+        'e5d645b70681993f23fae4ef8bdb89b59501d310934adf781e90877874bb094b')
 
-    def do_test_riscv64_tt_atlantis(self, connect_disk):
+    def do_test_riscv64_tt_rcpu(self):
         self.set_machine('tt-atlantis')
+
+        hilt_path = self.ASSET_HILT.fetch()
+        self.machine += ',x-rcpu=on'
+        self.vm.add_args('-smp', '9')
+        self.vm.add_args('-device', f'loader,file={hilt_path},cpu-num=8')
+
+        self.vm.set_console(console_index=1)
+        pattern = 'HILT bootrom'
+
+        self.vm.launch()
+        self.wait_for_console_pattern(pattern)
+
+    def do_test_riscv64_tt_atlantis(self, connect_disk, rcpu):
+        self.set_machine('tt-atlantis')
+        if rcpu:
+            hilt_path = self.ASSET_HILT.fetch()
+            self.machine += ',x-rcpu=on'
+            self.vm.add_args('-smp', '9')
+            self.vm.add_args('-device', f'loader,file={hilt_path},cpu-num=8')
+
         kernel_path = self.ASSET_KERNEL.fetch()
         rootfs_path = self.uncompress(self.ASSET_ROOTFS)
 
@@ -48,9 +72,17 @@ def do_test_riscv64_tt_atlantis(self, connect_disk):
         self.vm.launch()
         self.wait_for_console_pattern(pattern)
 
+    def test_riscv64_tt_atlantis_rcpu(self):
+        # test Ascalon with the rcpu enabled
+        self.do_test_riscv64_tt_atlantis(False, True)
+
     def test_riscv64_tt_atlantis(self):
         # tt-atlantis machine has no PCI host yet, so no disk
-        self.do_test_riscv64_tt_atlantis(False)
+        self.do_test_riscv64_tt_atlantis(False, False)
+
+    def test_riscv64_tt_rcpu(self):
+        # Test the RCPU console
+        self.do_test_riscv64_tt_rcpu()
 
 
 if __name__ == '__main__':
-- 
2.43.0


