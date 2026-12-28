Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF01C606A683
	for <qemu-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 13:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=RSx4CmSZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiB67-0005Z2-Cn; Mon, 28 Dec 2026 08:49:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiB5s-0005VL-Lq
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 08:49:00 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xiB5q-0005vZ-RK
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 08:48:56 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4f1540b4945so1343909f8f.1
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 05:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798465733; x=1799070533; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6K58JPD41TJtbSvnT6IDywp9B+v7NHvW7OPw3j9YzYQ=;
 b=RSx4CmSZdMCrEAZ6eaYnclYJO69bK44jguF6xI+6ktTMKXAJ+96I8767SANNMKBNU8
 94rH2TgTh5S4+9FPcC9FRlXBFzULIhXH/cm6ElHRxxTLxHeAz4WJdrmnlcnC+TnyuFgR
 VYFbzWSToR13O81dR67cgUzPUtY8mMcx9iuXN9kHDEYvOSuCS4Q8xTv0TAmIphJHClFE
 C856XyEYjPAB3fQfKxzcGjYL17ACeS0yzgUTBcVPQFuT6elNaCTiwG2/RL/alvMcOsY9
 5ufW7r/+d5JAwpXc8tWcnV3H/nCLTxuJJC/vk+BLaDrl4fpruX6SjI7+zn6G5a0iOQch
 1GQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798465733; x=1799070533;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6K58JPD41TJtbSvnT6IDywp9B+v7NHvW7OPw3j9YzYQ=;
 b=OoSgjw/RcAsiu3EYqSO0+LwNQ21EryIvRsHLrRDLjeDptAuVDRm9paCYwaRVJ9RXVU
 XxJltnzq9dk9lLPU3FZIh0fdtdiwMxN10v3zkMGsV45nPG2sD3pGeNheKr/MFQcVWFHg
 AxiSCQ2kxLrIvm5PvM/J63xO3C+d3yfFl8gIjzoEh3uV1NsOBzSaAz5h43cTjLjFES6u
 1eecSFm68FftO/5AFcnuEaTqggsPazFDrkk6qCPUKmdpB5G4G9ld4obYOD5Qh/Cmp6Be
 +Cc/sxuLgGPOpgwblBSn10dWBp7HXEUAzeNxRf8pY1XzBvrnQYGYvCjqWJXqcSdmRNb/
 21ew==
X-Gm-Message-State: AB4q+uFZIAWa9HDWbLueqdu7NWfdjiq7IgtGgfUgArtEZ576DYqVDsaf
 arjjzZEaBMXGsTtTOYmc0Q5VpJkVIr7b+Qq3tU2SymcG11q4/T9hzoZ5WxAHzrM5uBA=
X-Gm-Gg: AZFdTZePwl6qsgaTLhOh/rWh3AbCCUUnyNCJeERvRp3PGMF/2GvGDGrDc/XYrLZGKDS
 0C1y9BZ/lBMA3NW35IA6ezCaxte33yEqhSWjK+lzrwmeyxt+vix7hIf6CqrO4g9mA2VCQfMyw+z
 3+IfKHskgqiSwM1PynME9SICo7BIjLE1KcVifaZwXvsj1dhcPBGpqVyuFUrZ41RHsrdjCMVsxri
 pwfMfXpNW2FJU5BUMB+YNsNRe60mwO2ClFQpHJef+gxtmURvbROkPRcc5YLLU3q9kMvT3RCUsfK
 3lIIVeGJjLbLFwCszjryskhtB8xJ+q9N+FfcQL0ZRBGQ2nHQqt+oDJHUWPXucKAPRPsYA1tcqR+
 kSqrGkhlRLoSoUJrXTboTEbjcc0h3UaBi3DaOLWiDbcf5pBw54VhEXza+KISMi05SZZ0OhBzhn8
 yv4x5KfGOUSsfNWXONRlH6809HxUvpHF6L338MflbULQhEqRN/yoKcNZ1/xXzZ4HIDkB5xeVoYz
 r5Uou0dqJ6zYp1Hr6fDY6F8l+rPYGiYxkdiRVMWiDWv5M7mvSvAsAH0FkBt6PRVuaLNKtEp+W8L
 kro5B0KVzmj8UUIIaueHomEhuerVk7IQEfsa1i2sHnrHi+8RyReG+kUMZxJ+o0S52H9lsW4PLB3
 cwoThZQ==
X-Received: by 2002:a05:6000:4805:b0:4f1:348f:358b with SMTP id
 ffacd0b85a97d-4f1348f380dmr31069337f8f.29.1798465733330; 
 Mon, 28 Dec 2026 05:48:53 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm36994365f8f.52.2026.12.28.05.48.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 05:48:53 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH v2] target/riscv: truncate vector load/store addresses to 32
 bits on RV32
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Mon, 28 Dec 2026 18:48:50 +0500
Message-ID: <179846573020.928530.9905706098178909343@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wr1-x42c.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

With an RV32 CPU on qemu-system-riscv64, the vector load/store helpers
get the base address from the GPR as a sign-extended 64-bit value, so
a base of 0x80000040 becomes 0xffffffff80000040. adjust_addr_body()
returns the address unchanged for RV32, so the access goes to the
wrong address and raises an access fault. Strided and indexed
addresses that should wrap at 4 GiB are also wrong.

Scalar and whole-register accesses are fine because get_address()
truncates the address to addr_xl at translate time.

Truncate the address to 32 bits in adjust_addr_body() for RV32. This
covers the vector helpers and the hypervisor load/store helpers.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5281
Fixes: 4d1600934a6c ("target/riscv: Apply pointer masking for virtualized memory accesses")
Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
v2: add Fixes tag and Daniel's Reviewed-by.

 target/riscv/internals.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/riscv/internals.h b/target/riscv/internals.h
index 2fa4abc..fb20cd3 100644
--- a/target/riscv/internals.h
+++ b/target/riscv/internals.h
@@ -216,9 +216,9 @@ static inline target_ulong adjust_addr_body(CPURISCVState *env,
     uint32_t pmlen = 0;
     bool signext = false;
 
-    /* do nothing for rv32 mode */
+    /* rv32 has no pointer masking, but the address is 32 bits */
     if (riscv_cpu_mxl(env) == MXL_RV32) {
-        return addr;
+        return (uint32_t)addr;
     }
 
     /* get pmm field depending on whether addr is */
-- 
2.43.7


