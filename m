Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50510606A320
	for <qemu-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 09:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqscbnzw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xgfSH-0008Jt-Cu; Thu, 24 Dec 2026 04:49:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSF-0008JI-7i
 for qemu-riscv@nongnu.org; Thu, 24 Dec 2026 04:49:47 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSC-0008DY-Qv
 for qemu-riscv@nongnu.org; Thu, 24 Dec 2026 04:49:46 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f47a869962so12140475ad.3
 for <qemu-riscv@nongnu.org>; Thu, 24 Dec 2026 01:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105783; x=1798710583; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Jgn2hvtd/3s0y1taPUztO+jNQoHAVZ4yX2/u3MTEecw=;
 b=zqscbnzwLGSKVJbs1uDSAQ/VIPrTG5IEr95WfmTipRN2V8grIgG3/5Htx3VGELhJpB
 za9TDBLHDfUhdHKtTWGorZuMrPTsmR1X+7e0RPTLvc680lh//Ao6e2OPj+97PJtKzY5Y
 0pGOsX67/xLGQd+jVDjsw+6boU7IFFn+akcgmUkPy+MwhNN2mAoNDxzwjfCVbQEiojPN
 jKSX8pJpgsKd5WRVyynxeI0jXjZhSRK+z8ua1dm5VPzHEKWNGTxo6u3r5T1MCO2fMpk1
 u4chhYfMKUYf85iP+xWsfvpgdFIDNrdlbDLB8lG37m76mz/ezCy2Un3TQ1RNM24L6YuB
 X/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105783; x=1798710583;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Jgn2hvtd/3s0y1taPUztO+jNQoHAVZ4yX2/u3MTEecw=;
 b=BYLP4rVmxxFw581MgcQQXYLzrb6dTuhcqRzmEv/cKUjxeEiNcpKEia6l5ZrSQcCCZe
 bqwpU/MOvmlql/0uuj0NiRFfTJh/8ak/tOq/VGpuE4483dDsKMl0gMbsVXZENC0NZQIx
 ga6WXkT0pYehjJ2/jWRf8vqzz5hAhSG3nks1Q3Esrfy8c+gREr2z/jEHa+9RmNSdval/
 Dx+HuvekyCmSeSY19fGMF4r7Tkc58FbJXPAMyP3xsARbhzdGwuvlWkiLNEoMzaC03UNm
 E2yt9EgQdQ6XJbzi16wgn/wiDdPH402KuuDVsVBwM7T3jAVByOU8wf0gXnWwd/Zz1jH4
 OPPg==
X-Forwarded-Encrypted: i=1;
 AL+hErEeaU5GkMpNq6nuYgIeige2b2FsDZ1HRwM0pFnhGXFP8zis+mFAfz2bYxFYo3WXdUfpyrb4I2qw7CCB@nongnu.org
X-Gm-Message-State: AB4q+uHh5DNAJWLcZuhVlWVfqrpA+5+7baExT7WqphBn1U6elOZJ7mTK
 E0EkA+jwPwl8NP0mpQetR9hr5O9qIL/gjHgFKOgyPCGVRKnoTa3aRItw
X-Gm-Gg: AZFdTZdCyU1Ysm50Ikz8Hzlodx3ABqXDkwgDwXBhpXjQ/0+ZtHE6bMTB2xvi4zLnc7C
 +ZoHUhGu7oLDIbiWIZ/+G7w27vPEpjKpRSGdqwKYDh6PLR9Aqrtb+OLCoeTpMWRMjkn32bJPx5V
 aH/UshtULfK6+7tvu1n25B1DVsLweFq10rsv4i0UShd0o+J6d0UEZtbmXvGSNhlBD5ac6ECLhEs
 UDI/GTiPox84HXO6zvfUBLv8iKI5uSwvH/sSjcbNCcTyDI+2awM5nqPmvoB3YFs4r8iKrdvFxWo
 tkAXSU52aSr1jvRM4IFlfgjdXeKx9HCJj1zAQcR71zYlU8dCgOlkUFZialBCsJkS5Q2TheaBP9J
 UyznjwUeXyX+jMDY6QI1rlXlJ81GznD9ACc4ufw8HzWiPSjjc6OYy/pJJAmeWtUDJ5CKyO4Vb7o
 MQjVoXeMcjTuXoIl2r2O0KgxLDOtO0Cj4sjAyMeydQodu5hFT5vvqI/W/kp4xtOdTnYKrcs5D38
 3YMF6iK5pSTROl3S7SAbDmRTt7cXPXYyf1mHLeFLz5Zk7YezfXTEFYyUY+FKQkpST4htnSpKEMF
 XSyKtBuoSFRLUOiV7p1H6vZWVSUjzwfLQrcjCbG807U6bokxjg==
X-Received: by 2002:a17:902:e84b:b0:2f7:6094:2dbb with SMTP id
 d9443c01a7336-2f7722e6b46mr79847055ad.19.1798105782661; 
 Thu, 24 Dec 2026 01:49:42 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a1a0120sm113122085ad.2.2026.12.24.01.49.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:49:42 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Subject: [PATCH v2 0/5] target/riscv: Fix memory ordering for Ztso and Zalasr
