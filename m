Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E097606A31D
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 21:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=k7Pjt/nK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdZqO-0006mP-TT; Tue, 15 Dec 2026 16:13:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdZqI-0006lu-I9
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 16:13:51 -0500
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdZqG-0005Zt-4v
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 16:13:50 -0500
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-93f20b304c0so92279385a.3
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 13:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797369225; x=1797974025; darn=nongnu.org;
 h=in-reply-to:references:cc:subject:from:to:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pb4BQ/OZnPkNMFBrgSniMrQ8Ty3Jd5NObFz5lm+TA5U=;
 b=k7Pjt/nKByT5g0yaozbB/AuuFJduDpacTp6J0e3B9C7ZTTj7NPJgj9yatRFB/0Wn1I
 XOcmgAlw8wopKZyQBeSrx9Fn3SL2cXZN+K+7udqZoMa5k9oKrwRdHmX6tNsskb8pI0kc
 M0AcuY+xZLoUZA9WjDm9XmUCYtZ2bwb6mY0kF3erBO9Dl1F1Y52SdFgp0aai8Q4aHz7o
 GJz6sRB+wwOGpi76ahovn1t+7zjpH3E3ksLbep9Wq1b8hIeYGZLZp55NZq19WWE10cAN
 bCYAyWTdQP0Oqy5JLTO0lgaFBNqwT3JWJUOh1ytvVQr0yhYRtY/45G92T894q3n0Uvv2
 gLbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797369225; x=1797974025;
 h=in-reply-to:references:cc:subject:from:to:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pb4BQ/OZnPkNMFBrgSniMrQ8Ty3Jd5NObFz5lm+TA5U=;
 b=nBEMfCCHLS25PbI+xEAXmeFne9/SNQ0Xnfqe93gFCUQNDVTHo9IdJnzVd2qBQA6L8R
 ruSSOPR2NDvmyeb1FTPbMgT+BZsDZaWscvOWyq/3zsVGsmBLxpjB9Mn8WAw9jQAhRzHm
 fXk1TmuMVlBYDfXzvY/mQvDBAmFe68tMiUuDUPNHk+MOqXStY5QHx6I2V+wZK0rpyojt
 1kgUWIlTaqvnCw/BFL+PIz36vcCiEKoPEqlX3OWamw93Xptg2NAGBAhSuvb1H3fITrw/
 3ghmizMAHDHEknem+/ZkNcLRlamFfvIcxt/5qZTgkDAMpg93R4RSOAFXSkiTMRGIr5ME
 xnug==
X-Forwarded-Encrypted: i=1;
 AL+hErGSNPg9MHOB9yxY/bvZVE578KUFFjKzdOMB9HUrMzQ9RJ3fHToD5q7dZJKaVKOCqcSBCU5aHBZbOU35@nongnu.org
X-Gm-Message-State: AB4q+uHnulhJXjFh2uI8ujvWJrVyEKshuAvLRsz1rSyx+z5h3LDBWsxe
 CF7qCmpklBgFrPpWhi7GVVCkslPVnVKGFBx9ZxrIPgOs/VFPtj1kHfeulM5c+2k+AhQ=
X-Gm-Gg: AZFdTZfJWQufwMaeSLZO69HVO1e9QkIcBViDh8+qsPxq1kmU4EL2C3ITSXBTm9VbxWs
 f+KAq6UondYTbY9HBLGJjC/S0VLLttoFz6/pOMllZrWY2McOIcY4Vj01jTQ/kTYXiuo902K3Sr0
 W2zMFCQbTfNmd4rEquZQFLp3jW6ZXs4wnNGrJwlnYx0uMvRAIr8dTK198GJxNddpffrQD4h2szj
 1dSifz5jjmCbiGCzCZqoZYeEpRYtCV0PIwKAEe/6kx6CqOXff4xCNCS1qKw7n+UyQkzIlaPEl4F
 WFf/aU0lOMNbtlV2+ezBM/TochMme3FpXsHeDxOGWqNEPRmDtvk2UqX0cUI1b2xXbgMKFHCjHtP
 O1PqDkNYSNvkgsofIaPtytKjbFUWa0bskNWil+qYgkfB1JtOgqHM4Kmeu6hFszhQi0AKhIsj/fH
 o7DuFRXSjhleVS05eWq6DSPkxWbf9PxFoSr/JxuUsuGsKPVy/IzFrO8wpRS+PWi1mVkdHRbWE8Y
 BsYnwxX4+LJVCh3FopJjBlCRmgKfQIbpnob1PossGShy04mDXUt4o/bgl+C7DiKz4dBMNUv3nrh
 XbWflBGUKAnoDBWI0wRv1Ku7wXY046gBhlmMxUHGAth06z+MbFoweQwTeKTNACrl
X-Received: by 2002:a05:620a:400c:b0:93e:746e:235c with SMTP id
 af79cd13be357-94d485aafffmr87534585a.15.1797369225056; 
 Tue, 15 Dec 2026 13:13:45 -0800 (PST)
Received: from localhost ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3f5a6ac2sm34512085a.42.2026.12.15.13.13.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 13:13:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 16:13:42 -0500
Message-Id: <DNLM7PVKBLN2.IHF1N7HQZJB2@baylibre.com>
To: "Richard Henderson" <richard.henderson@linaro.org>, "Trevor Gamblin"
 <tgamblin@baylibre.com>, <qemu-devel@nongnu.org>
From: "Trevor Gamblin" <tgamblin@baylibre.com>
Subject: Re: [PATCH v3 1/3] target/riscv: return leaf size from
 get_physical_address()
Cc: "Palmer Dabbelt" <palmer@dabbelt.com>, "Alistair Francis"
 <alistair.francis@wdc.com>, "Weiwei Li" <liwei1518@gmail.com>, "Daniel
 Henrique Barboza" <daniel.barboza@oss.qualcomm.com>, "Liu Zhiwei"
 <zhiwei_liu@linux.alibaba.com>, "Chao Liu" <chao.liu@processmission.com>,
 <qemu-riscv@nongnu.org>, "Wang Yechao" <wang.yechao255@zte.com.cn>,
 <qemu-riscv-bounces+qemu-riscv=archiver.kernel.org@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
 <20261211-riscv_tlb_page_flush-v3-1-1b9a6475d9ad@baylibre.com>
 <6d2bc255-141a-48d0-8922-769d66f90d3a@linaro.org>
 <14971519-becb-4dbe-b6c6-cd69abe67fe8@linaro.org>
In-Reply-To: <14971519-becb-4dbe-b6c6-cd69abe67fe8@linaro.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=tgamblin@baylibre.com; helo=mail-qk1-x72b.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 6:59 PM EST, Richard Henderson wrote:
> On 12/12/26 10:17, Richard Henderson wrote:
>> On 12/12/26 06:05, Trevor Gamblin wrote:
>>> The RISC-V TLB fill always passes a page size of TARGET_PAGE_SIZE or
>>> smaller to tlb_set_page(), even for superpages and Svnapot pages. This
>>> means that large pages aren't properly tracked by cputlb. If sfence.vma
>>> with rs1 flushed a single page, stale entries would remain because
>>> cputlb doesn't know the real leaf size. Do the following to fix this:
>>=20
>> Please convert riscv_cpu_tlb_fill to riscv_cpu_tlb_fill_align, which=20
>> fills in a CPUTLBEntryFull, which contains the lg_page_size.
>>=20
>> You can then pass down the CPUTLBEntryFull pointer to subroutines,=20
>> rather than multiple pieces (&physical, &prot, &lg_page_size, etc).
> FYI, I did a bare conversion without logic changes here:
>
> https://lore.kernel.org/qemu-devel/20261211234202.2345016-42-richard.hend=
erson@linaro.org/
>
> as part of removing both TCGCPUOps.tlb_fill and tlb_set_page.

Thanks! Working on the change now, then the usual round of testing.

Trevor
>
>
> r~



