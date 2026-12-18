Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14674606A693
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=IqDaUCTJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeeaS-00019W-9Z; Fri, 18 Dec 2026 15:29:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeaM-00018W-AA
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 15:29:50 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeaK-0000sq-Cy
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 15:29:50 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso1606108b3a.2
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 12:29:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625786; cv=none;
 d=google.com; s=arc-20260327;
 b=JlIIvdu7j7xlbxOXJT6B+55iDuVndilv3d80WZuDOHIf/DdBHgk8Th4eVZcPSjt9lh
 U8or9Z94EV7ojF7o1Fl4U1PltsOnGezgm5Qt1nLBCoiWA3FOXnX1NsTIpSCefvLhJBCt
 bj/7Yf46WWqiN4ZnOa2stGFqW8bzKhApx5+tlGwSRCYKEK5wME0M88MXW/IUX3jm5KnE
 fD4p1Fyv6Zpo7mIV+TmDwKHn0/Wq+qyFv0yx+N44iS4juyCuxovSqK/9K1UEieBH9s0o
 tQpQvuZX8ViIFu3/wVhDnSJ3WxH5UnzsqgbhgmHYawh0qAQfJ060JgXA9R6UQpL+vAXB
 kO0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Rm61/40rT8pab9XFfOcKZpk2etI1XAVZeoX83Rmttic=;
 fh=5/WwN5IGmxLhcqWcil2ooijZJg3nLVoQ8IvufqZvRnM=;
 b=Gkgq9qaEEnlnF3cml6ZJvWs1+L2JQhsQkOmgrblK+fCnkKFv16JFd4Hv4zjU3z172C
 ovyCCTR2LO2zPLUuShoZ6cJ1/JyQA7Gh/xvne0INhme6qpqa/iGMULP55O+fCv1YMrMb
 3bn4HTAUscqQ9dOQJbHP9F5BfyT5jgQnrT7KU+Noxg1XEz/WraQW5egRmlTVo7FUZ1q3
 dETU+5rJkHsRUOkUglUuh2zpkrkMEXIRKmiyrQ9I8dQDW0SEHMT3cYFYHggnJo+v4rzo
 wnO/GkhS3kFXPrs7GV3OUJKbjx+8ptdD9nj0QzCRqZHGh0SY3FNEDaNk1bAHGRu9Y0m/
 hbaw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1797625786; x=1798230586; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Rm61/40rT8pab9XFfOcKZpk2etI1XAVZeoX83Rmttic=;
 b=IqDaUCTJ21uuKW+YnbZDlkGDiCtoH71F+wnwGF/xsMcc3Inpu/atjuFmpocWo+luJ9
 wfIFtT7TCXymgNeqmFcp9Pmjrf3wQFcePSIFuw+e5Y9snICSDBdtZ5ujpI1KLeFvSUjg
 JaP+pjUcOYiNHe+oBTp3qb0sWRlfPxW/Djrd6odwIN2AyFo/I7qMjCW0suJJbDR9DAIE
 uheUgTRJ+UqFV6cqBzJaFjCoKeRMz6hBRjE6N3n/rghJo6nYdxZOQEpeXV7+yG96ghmC
 kGhDbgEWtES/1nIr9dun2cdR7LMVlEl7XHesoV40pa01jX2bXDaKQPmOxx6EFo+sQ+nc
 vQIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625786; x=1798230586;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Rm61/40rT8pab9XFfOcKZpk2etI1XAVZeoX83Rmttic=;
 b=pos2OgsFmrP9yULONBj2UXiZpHA/otcPRFvk86wRMRxgYyiMmim9qYHIMrBPSiV6wr
 MPaX/QVUSMuhjOsC1wUv2OJ16p6xBCR5L1IQIivTft9Lk2qAwPtIw8BzeGGDt/SWgI34
 EhnDeO+PFRgN+o73Imz78sIFtKrxV518RTiEfwfNP6YMmcy2BzWc3mOEvvsuxiA4AMtH
 vsNvUOJZR15rQrsnM6yMcG0wP4YfuIWPhMHmMgZJUTJtSpHgi9+HALv1WHys1wEXtGyP
 t9UdQeAwyHuIcYJey65iBiAzzeCIAGSSfbJUDVWxc3MFKbymxKyUOaoWT5Y29qE8FVdI
 5RIw==
X-Forwarded-Encrypted: i=1;
 AL+hErEAdyafoWmXfQPPsU84ztyK2JT69jMcfNoww5gfCNOgk1KG86hbghpJy84Yti4khGBzqqiPHo9D19TR@nongnu.org
