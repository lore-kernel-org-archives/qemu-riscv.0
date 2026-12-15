Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331ED606A31F
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=JpNhUgyG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdVQE-0003rF-EU; Tue, 15 Dec 2026 11:30:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdVQ5-0003nE-4z
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 11:30:32 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdVQ2-0001sR-II
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 11:30:28 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b724a664ebso10494107b3.2
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 08:30:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352224; cv=none;
 d=google.com; s=arc-20260327;
 b=d6mHKiHj6+/yaHRing8JdW3qQfOqwqPwIq0za5r9TMM5tOxRsJAKe5o2k4yCUASo3J
 Ha6LDidVhB6YYx8yDOPl0Y2fDf2IAuBjmPRJTyMg8pde3/YHyKE2MDEqb/fxdSFxEdz5
 d9fBxjXq1UdRiZUSvN2VhUWDZ+bIczWFnNQ/Ei561cE2z4jIC+03eHrMkCBRkFiRM88X
 Izcvr+EamK5em/e+2F4RBWr1TB7gNj+vwDIP8Wtb1OxFIYH0rXad3aELbk1Y0FkjhGjV
 BHX4tlB8DNlC/xSLjUzEbitjuiqq7GcmbCZLPJlQZRiGyGwkfJryJvAfyRpj9WYNPEX8
 +jFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=N1fUfZQmBcZWWQmTZCMpYkh1FB8ZrgR1QFu7EWV+KQI=;
 fh=vYexXm1izyLFeyoCyQkvBz88DafyBvHSL6pvnyKkokQ=;
 b=O6iwEE92sr8asiIgkGjIP2munJh5WbZLqg5Jqyk4/xCk5+JPtyZUNLwUsyzekzHt5u
 Aoq0+CuDg+JXOZpT8yc/2ZbeQMDWFQjRSoNgFVQ+1X52p9B3heg9xvKLNwhEW1o21ixf
 r7PmOuhAacwku9Xx9TpZXDEeqNng1wpt8uXcZkmiAh1HmkEzsoGRlSJdA9SgzfclU2In
 RWe4HUV6lV38NV8gncJjZWeOnB1RybRP9Pvc0ytR9tJ6eq2r/CcyjvhwpjhL0Qcf5xlX
 sDePaCETt5OypisUd9eEA4eyqgchhb3E7TYt6Ix11Xn5b8DYgo76KfbujH9YSXNVqR4I
 3BTg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797352224; x=1797957024; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=N1fUfZQmBcZWWQmTZCMpYkh1FB8ZrgR1QFu7EWV+KQI=;
 b=JpNhUgyGKdt+ljOfBLUyujhWUNgVZuzPycSTvJLqAK83TNDd68ejJCyz93y2cyzah6
 RK2/0BgFlt4y0JOPECsBNPlTRvFmB1Zq6lhK5+iOaSWe4uqtSzVgmk66Eghc2pivYJse
 XpU3bFdqG0ADxnTIy3P76SkpVbyJLEXe6B1kWefMQCKqhMn0nbZLD4DdZmAKoC2puc01
 lvQg5O6ggj+hq4toBSYx/5rCD10n3okara5SjVLlnyafcqEIqJEr9MSQakD2jQmEXal4
 7wnCYGnr5MUuD26ypGb2LP94R99+sXG7ijHNjB3RjH9hLsy3AE0pVT3nNQT6IDh/tvoD
 /ePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352224; x=1797957024;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N1fUfZQmBcZWWQmTZCMpYkh1FB8ZrgR1QFu7EWV+KQI=;
 b=pKoMB/VKEgd9wW4NBhdD3YjwUDuzseoYoypJXzfsBSLA4x3+RUzOO2qNGwQJU1xJvN
 6IPtS4t26oYhCYI0bK4AbmHeBxH7xztuYbpxjusgR1q6jK2U+I+LYu753thFMWWNBKG4
 yjF8f76CTt2B+yPINLJDnogoEINrDiBoHSh+d2jaiDKR6z9GE/kMZorihw/ZqcIMOlOW
 A0vD6jotsrQUlRMN47ERmddw58FOQ3B3DheL+zUrZO3/i57yO8t7wDSgJ4BFEKqrEeW4
 Apzff++ym1XVRNh1+yuK1mffEngsCVzeo2NcQ9oY3kskj07OLtb+vNJjIWeotltcDBhM
 9IkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG/4bnSdJX9TTbCsR4YxrHfcT2RYRJazmRfyzj5b4wJNoZNHXis5vHiPEwvLT3OkXBitLyLrH8q/gOq@nongnu.org
X-Gm-Message-State: AB4q+uHYyDhrP//+roSA5fTi8tj0UYKo4RkqWiKfEx/BQi7bM2APMHqj
 ykc64BGhH72zZagnEssWjlWcqBudt6D4DexPfPzUm6SXlnFc9GMXAfm9HhDCprSAcswExS96HKl
 T6XQRAvzolUEi75DcAp60qbNzT4t4FWtyb/J95qXEag==
