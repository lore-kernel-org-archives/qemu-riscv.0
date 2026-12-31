Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15459606A31F
	for <qemu-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 04:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=ht2IOTHa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xj8Fv-0003bZ-FK; Wed, 30 Dec 2026 23:59:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xj8Fu-0003b3-5v
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 23:59:14 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xj8Fs-0003gs-CP
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 23:59:13 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso4174948f8f.3
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 20:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798693150; x=1799297950; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6eoMRBwKGlJGubiFsfqPt0I+rQ++NPxpWJGCZsIMfr8=;
 b=ht2IOTHaH8GTcXUpbclQND8uWxnjoDEMqzbQHgvG1LWWORDQd50FX21Filx8Lmw4GK
 1s3+caB96ggDPdXfwqawGQXdQC39mNIJ99n0rFDuqWPn5XzoW4y+4HZlRwriK8Qc7kET
 E30jYHD2XTioYUanRCHm1p6QNyFrkXO6CO/Kpf0SUe29mmF1tQuCQ27Tu3J7xBK9kTZB
 X/LM2gm6uk1qBxMVrftrmH35QATK5kvvSCJsqppDd18uIQ74Xj1fCECPszFW6HEByfC4
 X8NtjWDCYr3UdAOwbrLof1Cl9SE55baXtgKDPeeL68oAc3IsmkmfYoUbAJIvWKZkL26x
 78+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693150; x=1799297950;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6eoMRBwKGlJGubiFsfqPt0I+rQ++NPxpWJGCZsIMfr8=;
 b=ut+Wb05LRi0CMx0xcUotakY72N/BQP8yPORCvLxJAzZ6JU+nAdhbnfrhN54w/r03gN
 IWI97wS7ri4NA8wDL0KQhcl+HJSBXtusNtQLC3spBbah/nLCnWFZSc3LlKpqe6jZUWsG
 PMhtsQzcgylRtadG9g6HXtkNRoCsO6jonmpgBITgdBMmLwQQYT/20dTJfsEbih7m9zH8
 okOOhnMeHHG1MVZ0VEblk/qRGcF0xL4iJ8o24luOJLwL3ncFjFRH0l0dBLhq38+9DO8V
 rkWtnkDfwT5cXMnJ2mS+wVH5grGpMVvq/JLPl0cOwaGhNGDAuQsgMQeOhohnUGqaOhsr
 vnmA==
X-Gm-Message-State: AB4q+uGmmw06CLpiarUvOI9TP4BflH+E8SSRrWgIDMpAGR3QYrqmqjul
 Gv2Hn1Nx9z42Vt5gKfFyBm6Td6/7yiB92pJEIVOANs5wgvggMBVDFV0WfbBdwy2eytI=
X-Gm-Gg: AZFdTZdxQvgOw5o1RvLuBRp2I/rasbLp5Xgo8VbCCja90EbDyhtqH9dQNrxCR8d+qZE
 JUDISsv9I6Q0LVdCkdGMkJSALWFtpWXSlgqqid5vcjg5hmTs3fYfNc+1+2QhnU9bWCvcDHOv6Lk
 fFJTQJQT4PGrtirkVyt4CHBf7mnDVJQvPyPWIBKCGc5kgy3PAszMHVGCTwy/xbwY4n2Kr2LM8qT
 VjQ2lQ1HzzEjoEoYAZ7TjhWWtgi5321GdDEyCp3df13jXsDhapfIB8daSDWPfUzPE+o8+aqftSk
 cxNmozXGFTZLiQQLP0soaF9GtrZBaTmBQ97UuC9QjppSpqrQ8l9fLE5KVlb2kfN9BqubNRVNRGy
 sgxWT7yMNwrimNvz//iF8NjTFoBa4VtYuhMSnABlX5GfwhfOLX+loD5QaAwYQmL3JBO2a5aY+se
 pDzgbJ7WYpaqAh1H4VQpIyRXKaf3ugnzO34NbrJFlgqCdYtwCNu0WCBZpg5y8iXAf2/MPSJfYql
 RS56+3HUjYRg/OTv0BFBfKJ9ISOzP7TKZZYEZkY7kZKAWtU2YzVBK+W5fJGkMjAfZRZPKTx+jcO
 qqVvuiBflVNh+mQbP2qutvbcd/ZQBQPg1OSJzXlMUZqGVGg0FG0M2m5jBZzG