X-Gm-Message-State: AB4q+uFu2Zerbn2IG2GHSr3IbpjnPlxwhPGC8dn49JsgBkUFPAzb4T1a
 /TbjtkgzugG/zSOdShwRjlEPl1r5rHLiR+/dNwHFxkAzqtmtMnpLqIb3TplvjmgUa0Z1X/NBkyv
 3F/6v2DEJ1+ZnP0CHlArO0SSDBOJIGiCMJRWIWhSWhw==
X-Gm-Gg: AZFdTZcmxm6H3MSeq0mUm6WIIRn6uMlPNAUKx0PIIX6o5HkSmserzuHKDhw1wXp28XR
 D5xKSo3emKlgUFw4c+rMKwB3G1WJ1H/xouzKDbi6ZiGnsSmsVq9gsBkBOGGFMoHrSNFS6OWZn02
 LmId81qmmYp+FommfQ8Fd5JzOO3YbbbyqUx0AtuFxm5+OQfuEO31mffEsGjMGzgPJjlnhgL9JFa
 sXH3i9FHYQkD+L+gHVrxtFTTeS65jRqyZ8YYpQ2X55+wVybNmVy5fIqxA7l57NwS2VE1d7d9dDx
 PM+dlxTdh20jyZm/0e9LRy8Z2zaVYoiaXlQN2FPVc3Juq7JRQpWqG1YqmbdCrmuIa5rs1AyZ3Tl
 iW1bFefAPJ6yWk1WfiRSq41pfK7/quH6+36WfdDd0n3XrFT6trrLxr6VpOs81xK9S3+zoFa5mC3
 BjmI10Iru6yfduvvrznQGAXB0GOkLCXEoFO5h0G1Vvgt6AaC2XOCLwrNgxqfA=
X-Received: by 2002:a05:6a00:806:b0:8e3:beab:f56f with SMTP id
 d2e1a72fcca58-8f22c5cffc1mr2897047b3a.42.1797625786386; Fri, 18 Dec 2026
 12:29:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
 <20261217124351.502357-3-irtaza.hyder@10xengineers.ai>
 <b1182869-4ca2-4239-8ec1-710c179cff40@oss.qualcomm.com>
In-Reply-To: <b1182869-4ca2-4239-8ec1-710c179cff40@oss.qualcomm.com>
From: Irtaza Hyder <irtaza.hyder@10xengineers.ai>
Date: Sat, 19 Dec 2026 01:29:34 +0500
X-Gm-Features: Aa3M54qiIJh6wGoVKmWJ3V2P7ussy5rLkH0iQWgNMY_wtkia9e5E6rZ-We1KwrU
Message-ID: <CAPF+SGc4BXs2cQCKsp0Lt2tjJO2UA=d9AJ+GqFkq8QnkxVWO=w@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/intc/riscv_aplic: zero APLIC target[i] reserved
 fields
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, alistair.francis@wdc.com, 
 palmer@dabbelt.com, liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com, 
 chao.liu@processmission.com
Content-Type: multipart/alternative; boundary="0000000000006fdadc0662ee5ea6"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=irtaza.hyder@10xengineers.ai; helo=mail-pf1-x42a.google.com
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006fdadc0662ee5ea6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I have submitted a v2 patch with the requested changes:
https://lore.kernel.org/qemu-devel/20261218202231.563025-1-irtaza.hyder@10x=
engineers.ai/

On Fri, Dec 18, 2026 at 6:48=E2=80=AFPM Daniel Henrique Barboza <
daniel.barboza@oss.qualcomm.com> wrote:

>
>
> On 12/17/2026 9:43 AM, irtaza-10x wrote:
> > The AIA specification Section 4.5.16 defines register target[i]'s
> > reserved fields as:
> > 1. bits 17:8 in direct delivery mode
> > 2. bit 11 in MSI delivery mode.
> >
> > Write to target[i] overwrote the reserved bit fields, leading to readin=
g
> > the reserved fields as 1 instead of spec mandated read-only 0.
> >
> > Added hardcoded masks to ensure writes to target[i] keep reserved bits
> set
> > to 0.
> >
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5183
>
> Please also add:
>
>
> Fixes: e8f79343cfc8 ("hw/intc: Add RISC-V AIA APLIC device emulation")
>
> > Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
> > ---
>
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>
>
> >   hw/intc/riscv_aplic.c | 5 ++++-
> >   1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
> > index b35dcf2fdd..2f12eb0c3e 100644
> > --- a/hw/intc/riscv_aplic.c
> > +++ b/hw/intc/riscv_aplic.c
> > @@ -856,8 +856,11 @@ static void riscv_aplic_write(void *opaque, hwaddr
> addr, uint64_t value,
> >               return;
> >           }
> >           if (aplic->msimode) {
> > -            aplic->target[irq] =3D value;
> > +            /* bit 11 is reserved when APLIC in msi mode */
> > +            aplic->target[irq] =3D value & ~(1ULL << 11);
> >           } else {
> > +            /* bits 17:8 are reserved when APLIC in direct mode */
> > +            value &=3D ~(0x3FFULL << 8);
> >               aplic->target[irq] =3D (value & ~APLIC_TARGET_IPRIO_MASK)=
 |
> >                                    ((value & aplic->iprio_mask) ?
> >                                     (value & aplic->iprio_mask) : 1);
>
>

--0000000000006fdadc0662ee5ea6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<div><br></div><div>I have submitted a v2 patch with=
 the requested changes:=C2=A0<a href=3D"https://lore.kernel.org/qemu-devel/=
20261218202231.563025-1-irtaza.hyder@10xengineers.ai/">https://lore.kernel.=
org/qemu-devel/20261218202231.563025-1-irtaza.hyder@10xengineers.ai/</a></d=
iv></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"l=
tr" class=3D"gmail_attr">On Fri, Dec 18, 2026 at 6:48=E2=80=AFPM Daniel Hen=
rique Barboza &lt;<a href=3D"mailto:daniel.barboza@oss.qualcomm.com">daniel=
.barboza@oss.qualcomm.com</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,20=
4,204);padding-left:1ex"><br>
<br>
On 12/17/2026 9:43 AM, irtaza-10x wrote:<br>
&gt; The AIA specification Section 4.5.16 defines register target[i]&#39;s<=
br>
&gt; reserved fields as:<br>
&gt; 1. bits 17:8 in direct delivery mode<br>
&gt; 2. bit 11 in MSI delivery mode.<br>
&gt; <br>
&gt; Write to target[i] overwrote the reserved bit fields, leading to readi=
ng<br>
&gt; the reserved fields as 1 instead of spec mandated read-only 0.<br>
&gt; <br>
&gt; Added hardcoded masks to ensure writes to target[i] keep reserved bits=
 set<br>
&gt; to 0.<br>
&gt; <br>
&gt; Resolves: <a href=3D"https://gitlab.com/qemu-project/qemu/-/work_items=
/5183" rel=3D"noreferrer" target=3D"_blank">https://gitlab.com/qemu-project=
/qemu/-/work_items/5183</a><br>
<br>
Please also add:<br>
<br>
<br>
Fixes: e8f79343cfc8 (&quot;hw/intc: Add RISC-V AIA APLIC device emulation&q=
uot;)<br>
<br>
&gt; Signed-off-by: irtaza-10x &lt;<a href=3D"mailto:irtaza.hyder@10xengine=
ers.ai" target=3D"_blank">irtaza.hyder@10xengineers.ai</a>&gt;<br>
&gt; ---<br>
<br>
Reviewed-by: Daniel Henrique Barboza &lt;<a href=3D"mailto:daniel.barboza@o=
ss.qualcomm.com" target=3D"_blank">daniel.barboza@oss.qualcomm.com</a>&gt;<=
br>
<br>
<br>
&gt;=C2=A0 =C2=A0hw/intc/riscv_aplic.c | 5 ++++-<br>
&gt;=C2=A0 =C2=A01 file changed, 4 insertions(+), 1 deletion(-)<br>
&gt; <br>
&gt; diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c<br>
&gt; index b35dcf2fdd..2f12eb0c3e 100644<br>
&gt; --- a/hw/intc/riscv_aplic.c<br>
&gt; +++ b/hw/intc/riscv_aplic.c<br>
&gt; @@ -856,8 +856,11 @@ static void riscv_aplic_write(void *opaque, hwadd=
r addr, uint64_t value,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (aplic-&gt;msimode) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 aplic-&gt;target[irq] =3D v=
alue;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* bit 11 is reserved when =
APLIC in msi mode */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 aplic-&gt;target[irq] =3D v=
alue &amp; ~(1ULL &lt;&lt; 11);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* bits 17:8 are reserved w=
hen APLIC in direct mode */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 value &amp;=3D ~(0x3FFULL &=
lt;&lt; 8);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0aplic-&gt;target=
[irq] =3D (value &amp; ~APLIC_TARGET_IPRIO_MASK) |<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ((value &amp; aplic=
-&gt;iprio_mask) ?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(value &amp; =
aplic-&gt;iprio_mask) : 1);<br>
<br>
</blockquote></div>

--0000000000006fdadc0662ee5ea6--

