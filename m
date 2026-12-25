Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28151606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 13:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCielCM9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xh5iM-0003k8-3l; Fri, 25 Dec 2026 08:52:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ma.mandourr@gmail.com>)
 id 1xgzz6-0003qX-E4
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 02:45:04 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ma.mandourr@gmail.com>)
 id 1xgzz4-0005SJ-OV
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 02:45:04 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f743644693so20711655ad.3
 for <qemu-riscv@nongnu.org>; Thu, 24 Dec 2026 23:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798184701; x=1798789501; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6RxMrvqDFzEXxFgclCsIPL1jCfAjfngDTkQpUinh/Rs=;
 b=vCielCM9ZnwZPv+ZdXu0ekkeiP3sSiBh8VMcad/DZvnfZ0u06FkyO7cHOZ5zx++K85
 ioiC08tqdbryjQ7c4UiONL3bMEuQFiDgALHr2/JngKU+lNJe3GQBzdPQ3P1TGWgRVNM2
 hIwXQicAo+TLm9AN+JA97uF6FSFbc0lc5GGhGDJZEzNc7D2GQdbdxuMRm/W0SCo1boT4
 m7sm3kzO8n2PElTEh0RisjEpVBlSoSDnuDXLDCDtJBfje9tYHBBQP/iTAuX0b2PTDEEU
 es7qFQrrd8+Bl/BRV/24JoNBGGS81gChGTpbifPwo3W1twQUkpHdh6y9PfFX+L6yD0Tc
 vhwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798184701; x=1798789501;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6RxMrvqDFzEXxFgclCsIPL1jCfAjfngDTkQpUinh/Rs=;
 b=IkRBVZL2cBYm7YI/T/SmEv7I0vJWyaHXqr6I2xzIV5qChSoLY35fds/CjvRa7DEuZn
 YP4pOvLgEKMc7Ph94UyOIB0/a7KSxxEa968C6cn62PCmLaFyu5LvQGt91IiPtue94CsN
 ssLNmdQKOCZlyU1om2Pvgdo++y7jpx5k/szaTkK8JZBJ+iYGOkHevNccxjoRz/tn0/JU
 8lPTowRi5hmK06vid9RQwezW7qlK3Cxj7XrGnjGitPnyjgGt3HFlZEZFmJcvr1PKLkz8
 ed9ibZB9sK3cFSGf1kQt4R/9Kf+9VPcGAc0ZTK/2OXJ2ZLGTdqKZrkOAeVL2cgYrbmtV
 oc4w==
X-Gm-Message-State: AB4q+uGboe+GgEIlwwzrBG2WVsye7lV453/DJNq5O06D/zblV1d9q2xB
 dx9ayXyvtNfnzUFyunR7H/8UK1umd76V3Pk9eol5/IOeahb7EXX9l/yh
X-Gm-Gg: AZFdTZf+hTJ8NQPrFLFW0q46Lu3KJKN8zSjIU0Y06DjFhwT8xcccoQukzHBCwyefiNm
 NLQVcyzEhm3gyByO9ajpG8gzK94T3b1CchhlGEG+8ons0XYL0ByIcKTHtxwH3KlgFYkR8bev9X7
 14570DWZ+tVZSKnHc6oPSLratMWMJeu8AB5qYcLPf8ETEKBrGuATIyZYcr52RF1vZqaHd29gAM1
 NbyhR8smBKbHTfTR4K4pkZVPk0TKNuXE5mbnx4Nj9yy2NH9QJAG1p3/dI69jHKmAM25Hzysyo6M
 F7LDkB/IWZ+0r6SwxaIHckVizZlzD6VezYS5AoTblpuC2wC6/X+/WN4RphyNVwUokA07jRXLQcQ
 bGEtfaEglm00aiJJgAExlY88Ewq3e9CAhipGVsQHuI7rVUZ3jSEo2au1mvromMZul2+/H5zjByE
 tWNRHWwR16OSpKzmCu1VAJGNvEphZkXgYbzE0I32MPgUMuVezXbt7asM2jJ3bj+D71yLGADtVIA
 WkJKmBZQX1TSWfgiIAH5iQxOkzPJL9TuDAPujXgMYsn/BiSOv02Dfj2wuTkFSGGGc8hbVWYpOPI
 8IMstOx4ULOUiFwyEBeA+f6RQwWXKg7+sqfE0XlPjqNknsuJjgVjXBmtTtVsD//aI7JaWa3uX7M
 85Lta7gifj6v3h1uh9q9j/oKwf8aYWFDVbJtV8opulBJI60Xace5Djf2VMLXal8VOI4neWwuUcO
 2AfpVwTSqS0K6S19rMOq3Z+ni622UvJ0w=
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id
 d9443c01a7336-2f7720fd602mr99087725ad.8.1798184700765; 
 Thu, 24 Dec 2026 23:45:00 -0800 (PST)
Received: from cs-arch-srv04.cmpt.sfu.ca (cs-arch-srv04.cmpt.sfu.ca.
 [142.58.10.48]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f789e4669dsm57161745ad.32.2026.12.24.23.45.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 23:45:00 -0800 (PST)
From: Mahmoud Abumandour <ma.mandourr@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Mahmoud Abumandour <ma.mandourr@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH] target/riscv/tcg: check PMP only for the bytes in the current
 page
Date: Thu, 24 Dec 2026 23:44:34 -0800
Message-ID: <20261225074434.2399369-1-ma.mandourr@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=ma.mandourr@gmail.com; helo=mail-pl1-x62c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 25 Dec 2026 08:52:08 -0500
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

Restrict PMP checks to the current page. Accesses that cross the page
can require two translations to non-contiguous frames. A check for a
single contiguous access can cause a spurious access fault

Signed-off-by: Mahmoud Abumandour <ma.mandourr@gmail.com>
---
 target/riscv/tcg/cpu_helper.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 27e9f2e179..8a3212b02f 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1789,6 +1789,11 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     /* default TLB page size */
     hwaddr tlb_size = TARGET_PAGE_SIZE;
 
+    int page_offset = address & ~TARGET_PAGE_MASK;
+    int pmp_left = TARGET_PAGE_SIZE - page_offset;
+    /* check only within the current page if it crosses page boundary */
+    int pmp_size = size > pmp_left ? pmp_left : size;
+
     env->guest_phys_fault_addr = 0;
 
     qemu_log_mask(CPU_LOG_MMU, "%s ad %" VADDR_PRIx " rw %d mmu_idx %d\n",
@@ -1833,7 +1838,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
             if (ret == TRANSLATE_SUCCESS) {
                 ret = get_physical_address_pmp(env, &prot_pmp, pa,
-                                               size, access_type, mode);
+                                               pmp_size, access_type, mode);
                 tlb_size = pmp_get_tlb_size(env, pa);
 
                 qemu_log_mask(CPU_LOG_MMU,
@@ -1868,7 +1873,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
         if (ret == TRANSLATE_SUCCESS) {
             ret = get_physical_address_pmp(env, &prot_pmp, pa,
-                                           size, access_type, mode);
+                                           pmp_size, access_type, mode);
             tlb_size = pmp_get_tlb_size(env, pa);
 
             qemu_log_mask(CPU_LOG_MMU,
-- 
2.50.1


