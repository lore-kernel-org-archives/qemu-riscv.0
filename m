Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59877606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 10:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aQyrHFGT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgJD5-00050I-Se; Wed, 23 Dec 2026 05:04:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJD4-0004zx-2K
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 05:04:38 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJD2-0007EY-EP
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 05:04:37 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f76f7542edso11899395ad.1
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 02:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1798020269; x=1798625069; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QSfoKf4J0JeeoYav0PM3becwrzAhJKHHBAjlOyAyzSM=;
 b=aQyrHFGTwBKnA2Xo52GxkqYZJjDh1AyrOM53VXk60L6rGC+IygwNf54f7GBlsahOye
 kHCpX4i587VhvXXcvZiuCmzJ0nKTL/aC/uez27FfljgDNiVxq/VoIELFkphJFMD5kbzK
 3d96XKIqVeC5eOiB9mGO0t3iSNhoBaFCxFWTgmA5T3cQFmWXHPiVQ06CSq3JWsNTXoYY
 jv48VEkfGu3WVlKGC94Hz1z/zmmGyzanwmLQYKHyvC5PJ2x+cuPFpz6ZCRxv9XwYwl+J
 eDU8vsW2AZmVuWM+p5J/KpaNL3VbSYyKR9SXiyvDhsxaUvJ4DwlNrFhn7la3N5EZGsEX
 W3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020269; x=1798625069;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QSfoKf4J0JeeoYav0PM3becwrzAhJKHHBAjlOyAyzSM=;
 b=bgPKdAiqDMM1l13nyCwEDFws17VCXFTnYonkR9lalw5pLBBuxLdgf4DR2uzeyz0sRG
 cSeU6TRX8l7WEet36GD5zsiFRloLFwRoN1OuwbOrG7KLAA6WrZC9uBnTG17RU/n4be2j
 6gUU4uFK2mMdenEibw6OekJeLxrmYKrAa436f8pFCZmllEGAWbz9Q7HhaOLK2hItxH+/
 ylF1ON1cWw90xliiVF3DXcPThSMwA19yfjUOfF3dbiCrsQfhIjgaVc7Sy7F6UXCc/MFH
 HGhFCcAQYLik8StgEGkByrQ9IF2i7PL6MVQenSmtbNgDS365cvIe7eCBqjJ8bP17IVNt
 bKmQ==
X-Gm-Message-State: AB4q+uFZEK6MByU5WoMPndXWUD2MzduUWKs3agKF2wI2cQ3PjVFgOdfg
 /P4/73jckJt4ukrg2vkX5zqowbWWRJrwdR5tL6LvOJjeHJ58IFr83H+yKikRsLwwOm4=
X-Gm-Gg: AZFdTZf4YgFdI2/y8RoWt4bs4akdE+ZHFjs3/v19dABPzAi06JMf2z4EA9DIO8PXVU8
 WSjo8/m0jaccUP3Aw821aoObkkisoZA2eD42rB/Ry2veyS02nbxeKJaFOSU3uKxpcdd/6fnz0Lx
 wGd9Lab7m8WTOB9EyUYTPjpoL8rdYDRCohkkntfTwGuFWBA5SH0jk2tDskbrZGzSSkP3dUxhnU8
 GU2nz4vQqwkJGS6yZFUtEAfLjllR2uuvoPCWbe5gorhErqewrSrVkAADMTyH7w4SYFrqtIDJAVJ
 Nmz7OXvdwvRV/QduIj+KuAzoHxnOZcQr7Z2ddf9UTZ4NKlmmjAFxqNCD+jBmIuoZZ7kskwDRtdZ
 d3y0IX18vV7S9+idEsL5JATTXHTsn0HbQS1/cgW1gjxk8T/u6g4OhdLdgHSrw+wFL+pXIavtCt/
 SP5ELEgfqVtDDG+/5zD8mCK1/naJ+cKY+K8VlB1eWmSlrGMN8QVe5S93UWz+ZP1DtnvrAdfJkR5
 d9W+rW3Hkx4u2zeo8YpCLwzrWIBDp/bU8RpTUDF+hekrCu5fwS8mKWz0LX7Q8qob5pBO+Z3JZbK
 rZmR+ootvq3pJOUmVtgpPzf3drLcDnkKeKetfn1CPod+VC2caYCAzePMTlJqOepgdM48
X-Received: by 2002:a17:902:ea0e:b0:2f7:551c:349 with SMTP id
 d9443c01a7336-2f77210dab2mr45822265ad.5.1798020268507; 
 Wed, 23 Dec 2026 02:04:28 -0800 (PST)
Received: from n37-012-226.byted.org ([115.190.40.8])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212433sm89386315ad.15.2026.12.23.02.04.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:04:28 -0800 (PST)
From: Qingwei Hu <qingwei.hu@bytedance.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 david@kernel.org, mst@redhat.com, pbonzini@redhat.com
Subject: [PATCH 0/3] hw/riscv/virt: Support virtio-pmem and virtio-mem on RV64
Date: Wed, 23 Dec 2026 18:04:14 +0800
Message-Id: <cover.1798018851.git.qingwei.hu@bytedance.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=qingwei.hu@bytedance.com; helo=mail-pl1-x62f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V virt machine in QEMU does not yet support virtio-pmem or
virtio-mem. This series adds support for both devices on RV64.

During initialization, the machine places the device memory region
above RAM and calculates the upper address limit for RAM and device
memory to leave room for the high PCIe MMIO window.

Both devices use QEMU's existing MemoryDevice interface.

Qingwei Hu (3):
  hw/riscv/virt: Add device memory region support
  hw/riscv/virt: Enable virtio-pmem-pci on RV64
  hw/riscv/virt: Enable virtio-mem-pci on RV64

 hw/riscv/Kconfig       |   3 ++
 hw/riscv/virt.c        | 105 +++++++++++++++++++++++++++++++++++++++--
 hw/virtio/virtio-mem.c |   1 +
 3 files changed, 105 insertions(+), 4 deletions(-)


base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1