X-Gm-Gg: AZFdTZd16JG1k/tB/qRAJUlZ18TUjI4BkOCSuD6SDW5vwOLAl1Ki+jlogltg0+uUE9S
 NeBmKjtnVnw9vM3My3O4yaVHXDYBdvHFBRvoMSqZsAlcCm60qpVOoS+KV8b+lFszI6NEIND9YmF
 UQbB1l6pBaSyKI0gbThxPoDkoR8o6YJoga2V7xxvdYqhwd+cTiJ8qjWca7fTvFf8cngzvqUgufQ
 MflNd6HYv9sQT61j/Yd6/vEw37AZr6bhczfugnkRAWjr10MpHPUyeH08b6amUdT/J7C22k8wzTK
 jlJDg2jM6nSNt8ihZ4CkzCQJzAEEwDyrCDhFjkbBev3s5rtR8lv65Uo1o7V+Y0cV1DLv+ND1TGN
 cEWj02s5bKBNDmhmtCWUs0OOv0S6CQ01KSTWFB3I9AxRAQnbBnGsffLtNMk4Tzyp4Mfj7mUbeR/
 HzuivZZDLO2JEf
X-Received: by 2002:a05:690e:118e:b0:680:3741:9715 with SMTP id
 956f58d0204a3-68093daa12fmr993571d50.151.1797352223566; Tue, 15 Dec 2026
 08:30:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-4-462c078463e9@oss.tenstorrent.com>
 <7d4ebda0-b863-48df-95f9-5662c2926070@oss.qualcomm.com>
In-Reply-To: <7d4ebda0-b863-48df-95f9-5662c2926070@oss.qualcomm.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 10:30:12 -0600
X-Gm-Features: Aa3M54ptjRjjvfqFXAygWBN22JxEJFvAgGeAjCR6y-GgWhtopMmV4qxHEqDNI_o
Message-ID: <CAEev2e8W9GSM3n8KtqrExPFnuj+Q=OZbdqJBKOK5ANd6omZdHQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] hw/misc: Add a model for Spacemit K3 syscons
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1135.google.com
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philippe,

On Tue, Dec 15, 2026 at 1:33=E2=80=AFAM Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> On 29/11/26 18:09, Anirudh Srinivasan wrote:
> > Add a model for syscons in the Spacemit K3 SoC that implement Clocks,
> > Reset, DDR Control and other mischallaneous functionality.
>
> "miscellaneous"
>
> >
> > Minimal functionality is implemented for each device so that the
> > spacemit-k3 machine can boot up till U-Boot/EDK2.
> >
> > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > ---
> >   MAINTAINERS                          |   2 +
> >   hw/misc/meson.build                  |   1 +
> >   hw/misc/spacemit_k3_syscon.c         | 338 ++++++++++++++++++++++++++=
+++++++++
> >   hw/misc/trace-events                 |   8 +
> >   include/hw/misc/spacemit_k3_syscon.h |  80 +++++++++
> >   5 files changed, 429 insertions(+)
>
>
> > diff --git a/hw/misc/spacemit_k3_syscon.c b/hw/misc/spacemit_k3_syscon.=
c
> > new file mode 100644
> > index 0000000000..8761fd3a9a
> > --- /dev/null
> > +++ b/hw/misc/spacemit_k3_syscon.c
> > @@ -0,0 +1,338 @@
> > +/*
> > + * Spacemit K3 Syscons
> > + *
> > + * Control clocks, resets, ddr and misc functionality
> > + *
> > + * SPDX-License-Identifier: GPL-2.0-or-later
> > + *
> > + * Copyright 2026 Anirudh Srinivasan
> > + */
>
> > +#define BOOT_MODE_VALUE_NOR 0x10000200
> > +#define BOOT_MODE_VALUE_EMMC 0x10000000
> > +#define BOOT_MODE_VALUE_NAND 0x10000400
> > +#define BOOT_MODE_VALUE_UFS 0x10000600
> > +#define BOOT_MODE_VALUE_USB 0x10001000
> > +#define BOOT_MODE_VALUE_UART 0x10001800
>
>
> > +static uint32_t spacemit_k3_boot_mode_value(int boot_mode)
> > +{
> > +    static const uint32_t boot_mode_values[] =3D {
> > +      [SPACEMIT_K3_BOOT_MODE_EMMC] =3D BOOT_MODE_VALUE_EMMC,
> > +      [SPACEMIT_K3_BOOT_MODE_NOR] =3D BOOT_MODE_VALUE_NOR,
> > +      [SPACEMIT_K3_BOOT_MODE_NAND] =3D BOOT_MODE_VALUE_NAND,
> > +      [SPACEMIT_K3_BOOT_MODE_UFS] =3D BOOT_MODE_VALUE_UFS,
> > +      [SPACEMIT_K3_BOOT_MODE_USB] =3D BOOT_MODE_VALUE_USB,
> > +      [SPACEMIT_K3_BOOT_MODE_UART] =3D BOOT_MODE_VALUE_UART,
> > +    };
> > +
> > +    if (boot_mode < 0 || boot_mode >=3D ARRAY_SIZE(boot_mode_values)) =
{
> > +        return BOOT_MODE_VALUE_NOR;
> > +    }
> > +
> > +    return boot_mode_values[boot_mode];
> > +}
>
> Looking at spacemit_k3_get_boot_mode(), sounds a convoluted way to
> handle machine-specific code; not sure hw/misc/ is appropriate.

I guess you're referring to spacemit_k3_boot_mode_value and not
spacemit_k3_get_boot_mode (the latter is in hw/riscv/spacemit_k3.c).

This function is used to match the boot_mode qdev property to a
register value and set the register to that in reset_hold. This
"syscon" holds the boot_mode register so it felt appropriate to do
here.

How would you suggest that I do this? Do the boot_mode->register value
lookup in the machine and just pass in the register value via a qdev
property? I think having the qdev property be something more human
readable (rather than a register value that is hard to decode).

Regards
Anirudh Srinivasan

