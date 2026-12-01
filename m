Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F820606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 15:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=dP4dwtxG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYPRY-0003aC-Vo; Tue, 01 Dec 2026 10:06:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xYPRW-0003ZX-Jq
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 10:06:54 -0500
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xYPRU-0000PV-M6
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 10:06:54 -0500
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-67da62357acso1906257d50.0
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 07:06:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796137611; cv=none;
 d=google.com; s=arc-20260327;
 b=R34yM79jrIxRXhs4BNyi61c9H25WtarUidZ3ADeRmAHZIoXyukCuOmK1DSb6sX0CRA
 U605QyM3ik6LKxBZ7xKVNC7TNKxPygdLL6R8PSlmfPxu4KxBFi1wpIegsZR7C9h9gBI2
 1JzAlriQJmFwb1Q/Hg9tHKAN1mpe69LpM7YsyKcD5YRXaYcXivcQi6CW2T13SOLkOMSP
 j/71t+SfcyDNHmXd6DgHRKhxL/noveBoaCWoYbRjYuiZHpRthqKJhKWYn1WlfCoToVMc
 zomCyegNQA1NWJPHgrBq1jHbt66mwmUc/Uz+QsWn713MXR+Ui4hRoceSHLCPTyIgt+PS
 Py1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=PHaFqV2OkVc4a46D/1irTU80tkQNKJrUddsG2SE9Zxc=;
 fh=ZLQGGRGudaySXv4wBsMXZ2VQ+b7RO/Cv2jYpqHiJJUo=;
 b=P8tTGZB3dQTiHUxehz0bC4Ki/j2EALRGRrI0WBlNkNjV9lOMvk7xxMAVstTlSW0sNP
 HiQ7owy+fdpboKOPQhFdj6Ars+V2g7vrvLDCyymRBuAGLDWs5Fzq8J6i+tpz0UOrI8mJ
 adx88QT5zevDfnoVwOqTuJMWpK75xebvVjBWp1vRmmeYbAjv1Sd+xsyAalHtPiuR9iVO
 W1Fr6s5p2ZVj4k5o+SzbwozTaKmBuR6xhIZwzSEp4ejyaaVvv6ENoo0qMYnyb0xpMfsD
 xJGyfIPDMKd3qJaiEpW6CaIHnivb7F/wgaRgWcMEvV6F59f6OJOjUvxWPaX4x8YUqRDp
 9RkA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796137611; x=1796742411; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PHaFqV2OkVc4a46D/1irTU80tkQNKJrUddsG2SE9Zxc=;
 b=dP4dwtxGLLmAZYiQ/hxueMqXQWx/cXoLHkCG3cI6g8jKAXSvjfJYP7l3qE/vyxOJqD
 NG/ETQuh+kDBM97nKQSlsgYwxZJHWp2AWwmESmoFXJfTAQ/UpJo1lb7B1cUScOnkmqUm
 i2fdv4GGWpDDNWyR43xaiFMa1zqIfYf5hcCt+MnJftsk23EWeT+1q2hJmiBLSB5jbVHQ
 lhXhMzshrCEwstFrW7VEE5sVaATDul66pZfLpQuJkkDcnsn6uIvaGr30WJcnfmKIkAHr
 XUoGAjeOH812py4NHwijnUn8dprq7fIoQb6/OXPIng7GV1CrhDDbwnjRPoUSxEmi2RVD
 C1ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137611; x=1796742411;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PHaFqV2OkVc4a46D/1irTU80tkQNKJrUddsG2SE9Zxc=;
 b=hTQ1exE+0F9SZFEaXEqrKPFWgLDAWIZkOKKrGdiP3FGkpQPXbkc88NQoKlTJ3//HOg
 QnpcQl8haE+14IIOvpVVyXnpTwPC76gJDrdqER9rnOrEdeMevoVLwuCJx8w1qGsb6YJw
 5zseEtyF5RjBgM+6o3MgjsriJa3P+ztykmsAs2SU628BQNgV4PR43+WU/GfHYWm3rqqr
 PCTpcZzCI7bm71hZQzFrDIjk+u+pfLeej0ShiCr4Lw43hZ5775tEUTX+8HuRP1U6voPu
 o31zTiN6aq0R0cXS7p/vJ9BSRYhr6TkQgU3UE/HYaGFltWLJaX7++3pJ2i1Epxkpl2TQ
 OEiw==
X-Forwarded-Encrypted: i=1;
 AL+hErG5yyfKHL4OYQ40oBVWjCtq5vj/LLM2Y3bWRp+pkUBksxoHG8+eXclSx4NrDpOAe3XqSMYVI1/6m7in@nongnu.org
