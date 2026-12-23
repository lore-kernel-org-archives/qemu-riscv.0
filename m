Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E99E606A333
	for <qemu-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 10:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=OGmg3hgd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgJDE-00053J-5i; Wed, 23 Dec 2026 05:04:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJDC-00052w-4C
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 05:04:46 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJDA-0008NG-DW
 for qemu-riscv@nongnu.org; Wed, 23 Dec 2026 05:04:45 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f72cbf9d45so13038905ad.0
 for <qemu-riscv@nongnu.org>; Wed, 23 Dec 2026 02:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1798020283; x=1798625083; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LOnBrqBpJRPPbpnsCjTCXXbsyScLt4IDp/ZCHsO+EZs=;
 b=OGmg3hgdt3pycORJve9je2wXS//poaKklK/9Ov6odgAlzvhCtaULPCvT6RLKvduFTa
 nOSq8uDWQibsmGM/Zpzit6/YN3ni4MGlN1sHEm/4IIIOr2AxlcK6iqVTjL6EsSyB3RLK
 6OJFpqU0DKgS7ECXCshTarIhFERcha55JaRmempw6JgFvlAlnkDNLmFJ9BZ9FWngqfDF
 Y+tccnsFH4tDYLMXN/TYXICH2RMQwbf8kLhPkCoumLN4ZUfYx6a77YdsqgMoz/NdGjMR
 A/jY0rHv2w04b0ND8HjOOmmTf40lbGznmrj5rR312I0DXi8CnLLxP1CpjLlhq36tdFFN
 B2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020283; x=1798625083;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LOnBrqBpJRPPbpnsCjTCXXbsyScLt4IDp/ZCHsO+EZs=;
 b=XGkByM+BGnWgyojDNHxgSsvXsRW2gQfMakRUwUsj2xPUydao0OwVLW2PrTSoZQC99P
 ykfofAjSoPyYLqhLiabriD8dIfBpM+IDhM+2qY7C14sFwNkTd2gSUtCY5w9rJNxzo/dy
 aqABGT3kp03l0p1gNSecWuftBGpcesXR56HXN0QAu/831kYJelEPJ/BhLDHWr1/hCde/
 +klTaymYPv2lrB9SdujeXulTZvBVas433bZ/Vezl2vPrVrPnb08NYLWEa8Obg3mzw9R5
 bNthlJ5CUZPvKJgxm1llHESc/ZncHYztcrgDgoveEJP7hf9R1NtsIUvH3kv7/7dQv/Rw
 o7Hw==
X-Gm-Message-State: AB4q+uGeG6FB+mzJ9CZ5H2juv95c6XQnoH++59sjSYrj8zFWibCqRs21
 wPSIKvZ3M3kheUybPjIToJn3Q/gBbsfvrmRJXszR3y8Ze3s90aShelm8smBEFZTgKBo=
X-Gm-Gg: AZFdTZcCDCC7WdK6fDnAzaRT2VIQ2WAlHuTIm/Vp3huq7FEX5V3g5GBbgAzf4ckOebW
 Pl6YaWQgBtEAfoGJeOwf+tbEmrkIHwNCsyQZ8nejJzVDyHLiRB8TeiTM8ifJmu3UP7U5F/3tq+w
 VBU7SF+NfDiVemRhr1UBjWV8EpthFYBwcRJNuoen4Dcfgy2YzmrOKlfGbL1TtVmrEM3LRHNrnJ5
 7eQhDtaztnAkamLAuIBRa9HGT02mPzuliGtPIdrlj0sohE3BQ2rLnRDfc9xmozk7u1h31bviFpH
 pqktkaB++jCimaC055dmHZY8faRIJJWs18S9b9HL512LSB+CXGRs8cFu+VbkcgANs+8DpuFzc72
 4Fi4aOU4ox9krGGKxMKzhT6ray5h03JW8NAm8JKoYKRiy5GqUsdUGC4OF8RJmtL28sdY4PgniJy
 41buqHnpvfjOR34NL3IVU9UxU6AG9zBRc0EAYpi/exgbtc2Qp/G2Hnhk8m26+LE0t1ZgJ/RfWvu
 xUaK7XyIx32dnNjmQuDQUvTwArzqyo8IingtpbiEPp0BeaQ5pxqiWIrn5suuLp8UdLFs/8anh1T
 WVo24HrEaC/ApnOYGBA8VHeJUx6mLrvcXuWQdfQDJHofLijfOH5bLJ5+1dkgKZLk+Zq1
X-Received: by 2002:a17:903:41c5:b0:2ed:83f9:bba7 with SMTP id
 d9443c01a7336-2f7722705e8mr43362085ad.68.1798020282864; 
 Wed, 23 Dec 2026 02:04:42 -0800 (PST)
Received: from n37-012-226.byted.org ([115.190.40.8])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212433sm89386315ad.15.2026.12.23.02.04.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:04:42 -0800 (PST)
From: Qingwei Hu <qingwei.hu@bytedance.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 david@kernel.org, mst@redhat.com, pbonzini@redhat.com
Subject: [PATCH 3/3] hw/riscv/virt: Enable virtio-mem-pci on RV64
Date: Wed, 23 Dec 2026 18:04:17 +0800
Message-Id: <7af0209193d03376cc4180c65d9cdf4aa9077e86.1798018851.git.qingwei.hu@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1798018851.git.qingwei.hu@bytedance.com>
References: <cover.1798018851.git.qingwei.hu@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=qingwei.hu@bytedance.com; helo=mail-pl1-x635.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable virtio-mem on the RV64 virt machine using the device memory
region and virtio-md callbacks already in place for virtio-pmem.

Allow two extra 128 MiB sections in the usable region on RV64 so
guests can add a whole, aligned memory block even when the requested
size is smaller than one block.

AI-used-for: code
Signed-off-by: Qingwei Hu <qingwei.hu@bytedance.com>
---
 hw/riscv/Kconfig       | 1 +
 hw/virtio/virtio-mem.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index 74136c45a7..c4ba7a8855 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -70,6 +70,7 @@ config RISCV_VIRT
     select SMBIOS
     select VIRTIO_MMIO
     select VIRTIO_PMEM_SUPPORTED if RISCV64
+    select VIRTIO_MEM_SUPPORTED if RISCV64
     select FW_CFG_DMA
     select PLATFORM_BUS
     select ACPI
diff --git a/hw/virtio/virtio-mem.c b/hw/virtio/virtio-mem.c
index b8780982ff..4f1ca9f6b1 100644
--- a/hw/virtio/virtio-mem.c
+++ b/hw/virtio/virtio-mem.c
@@ -185,6 +185,7 @@ static uint64_t virtio_mem_usable_extent_size(void)
     case SYS_EMU_TARGET_I386:
     case SYS_EMU_TARGET_X86_64:
     case SYS_EMU_TARGET_S390X:
+    case SYS_EMU_TARGET_RISCV64:
         return 2 * 128 * MiB;
     case SYS_EMU_TARGET_AARCH64:
     case SYS_EMU_TARGET_ARM:

