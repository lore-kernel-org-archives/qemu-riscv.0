Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB25606A31D
	for <qemu-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 22:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hB9hdziF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeKGP-00028F-P7; Thu, 17 Dec 2026 17:47:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeIFb-0005gK-Sa
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 15:39:04 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeIFY-0003B0-FC
 for qemu-riscv@nongnu.org; Thu, 17 Dec 2026 15:38:53 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b7d6fd7eb6so11479167b3.0
 for <qemu-riscv@nongnu.org>; Thu, 17 Dec 2026 12:38:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797539927; cv=none;
 d=google.com; s=arc-20260327;
 b=PdNsSUokPl3FaUJ9UUB6DafylwvASMPj/v556BvroP9TEmniTav+Js9MiTaDWys/3D
 ZqeeUBDZIA3o63U7ufgC/j1/+DIzj1I6LLT7UhzY0BJ3x9oAGjBUddmuQ47hfRtinBpD
 kRaeeTWYll18Bb4kyM6BATs+XblMRVLqkz3X8wDlWLsitywsKyn5b4MGcg8hGjN6UA8O
 jCqp3glxudZ/pC47/EAe4j45dKJQiOINlanhrxiMRs7etWjFuHVIBlngPzlq7gHuBR1B
 2UTaSkkB3v8YGERn9R7kB6rfO/u3/SR157qq2RhAiDSH9MT6MkaRq90bWUUP8CWvIMt0
 4RhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rstV1D38NsTqI2jHagHXy6WSjYSniZKZ67h12jArEIQ=;
 fh=4kjyd+wN7BKLoK9nQM2FqnyWAit1v90Um0y+Ow8oOs4=;
 b=hBJP5NFc0q1+BEVH/hXZ7dHoteIgAkJROKafmsMiGFq0ujIO9GuAM1TsQXVAixhNoW
 UpCU5JaSz5Y/ApX6x8IhM5alRIjizFw6OaprUEvrZvNdYRVTdFDvhcIIkeiLtQwdU0WA
 t/p4ypEFFIbUTgCAqFuN96ryQ69O7tmj7ZFx3ogjvM7el5SfQah/apOG30sipUrxno1H
 zSZKtCbWh4z5jENR1+hM5pyAn6FxGQMUQzvbaaSacrTc+1Dl2O34u028DqmZ5raaFgPy
 qZALgHVkRP73wBytD+0aAlA7//X4Owbt3TUdbbPc1N9v/Kvn1BdCEkTE8I+DTeDVQnz5
 Xqrg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797539927; x=1798144727; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rstV1D38NsTqI2jHagHXy6WSjYSniZKZ67h12jArEIQ=;
 b=hB9hdziFW7nbaq/2o4iXLdP4+ShFX3z7SWp8zcgWRYYV64dHXxApVxUDRrdSEF7aXh
 FgxV8JmqeNkEsujXpUEB42z+cEJwhDJu9klI1SZtGoxDAmN1ZtHXREHMmMRDDkQAzVUG
 0sr2OaJ55r0K7phZoPg5SchxAMTbO2Ve6w97F3lZOFJG8/FEuxo9fp59M7A3tubn4qkp
 iuikIy+O6KJszIrPhYTNRpD/7NN5MG/Rz+TArfHfrNlTFltyRy9M/AmjqFkHvIGz4t28
 qP1gTUgLtYuZTQM/v2cywf6Avb6VERE2wmFejvH8w0s/vNxc8A8M3wJiudJrdIO7UOfN
 6Jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539927; x=1798144727;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rstV1D38NsTqI2jHagHXy6WSjYSniZKZ67h12jArEIQ=;
 b=zlGTL/wn8QTLlOFVev7KaoV/qscoadYnE7AKgoVGRyCRDOgDrLbvorgXu+VoIyvYH5
 pXPPLWAVYAsN3AFnPzSsZchaUTb4nUZk/ox3vDTvSMU/ztnK4aSkCuYJ66AqSySOxkJi
 oBoXyc8PLtmuVNqsaKqzcfSc6afhXX1/wdBjtHZ9hXTjQ3m85T7Viw9t/iwka7c3vpRI
 0NKHTUqkrJ6BVXE/enEDGzBtlMdzwdfWwzvm0dHfxwEBuKSFZxAIHdIR3AW/VyfccoPl
 OtMTWMlOVY7VNH0OqnRY9UJB5a92A4vXcj4ytSrV2VJA6933pjbhpK9fOnHHY4Xbwuw+
 2QBw==
