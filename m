Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D261606A6A9
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 16:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WCcGUIU7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiweB-0005Jg-I0; Wed, 30 Dec 2026 11:35:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xiwdf-000575-DV
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 11:35:01 -0500
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xiwdd-0001xT-Ip
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 11:34:59 -0500
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-86611ce2fabso4363000a34.0
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 08:34:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648496; cv=none;
 d=google.com; s=arc-20260327;
 b=skfA/6tJ+hGy18CwnsBCMAGxdlhZvPXo9BjcKltGYZDM737xmUj8kufBIslVpV1Us3
 TFkEBaCEHJDaqfHFPuEYB2KtFo7cEZp9HPZZE/6AB4j8z5+ES2v3n+kujfIGRXIv9we1
 uwDYGmCdgyh2gkk7C17logd9dk9kPOoWLVpgjgvjCNFiwdnO4g/FDZaZOkOuGmeq0jK/
 ln1os4v3EVq3RWRyQ9lFSG5xJHSeEZRrbMld47cQpeoFOhmMYfkvatSibbyFLutXGywn
 XiiZRbEF77/2uJAL5jlU8czdQFxU6DXdd7Q2/5yJKTk2Ro+D6m2WzmZcVKynCMzsZXV6
 il9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eIwMVBBoNBuoJo2wrTE3KWNlJ2u/aJp9TB2NAMRkMRM=;
 fh=gQ/OYxLjSDHzlJkBlALusfG6bBuIW+mgNifLFvlOOn0=;
 b=L9/52t5sgpsUxXj5OrsqN05k3cLn8JWPEdGXIHYttrfTdIJGl0g5UUDeoNCgJxL6oB
 eo6j2gLkVp0ykF8QM/mY8B1ljDjfEwEWSa7gVG85d0fD3uS2Abphb2O/0Bzhm+ldujpO
 EdH3qjt24HDT9Uqb96QbZva5NN3GHysbscA1X3Jb4GJtTaK6xxjogSMqEGBpbAaDCfcf
 a6Ku0WynODMEmqcGNUap/Ty2yOXcgWQE9JJv00ugkU3p3UDlh50QjtleSsuDUm6S192/
 Y/lIazqzXuyzWsxEkeo5pBBHvYLkPBovXMyokzA6htKbJTuOs4iYrTZC+cdLK61LNZ5b
 56tA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1798648496; x=1799253296; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eIwMVBBoNBuoJo2wrTE3KWNlJ2u/aJp9TB2NAMRkMRM=;
 b=WCcGUIU7YJpwRKID9FpuccCgpPkcFB6VO255rPlWwqc4yOSDmOqhFbwdu4LSAtQRBm
 OBdukVzOfYJgEHogkSq6vw+voTGjPiS4E0f7tDtJAUirvSE+QSNApNYWJzrMKuC7lSUa
 nkptc15uvUO9hgFE70Q9IUYOthGqHKDCIiwDg6uh1ruUzXi+0V6hmDGgbead5SWThfxO
 xtmgmQZNV9CsKSOycl/Bktt2DAacersuR8DnOwvrcwkhV244B0XTWnYAU1F16qQxiiTd
 u/OuSfVrXC1f3zCoafl/ka/+x6z0ixJtnbewXFiXa2WFYIyyW0vM0u+WUSUpMzrUt4MP
 aOyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798648496; x=1799253296;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eIwMVBBoNBuoJo2wrTE3KWNlJ2u/aJp9TB2NAMRkMRM=;
 b=lFwGbWEIyep/anWJRR+3sUGlU/Tz9zouzaS7VYtkq4Zs1MpO8J9d13eeDSVtkyoFws
 d4Z5v+l3VA2oG9fJEwr9/8DwKc2pAeZxxHPYb7EbeU91EQI0G/42vw82PJSE2wB0y0X5
 kXenQ3wEPVMa7koK7GEv1J7YCuS0cq4uCzMY+4HH1ma1D3D/13chPITBCfZJ5p+EAzjP
 DYXIyTcdfYE+760hfxJ5FOOnqzi7r1an0Fj1N/lKgozDiuXHEyxnzE7hhy7bgM6/sY1E
 hUgIAV3EI7Q6SFDAVKFCCibmaPSbwTiO8z1TOJogFIlYG2CRfxqCdSg/oqwRK/PutS9q
 p4GA==
X-Forwarded-Encrypted: i=1;
 AL+hErEhBiAeEugNXX0oeVSPG+ISZ+xKYH/HWEsyu337MkfFoZJc6/1QdTLAsoQ524H+ntZuCsJ4S2q8uTvU@nongnu.org
X-Gm-Message-State: AB4q+uFO0q+Yxbj2vfaswwmV9aRfHrFne0+fqyg56nQAaZDncK2riT0G
 lPVzaQ+5ikNmGh6qerKWQ3ty8bC+iO5bnMvfKOj7jAbHGToqdPA+PxaeajVf48atYOctTiI1KLN
 5MeJLCiuA+D4VC8FLF3rdemhDxsI4l+YeiOytPH6ToA==
