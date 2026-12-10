Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE41606A31D
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 16:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YE21K/xE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbhGa-0007VH-S4; Thu, 10 Dec 2026 11:45:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xbhGS-0007Oh-9S
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 11:45:07 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xbhGO-00028w-RT
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 11:45:03 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-6767d92cde6so2348194d50.0
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 08:44:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921097; cv=none;
 d=google.com; s=arc-20260327;
 b=SF+xoWAGuqZWBCM5xCnRG1dWw7TOVLPru67xZIkDYL8OQeQ/xQTgBx17OTDWTUhIEj
 TxvqOFbjz2Rd4i9oXRWBT7NNAZefzJlXb6xQjq2E9hcHiP6/obycVSjrZ2s4gemTOTFm
 tdHnOgtRoWhezDtFDhuOvkpwA80XoOzmwirnUO6C9uBzycqQwqlpev5GEWTZFxbvrv+n
 4fbLl8+sFFjogHjdgDt+TaiWDuO8YJQ4hjI0u4C9c9yf2RgygUfw2YounxsN6aRM7jb2
 A3TvN4kPsfCY4wFP3bNl/b3hrvkHzPUOOVDT+f5A1kojOsOAiLY2TTsnuDuol6MTFYpL
 cgPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1mRgDSJqhk0/P4SbMpFRUmH3WcZaP7LaC0xwG2CDGk0=;
 fh=Dhi2NPrBT9OCDTgk2/k5hGHKB8qdw/VMhNR+6KULklE=;
 b=DNgcN0I/Oz0m04sJD+YT7QX/hM2tUvYKZ6uxM01lUyPO073RWft/cl7IU7+curqnvW
 FQ5myNfc2MhjDuck9UzMiVN5YzzjEn6IHkni/f3EsiJTYdiA2gJiFFPK6exMLAl3dUii
 nNLgzYE9XSUmgrEKeNcYmVe6dPutWBjieViUaTERiXyiLvCZ4uhm9629s84q5F14l0ZJ
 4C9iFwKAJsvqNkkPBkddD2hPrxMRMIajJBB2arYpb/19YOwB/gj/XoEoWEJKVG5UpgmN
 U0RR0Kz/4ciw7Q3aH9Z/CWZsQwJC/19XBcF17qzK8SbEtG4n01I8rYhMDThtdd4tLne9
 a1og==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796921097; x=1797525897; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1mRgDSJqhk0/P4SbMpFRUmH3WcZaP7LaC0xwG2CDGk0=;
 b=YE21K/xEkIJ72jdEGtfQmS2h67X2yqE5kPZswj0zVIU91ZKRk/hrunRpe4ytOC9PRU
 cXT3hgvEGif0VgZyala7VmxqGvE/MrN3SV0+c30rS8t3W42Y+PQ1T2XvZIqLTnYgw/sV
 /ZtAIogj85vHCWPPzLdydjvwue2uDW1T++sNtVS1gXzwCxoGUwGGrP6lDJF2D2bIovFQ
 JzVjrvJO75gweDDBkaIQO8vIRKAsvmqiRKEQt4WL6xNpHro8zjZ6Trs3JN+cAmGjjyO/
 4f1o6k5NmJnCwuuJbJznZwQ5MyFP/ZnSajh2r+TcKFsR4FH5ODepGY1yA3oLTrkFAMAs
 ADJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921097; x=1797525897;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1mRgDSJqhk0/P4SbMpFRUmH3WcZaP7LaC0xwG2CDGk0=;
 b=kPBLHx6Gi21KqIhRAWlO7yx0hYkGI0OkV7OdUJ9A0U4XgwEsvOMyUrhnkyaC32qeu/
 sgyp2Eq8ikhK80NTorGFwROPJ1BqQfU0yNr9+C+sRRpecnw0VqhdFPlSm0CuwnaLg4ke
 LgCDBMZ8LWinzhl4EfCZYXufvd9gJEkgM4B6HNX4eJGMd1nBHhlaXkGVYqgoKPWw4Vo0
 UjVGF/F+WyS4/m2d6zOEYN2vlUoe4LxibZ3yY1+53ymK06f8lNQT6DynCCleKE30SIjh
 OowyAIPZau/4tYpxEvZf8jbMYVLNSfKnz+65PmovqUsC0gfT4OkjT7I8soew3Dw/nryD
 jNMA==
