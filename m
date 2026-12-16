Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F456606A322
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=S3Oinu5d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xduPS-0008Go-Ud; Wed, 16 Dec 2026 14:11:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPQ-0008Fn-PA
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 14:11:29 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPO-0004p9-Iw
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 14:11:28 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b4cd576f2aso20975987b3.0
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 11:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797448285; x=1798053085; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jfqfzhZdfin/QwnF94IkzFKzFwrG48qIY9qSoekljGs=;
 b=S3Oinu5dfJCFBCZjWvG1Z8dd+gHo/RCvTQFbXb/y5BiVxRM+gyDb8pgjMre0tTPQgp
 W5Ohgjajwg+Ces+A4KXH3XcnBVmwfUuJ0MWLLUqHhLevrydMRJJw4/cUF1kRK4BbkMTH
 hJeCbq1iTuaEIw49G1dIKxcKFPCpQ65PKLzFrs5lrSdY1Er6XgmrLaBYqi8swYi61gwt
 h2I9ohIlh9J6hA+aO+LMPeMLq6X1m7VEjBhlLrR/q8rkAYfpxpmdjIC2tE5s3VbgCIoP
 C4s3nSNs0K3SbIHuPl8BPxAJzXb7SCfZsQHXTMN/O6V9J4KTH31QKTeYcXksEgWtYT5L
 eRHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448285; x=1798053085;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jfqfzhZdfin/QwnF94IkzFKzFwrG48qIY9qSoekljGs=;
 b=ot+3/jXX7qlebdToQwstl+ZkPs07iVyKAKgZvToliKiubL48J2y29fm4K5FsvrcVs8
 RVvey2Ww7up1ViG55C1T1NhzunhryEb0ShbOWXjam6+mnLkvJbLQQoCmjOCjG/ASjr3b
 elk+/cJzWbjDBYYtshq6/7JBQJ/tjt306iYzmrU/1DyYcJmSE5zpCXer8abssEDBal9m
 uJ3rCt6LBm7FZR1zrTTONqDyKNKxS6cFDbjLNi/jmvINVpu2Kx54bxgclQoWN1s2hzVY
 dyPvTRJfUWZ7RFGm/tGERihB8E4k/ifVUQfAjwZOq5SgcVqdeLgJwbV/CNLVoxrDttUy
 FjAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEjhkZjB3DPxIoh52+oiu4XffjdpQHM4IEU+0f4eMQH1tWchmGvnuFkX/BLxMDxF0RMilMpcNbYHnbk@nongnu.org
X-Gm-Message-State: AB4q+uHOzxFNNv16ZYzVGDyQpz/kYrQuKBucKuCF58SwJVZ4GnjVD6Oj
 +mNkGnejwbiUBaUI0eFF3X7UPSkkCOzVkWknhWeamkpUJdhz2C6rMnkOMRKijpDSoQ8=
X-Gm-Gg: AZFdTZfgK0cSh/MUcB0freL1Y3i7t0iLG6BBeSbr02vIREw9NYQkHVvst5TTQFFlC4/
 mBrx+jX8DS5Tf1nR19L6937dOtxBFrxf0oxIO0e3RyV41snPfA9iT/aRLw+e58oozO4aEy+t1te
 g2CmEyiXY1rxnZ8NEye2fDHLTQc9dsGCKyBLUYpujMAEW9nHLhybO9yLdUaUhDBrTOX2Rix6Dt/
 Q4JymgiEmiIRFYyiwqQ2ylptH0j1SN+bc3QksHxaTH5wo1wJ8Va0uXRKF6zrFsdknBBuS3vMAG5
 Th0M5Hede57k707gMji0Apl/Lzu/8+vho1hsKs8q6mBewzTbavnC8UWy9dbfGBZrDjYe4IO6tpE
 LwTy91vp8P9KdbpgmLVPTs32cwCQs+cFY+RJluK9kXhAu0XJl/TmPEjXOGu4fq1rIrT5FUta65D
 ukbQBHtbdsf15PnH/AYx1tBT8q+FTfIwHIVc6TZBwf/r6yOlyMAvGLmmfvkjkIXBPQjeWvJIMUj
 fsve5VyxOw5XQNdi3Ootvm80VW/N3TR9Q0HiApoU6TLNdqR2X52Ing+cvdRjPFV+bcBWDj0SmTr
 aDDLjPuQqoWGNhaP8prggc5Kpy4DA1Z5vFPdZ3Hwx+pX822O6Rg39ptdSdoUkiAj6qutG4tXWJ2
 bZpt7zSnj1bYknaRtUonxNwLO
X-Received: by 2002:a05:690c:c386:b0:8b1:43b7:e2e0 with SMTP id
 00721157ae682-8b7bf287218mr12091927b3.50.1797448284802; 
 Wed, 16 Dec 2026 11:11:24 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8430aaasm28291767b3.9.2026.12.16.11.11.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:11:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] hw/misc: Add Kendryte K230 sysctl-boot device
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Junze Cao <caojunze424@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <20261213-k230-sysctl-boot-v1-1-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
 <20261213-k230-sysctl-boot-v1-1-403581f08b1f@gmail.com>
Date: Wed, 16 Dec 2026 13:11:17 -0600
Message-Id: <179744827749.1512119.11805296654755257926.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1134.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 02:11:32 +0800, Junze Cao <caojunze424@gmail.com> wrote:
> diff --git a/hw/misc/k230_sysctl_boot.c b/hw/misc/k230_sysctl_boot.c
> new file mode 100644
> index 0000000000..22e2b24579
> --- /dev/null
> +++ b/hw/misc/k230_sysctl_boot.c
> @@ -0,0 +1,395 @@
> [ ... skip 67 lines ... ]
> +#define SYS_CTL_INT01_MASK     UINT32_C(0x00001fff)
> +#define SYS_CTL_INT2_MASK      UINT32_C(0x0000001b)
> +#define SYS_CTL_INT2_CLR_SHIFT 8
> +
> +REG32(CPU0_HART_RSTVEC, 0x100)
> +REG32(CPU1_HART_RSTVEC, 0x104)

Are these registers set/used anywhere? I don't see qemu setting the
resetvector, for example.

Does sw running on the board use the clk registers?

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