Date: Thu, 24 Dec 2026 17:49:24 +0800
Message-Id: <20261224-fix-riscv-memory-ordering-20261211-v2-0-f0d2318dd7fa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKTqLGsC/42OzQ6CMBAGX4X07Bq2goIn38Nw6M8CTSw1W9JoC
 O9uIXr3OMnsfLuISOwoimuxCKbkogtTBnkohBnVNBA4m1nIUp5RYgO9ewG7aBJ48oHfENjmxDT
 AV0Fo5Kluelu1lVYih55M+WofuXeZtYoEmtVkxi3tVZyJN3F0cc7J/ZmEm/7bbf/ZTQgl9FhRj
 RdpUevb4JV7HE3wolvX9QM6ALeo7QAAAA==
X-Change-ID: 20261218-fix-riscv-memory-ordering-20261211-82358fd494ba
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Tao Tang <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798105776; l=3558;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=9+HT1pT3JDX9mBGdcz+G9QwJEQJC2mlXMT7TDi4eU+w=;
 b=+usJmDFrWUKYGwF1y3mQf2vPTOcksairaBtJj2UmWUcnon/T2ffoHKNJNy8Qw20Q8g3S0GNKM
 f7WLOhvxUK9AQTC0BDb9G21QTMGLfJ/veQjo2O+v2b2lw+jAmq6aKnN
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x633.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

This patch series fixes several memory ordering issues in the
implementation of the Ztso and Zalasr extensions.

Some of these fixes were previously submitted and reviewed as
standalone patches, which made it harder to review the changes
as a whole.

This series brings these fixes together and adds corresponding
TCG regression tests.

Previous standalone patches:
Ztso (floating-point, v1):
https://lore.kernel.org/qemu-devel/20261205-fix-rvtso-float-ldst-v1-1-732e67e99e9b@gmail.com/

Ztso (vector, v2):
https://lore.kernel.org/qemu-devel/20261125-fix-rvtso-vector-stride-v2-1-4aa58066e0b3@gmail.com/

Zalasr (v1):
https://lore.kernel.org/qemu-devel/20261205-fix-zalasr-mo-v1-1-3b005187e35d@gmail.com/

The two Ztso patches remain unchanged. The standalone Zalasr patch
used full memory barriers before and after .aqrl loads. In this
series, these barriers are relaxed to enforce only the ordering
required by Zalasr.

For background on the fixes, please refer to the previous patches
and discussions linked above.

Here, I would like to focus on some of the issues I encountered
while developing the tests.

For Ztso, the MP (Message Passing) litmus test checks W->W and
R->R ordering, while the LB (Load Buffering) litmus test checks
R->W ordering.

For Zalasr, the MP litmus test checks R->R ordering, while the
SB (Store Buffering) litmus test checks W->R ordering.

The forbidden outcomes were observed in both MP and SB on the
unpatched QEMU. However, I could not observe the forbidden outcome
in LB, even after increasing the number of iterations to 20000000.

After some investigation, it appears that although weakly ordered
architectures may allow such reordering, their microarchitectural
implementations do not necessarily exhibit this behavior.Some experiments[1] 
also showed that the LB outcome was not observed on most of the AArch64
systems tested. This is consistent with my observations.

I have kept the LB test to cover the R->W ordering required by
Ztso. Please let me know if you think it should be removed.

[1] https://diy.inria.fr/aarch64/tests.html

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
Changes in v2:
- Mention commit 1f19e0dea11b in patch 3.
- Add Fixes tags to patches 1-3.
- No code changes.
- Link to v1: https://lore.kernel.org/qemu-devel/20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com

---
WX Chen (5):
      target/riscv: add RVTSO memory ordering for floating-point memory accesses
      target/riscv: add RVTSO memory ordering for vector memory accesses
      target/riscv: fix release ordering in Zalasr gen_load_acquire
      tests/tcg/riscv64: test Ztso with FP and whole-register RVV accesses
      tests/tcg/riscv64: test Zalasr load release ordering

 target/riscv/tcg/insn_trans/trans_rvd.c.inc      |   9 +
 target/riscv/tcg/insn_trans/trans_rvf.c.inc      |  10 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc      |  56 +++++-
 target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc |  10 +-
 target/riscv/tcg/insn_trans/trans_rvzfh.c.inc    |   8 +
 tests/tcg/riscv64/meson.build                    |  24 +++
 tests/tcg/riscv64/test-zalasr.c                  | 150 ++++++++++++++++
 tests/tcg/riscv64/test-ztso.c                    | 216 +++++++++++++++++++++++
 8 files changed, 474 insertions(+), 9 deletions(-)
---
base-commit: fed0d8d56bfb507efe66c757cd0b8e41dac3e61f
change-id: 20261218-fix-riscv-memory-ordering-20261211-82358fd494ba

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