X-Forwarded-Encrypted: i=1;
 AL+hErGr8mPDs17X+jnPPJh8HVJ1HEsyQYzv02tTDOA72EOrPc0GV+jkx2kwNLatqCaur4VmA0mPbZVIzLZ0@nongnu.org
X-Gm-Message-State: APuU4Z83jxm54WPfFtsTHUYhXuHd9lY+AdyfDdTu8lkjWTZ8z0U44tsp
 x0aeei4qr3pB2vy/GqOiJvCP6YfboT+3JXlP1GucrtkH8kz3by0UpjG1AQUMa1xnlqxHCqfwRv8
 3iN3ApZJVJahBtAmAiYOHnT5F9KtkTbI=
X-Gm-Gg: AZFdTZfKimz3aaGL1ugS49OsYL0MMO3Hi0Q0Q6EQrGhhYDLhC67vJMYWvl2Y8iIqgN9
 yszDP/tFPqwheFFRPNX/VUY8/0uNntGRi+E2u7I0hAWg24ibLI0pwLjmNJ+GWu7Y2I49122EADd
 +IglDU7ZFbPHxc7iInULoTKfpLcD/Dh53UbgVzn8VLrjH9tzvqkKpiU//Ga9QcRLSJlUbjrP9pv
 b+JYGnFZoENukwaozkK13FjMIBnnpNUzhdZd4Apc59NTYbAvOXeC8s+Stl/lv9zcMVfKJsEqb9+
 phPNgXvCmrAOnhQd1gkyFqQtEswMNz11rb5i3FR9G2eTISdUbaI9Pk/BdKjfPaKXsF9h6IYm3r3
 GqPoIWFALcKjrNs/MtydLl710b8ffE13CVVs=
X-Received: by 2002:a05:690e:810:10b0:67d:9d2b:91ab with SMTP id
 956f58d0204a3-6802db420f1mr2128619d50.71.1796921097217; Thu, 10 Dec 2026
 08:44:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260831-t_v4_spi_patch-v4-0-370d416f26b5@gmail.com>
 <20260831-t_v4_spi_patch-v4-1-370d416f26b5@gmail.com>
 <20261210071344.GA24346@pc67698-2615.sto.se.axis.com>
In-Reply-To: <20261210071344.GA24346@pc67698-2615.sto.se.axis.com>
From: Kangjie Huang <flamboyant.h.01@gmail.com>
Date: Fri, 11 Dec 2026 00:44:46 +0800
X-Gm-Features: Aa3M54pN79TidKYZLouUK8FP-ayI0arvfn9b1gvcO-NRjW_m7dDGxn4UIcWzweo
Message-ID: <CAAW0U4a8jpCWpiYT4ML2Ojsu-pnVxgURr7kyAfwz6ASAJnW2sg@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] hw/ssi: Add Synopsys DWC SSI standard PIO
 controller
To: Henrik Grimler <henrik.grimler@axis.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Portia Stephens <portias@oss.tenstorrent.com>, Bin Meng <bmeng.cn@gmail.com>, 
 Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Alistair Francis <alistair@alistair23.me>, Palmer Dabbelt <palmer@dabbelt.com>,
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=flamboyant.h.01@gmail.com; helo=mail-yx1-xb12c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

Henrik Grimler <henrik.grimler@axis.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=881=
0=E6=97=A5=E5=91=A8=E5=9B=9B 15:13=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi,
>
> On Mon, Aug 31, 2026 at 07:11:12PM +0800, Kangjie Huang wrote:
>
> Tested-by: Henrik Grimler <henrik.grimler@axis.com>
>
> I tested the model through the spi-loopback-test driver in Linux. All
> its tests succeed without issues. I also experimented with adding
> support for the APB SSI variant, and there is pretty minimal register
> translation needed to support both variants, hopefully I can send a
> patch for that after this lands.
>
> Thanks for working on this!
>
> Best regards,
> Henrik Grimler
>

Hi Henrik,

Thanks a lot for your testing, and for your work on the APB SSI
variant as well.

Hi Chao, Bin
if you have some time, could you take a look at this
v4 series, especially patches 2 and 3? Any comments would be much
appreciated. Thanks a lot for your time!

Best regards,
Kangjie

