Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432D8606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 12:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=FjMS0GkS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xitFR-0002QJ-8d; Wed, 30 Dec 2026 07:57:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xitFL-0002PE-Go
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 07:57:39 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bilal.ali@10xengineers.ai>)
 id 1xitFI-0006RD-Kw
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 07:57:39 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so49890275e9.0
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 04:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1798635454; x=1799240254; darn=nongnu.org;
 h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=btC9tafVGVreIXBtZotz9neV3Rp+H2x7MsT5XktndNE=;
 b=FjMS0GkSrjDsHL8iExL6WZh3hseoT7gbEfpuxWFg/7f4Kf7USxLuQ+shgxwnnODJmD
 b+1+I9yyQeq/ltgMMQwXxSQmpVY/Xqk8ooRXSyKRUcCDnV/jSgWSuXs+oTafLXM6VMAP
 S94HWRSENOrJdsh19ndIH9vLyUgWSeeUCIJ3DBQSuVMHbJnsLQbCIqRA7DSD4vD51HcP
 sO7OumXyvGpXXaRO4uzsVNVemjNeQDUPrWWEbyVsesmUAE721pBM0DlOHE0I0hdcywQP
 fWhSpGn4iTwlEQ7ldqbdgb1Fj5kWHvt2A3+kIyTaKRpLuUqBMtnygsN0v/iI8slYdTLU
 riuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798635454; x=1799240254;
 h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=btC9tafVGVreIXBtZotz9neV3Rp+H2x7MsT5XktndNE=;
 b=E+QHUQNdBZdZAyI1eT/7uDrn03iP8pPmAGqZUY/JJ46Q7/Gsa8nU4EKEKwHkFvDSMI
 ME66dyuqUh14Szzkv+8zLinkh9J8Sx86E2jhG6Vd8akMKx/K4PB3wchfInsoGDOsGYys
 SUFF4A+pglEC4kgPmyzRctKRsS/osq9roB//hJOzn9wzpqlJoCEYBlPsj0GYJM+MFF5q
 r70gKDCULjFCxvLLEfcCxpDR6Obk7jv+ewm06w0aXzGofYDnR026CyobtrZX2NJKWOlr
 n9R/DJa76zs5z6JTI8nuh7hjNr7cEsoWb0LG28XfOD4Izu5au6npZ9CznZhdiKI4Ptl2
 Wn/g==
X-Gm-Message-State: AB4q+uFvLCcdH+bMm4e45GZdhBIDPTO8mVIbouMj9tSLD3HyhZs0AZpO
 7PFvB/6C4M20C2fL4gFcNCo7BIdKLx4dL6qSXOttTQER3EqCcRILdUNKRP66yXV3kyo=
X-Gm-Gg: AZFdTZdM30HVmNXGh6EjLu9GQfRxwiin5boSgabvKKxkppETSTMHDmXp7qTCt1E9C5u
 Llr8f/twLV+1mKclf7gobNpc630h+3G0jQUpLJ+9gfxw1nOKs8JHyIyvDXFdPNLKljqqdmwlgGZ
 V6aF82m6F6OpVtv+V+rpyZrWxzQ7mMwokekm5JmBCOKmKc80FWFwEs0K8QOekZerRRsw3zQsCp5
 ki2AigUzXmYJS00ftE5OAc579ofCwl73ChRBmSrczSIrERqgz4V6muZhgdR6WSnnjnT0FshOPtq
 9neTIr7ClNH85glpH9S3YWiQ9CdpK4FsxyiSs1e/VNuezE7ALlrM56XvbEWKg8jo7eZ5LQ7Sfx0
 4kc1C/epbwKc2mMRAJEkDnY3+mqH3qiOh03OFOim67x2lqpG76acneBYJu81og/kdYGBH7PU7WT
 NnSXtF0r6z3//8QIbZ2HikGHK/7wu3YCu+el8D0r7J3+f52HOVBijIdAz7GCNcxX0OXXCojRYV/
 ezGF13ZEtyV+IqszoG0CHDc14HStpn7+9cgtZzQzI82EO8WRzwCye6hTG3/pu1itI46R1lQ9tA1
 9K2d2wU8pyAVaIxu5A2i49gcuWFXA90pEW8Jb0uyPlhLX2R0VUfyEpSKlGmMMg==
X-Received: by 2002:a05:600c:4f47:b0:4bd:bed9:22b5 with SMTP id
 5b1f17b1804b1-4bdcf8d0815mr455449885e9.23.1798635454471; 
 Wed, 30 Dec 2026 04:57:34 -0800 (PST)
Received: from [192.168.100.150] ([182.180.105.19])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm877944915e9.7.2026.12.30.04.57.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:57:34 -0800 (PST)
From: BilalAli10x <bilal.ali@10xengineers.ai>
Subject: [PATCH 0/2] target/riscv: fix cm.push/cm.pop crash when XLEN is 32 on
 a 64-bit target
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
Date: Wed, 30 Dec 2026 17:57:31 +0500
Message-ID: <179863545110.2173482.14206466289824852366@10xengineers.ai>
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=bilal.ali@10xengineers.ai; helo=mail-wm1-x334.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

cm.push and cm.pop read sp through dest_gpr(). When the effective XLEN
is 32 on qemu-system-riscv64 (an RV32 CPU, or U-mode with UXL = 32),
that returns a fresh temporary and TCG aborts with "temp_load: code
should not be reached" (gitlab issue 3979). Patch 1 fixes it, and
patch 2 adds a TCG system test.

Patch 1 applies to master on its own. The test also needs Rishab
Pradeep's "target/riscv: apply pointer masking to Zcmp push/pop": the
sp written with XLEN = 32 is sign-extended, and without that patch the
next cm.pop uses the sign-extended address and faults.

Tested on qemu-system-riscv64 with an rv32 CPU and with UXL = 32 in
U-mode. Master aborts in both cases. With this series and Rishab's
patch, the test passes and the rv32 run gives the same registers as
Spike. RV64 results do not change.

Based-on: <20261219044336.30784-1-rishab@rispop.dev>

BilalAli10x (2):
  target/riscv: read sp with get_gpr() in cm.push and cm.pop
  tests/tcg/riscv64: test Zcmp push and pop in U-mode with UXL = 32

 target/riscv/tcg/insn_trans/trans_rvzce.c.inc |  10 +-
 tests/tcg/riscv64/system/meson.build          |   7 +
 tests/tcg/riscv64/test-zcmp-uxl32.S           | 132 ++++++++++++++++++
 3 files changed, 145 insertions(+), 4 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-zcmp-uxl32.S

-- 
2.43.7


