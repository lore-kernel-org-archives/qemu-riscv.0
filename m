Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEFB606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 09:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0P+vfSJr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xh1Dz-0004rr-5D; Fri, 25 Dec 2026 04:04:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1Dx-0004qz-Dq
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 04:04:29 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xh1Dv-0000nO-Ti
 for qemu-riscv@nongnu.org; Fri, 25 Dec 2026 04:04:29 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f5a104417eso30039575ad.0
 for <qemu-riscv@nongnu.org>; Fri, 25 Dec 2026 01:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798189466; x=1798794266; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6c7nwJaSXaLzdaCHSar91Ui3p40cZyEltqp8j+O/hjU=;
 b=0P+vfSJruO4XI0KnJJ55E6RZmhTAM2RThT06i9g5rMIXkWWLocVzHy6alJLaNjaWpX
 j6dYwZLFd4/J9yRwWVa4SLw5jy5nu5htgNPGriBjs/kX2mAz7i1zvfq//woBD4eqTgmI
 bL4trkPuFNl/CI2Ceh1ez+fwIW8Bz9Ljsg+1A8k2aley5Qkj0EBLQjR1WN2nqGL5N1yC
 abqJPkUCcBULbc6yb/TSZ23+M5MeSFI6wmDVi9nKNC7eA2KcTBFk+vxsZFSCxcYz2pv3
 lNCMWF5rVABqWJq0msnHJMf9GoJvpuVNHfY7MF2e4ajINEUpom0NdF6iTlhOoJ307GwX
 yKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798189466; x=1798794266;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6c7nwJaSXaLzdaCHSar91Ui3p40cZyEltqp8j+O/hjU=;
 b=B4RRvHlZg7rO2MYQYoVXjcnOTmNbAxJl8cznqFJYR4wf/KoeDiwj3hdX2UIomzuF8P
 lbdiw1eJZjXTMskzD8qdXpzd+2EDRLCgKpTE7dN5yfYE/Ag+2kg9Z6gvf1Fd3nQaD2U5
 tkeKmk6xjdly4GCmfo0RybFh6/vEp0JY9o9dlSWaX8sTrtIG0KKR7U3TSZY0xacS38Xv
 5Mp2CXZX0FN8XA0N56LTO86MC9kcRXQxvh/dQCHh9Vn3Eqbmom7Hi45UNUBAQOPLQ4fH
 joP0uSZEkgEypJqIr1SLKT+GheIZx2ORJVQ2qB4uJzq7s6oALsONaaaXNJzCp+cYtAmJ
 lsrg==
X-Forwarded-Encrypted: i=1;
 AL+hErHZBZgQgSA6FJpykkJOV9t5Zmvn2x21IUx39I9CLPsB2pENGE0qr8IT3eFXAt+t2bAkEpLVitN2+Qxm@nongnu.org
X-Gm-Message-State: AB4q+uFZELV7srjIuekj+jqXx8cpf0l9GPwo+9mmtpOEm1H2Lrk27wKj
 Sb6i22u8V0J3cfhGg2QQyCDEGc2M6MVr4dozvhQUcG3sxOYyH+o6Fl7t
X-Gm-Gg: AZFdTZc1Ca/QnwBrlxvf6yx7uPkWHnLeGv3lu/CbsMTTPxM2TTJg1qy5tJ2/K0bPGsj
 WB1BLA4Tm5/UTwosTQ7LtG/hZwBpgSiVGSoV2ietcxIQX11tV+LNC6FQdPBWpro8dIRGUlsoHng
 goqrotfhDpcV2bZBhPHABHTwlnkm/slI4q5ClXHcHm+bgGEVXMLGu9ummNO0BiUTSEyjvmH0wPU
 P5GaiX+23b0s+UL5QS7+Tm7u3hHDxF7eqbNw3j/sCdUVMomq6wtBQvZN0gpNnTqqxW8jO+m+b2n
 dmjcrcSzIUWL/D+i4Aqlk9zwIb3uAl4kYQbH5Mh2Tr3oRuvlDpqIoqZzYjVI/86++PtdItnNoqV
 rNjzdkbMBdSwL7+Za3kikysEQKnKckfBjvZwGHhjvadpQr+PdLDF7dPSRkfGqAHQQwX9fYTOH2w
 0NkXPPXuErUTkvRN9odzbRvQ8KaxVjgOEL6k/dv9vLqs0NgE9kPH1+l4LRg14uSFeIENDG83oYV
 zjfPNvak6vBAmGxezQ0ASFwnK7JFKxk5lLxBQDP5p4kH3CUflImxSixpX49InhWPBootf3IPOre
 B+wwSTxwGotiFkOr508NmV3kBW60UX86oeBv6vyf8g/LI5E=