X-Received: by 2002:a05:6000:41de:b0:4ed:ae18:d4c7 with SMTP id
 ffacd0b85a97d-4effb797885mr47089717f8f.7.1798693149831; 
 Wed, 30 Dec 2026 20:59:09 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm67137437f8f.6.2026.12.30.20.59.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:59:08 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH] target/riscv: truncate HLVX addresses to 32 bits on RV32
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Thu, 31 Dec 2026 09:59:04 +0500
Message-ID: <179869314491.1383060.8296097646308768147@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x435.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

With an rv32 CPU in qemu-system-riscv64, HLVX.HU and HLVX.WU to an
address at or above 0x80000000 raise an instruction access fault. The
address comes from get_gpr(EXT_NONE), which is sign-extended to 64
bits, and the HLVX helpers pass it to cpu_ld*_code_mmu() as is. RV32
has a 32-bit address space, and qemu-system-riscv32 and Spike both
load from the 32-bit address.

HLV and HSV go through adjust_addr_virt(), which truncates the address
on RV32 with the "truncate vector load/store addresses to 32 bits on
RV32" patch. HLVX does not, so truncate it in the HLVX helpers.

Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
---
Based-on: <179846573020.928530.9905706098178909343@10xengineers.ai>
("[PATCH v2] target/riscv: truncate vector load/store addresses to 32 bits on RV32")

With both patches, HLV, HLVX and HSV to a RAM address (0x8xxxxxxx)
from M-mode with an rv32,h=true CPU on qemu-system-riscv64 give the
same results as Spike.
Without them, hlv.w/hlv.bu raise a load access fault, hlvx.wu an
instruction access fault and hsv.w a store access fault.

 target/riscv/tcg/op_helper.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index e9c0207e..3609c1d5 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -813,6 +813,18 @@ void HELPER(hyp_hsv_d)(CPURISCVState *env, target_ulong addr, target_ulong val)
     cpu_stq_mmu(env, adjust_addr_virt(env, addr), val, oi, ra);
 }
 
+/*
+ * HLVX does not go through adjust_addr_virt(), but the address is
+ * still 32 bits on rv32.
+ */
+static target_ulong hlvx_addr(CPURISCVState *env, target_ulong addr)
+{
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        return (uint32_t)addr;
+    }
+    return addr;
+}
+
 /*
  * TODO: These implementations are not quite correct.  They perform the
  * access using execute permission just fine, but the final PMP check
@@ -826,7 +838,7 @@ target_ulong HELPER(hyp_hlvx_hu)(CPURISCVState *env, target_ulong addr)
     int mmu_idx = check_access_hlsv(env, true, ra);
     MemOpIdx oi = make_memop_idx(mo_endian_env(env) | MO_UW, mmu_idx);
 
-    return cpu_ldw_code_mmu(env, addr, oi, GETPC());
+    return cpu_ldw_code_mmu(env, hlvx_addr(env, addr), oi, GETPC());
 }
 
 target_ulong HELPER(hyp_hlvx_wu)(CPURISCVState *env, target_ulong addr)
@@ -835,7 +847,7 @@ target_ulong HELPER(hyp_hlvx_wu)(CPURISCVState *env, target_ulong addr)
     int mmu_idx = check_access_hlsv(env, true, ra);
     MemOpIdx oi = make_memop_idx(mo_endian_env(env) | MO_UL, mmu_idx);
 
-    return cpu_ldl_code_mmu(env, addr, oi, ra);
+    return cpu_ldl_code_mmu(env, hlvx_addr(env, addr), oi, ra);
 }
 
 void HELPER(ssamoswap_disabled)(CPURISCVState *env)
-- 
2.43.7