X-Gm-Message-State: APuU4Z9a7I1uK1VxDBk21ZDS1+krKujfqT2oZGbSLWEOkUHHI0Z9JcV3
 7dMFS+COjUduUDb0yOiyiW5TpwcAMOx6NInSTF8d+2BtttiDWXIuvdh3WN2pFc96T4x7Txd0gsW
 QBlixvwgdEiP3hfxgqS6YH6IqCBNr+mDUod9FkXzjow==
X-Gm-Gg: AZFdTZfKkb1KGGKk/QbUKCDHc6tKs/UE+gx0U+mwofNND690Ke0BwTpSRwCDmIsnb6O
 A5PMkKtEIRVRwhCHMY8C5jlt60GJXlSniagjutxwlupdqPTR9M+nw34hpca2Ull3rWQSW97uGvp
 MsWIFvz5gL2s+69WiN95hj7vU4VBC3hHgJcSs0wCCmwSsc6LourR3y/gpTfP48xbUlXu7WPmh0b
 FZMytgLoUl0ra+Qr+ZQrFwDzq7642FwcaMplK/pOMd1xPCHPRPLSQ0l4GYFuImHLbIM00EmkNwh
 HDZpqyyMIDoFMrky466xYYXJqD63eHHBoCJK+K8m5nbqTb7pGsdt4FX7IfsspYYzMJfth/cbb0E
 mskEL3xAR8q+hV1WKPeFmrbLaQbWkiEucxpxyzjqeC7rUf3QYYnah21jBJL7y4Lajuto=
X-Received: by 2002:a05:690e:1287:b0:67d:b5fe:1ce1 with SMTP id
 956f58d0204a3-67df44101bfmr16569330d50.20.1796137610678; Tue, 01 Dec 2026
 07:06:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261201092931.806171-1-w1355457260@gmail.com>
In-Reply-To: <20261201092931.806171-1-w1355457260@gmail.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 1 Dec 2026 09:06:39 -0600
X-Gm-Features: Aa3M54oW4n93va7z0LUymdj7kxZnSO5ZFm0vIAxCM_N_N559sXhheThxOYcFcuk
Message-ID: <CAEev2e8PPFtCdxOw+9pVtkjdzDd7s_a70ksfmOS9ha1=u480iQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] Add Spacemit K3 Machine
To: Zixin Wang <w1355457260@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12a;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb12a.google.com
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Zixin,

On Tue, Dec 1, 2026 at 3:29=E2=80=AFAM Zixin Wang <w1355457260@gmail.com> w=
rote:
>
> Hi Anirudh,
>
> I tested v2 (base 8f66cb7904) on x86_64 with TCG.
>
> All four functional tests pass:
>
>   ok 1 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_nor_linux
>   ok 2 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_nor_ufs
>   ok 3 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_sd_linux
>   ok 4 test_spacemit_k3.SpacemitK3Machine.test_spacemit_k3_sd_ufs
>
> The Linux boots reach "smp: Brought up 1 node, 8 CPUs" and the shell
> through SPL -> OpenSBI -> U-Boot, and both UFS cases list hello.txt with
> "scsi scan" and "ext4ls scsi 0:1 /".
>
> I also adapted the qtest from my model to your machine; all five tests
> pass:
>
>   ok 1 /riscv64/spacemit-k3/topology
>   ok 2 /riscv64/spacemit-k3/address-map
>   ok 3 /riscv64/spacemit-k3/timer-sstc
>   ok 4 /riscv64/spacemit-k3/imsic-routing
>   ok 5 /riscv64/spacemit-k3/uart-aplic-imsic
>
> They cover the 8-hart topology and QOM paths, the SRAM/DRAM/APLIC/
> IMSIC/UART address map, the ACLINT timebase and stimecmp, IMSIC routing
> between harts, and the UART0 -> APLIC -> IMSIC path. mip.SEIP and the
> MENVCFG.STCE interrupt checks are not testable under -accel qtest because
> it does not run the TCG timer setup or the riscv_cpu_set_irq() mip
> update.

Thank you for testing these. Please send another patch series to add
these qtests in once this machine gets reviewed and merged in.

>
> As a regression check I also ran the other riscv64 qtests (riscv-csr,
> iommu-riscv, milkv-duo, k230-ddr/wdt/gsdma/decomp-gzip); all 33 tests
> pass.
>
> One crash found by the address-map test: reads of the M-IMSIC window
> dereference a NULL MemoryRegionOps.read. I sent the details as a reply
> to 7/9.

I didn't implement reads for this window because I assumed that no
software would have a reason to perform reads on the IMSIC memory
regions. But since the IMSIC implements reads (like you pointed out),
I will add this in.

I will add the fix for sysbus_realize in the UFS controller that was
pointed out too.

Regards
Anirudh Srinivasan

