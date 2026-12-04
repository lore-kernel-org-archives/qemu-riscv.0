Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8089C606A322
	for <qemu-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 22:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=KtPXd392
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZbW1-0002Ov-FL; Fri, 04 Dec 2026 17:12:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xZbVy-0002L6-LO
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 17:12:26 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xZbVw-0001e5-4O
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 17:12:26 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67c58f18765so975285d50.1
 for <qemu-riscv@nongnu.org>; Fri, 04 Dec 2026 14:12:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796422342; cv=none;
 d=google.com; s=arc-20260327;
 b=UNTL/aR4mTClX3wELONY2enaFmsawymIOz7k6YMjL7nEcqFfNXWdazlvxjXtRtCQ1x
 OWhRh2wTgRyd8bVBNGlsw6TEwp5NC5DT4c0RHpvUJJKtsD7XQBfDPGx5phsI8XocawH0
 os/t0j4jrBd+qziDiOZIRVCqjmUrlwAMZoE/95rxuOSaC5MNjVkPae9rHvKZa05EvwyR
 dvRGH/Xgnkuwd24lJmUQ8V9vRqb7zNNV/nC0XF+CFk3WEPYboxXb5kKlbJceSHL+JNYR
 OFgxOzJ+SXz1eaJFRIK4QEKOvTwY7jGZU0VW1u5/8HwPTdTeqlbrgNRcbLs/AV1FRz3e
 OSVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=y4pqATvFCOdTLqBHZfguLEvbp0NJwafydE2P4xoR2as=;
 fh=6Mzoqo/XXyQOUuIhtLFc8OyZIASE4d+hvF9pR8MP5/M=;
 b=JUzOHQ343tJ4QnzNRBE/d4SdC9iET07n09RxIWwd18rQkocigLqMxDrn8nFOfGUg+K
 Liqdn/SM2h3dcmlotmqFWS7tL6fD4v59r9ETW7XoYzLq57qHycjox+zED84HNuE+VXSS
 V7UmNj4G116U8iSrlfe9IleiuTrl2VTA7cbssKRrEu5NDyhoN8aREnHa87I+cC8q1rFV
 96pRq3KDKYFCdl4RQiCxckgcQedIvCgoECuYYV0Ocn+6vIg9+pO0/3eJ8mvlh//uSIL5
 vfoOt8B9dOQ+78ItB3fB5aA1lnJ/sKJn1GJpnnU5xyXX+RbEpZCoCZPILhEFQZmHvqik
 KAwg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796422342; x=1797027142; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=y4pqATvFCOdTLqBHZfguLEvbp0NJwafydE2P4xoR2as=;
 b=KtPXd392acnXVG032eVJbvuiySccw/4Amq1nZkq1Igyyu/jcih72rOEYPSVu+aWvq9
 aNF+axNPzV56YxS5mhZJjg7h1a7Hy+AhM2KDMxRS7Zkj6w4GCKKmMGtQ603QUnmbin3m
 3DQZxWx444eUKOKWQygSf3qDP5x1X/C+lVQ2pFevuEpSW/hQueXbjcrEu5ZT/MAHvCse
 rl2r0LXUX2A28dkiGjUnAuRjM6gCMNCDHQQzAO++ToIsjHIq5D8RPUVmUfGoR3U/meFA
 fj13u3kbX/2/BwZtItlzRHuHRVOHUiQAEp/s/sAkGH3C4wTZKn267w1ore2YF0wfZ816
 FS8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422342; x=1797027142;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y4pqATvFCOdTLqBHZfguLEvbp0NJwafydE2P4xoR2as=;
 b=Dm22DgXFCSZX2lUPArwev+h5dsFSqlP/as3WA5rX4WHjHAAsI9AxB2Xo+QOa00xotw
 QhK7qH1/okfYb5L4QUU2ZkuAG7ivY3R1MunjkF8CF7jNgbHr4M0hhBJCIsyj3v9oZjqY
 r2vPr1cI3DkFLGaufKRmOA7ybF9Wn9RawvTklo9LLwlfF4AtGLp6pGBrOr+6Rr7ftKdx
 vrfYWxcVZUrBFbuBS6oDx4SG/vZox5cSnVy7PpWv6rbFFbahVcnExt//O9/fKOcFi0v7
 l0PUWLhuYlTKwy/V2R5ezPJ0HGGjqEo2ky22x1R4FNqkrmGuyMn3w2NdtSVp3l35oDAr
 WFpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFXtQqd9G+AV+BE9fyHdmCoglXjpUjdaMvl8S8x4QKvxKLBPqTuc/PWkdx7Gjrpd0TXK3UzSObHbiXQ@nongnu.org
X-Gm-Message-State: AB4q+uHIKVFyXw8w/SXx5DxWR3OkIcFD4+vo3a7zMwkFJGDIHOMKTNpi
 nqcZ19tgipyWCg1DCnREFi+Ldyn8og8EbQmGmSIHgND14i6nFztUevpqy7tET8BjNxF3EXnv29l
 t42Gj68IwQw2vrLYCjT3tvoLXLSXG/XbSsyCWTqNq6g==
X-Gm-Gg: AZFdTZew7rKUGCILRWG0mmfwRjkr2LeFaT0JNDIclO3PxhR+X0ggnZnswRgIGAONBAV
 xGdJpjXFntChgB/FNSqMRvHYoU+IGQ476cxmMQ5ygxRBJmLXqdDNszPbwj0CZY5ajvNjXglv3pQ
 52RzdxNR1f52Qpob2eI+NBLtLjQJAoBwt/NrRQa/l1UnjL6zlre76jc1JeTFKY8JvFqnt86sND0
 z49hd4aKxmMEvxyJ98y2TnSUYiSeArfDFx6L9Xelb3LikjZ7FVYClM/A5yfjlftY8yHB38sZftm
 KNhkwE9W1iwS3VL3DYNIZd2ewrm4H9fORo4qzjEkpLXc8+p3le1yVrlXuqbU4wMdiNhQQv8GMjo
 IfKH9w2mwhOckL5KvjGfjL1+c1EeaokaGpinMrdcW95W5YbHCRnecIJ3SwDabI54kUlrJ6UCbpo
 Rq4ymUAm1/KdkZvppgpzKSIEVgdA==
X-Received: by 2002:a05:690e:1388:b0:67d:b34c:9f07 with SMTP id
 956f58d0204a3-67f72435003mr1777374d50.78.1796422342087; Fri, 04 Dec 2026
 14:12:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-1-462c078463e9@oss.tenstorrent.com>
 <DNBUBRQPFITP.A72LJV6DRZ92@pigmoral.tech>
In-Reply-To: <DNBUBRQPFITP.A72LJV6DRZ92@pigmoral.tech>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Fri, 4 Dec 2026 16:12:11 -0600
X-Gm-Features: Aa3M54rR7XWxBmrVAUeTHgCCYMkEboPxblsur0tZevX78gHjF_TaZiQOIYrBUS0
Message-ID: <CAEev2e9GfhTqAo48qf2YwUAjJPtEcuuPgpAWERKUBuADnfnAzw@mail.gmail.com>
Subject: Re: [PATCH v2 1/9] target/riscv: Add Spacemit X100 CPU type
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com, 
 qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb132.google.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Junhui,

