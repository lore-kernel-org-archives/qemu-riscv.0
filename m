Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AE9606A323
	for <qemu-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=g+iBKayb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xXiPZ-0000z0-GG; Sun, 29 Nov 2026 12:10:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPW-0000yO-74
 for qemu-riscv@nongnu.org; Sun, 29 Nov 2026 12:09:58 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPT-0005T7-Tk
 for qemu-riscv@nongnu.org; Sun, 29 Nov 2026 12:09:57 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67990a45e02so9743490d50.3
 for <qemu-riscv@nongnu.org>; Sun, 29 Nov 2026 09:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1795972194; x=1796576994; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SU7SLl965/CEJMO7t8HYuQG/8JAq+Txdf9U1P19g9bY=;
 b=g+iBKaybX+R7dsVqyc5uiFBQ6FagcC7BlQ3Ki0rBIuUNv8JiBSTRix9oKdl2yUA2Uq
 3ARiJsXaT6KuaeHok741c9bTnyHnWq7VkqmsM0q0d8L+fiRNcQvVcsQNJRpt/wamxtPC
 uV3M0Dl3JsrPt7LIMDMXVLuA2EwT4xBLGVfs5ZJPrrFZJdHMju3Quhu6XR115kYufk3a
 oaWYVB5DdLFeifUU+KtLvrrOvlMx+KorNnmEkHP62LWAUVSVuL6uACwb4xLRV66W27Fc
 OrTylkS2SkM1+rsF/xcnCwzzNBULdU2LLchyTMx1z+1StlCU+kTqyQmlfNeexRexq06A
 FEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972194; x=1796576994;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SU7SLl965/CEJMO7t8HYuQG/8JAq+Txdf9U1P19g9bY=;
 b=ys9kXMgAUQXutj08WAukJSvEUqZ1Z+Od6u6+yRISsXyrxmbJ6D5o5WI4HNWr/bug73
 +y41EVRQCW9SIOlJ2Csrwx2tfZ+QE3SU5yBvdpT1hx8Y1chKDIZO7Ec6/39LPIyiaomt
 dSv8SFYZeGsFVwPGixbeD0pPzggTcEJXhknwNxel5TxBRMR4RmOJpn/E1GisLYbTLJrI
 zmd4Id34XImqiV69trSZlMQPjpYioiaFgOi2jIjQ63ZDNczoJJe/peN+g0YoSeuRlnDe
 nG2OPmAZ2WqQxS47RBfl5QMTVcgfKU6UTc+xTPjRjrPKNd/+3p2GxHSyhRzwiPku2PU9
 Ul1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHgOe7adDhmHUm+Sf9WqUFrzRVEYlzHcOUK0xnfbBTSwcdX9hjjs/Cu82t97kUAsgEebMHpn46wt+RC@nongnu.org
X-Gm-Message-State: APuU4Z8ehThBUgrF99a0v8vxRMfRKQ/WurdSMmSrDS59YwXfMjK5X2Dp
 Hs+aMVmK5ILyvmkVoz+XOAxrjxqnEsVXW3NpJfKLYOPVtG11iWyz9/utSPBUP3wgvuY=
X-Gm-Gg: AZFdTZcjvtpLoSwemtEuK0knnREPyag4jcfSKmCrqQYZTLtjfexuDzDZIUpWWn29+VA
 2LgT19HLYGeSDlUKRUOCUbDNLZ2m+HT9urV5GK0eCPlMuEnCfNWy8f0kNWthE7oQ1/VUiegHhTM
 FMJ8RdQVujk5TUSvWQIlICP787ydnm3R4sxzGK0rtz48vLcsN52mT546YqWypRkcM9NJ9uoMYDu
 e+QXZX7/dDyQGKV0Jr/IFXMTD3+xg8n3/qYih8rNS9R/aRUxF+6eAErPHXtemeQWPJP59MS6FUw
 P7RzxIXMQmQlFbjMLxuocbC3/XY/0iTUNV4IOunTP16XzNEX+5PYwqxL0UiuOg6y1fusAvvae/i
 A6I6LATZbcnxc4A64ZZLJYoln59dIEEdnSLnDSE2eoBfims/0djODeExPIIRfsm0qemKEhyjw+Z
 q3KMZfyRN9ZdWRyk/BAmQrGA6gjNY99QUiVlrFFw73b812eJM8XmMte0Vywfiel/VOcR4aFyitY
 WCu3j+NwG5tvvGpZNveZYEORHBFjC60WcHS84Gi1WPZOlKnTSp+Q116o2HmQoOPZPHLY4Ix85Cn
 sCklFHDoVjS4HLNgVrOmdioRumzdMMe9Ljmv1tGpE7eDgx9mgC2w6ekQbdY2GReFFtKvUY4GiUe
 +iIqlOAXz
X-Received: by 2002:a05:690e:1386:b0:67d:e9c9:8e0c with SMTP id
 956f58d0204a3-67df43f32eamr15878786d50.25.1795972193919; 
 Sun, 29 Nov 2026 09:09:53 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:c9dd:5601:d0c8:5eb6])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028d160sm120348927b3.10.2026.11.29.09.09.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:09:53 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH v2 0/9] Add Spacemit K3 Machine
