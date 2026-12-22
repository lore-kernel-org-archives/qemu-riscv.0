Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08A1606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 03:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJZ/2gDm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfqyJ-00050L-2g; Mon, 21 Dec 2026 22:55:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfqyI-0004zm-0w
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 22:55:30 -0500
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfqyG-0005FI-9y
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 22:55:29 -0500
Received: by mail-pj2-x06.google.com with SMTP id
 98e67ed59e1d1-3b9c205ddb2so77544a91.1
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 19:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797911727; x=1798516527; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KH9xu1UZMT6RjJXYvymz5/HRkq7a0rNrsp1cfHZ3Vr8=;
 b=dJZ/2gDmdTV2z1ZvhTEm25Csov22fZUHjQypo8NOkSrjLSGbvssBIeyLwb96l1Ibgl
 ZZ6sSvz0e6YHjA0lQvYwN9/gGzYWqe2WASSMz41HdqYYsgY+hLeMemitfaZEf4HDkySp
 mBefjnYwuSzkkrt7tgcNvENptXpB7D/MW2mZuMrT4+VqYPSr/axl3/CG0nNi9YWvpOrS
 tAVZdF5AFp6OFOVpHn2K7E7KMVKVcN1sL2b+W/uFl69ut13SFlH6Y2APVR7vntSZnANw
 39ECJoF7ck7kr1q3phdQIp5R8GlJ2trjXWOkiIOuG0XB+lxH5RNI/qGz/kSavw3Wz937
 du7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797911727; x=1798516527;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KH9xu1UZMT6RjJXYvymz5/HRkq7a0rNrsp1cfHZ3Vr8=;
 b=Vd9C5o9eYFZ2BM/xRVRJNzE7F8E5JOA1FHOR2LAQf//bxXhE5UJ12AFsu56xif4yHN
 AkKxOU395u5j18v/p5IvTBsV7N73k47pM3Y3QdKnj7hbZMd1dghMaLka0XNRGxDl87/f
 wdDEntll7FfbppNSOMQHV0fBmC6XZuRgpbMV5EquOzQRBR/4LVlxdducEjDLNHeQIiCf
 HdEF2cTUGSGRvWvRGRA095G4xltxULY7gBDnNLCvMP/JMAVpF3fnRiJFUKmc4Sv1xjFg
 rK1buzfc0aB6gKRlGq0VACsQ2Lkk2Q/Hn34RYL1MQJS/pbAFvYfggWZ35FswS0lv64ON
 9hcg==
X-Forwarded-Encrypted: i=1;
 AL+hErFUrNsb9KskI4qwkpxN0ZTNadxn9OchCTthBtDUZg8RlWISEUcweoEQj1GBmKMcPmoJ5tTko5tMoRsa@nongnu.org
X-Gm-Message-State: AB4q+uH9flHkBkewKVpTTXD2yqhL/jgxP56nFNGOCk96N15+wk81jCwX
 8Rs1qF9dGdNry/8IJdO7KG++mNChglosAANzKxrT4ZG0dthtox96dRSV
X-Gm-Gg: AZFdTZePmhK6wYS4T5dpp6uk4nM8laom84RA+AgeDJDQl+FirrI6xsA2xVUIB+CuQ1v
 t+/LQFH+N4vyt8+pfIUInh7Z19xRd486FgNXNh/vMSVuvg0xwK8yQoGaJ5xi2hsNurBr/nZz74m
 IhuEfQSdMrvQvBf4q3U1d4Xdnl99cy58Dj+hwsD4pKL3vhN3yRoYlk/b8MRPtbdnDwFgIhgTv7u
 5zYG9tWeBsL1bZAZpoAK6mJ6vADtMVOEbS4bAFlcmvqIjoFRe4640NOPBrRjHHs67u1SF5L7VL6
 m0iD3inbfuN2oO8pSpa76dXJTlf3qL0nL2af4WISko8PvPCJiUsea+bI0ZFKXhbcmLqKw/i67U5
 oJO9Yv3atIhj+nW/eTuK6EZF4h2kgvHr7IxlBGcRrwYK97cllCdn0idm8tYejni+ap5Hc5KyVwO
 IInczn12+BVkdc+IosivKDK5RAoeRtmOWVmCgzrL6mzT5GE1vbKRBke7GXahjIC7gozbNRdOSuW
 QRR8EbvCSV+QHF2nZE+FIDjmBFPMe0A+R/gvLogaKlvXfhSZMq+nOKgRDU+MSZQz3phCOdqi53d
 XoP4HEIPGXVly96HQUSVew3tD2TfDWz9vjI9iw+8hXUGVGaV4B7SHxJkYk0hm07R1LZTpiMf8De
 GHv4=
X-Received: by 2002:a17:90b:2c8c:b0:3b5:b5f3:52fa with SMTP id
 98e67ed59e1d1-3bbbb452eccmr787419a91.10.1797911726084; 
 Mon, 21 Dec 2026 19:55:26 -0800 (PST)
Received: from Dell-WorkStation.localdomain ([149.118.62.92])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d153c34sm7052236a12.20.2026.12.21.19.55.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:55:25 -0800 (PST)
From: Zephyr Li <fritchleybohrer@gmail.com>
To: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Nutty Liu <nutty.liu@hotmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-riscv@nongnu.org, qemu-devel@nongnu.org,
 Zephyr Li <fritchleybohrer@gmail.com>
Subject: [PATCH v3 0/2] hw/riscv/iommu: Fix MSI debug translation
Date: Tue, 22 Dec 2026 11:54:59 +0800
Message-ID: <20261222035501.394486-1-fritchleybohrer@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::6;
 envelope-from=fritchleybohrer@gmail.com; helo=mail-pj2-x06.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register-based debug translation requests do not correctly handle
addresses matching virtual interrupt files.

https://gitlab.com/qemu-project/qemu/-/issues/3571

According to the RISC-V IOMMU specification, debug translation must
return the translated physical page number for valid Basic MSI PTEs
and report transaction type disallowed (cause 260) for valid MRIF MSI
PTEs.

Extract MSI PTE fetching and validation from riscv_iommu_msi_write()
into a separate helper. This allows the MSI PTE parsing logic to be
reused by register-based debug translation requests without delivering
an interrupt.

Bypass the IOTLB lookup for debug requests when MSI address translation
is enabled, as cached DMA translations lack the GPA needed for MSI
address matching.

Add qtest coverage for G-stage-only and nested translation modes, both
NW settings, and debug requests following DMA reads that populate the
IOTLB. Verify that debug translation does not modify the MRIF or
deliver an MSI.

Changes in v3:
- In patch 2, reuse allow_msi at both MSI address checks (Nutty Liu).
- Rebase onto Alistair's riscv-to-apply.next (3ebfe6033b33).

Changes in v2:
- Rebase onto Alistair's riscv-to-apply.next (3a60ec89d0c5).
- Resolve conflicts in tests/qtest/iommu-riscv-test.c, keeping the
  queued MSI vector-mask tests alongside the MSI debug tests.

Build: ninja qemu-system-riscv64 tests/qtest/iommu-riscv-test
qtest (WSL x86_64, riscv64-softmmu): 23/23 passed

Zephyr Li (2):
  hw/riscv/iommu: Extract MSI PTE fetching
  hw/riscv/iommu: Fix MSI translation for debug requests

 hw/riscv/riscv-iommu.c         | 155 ++++++++++++++--------
 tests/qtest/iommu-riscv-test.c | 233 ++++++++++++++++++++++++++++++---
 2 files changed, 315 insertions(+), 73 deletions(-)

-- 
2.43.0