On Fri, Dec 4, 2026 at 3:28=E2=80=AFAM Junhui Liu <junhui.liu@pigmoral.tech=
> wrote:
>
> Hi Anirudh,
>
> Thanks for your work.
>
> On Mon Nov 30, 2026 at 1:09 AM CST, Anirudh Srinivasan wrote:
> > Adds a CPU definition for the X100 cores present in the Spacemit K3 SoC=
.
> > The CPU definition is based on information from datasheet[1] and Linux
> > device tree. The custom CSRs are based on what the Spacemit K3 bootrom,
> > U-Boot SPL and OpenSBI write to during the boot process.
> >
> > [1] https://github.com/spacemit-com/docs-chip/tree/main/en/key_stone/k3
> >
> > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
>
> [...]
>
> > +
> > +        /* ISA extensions */
> > +        .cfg.mmu =3D true,
> > +        .cfg.vlenb =3D 256 >> 3,
> > +        .cfg.elen =3D 64,
> > +        .cfg.pmp =3D true,
> > +        .cfg.pmp_regions =3D 16,
> > +        .cfg.cbom_blocksize =3D 64,
> > +        .cfg.cbop_blocksize =3D 64,
> > +        .cfg.cboz_blocksize =3D 64,
> > +        .cfg.ext_zic64b =3D true,
> > +        .cfg.ext_zicbom =3D true,
> > +        .cfg.ext_zicbop =3D true,
> > +        .cfg.ext_zicboz =3D true,
> > +        .cfg.ext_zicntr =3D true,
> > +        .cfg.ext_zicond =3D true,
> > +        .cfg.ext_zicsr =3D true,
> > +        .cfg.ext_zifencei =3D true,
> > +        .cfg.ext_zihintntl =3D true,
> > +        .cfg.ext_zihintpause =3D true,
> > +        .cfg.ext_zihpm =3D true,
> > +        .cfg.ext_zimop =3D true,
> > +        .cfg.ext_zawrs =3D true,
> > +        .cfg.ext_zfa =3D true,
> > +        .cfg.ext_zfbfmin =3D true,
> > +        .cfg.ext_zfh =3D true,
> > +        .cfg.ext_zfhmin =3D true,
> > +        .cfg.ext_zcb =3D true,
> > +        .cfg.ext_zcmop =3D true,
> > +        .cfg.ext_zba =3D true,
> > +        .cfg.ext_zbb =3D true,
> > +        .cfg.ext_zbc =3D true,
> > +        .cfg.ext_zbs =3D true,
> > +        .cfg.ext_zkt =3D true,
> > +        .cfg.ext_zvbb =3D true,
> > +        .cfg.ext_zvbc =3D true,
> > +        .cfg.ext_zvfbfmin =3D true,
> > +        .cfg.ext_zvfbfwma =3D true,
> > +        .cfg.ext_zvfh =3D true,
> > +        .cfg.ext_zvfhmin =3D true,
> > +        .cfg.ext_zvkb =3D true,
> > +        .cfg.ext_zvkg =3D true,
> > +        .cfg.ext_zvkn =3D true,
> > +        .cfg.ext_zvknc =3D true,
> > +        .cfg.ext_zvkned =3D true,
> > +        .cfg.ext_zvkng =3D true,
> > +        .cfg.ext_zvknha =3D true,
> > +        .cfg.ext_zvknhb =3D true,
> > +        .cfg.ext_zvks =3D true,
> > +        .cfg.ext_zvksc =3D true,
> > +        .cfg.ext_zvksed =3D true,
> > +        .cfg.ext_zvksg =3D true,
> > +        .cfg.ext_zvksh =3D true,
> > +        .cfg.ext_zvkt =3D true,
> > +        .cfg.ext_smaia =3D true,
> > +        .cfg.ext_smcntrpmf =3D true,
> > +        .cfg.ext_smstateen =3D true,
> > +        .cfg.ext_ssaia =3D true,
> > +        .cfg.ext_sscofpmf =3D true,
> > +        .cfg.ext_sstc =3D true,
> > +        .cfg.ext_svinval =3D true,
> > +        .cfg.ext_svnapot =3D true,
> > +        .cfg.ext_svpbmt =3D true,
>
> While testing U-Boot SPL with this series, I encountered a Load address
> misaligned exception when reading the DDR PHY firmware with lhu. The
> same binary runs successfully on K3 hardware. Enabling ext_zicclsm
> resolves the issue in QEMU. I think Zicclsm should be enabled here.
>
> Comparing this list with the K3 DTS in upstream kernel, ssnpm and svade
> also appear to be missing.

I had tested an older version of your SPL/DDR training and didn't run
into this issue. Thanks for catching this. I will add zicclsm, ssnpm
and svade.

After adding these 3, I dumped a dtb in qemu for the virt machine with
-cpu spacemit-x100, and extracted the riscv, isa-extensions node from
that (this is unused by the k3 machine). Comparing it to k3.dtsi from
linux

>>> set(qemu)-set(linux)
{'sdtrig', 'zve64d', 'zve32x', 'zaamo', 'zve64x', 'ssstrict',
'zve32f', 'zmmul', 'zve64f', 'zalrsc', 'smcntrpmf', 'zic64b'}
>>> set(linux)-set(qemu)
{'zcd'}

So I will add zcd too.

I also tested the SPL patch series that tries to boot from SPI (after
working around the EEPROM issue). I think there is a limitation in the
way that the SPI controller is modelled. AHB reads aren't using the
correct base address, so we're unable to read the FIT from NOR. I will
look into fixing this for v3.

