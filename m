Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A94606A321
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=DhiIlrJG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xduPU-0008ID-N6; Wed, 16 Dec 2026 14:11:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPS-0008GI-19
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 14:11:30 -0500
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPO-0004pH-Qe
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 14:11:29 -0500
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b4efdc8c20so19871627b3.1
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 11:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797448285; x=1798053085; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XRfT3BMqTg3O4dqp2K9sllC5W4YFPF9x6I0r/6cOu7I=;
 b=DhiIlrJG0MzligFv2voN5M3JtwSuP/w4TKD1I53p+3kL8m4EP8u0m7din5IoFhyUHN
 2fYsj2p43VZt/jE6b0gQL9e2oDkiacYfNxmwOXHqDkjmQsjVDYVrJ5sV692z8hkiCMeN
 t7jaKainp+tKZUIYh93997U+huoVL0GMznu1ZX/UCioH+6fw114DzdSPWalEqXX4fle2
 GcdbAYyDm3Nno30vqwvfr7ZpA6+1ccvZ1dd5/nhyWReT7KmaGxuOIlFMDkgiDED81t0P
 5KAm2jez0HGwl2LNyxEIU87UuKOGvAx+b4FRBUS0vxoW37lNDJA4jM+ndahHDxKChkDh
 rt2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448285; x=1798053085;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XRfT3BMqTg3O4dqp2K9sllC5W4YFPF9x6I0r/6cOu7I=;
 b=s2ktzj432T4tzYxdfuBWzMyC7a0OEsoRtbI7aSzKcrrep7Gsb9uihprqGmR+u54q1T
 Nv+8z/D9l0wmUNwNLU8ph2uXPWy+bHbywK5FSURVihZi4dWwtdLSD2oo3dQ0yN1BEc5J
 sQltbRUofN7/+6ZMrbcsowbHuGGlNU7huFPUjvrMxfJQ71hk4f2MM64BgyCuCW/Oy76y
 +o4xbJKaFAB9toiocYZUBXMyCcpqF87TH1/PRlAyscPIQJm63uMdm67Wr35jBMF52GxJ
 kRdWNgicAx6GBSlIYp1N9vn6qiWZO+JF13SiKTLYTyNyPdhLoqLzYG7WXPEKOby48+zr
 Kz/w==
X-Forwarded-Encrypted: i=1;
 AL+hErG/NzVuCrRLTrlCCU7gsGrNIAW7AskU2jd8NP0vx1s6AuYAiZX5Ekwt6zCRkOtUEI42jCJSqaNF9yxE@nongnu.org
X-Gm-Message-State: AB4q+uEgTXrXobyIYg6x5ST5cDkVO7OHurgm0GGGg39XyvVOb5x423vA
 53CtHV3iGTQ8oW96fyHcHfVsGhAMbCySrhuJKtMy/EIdbMUw2n+lLktTZc8jaouTINA=
X-Gm-Gg: AZFdTZdJniEzZcKx2M8ms7jPJ+UVd/+84lwKR7PUKnm7geespIM0FojGxYnlCfPd97g
 rk5c2YZZynU+qRvnhKc2WPqsVv5PqTxwMbaJl5WMOb7oosemjqqow/xoLa0THUAD7JZel170LSD
 ivnboc15CslrQ++kfnsorEFf6q1Qoqj2EQM12bb8K6oYxaiRmmi1CFuti5ff6bwaEA8/ifLiFa0
 LqkWlXfCpHmDLS2YBLds6uDUkSKp+nCJ1BhEWlYcNO8vvMFrJwtXlSqG+iiZLSPkOv7Ytj+E+NF
 166j2FBeVTMID6XKQ/06wTv9QbdEcvmd0MGj7W2EUIahmB0FJpHaI/i9O3tTzVDrjT3ycQ/tdBQ
 /pIMtOpq1c1GyRpusAY+Lei+cEFKt8TTES9vJVn6Li9Vks+SzuBLvw12kAJhMekG5QLCqELap/r
 q8VSqlvUPcB6eXoqV2cr3Ck/j27zP9f45nMfSH03iawNK1aV0zseaaBFXp7eG+WaQXYX8w/FIkE
 GUBgj48bdrJ5zyOP3ZYsoL4NNYhhZM1Q0Wd3+wuXNbQvPcW7Np2rHMB6NwjhBZm2yhBodyRic33
 lZue5l2wrS3xkD4h1LPscYA0pFVSYKiYyDyRFV7gngALdEZH6pNdd/67oVMPoW0R4N40nVEWTsg
 NdnSXIFZUQgjkYLq5C+eGBQP6
X-Received: by 2002:a05:690c:e141:b0:8b5:6e9:2183 with SMTP id
 00721157ae682-8b7bedc68f0mr10887137b3.7.1797448285600; 
 Wed, 16 Dec 2026 11:11:25 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8430aaasm28291767b3.9.2026.12.16.11.11.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:11:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] hw/riscv: Add K230 sysctl-boot to k230 board with
 four boot modes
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
In-Reply-To: <20261213-k230-sysctl-boot-v1-2-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
 <20261213-k230-sysctl-boot-v1-2-403581f08b1f@gmail.com>
Date: Wed, 16 Dec 2026 13:11:17 -0600
Message-Id: <179744827749.1512119.17530273141193679221.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112d.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Sun, 13 Dec 2026 02:11:33 +0800, Junze Cao <caojunze424@gmail.com> wrote:
> diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
> index 1e4ca38579..1fd7d3e951 100644
> --- a/hw/riscv/k230.c
> +++ b/hw/riscv/k230.c
> @@ -313,8 +325,8 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
>      create_unimplemented_device("rmu", memmap[K230_DEV_RMU].base,
>                                  memmap[K230_DEV_RMU].size);
>  
> -    create_unimplemented_device("boot", memmap[K230_DEV_BOOT].base,
> -                                memmap[K230_DEV_BOOT].size);
> +    create_unimplemented_device("pll", memmap[K230_DEV_BOOT].base,
> +                                K230_SYSCTL_BOOT_REG_OFFSET);

Would having 2 separate memory regions make more sense here? Having something named
pll at a memory region named BOOT looks weird.

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