X-Forwarded-Encrypted: i=1;
 AL+hErFygO2BV+gTYKoSpgd04zxov+pUmW9R5chP56xDzNyVK/bevjH2mpre8Xf+pdZIQ0EfMtPQPxOTgrql@nongnu.org
X-Gm-Message-State: AB4q+uFwKKfL+tjU+Il4dlP+bvZCl1DVaPSET4bA5sGNrR9NH9ZIDUoL
 AVTgulEgFY5dhI9HxZ/dGbCJL0dj13Y2YgqZYzd0N82ur4GJeBw4Lea2Fq1GA/9Bn5n2E9gJD1y
 4Itupk0h+ZJswcHjJ9zdzTvt5zgsSl7NUlWzxDzKNjQ==
X-Gm-Gg: AZFdTZdi4zJou9F3z66kOcanE9L8f5ozypTIV/GZIewSqUkukw98+jSB4PYEo2JF/ja
 Y/OaUjlBLRtv9R1GTto0PEcUxPPwCMYplCyr3ZtK3XDIzPzTfmof9pIQFNDRcEuZm1cL1ONc2uh
 gEHtUqfiX1JB/iulTpks/pJNMdG5/LdSUA3lbn8G/CPOCI9fSTKKZtjBqgfwvuyP9Fovpvhyk+Q
 7dy1LJ5XkMKm6+U7vmub2qvBfQD089nfkMyTmnLgD+AimSqXylwhqsjt/yNxVvWxcVkqhdnAed9
 SPy/c7LevEr/9IsEhrKas3HdzWdiHeSRUoZth1ELvZBJ82sV6NaGHjsI8VN8snLlr44XMLyAtJJ
 q81zmOCjj9RzAcP9/eO2UzKoSZaU1cCcaIlqhXslL4LmdRs3PAwfHKECMFmyiIjx71Haj21WAf5
 d5up+5LQAVLvkK
X-Received: by 2002:a05:690e:14c5:b0:67b:fa48:40c6 with SMTP id
 956f58d0204a3-680bd5d8ca4mr1074963d50.89.1797539927275; Thu, 17 Dec 2026
 12:38:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-4-462c078463e9@oss.tenstorrent.com>
 <ded4198c2bf24b3b8f6b6d0a3d78d2fec5502b03.camel@alistair23.me>
In-Reply-To: <ded4198c2bf24b3b8f6b6d0a3d78d2fec5502b03.camel@alistair23.me>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Thu, 17 Dec 2026 14:38:36 -0600
X-Gm-Features: Aa3M54oA3ee9fUfiE6KjDZr9w-QbPjTkHFbyBuJD6emzhz7zU-0_76WVYys1NZ0
Message-ID: <CAEev2e8aKLkPbcrZG5FSJ52EZrE1dVvx-YrUsugPiosz-bmCEQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] hw/misc: Add a model for Spacemit K3 syscons
To: Alistair <alistair@alistair23.me>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net,
 tgamblin@baylibre.com, w1355457260@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:45=E2=80=AFPM Alistair <alistair@alistair23.me> =
wrote:
>
> On Sun, 2026-11-29 at 11:09 -0600, Anirudh Srinivasan wrote:
> > Add a model for syscons in the Spacemit K3 SoC that implement Clocks,
> > Reset, DDR Control and other mischallaneous functionality.
> >
> > Minimal functionality is implemented for each device so that the
> > spacemit-k3 machine can boot up till U-Boot/EDK2.
> >
> > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > ---

> > +
> > +    switch (offset) {
> > +    case MPMU_POSR:
> > +        ret =3D 0xff000000;
> > +        break;
> > +    default:
> > +        qemu_log_mask(LOG_UNIMP, "%s: unimplemented read (size %u,
> > offset 0x%"
> > +                      HWADDR_PRIx ")\n",
> > TYPE_SPACEMIT_K3_SYSCON_MPMU_UNIT,
> > +                      size, offset);
> > +        break;
>
> This logs LOG_UNIMP and a trace, which seems a bit much. I think this
> should be a return

Ack.

> > +
> > +static void spacemit_k3_ddrc_write(void *opaque, hwaddr offset,
> > +                                  uint64_t value, unsigned size)
> > +{
> > +    SpacemitK3DDRCState *s =3D opaque;
> > +
> > +    switch (offset) {
> > +    case 0xb400c4:
> > +        s->b40010 =3D value =3D=3D 0 ? 1 : 0;
>
> What a name

This is the only register for which we need persistent state. I don't
know what to name the variable tracking the state, so I just used the
offset as the variable name.

