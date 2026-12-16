Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3FA606A320
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=R1WXZUUI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xduPX-0008MP-Bt; Wed, 16 Dec 2026 14:11:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPT-0008HS-CV
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 14:11:31 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPQ-0004pa-Dz
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 14:11:31 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b7bec38038so12166237b3.3
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 11:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797448287; x=1798053087; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=e0Kz9mDo6n7wyJo+sV9+vW1qxhO6SLQFsBfDvTdsC4A=;
 b=R1WXZUUI1tSkR8OVC/+Ts+NHCYWR+/dF7gREjlHjMiA/wnAUebw3DFQtY+oTx3+ymk
 AK08oS4NM0buCoBMSkXj83fbHqVg/QATxqyW0KmR/TpBwW1TyhDOubhZ3+rs8s2GSxaX
 uoKr0xtBxnjXQF0FP8a5keBYOI1Aq/jDnh7o4oGP/WR2l9lYDFQj/TzaA3bfQixt30Cl
 /JOE9VZT15x94CJiIPHEvuP+v2utdbQ89Ma9thzwE4MEd+k/GTRHAP81CqR0DD4SjW+N
 6TvnWq3lo79KX2CDv1B/A5G/Wh8HOk3HS/2hDzzHmkZWx6C8F6nHeP1AisM/m4YM5qoT
 HRGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448287; x=1798053087;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e0Kz9mDo6n7wyJo+sV9+vW1qxhO6SLQFsBfDvTdsC4A=;
 b=briQMkNJT+juO8xKSXDC5Utt0r4ZY1qxSqCimnVyYZib/uGwKB0/2rTHM2aLFg2W8/
 /xNp6mVKUhnAo+7P9JHhqjnE4RY/uXoT53R5z65SAZbN9i0rACmwA6mIWWj/zJHeiuxM
 WijmbYfFQuQ6t/oRis+1oC68an4gSwLCw5SsdJncRPrV8orxlH9eU7TZDqO1XTWbQSqs
 aA68WiwqiRpR0eUeoEqJLj+rH3NoUK/IujKkctHNJnZYhHZ1DXi3K52CbuxiSR7NqKrw
 Th3hDyAKU6h7rmz9ofTTOury+unDCLdODuEZMeFSRa820HRSc8BK9hcHXzFR5xl7gmkf
 8EGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG5H6Lh+vQHIJyofgrUIZ9iwDRnvd1MoYtRsO5KA+Ymp/4bJtPWMH2hYOIGURWw0VPvqAVaiIl6sMe1@nongnu.org
X-Gm-Message-State: AB4q+uGSTSNmouO1u6O0mqawhSm4FsEcc/K8G1UpOVtv7d08u4bbVCYG
 GLSxCeMopilkjR5YidHtEbw3Mi4M6BOiWZ+05ycS58H5bRxoaeeARSYts0codm6qijk=
X-Gm-Gg: AZFdTZfFcLQCSCjwsOpM85qXsmu5bd8UGI7FLwSYbiZCiX1abgT3prX4HPGR9y8QxL4
 PJ6/8u2WZAb6/3P0tg1VDZPs4T8ZBrGpr+NArEOHqdKZuxIm3NXAo7eVX+v6nv5j+qRAm549aH2
 LHwTDZ69UcyOA0zXyfrtAT2xZOvVKXsk3yCZqtIE9MO6TOanTwPs1anpdm856jSi7QM7/U56M5e
 8VNIrK5MNXdajjThqhTe2ljrsi+3aDKoMzvyf7am3LL0K60t151br4OfL4TjaJ+uWQbz2e5l77b
 a/dcHBYam6CPFG4gQNUk3YaCQ8I0FZnJ/RITKKpInXc4QNv5D1ccP8QFGMmgo+84jf1sklty20I
 wlyPdq8BiYJeBqrZKOSrn+BotogKZ5YixEac1DB8cnwMqneBNG0rFCIYAAe0HmZUrLJX4cGCRbU
 Sp8wAOVf+D+iEoKw7X5O3fQCiJ2Rk8RzKBWohcLrX9LbkIvUVNUzDbOCGYbB6Kt6gzwU1oW91Z6
 AjcNQkRarg0oPbADvIjJIVb9OUyCCiG8OdJT3GAKX0wwF7aq78DlkF2laaC6DeBT0PsJBRdxzlI
 mOiCw9FhdPngd/U7Ip4hJKV3cU0+pBSggEWfsB6/fJD3RYNBqfF97hwb1ByoSpv1+GnWI6SEfNZ
 atviRJtuAz8o2CSLgswymO5kBHsKgAUwlPsIVis8N3djIkw==
X-Received: by 2002:a05:690c:39d:b0:8b1:8738:bd32 with SMTP id
 00721157ae682-8b7bedb27cdmr14142297b3.4.1797448287247; 
 Wed, 16 Dec 2026 11:11:27 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8430aaasm28291767b3.9.2026.12.16.11.11.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:11:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/4] hw/riscv/k230: Adjust minimum and maximum RAM size
 limits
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
In-Reply-To: <20261213-k230-sysctl-boot-v1-4-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
 <20261213-k230-sysctl-boot-v1-4-403581f08b1f@gmail.com>
Date: Wed, 16 Dec 2026 13:11:17 -0600
Message-Id: <179744827751.1512119.3068494066021862703.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1131.google.com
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 02:11:35 +0800, Junze Cao <caojunze424@gmail.com> wrote:
> Align the K230 RAM size limits with the K230 TRM 128 MiB minimum,
> 2 GiB maximum and distinguish the minimum requirement between the two
> boot modes:
> 
> - Firmware boot: 128 MiB to 2 GiB.
> - Direct boot: 256 MiB to 2 GiB, because OpenSBI, the kernel, and the
>   DTB are loaded at fixed addresses 0x08000000..0x0a000000. Keeping
>   the minimum at 128 MiB would exceed the available RAM.

Do you really want to support 128MB boot? Are there systems that ship with
that much memory? Is anyone gonna use this machine with such a small number.

Seems simpler to me to just set the minimum to 256MB and remove a bunch of
code from here.

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