X-Received: by 2002:a17:903:1a6b:b0:2f7:273a:1417 with SMTP id
 d9443c01a7336-2f772282093mr72696255ad.42.1798189466007; 
 Fri, 25 Dec 2026 01:04:26 -0800 (PST)
Received: from [127.0.1.1] ([14.19.20.83]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7323c9782sm104877205ad.57.2026.12.25.01.04.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 01:04:24 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Subject: [PATCH 0/4] tcg, target/riscv: Add gvec support for vector-scalar
 min/max
Date: Fri, 25 Dec 2026 17:04:14 +0800
Message-Id: <20261225-feat-vmin-vmax-gvec-v1-0-55a147ed3dd2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAI4xLmsC/x3MSwrDMAxF0a0EjStoDHY/WykdKI6caBC3SMEEQ
 vYetZMHZ/DuDsYqbPDsdlBuYvKpjv7SQZ6pTowyuiFcQ+pDiFiYVmyLVB/acGqc8THGG1NM95I
 I/PlVLrL9q6+3eyBjHJRqnn+thWxlheM4AeZ4FLd+AAAA
X-Change-ID: 20261225-feat-vmin-vmax-gvec-9d57ea568f6a
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798189459; l=2076;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=jRtuqGO1sF/103eXsXF4zHD1e+DMhOwTtb4DXD5Q5bk=;
 b=M/pfWvPuzy842akZBpsTpHi5LuIZzM8y05r6n5d5F84wttaGFNtKQyA75V3BiVsVyk1iTDuVM
 LjHBUHLlSxWANxtFnmdVQXpEL4oltRjtY+nRw365lstRKBeBKHNtgsF
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x632.google.com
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

This patch series adds gvec support for vector-scalar min/max operations.

Patch 1 moves the gvec min/max opcode lists to file scope so that
the vector-vector and vector-scalar forms of each operation can
share the same opcode list.

Patches 2 and 3 introduce signed and unsigned vector-scalar min and
max operations in gvec, respectively.

Patch 4 uses these operations to optimize the RVV instructions
vmin.vx, vminu.vx, vmax.vx and vmaxu.vx.

Some tests:

Host: AMD Ryzen AI 9 H 365 (x86_64)
Guest: riscv64-linux-user

Microbenchmark (vector-scalar min/max, VLEN=128/256)
VLEN  LMUL   vmin.vx  vminu.vx  vmax.vx  vmaxu.vx
--------------------------------------------------
 128   m1      1.31x     1.31x    1.29x     1.30x
 128   m2      1.48x     1.48x    1.47x     1.47x
 128   m4      1.77x     1.76x    1.78x     1.78x
 128   m8      2.27x     2.38x    2.27x     2.28x
 256   m1      1.49x     1.47x    1.49x     1.47x
 256   m2      1.76x     1.77x    1.79x     1.77x
 256   m4      2.24x     2.25x    2.28x     2.28x
 256   m8      1.94x     2.00x    1.93x     2.03x

Each entry represents the median speedup across SEW of
8, 16, 32 and 64 bits.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
WX Chen (4):
      tcg: move gvec min/max opcode lists to file scope
      tcg: introduce signed and unsigned vector-scalar min operations in gvec
      tcg: introduce signed and unsigned vector-scalar max operations in gvec
      target/riscv: use gvec for RVV vmin.vx, vminu.vx, vmax.vx and vmaxu.vx

 accel/tcg/tcg-runtime-gvec.c                |  34 +++++
 accel/tcg/tcg-runtime.h                     |  20 +++
 include/tcg/tcg-op-gvec-common.h            |   9 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc |   9 +-
 tcg/tcg-op-gvec.c                           | 192 +++++++++++++++++++++++++---
 5 files changed, 240 insertions(+), 24 deletions(-)
---
base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
change-id: 20261225-feat-vmin-vmax-gvec-9d57ea568f6a

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