Date: Sun, 29 Nov 2026 11:09:19 -0600
Message-Id: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEBcDGsC/zWMyw6CMBBFf4XM2pJOX6Ir/8MQU3CAifJIS1BD+
 Hcrictzb85ZIVJginDOVgi0cORxSKAOGdSdH1oSfE8MSiqHqJSIk6+p5/n20MI1J10RVYjGQzK
 mQA2/99q1TNxxnMfw2eML/tZ/x0mlrcTcOFmYQqB4obbW2GN6Lm3v+ZnXYw/ltm1fKKmb9KMAA
 AA=
X-Change-ID: 20261122-spacemit_k3-6f93beeb114a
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb130.google.com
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a spacemit-k3 machine to QEMU. The main intended usage
of this machine is for firmware develeopment. This series models 8 X100
harts, has SMP support, uart output, minimal implementation of syscons/
clock controllers needed to boot, 4 types of boot media (SPI NOR, SD
EMMC, UFS) and boot mode selection.

The machine allows the user to boot with the bootrom dumped from real
spacemit k3 hardware. If the user doesn't supply this, QEMU emulates the
bootrom and loads the next stage from boot media in the same manner in
which the bootrom would. 

SMP support was somewhat complicated to implement because the K3 doesn't
have one clear way to do so. A single hart is released at reset, and the
remaining can be woken up by M-mode IPIs or writes to a wakeup register.
One of the syscons applies an overlay over the M-IMSIC to intercept IPIs
while in reset and wake up the non-boot harts.

If there are better ways to implement the bootrom emultion/boot media
loading and the SMP support patch, please let me know.

The model does not implement the 8 A100 harts, I2C, PCIe, networking.

UFS doesn't work properly in linux yet, and requires some fixes to
QEMU's UFS implementation, which will be sent separately.

This series[1] is needed for the SPI controller to work in EDK2
properly.

A sample boot log is here[2].

[1] https://lore.kernel.org/qemu-devel/20261123-m25p80_write_enable_fix-v2-0-0ac94f99e91f@oss.tenstorrent.com/
[2] https://gist.github.com/asrinivasanTT/77e692e00d305051533c828fbb2d1ecc

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Changes in v2:
- Fixed a bug where BOOT_DEV_FLAG_REG wasn't set properly, resulting in boot not working when bootrom wasn't supplied
- Improved SPI controller to support interrupts for transfer completion
- Add docs on how to boot linux and a linux boot test
- Limit memory selection to 16G as boot fw defaults to that without an EEPROM to read DDR info from
- Added sdtrig ext to cpu definition
- Link to v1: https://lore.kernel.org/qemu-devel/20261126023501.460848-1-w1355457260@gmail.com

To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Liu Zhiwei <zhiwei_liu@linux.alibaba.com>
Cc: Chao Liu <chao.liu@processmission.com>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-riscv@nongnu.org
Cc: Jeuk Kim <jeuk20.kim@samsung.com>
Cc: Alistair Francis <alistair@alistair23.me>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: mps@arvanta.net
Cc: tgamblin@baylibre.com
Cc: w1355457260@gmail.com

---
Anirudh Srinivasan (9):
      target/riscv: Add Spacemit X100 CPU type
      hw/ufs: Add Spacemit K3 UFS controller
      hw/ssi: Add Spacemit K3 SPI controller
      hw/misc: Add a model for Spacemit K3 syscons
      riscv: Add Spacemit K3 machine
      hw/riscv/spacemit-k3: Load next stage from boot media if bootrom is not supplied
      hw/riscv/spacemit-k3: SMP support for Spacemit K3 machine
      docs: Document spacemit-k3 machine
      tests/functional/riscv64: Add spacemit-k3 tests

 MAINTAINERS                                  |  15 +
 docs/system/riscv/spacemit_k3.rst            | 283 ++++++++++
 docs/system/target-riscv.rst                 |   1 +
 hw/misc/meson.build                          |   1 +
 hw/misc/spacemit_k3_syscon.c                 | 530 +++++++++++++++++++
 hw/misc/trace-events                         |  10 +
 hw/riscv/Kconfig                             |  16 +
 hw/riscv/meson.build                         |   1 +
 hw/riscv/spacemit_k3.c                       | 763 +++++++++++++++++++++++++++
 hw/ssi/meson.build                           |   1 +
 hw/ssi/spacemit_k3_spi.c                     | 309 +++++++++++
 hw/ssi/trace-events                          |   5 +
 hw/ufs/meson.build                           |   1 +
 hw/ufs/spacemit_k3_ufs.c                     | 109 ++++
 hw/ufs/spacemit_k3_ufs.h                     |  27 +
 hw/ufs/trace-events                          |   4 +
 include/hw/misc/spacemit_k3_syscon.h         | 104 ++++
 include/hw/riscv/spacemit_k3.h               | 104 ++++
 include/hw/ssi/spacemit_k3_spi.h             |  55 ++
 target/riscv/cpu-qom.h                       |   1 +
 target/riscv/cpu.c                           |  88 +++
 target/riscv/cpu_vendorid.h                  |   4 +
 target/riscv/tcg/csr.h                       |   3 +
 target/riscv/tcg/meson.build                 |   1 +
 target/riscv/tcg/spacemit_csr.c              |  82 +++
 tests/functional/riscv64/meson.build         |   1 +
 tests/functional/riscv64/test_spacemit_k3.py | 137 +++++
 27 files changed, 2656 insertions(+)
---
base-commit: 8f66cb79044c370e3813c56ceb7a75a5ca2d0a0e
change-id: 20261122-spacemit_k3-6f93beeb114a

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>


