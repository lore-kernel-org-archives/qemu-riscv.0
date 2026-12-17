Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B753606A32A
	for <qemu-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 03:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=my6DmrBp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xe2WI-0000X2-VL; Wed, 16 Dec 2026 22:51:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xe2WH-0000WV-0V
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 22:51:05 -0500
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xe2WF-0001Sj-8g
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 22:51:04 -0500
Received: by mail-pj2-x0a.google.com with SMTP id
 d9443c01a7336-2f14dd53363so1166405ad.1
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 19:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797479461; x=1798084261; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aGVcSgkNvAxOCUU5cUSC7cLp5xmKbVsKsADGvyGwAaQ=;
 b=my6DmrBpYKFqHohyGOIVgyspyVVO0yrxPuN0gzxdSgcpdgVPgCXIyR882vRdeX6Sf9
 437v8u0W/LUHhcL2/XnjtBlmpxwSYZk+pZNtl6UE+p6joa3MOf0I2EfX2Qk2GrUr2CFg
 vS9U2ShHx9I3D9Q4YULl0/R2aBW80nyjo5hu6WAfYhAG4d/zZgTw0GOg68vsIXE01crR
 QW3/602NkuZx8RhJbPhiNpNcDm8k+6XPBdOPUt9c6NeVm4xNJ6pKziNPpYmA/kcwANR+
 +WkFxL7m3rl3gsK0KmlMmVCDgWYZtGGcUw+JuULKJJ+nB0QwIRPN2XVr+OzbT/TXl3ld
 DRdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797479461; x=1798084261;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aGVcSgkNvAxOCUU5cUSC7cLp5xmKbVsKsADGvyGwAaQ=;
 b=DvkWQc5tZB5DMwxdSO/0RrM8YbPHxVwR4lpMBjrQ4ZAB5Z2uFS31UJe4NpA+g0xYUD
 JYErS2MRevGZ2gUgJOok9vELm/Z3P0YbV98o8i4MWwgeF9BKc/JgiJYAKBw8ICdY5RQ9
 UI+gaRE+reAK7L7aW9SBRu2MUhzaygAHOgLl8gcth0jGJpzG1dZtT5kSFGCfCXvmRkXn
 bK1JaZRTiMqzfEjWQU1SdI2iapIBOtjiJhAn02m1ZSny1s2w+uB+h0nFCogchUzTkfV9
 6myDq562C2IouVtMrQjkgsaf9oe3mutjnW+hcnB10725dnTod8CbKCMzH8tbtKMA06/f
 cppg==
X-Forwarded-Encrypted: i=1;
 AL+hErHJAmckzYICUcgHr3uY4mJBUQYb1RM21IAlu1fYXQSh/YGf+sWddGM2fZ0WQt7i2ZhoJa+Gz6quEQYb@nongnu.org
X-Gm-Message-State: AB4q+uGegkBlC8Fm8w099BzeZtZs5AoYzaDp+FY0tvJv3lQYniBHrM5d
 ifVkJXVUJo3Az894ZhyhZKzQp2Fw/qONZ9FPiwgqPjUvi1G+ozH4XQin
X-Gm-Gg: AZFdTZcYtr4IaBAYSaR3w5QTJbzjZ0VTePRgt2UpelrO/ueHw3aLLlFouGf+TeYPNef
 CC+79bKyQ3aoPDLlVvwSmE+G6hpp152n78trR+JTB4qyjHrYAbsBpd20c7aHEWN/RCp9cCJ9iG4
 IQqbh/LcEC9SSrO4fCtGcOHwb0pq+cdHkLvI46cGhEFdBiULZDwME0jwR2ZeGUxlmIAXC2QYe97
 jq/PV4ZsK/ElWSJt+67QeFuua/Hfn3IuALcK7sfwyx7uAJmiT6p5tlt9ESzxaxTI7wa3PyKnCLE
 8CeCM1kHelkj7FgsNcFMf9G45dDHKoihF4TVU8JJZX0QorLparqkqFQwi8B5XT1xYmjzTMl82+p
 5ljfbgxxPH3Fzxcmup/rKelLoGFLCH90EWbpVzuPrdBKnNp0laJdK5uC9bgAmZJZOcWbMIlGWOV
 198wnujNQSAelSiQaJfDJR2/vCzLKc9qoMvaynBQwhcKx/hI7F5N15VbEmz46NxGa5WtnnQo51G
 nVlrkbUn5WfObz8/8rYYFS39V562cR1BKrfLpJFMLUrQ/Z89z0NSvPxtbhvA1AZyoQl21KVHzS+
 AtoTBGwYVO/QD3vnpLSU8Ki5GxPABNfYo3UKnKgxUB2ny3YDcSaSEVbaePLTH1oGDyJL0bopC9W
 NBB0jhaiAkvvY6J/qol+fH68=
X-Received: by 2002:a17:903:18c:b0:2ed:2c40:6273 with SMTP id
 d9443c01a7336-2f549021364mr5763885ad.40.1797479460378; 
 Wed, 16 Dec 2026 19:51:00 -0800 (PST)
Received: from Dell-WorkStation.localdomain ([123.150.5.13])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5332fc90bsm23516565ad.21.2026.12.16.19.50.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 19:50:59 -0800 (PST)
From: Zephyr Li <fritchleybohrer@gmail.com>
To: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-riscv@nongnu.org, qemu-devel@nongnu.org,
 Zephyr Li <fritchleybohrer@gmail.com>
Subject: [PATCH 0/2] hw/riscv/iommu: Fix MSI debug translation
Date: Thu, 17 Dec 2026 11:50:16 +0800
Message-ID: <20261217035018.358966-1-fritchleybohrer@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::a;
 envelope-from=fritchleybohrer@gmail.com; helo=mail-pj2-x0a.google.com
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

Build: ninja qemu-system-riscv64 tests/qtest/iommu-riscv-test
qtest (WSL x86_64, riscv64-softmmu): 14/14 passed

Zephyr Li (2):
  hw/riscv/iommu: Extract MSI PTE fetching
  hw/riscv/iommu: Fix MSI translation for debug requests

 hw/riscv/riscv-iommu.c         | 154 ++++++++++++++--------
 tests/qtest/iommu-riscv-test.c | 233 ++++++++++++++++++++++++++++++---
 2 files changed, 314 insertions(+), 73 deletions(-)

-- 
2.43.0