X-Gm-Gg: AZFdTZcztDqUalG0apbfSbmZSK5G7o755lywTRA4PwtJLJbH6WJ8FB9X6H4cM1IrY58
 /Lyga1dcsF6641fnsEJkOh55A1Ty1t+L8GQMkcOi/LfdC/D0ajdxc8/coFnjP2u2wxMJZXGd0Jh
 XRSHWuxVwMoOIYo2puyO01euBr+hs6qt0mzeL17C7m41k0vOL9iXCiWiPWVJSZiSBMh+9T/1ezm
 I+GP2tnYY9P3Lxo+eVR72HQG9wGENGchaiF3+hCb+Zg8HGd0e6pDafvEr50vsr6xagQQYir1fs6
 jBJbUzKKJx0+yClMbtxw68w9Q4RWQ+Fa+gASBu71Ci2+NEh/t5QYKTsCFHo5IDI3NbKmrT/m5b9
 ehRlw/xBHld/IPnq9WdkSRTu49sQxz7zj35Er38g83TKNF82RCtnCdaST4UfSQEVtET8jY+WpFz
 7Af3lqESw1oIER1z09oRySaKcfzxK6J5mIp4FAFSqiDz7zbEMawfFph9Mz6ca3f1+VnztMgsqhb
 xsn
X-Received: by 2002:a05:6809:2408:10b0:58c:f9b1:98dd with SMTP id
 5614622812f47-58cf9b19beemr10338743b6e.7.1798648495714; Wed, 30 Dec 2026
 08:34:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225-test-riscv-fs-tb-flags-v1-1-716a59b0267a@gmail.com>
 <b0c64c1a-fcbf-45a2-8059-649fd583dab6@oss.qualcomm.com>
In-Reply-To: <b0c64c1a-fcbf-45a2-8059-649fd583dab6@oss.qualcomm.com>
From: Max Chou <max.chou@sifive.com>
Date: Thu, 31 Dec 2026 00:34:45 +0800
X-Gm-Features: Aa3M54pmm7wmTscYE2sVhEj9T9I6CidEnYc1of6UGsLaAZU8f8OnBMA2LNAHpAU
Message-ID: <CANiaA1u7_jgdTFYc84UrFnYO=nWSdnumgY94d=PD86uzGXBJCg@mail.gmail.com>
Subject: Re: [PATCH RFC] target/riscv: fix mstatus.FS dirty tracking across
 chained TBs
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000a9c8a40663dc7c2f"
Received-SPF: pass client-ip=2607:f8b0:4864:20::32c;
 envelope-from=max.chou@sifive.com; helo=mail-ot1-x32c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000a9c8a40663dc7c2f
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 04:00 Daniel Henrique Barboza <
daniel.barboza@oss.qualcomm.com> wrote:

>
> Please add a:
>
> Fixes: 055b0d88ee ("target/riscv: Set mstatus.FS dirty when scalar FP
> raises exceptions")
>
>
> The patch LGTM:
>
>
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>
>
> But it would be nice to hear if Max has comments/reservations about it.
> Max,
> feel free to chime in.
>
>
> Thanks,
> Daniel
>


Hi Daniel,

Thanks for the ping. I'm planning to review this patch soon and will share
my feedback with you and the list.

Regards,
rnax

--000000000000a9c8a40663dc7c2f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div>On Wed, Dec 30, 2026 at 04:00 Daniel Henrique Barboza &lt;<a href=3D"m=
ailto:daniel.barboza@oss.qualcomm.com">daniel.barboza@oss.qualcomm.com</a>&=
gt; wrote:</div><div><div class=3D"gmail_quote gmail_quote_container"><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex" dir=3D"auto">
<br>
Please add a:<br>
<br>
Fixes: 055b0d88ee (&quot;target/riscv: Set mstatus.FS dirty when scalar FP =
raises exceptions&quot;)<br>
<br>
<br>
The patch LGTM:<br>
<br>
<br>
Reviewed-by: Daniel Henrique Barboza &lt;<a href=3D"mailto:daniel.barboza@o=
ss.qualcomm.com" target=3D"_blank">daniel.barboza@oss.qualcomm.com</a>&gt;<=
br>
<br>
<br>
But it would be nice to hear if Max has comments/reservations about it.=C2=
=A0 Max,<br>
feel free to chime in.<br>
<br>
<br>
Thanks,<br>
Daniel<br>
</blockquote><div dir=3D"auto"><br></div><div dir=3D"auto"><br></div><div d=
ir=3D"auto"><div style=3D"font-size:inherit" dir=3D"auto">Hi Daniel,<br sty=
le=3D"font-size:inherit"><br style=3D"font-size:inherit">Thanks for the pin=
g. I&#39;m planning to review this patch soon and will share my feedback wi=
th you and the list.<br style=3D"font-size:inherit"><br style=3D"font-size:=
inherit">Regards,<br style=3D"font-size:inherit">rnax</div></div></div></di=
v>

--000000000000a9c8a40663dc7c2f--

