Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BBE606A31A
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 03:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbfN11bI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfUNE-0006uZ-DY; Sun, 20 Dec 2026 22:47:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfUMW-0006nb-S3
 for qemu-riscv@nongnu.org; Sun, 20 Dec 2026 22:47:05 -0500
Received: from mail-pj2-x09.google.com ([2607:f8b0:4864:39::9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfUMT-00087S-1t
 for qemu-riscv@nongnu.org; Sun, 20 Dec 2026 22:47:00 -0500
Received: by mail-pj2-x09.google.com with SMTP id
 98e67ed59e1d1-3b997ce4123so1535416a91.1
 for <qemu-riscv@nongnu.org>; Sun, 20 Dec 2026 19:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797824812; x=1798429612; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lJAdxu74qcLu8VIQe6gjNhWn8osoFQdun2SLwojjAOw=;
 b=vbfN11bIvIFyQTFSZ9h0faOw8MXfitdeM9EypT+3hCqAXSPk0SnJatxerCJOo8i5km
 fqHPssJBFzNQmDknCncLUuKE5W8Xa3rnRhBxD+uWkGtuqND3yGVZbJKhte4qPGzIm7Oy
 qEKkH/3TmzuH6dsl8WSlU4tHJqlWumENj9LBkTZMqQyTqVpiNaMpOHZ9l97Qls5XIbKr
 M+6SjCHRo3bELRBjHTWBebBW1yP2SmouGqUHrZ3u2PNUEV5a/3Ke6g9uQDmTb16W8t1B
 oKBbQwVQPXQ8TH/Sf5V6I7mK3FhY1M8YE/hWKS7QSLbK525CZzWukr9ghXcfQ0r1a4EH
 sPQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797824812; x=1798429612;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lJAdxu74qcLu8VIQe6gjNhWn8osoFQdun2SLwojjAOw=;
 b=CTt2VENsFs5PnSi20C/BYpXugSgqohtpSvV3diyWGojPgNeNHMj1EOqJ/dmFba94iN
 /3N/nPlj55GkbLmmFIDLUuEs7vMY+A88hcCvs+gGzEgjJdzx+HBXilY1F7nUqP8DGroL
 5Zg9gQqn6umCTodx2C4xQMU9WHQNlszTfywojMncBIKlKIKsNX8otd8x6QoK8CK+LRVG
 YYu7AWhzACQfnD4KSiS7RZkB+VaasB/Rzq5PK2fdHksUZhk4VXTRg82N8BDDREr1E0qX
 fQPVcTiPVgSCLFpec7aZbiYo9D5tniZKdahKA20CRIN57V69enV3/9UgTKKncb11dJ/Z
 HTHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFLQDJmN3DEkJbmq3iJm39OorRV4mfVkCDBznZfx4iTlLm46HNjMXdwyD+ZTHupoIGUfRAn9qH9l+mh@nongnu.org
X-Gm-Message-State: AB4q+uEifCH/scxS5ZXirvjKBKhFHkb0Ri5RN31Lp1+nUuPtF6VRixQJ
 CU6boKFFDCMEHYzmnDLdZ0zspmJLtDdSxJ/HekKgMwFA0KY1UBDx59k38fgcTerV
X-Gm-Gg: AZFdTZeLvDLIERTMAXj8FHHLNTObP44RPjdsZIvXxCz83netg+MITVtH8ocSWOrTNFM
 /BNttAOw4cJzMxoihCyYDlbDss/DierO7EeKIFcI6Zo62otj67z1sgbwvOYqpg24OL7Z+MPI75/
 MwaOT5D3v5BHa20nZfz7Ib/0rEf9tw/XoJng250aKQl3z3MTb2NgY24FvP8SDis2pZzNOXw259V
 9T3I+gd1IZvmGyByQcnN7gDUpNToZq7p9begNxqkFenRn6DV3HMg1/rN9/PJcXJvoyIOd2uOKeR
 zRx3/qsY8j6KsvvE4LqAtFdeWtHrUq2nzptx67ixamvyk0u5YyWRZpr7Bu7vbsPdt96N70VDcIs
 G4AxQBOjr3vbaGhMN+pyA2xpgXxyHBQoqjVUlVgZzdP++nkZNvxAj+NnIhilY60ty+lKlBN0CSm
 DktWM6YTOswPBVtDCqgpoawP3OPkyouElE0ESM33BN6LvX4DnRCgDqMSAsiZjp4onEEoWm0eJVJ
 KRj1Y22f9Da+E43uu8hCYPCqJHxGvGXXwlLVHAr5aRbEJxH6CHur0Wh3WScPVOVAIbnBLST0d7R
 /+1W7K4nbgEXz4GixdLRlCu9RKHctQwtoHTQ/8tdPoEb4nSie+78V2ZOnXm3rrR3YRddqllQNHy
 guhRvvMJ8uMD5stZlp7T75arrZanjDnKL3QxStaOUpp0D
X-Received: by 2002:a17:90b:1346:b0:3bb:887d:699d with SMTP id
 98e67ed59e1d1-3bb887d6e38mr1414390a91.65.1797824811683; 
 Sun, 20 Dec 2026 19:46:51 -0800 (PST)
Received: from Dell-WorkStation.localdomain
 (111-243-104-247.dynamic-ip.hinet.net. [111.243.104.247])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm9960649a91.3.2026.12.20.19.46.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:46:51 -0800 (PST)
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
Subject: [PATCH v2 1/2] hw/riscv/iommu: Extract MSI PTE fetching
Date: Mon, 21 Dec 2026 11:46:15 +0800
Message-ID: <20261221034616.383731-2-fritchleybohrer@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221034616.383731-1-fritchleybohrer@gmail.com>
References: <20261221034616.383731-1-fritchleybohrer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::9;
 envelope-from=fritchleybohrer@gmail.com; helo=mail-pj2-x09.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract MSI PTE fetching and validation from riscv_iommu_msi_write()
into a separate helper. This allows the MSI PTE parsing logic to be
reused by register-based debug translation requests without delivering
an interrupt.

No functional change intended.

Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 hw/riscv/riscv-iommu.c | 75 +++++++++++++++++++++++++-----------------
 1 file changed, 45 insertions(+), 30 deletions(-)

diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
index 5209ed2..7577041 100644
--- a/hw/riscv/riscv-iommu.c
+++ b/hw/riscv/riscv-iommu.c
@@ -641,43 +641,37 @@ static void riscv_iommu_report_fault(RISCVIOMMUState *s,
     riscv_iommu_fault(s, &ev);
 }
 
-/* Redirect MSI write for given GPA. */
-static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
-    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
-    unsigned size, MemTxAttrs attrs)
+/* Fetch and validate an MSI PTE, leaving fault reporting to the caller. */
+static MemTxResult riscv_iommu_msi_pte_fetch(RISCVIOMMUState *s,
+    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t pte[2], int *cause)
 {
     MemTxResult res;
     dma_addr_t addr;
     uint64_t intn;
     size_t offset;
-    uint32_t n190;
-    uint64_t pte[2];
-    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
-    int cause;
 
     /* Interrupt File Number */
     intn = riscv_iommu_pext_u64(PPN_DOWN(gpa), ctx->msi_addr_mask);
-    offset = intn * sizeof(pte);
+    offset = intn * 2 * sizeof(*pte);
 
     /* fetch MSI PTE */
     addr = PPN_PHYS(get_field(ctx->msiptp, RISCV_IOMMU_DC_MSIPTP_PPN));
     if (addr & offset) {
         /* Interrupt file number out of range */
-        res = MEMTX_ACCESS_ERROR;
-        cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
-        goto err;
+        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
+        return MEMTX_ACCESS_ERROR;
     }
 
     addr |= offset;
-    res = dma_memory_read(s->target_as, addr, &pte, sizeof(pte),
-            MEMTXATTRS_UNSPECIFIED);
+    res = dma_memory_read(s->target_as, addr, pte, 2 * sizeof(*pte),
+                          MEMTXATTRS_UNSPECIFIED);
     if (res != MEMTX_OK) {
         if (res == MEMTX_DECODE_ERROR) {
-            cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
+            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
         } else {
-            cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
+            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
         }
-        goto err;
+        return res;
     }
 
     le64_to_cpus(&pte[0]);
@@ -690,9 +684,8 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
          * defined.". We'll abort with cause = 262 for this
          * case too.
          */
-        res = MEMTX_ACCESS_ERROR;
-        cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
-        goto err;
+        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
+        return MEMTX_ACCESS_ERROR;
     }
 
     switch (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M)) {
@@ -713,11 +706,40 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
          * In other words, bits 62:54 and 9:3 of pte[0] are reserved.
          */
         if (pte[0] & (GENMASK_ULL(62, 54) | GENMASK_ULL(9, 3))) {
-            res = MEMTX_DECODE_ERROR;
-            cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
-            goto err;
+            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
+            return MEMTX_DECODE_ERROR;
         }
+        break;
+    case RISCV_IOMMU_MSI_PTE_M_MRIF:
+        break;
+    default:
+        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
+        return MEMTX_ACCESS_ERROR;
+    }
 
+    return MEMTX_OK;
+}
+
+/* Redirect MSI write for given GPA. */
+static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
+    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
+    unsigned size, MemTxAttrs attrs)
+{
+    MemTxResult res;
+    dma_addr_t addr;
+    uint64_t intn;
+    uint32_t n190;
+    uint64_t pte[2];
+    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
+    int cause;
+
+    res = riscv_iommu_msi_pte_fetch(s, ctx, gpa, pte, &cause);
+    if (res != MEMTX_OK) {
+        goto err;
+    }
+
+    if (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M) ==
+        RISCV_IOMMU_MSI_PTE_M_BASIC) {
         /* MSI Pass-through mode */
         addr = PPN_PHYS(get_field(pte[0], RISCV_IOMMU_MSI_PTE_PPN));
 
@@ -732,13 +754,6 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
         }
 
         return MEMTX_OK;
-    case RISCV_IOMMU_MSI_PTE_M_MRIF:
-        /* MRIF mode, continue. */
-        break;
-    default:
-        res = MEMTX_ACCESS_ERROR;
-        cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
-        goto err;
     }
 
     /*
-- 
2.43.0


