Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C849B606A31A
	for <qemu-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 15:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jUFq66uB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYmXH-0002HJ-Sj; Wed, 02 Dec 2026 10:46:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYmXF-0002GW-TF
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 10:46:21 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYmXE-0002uc-Bp
 for qemu-riscv@nongnu.org; Wed, 02 Dec 2026 10:46:21 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67c58f18765so10517782d50.1
 for <qemu-riscv@nongnu.org>; Wed, 02 Dec 2026 07:46:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796226379; cv=none;
 d=google.com; s=arc-20260327;
 b=q8Uvj43tx2WEHbooxylSdBrMgLf7DfVtx7VFhIlYZiO7G2KvWnKGb7x+jHyn4t0ybd
 b/GvtRiLs66SIGdxvRu82nsCAbTp3VZk5vZkrYQ7ykf9n9OYjdOWAa7Mm3Y2F/FUdA7M
 XDwCTy5XfxT9k8EwKUBgAYLR4Vql/zp60VTkWdbOKBZIpr/LffFa5RCvbmpqhyA/nywU
 7BBncOcmhmLCmVJhpB0zoKv/KmzFSFzJSt9zcWQGEfeZj/fhNVKQQzG1HlFuXdX+xTrg
 AdKhBt+TI1TFo1sRNWpGpHj7YgrI9vL9US1Z4I2QPVrty0L6JiJfairbs4tXJrBb9BEC
 t0tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Ea6XI65edBhdQr8vwHReNcwXSAkxMbk5B9FLkxqp7To=;
 fh=2UdyIckj4JwsRp4TDmv4WiiL0y+jHAM1JdBNajUSL/8=;
 b=RtQfnq+y5o5+jXxb4Ws7KsBsdwEckFNYz280DvoSW9Yu3c+cVa2gS/itF3rV1dEOGy
 1l2c7yVhgIoyUFwb7/cgui9ONfgkONJtlkqevXr6OrMuFA2tt14dbWtznlCQnYcwjlcM
 3LUGti2NpuH8C74//m/Ea+gKovzJUqOOU51lf7zZbf18uTPo71hIkQL52WC0IebnYDHF
 GNlRDCx/+8A2j6JbtuDuWqQ4p+n5yjIB3x+UAFQAzilbIyL5ZU5oe7OIra/uqpkuwdG4
 YrtEQhbotSV8e3b8cxmZZqjK03zUagpHc3daTLZRgxQnAkavmIhbBbNnxFHEkVFBapYn
 iBzw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796226379; x=1796831179; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ea6XI65edBhdQr8vwHReNcwXSAkxMbk5B9FLkxqp7To=;
 b=jUFq66uBtLwPAnAeFElWjW+IlV1XaWNrzqSRwmAabvURe1RgE5AtbNS5rUanUs05pv
 i0xg0b/bSe33Bm4gZWb0LA/3pUV7GnAzA3XqoYYcpZ2QD4sXlXZKTFwiU7UCSg8HdbJj
 xnvmi78FeRLxwG9+BjoDXPXlu2gVkRm3OQVNLcdGxZ5ZK3PZZufI8L6jJ0F+oiVb8Uhd
 V4Y2gN9Ch4MfFXg1q6+2vU8e1i3d2QULkq4IKGsTEp/GgyUi2Z0OOeNlGlyHPTTQljEz
 DJaUOhe5ZywmE3ySFXc3OcMtPWXZ2QDY8HbdhMYEmH4EaRNNdtIF3ZEiMkgm0DAC9wYV
 y0sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796226379; x=1796831179;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ea6XI65edBhdQr8vwHReNcwXSAkxMbk5B9FLkxqp7To=;
 b=UrwP2SPGUCXZ59E11izKZhr5RJ+tM3+b2LaIDEhtY0pxae9usmLLsUNFHygo5qVlg/
 VkCV1SWlBeL4VnYHJXDS+K5I4GbiwOgpfzbyPggE+UGT2e7KMB2Oj+AM+KOoIU//3+WF
 6O1HLay5oMgrXiS3INNT7449O7wn4IZMOOaMVHlcnuCjMk4JlDLmeZuy2pKu0GYnWY9c
 uhEl9LmhhifLCwKUQbIJ8PWKoUmIEtiRGbb9etcggIyEuWMvHHQVixJTc1HV2Zpn9eb1
 IbKGqU85OYD/BRzdv8c5SaA0HWQGvuypNT8Ueif4T2rcrll4ia8dbZyYTSZTJcNd3zpV
 detQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGl4PnV2G8Fb2S480WGfmz6ctSB/kk6W+H77M1NnFYn5LZA710tYDX8Q6UyQAdTJl1QlW7YdKTKJnam@nongnu.org
X-Gm-Message-State: APuU4Z90Wk46UJh3uR0cKGXsJq6d+FAal7qRc17FeMk35pAaJyIiyr1C
 i1U+r/g03fgcmNJSKUi+ZKnHLOT30UM+jhrNzcFlly13XEVK0qUbEMGYRGsg1puy0FOWWuVkZbf
 ARlkABfXkvgEmeyUY+YCWaJ03A3XcOAPMxthaMctCdA==
X-Gm-Gg: AZFdTZfbWgkmQrazNolWI1ScfCRMCAlUGqM1YnrXHMuvaT37TxhH5sqLCpKhivotX75
 N79tz35+SEV9Pl7hviNrL/grCPWzvreo0PhPKdHQ9utFGWT365ZW7Yy/JhahKiv1X1G4GeKhpJ+
 G5CJWIQkpGbt2xCqMPRk9pBerdJ7f+m1Pv5RDuJ/NaWJW1tAUB32weBn2xeSULBGUuC5JJUbfdN
 WQVQRDM5uT+Xi5q3QSgHLTPGUX6X32kOeSTLGKGlHnRMOxGMvdmhTH17qUL8Ik3gbemz4rDc5gN
 tCywB2GheA1O/Lj8YYiZhonHi1VHwJ8BfmaYQqfxCia1z3IllLHwCMY5JfDLSSMA6SgJJ8r3B1D
 f/S6ZHNUi2m0g3lhUZc674pXq6Q/AWMsyvg4Ys6tTaavsAHWWDfNk78MYbYXXnhz5yZjIW6htNY
 7IsCy+NHvpzSrwpQ2wHQK0
X-Received: by 2002:a05:690e:d5b:b0:67d:f1f8:d147 with SMTP id
 956f58d0204a3-67df443b9cfmr12910959d50.42.1796226378738; Wed, 02 Dec 2026
 07:46:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260209115846.2276651-1-jim.shu@sifive.com>
 <7be3b4f7-7516-40ab-8a95-b3b4a2aea095@linaro.org>
 <CALw707rbMvg1mf1S_3qiqDWbZ0qjzgx4UJ9pUGmQODKWttKFyQ@mail.gmail.com>
 <08c5f243-5aaa-4fe2-bc71-6a3fd9a1914e@linaro.org>
 <CALw707pP_5a_EeUQLRw51nLCoFo4vKkKPGaVtJJdWEqR8K-u-A@mail.gmail.com>
 <CAFEAcA8V-eNMTF6dmR2AHwSjWj_MWaijgG_inepf62BRLYo8DQ@mail.gmail.com>
 <CALw707pb5iKy-CAnVn-npdP8NRGwaz+yZKGi2ZbjafqNLNJtKw@mail.gmail.com>
 <CALw707ozF4se+s7CUYNHY+f7xHCc5mqMiQQf+GK8eM1WrjN1qg@mail.gmail.com>
 <CAFEAcA-O1OsvisDF9CiFXvKS-2FDG=+mrxU27w+HfyQpRiF1eQ@mail.gmail.com>
 <CALw707rzojpHmatHeP5LJqhEcvd8ZiU=a2+EC23H3nvS=yZf1Q@mail.gmail.com>
 <de3aa31c-ae07-4e6b-adad-630e7e6fd74c@oss.qualcomm.com>
 <87jylr3nv2.fsf@draig.linaro.org>
 <dbfeb597-3959-4d28-a9f8-9f238ee63855@oss.qualcomm.com>
In-Reply-To: <dbfeb597-3959-4d28-a9f8-9f238ee63855@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 2 Dec 2026 15:46:06 +0000
X-Gm-Features: Aa3M54rcs1HQP-YwdzIMJQnw3WGKoURd6-tTSepUWG9vPv7D06K8QSUjGxLrR8I
Message-ID: <CAFEAcA_Kc_Q1F_2TPZqoPs4rT8h8cG024Nrep2FasP6vNqgGzA@mail.gmail.com>
Subject: Re: [PATCH] exec: Add RISC-V WorldGuard WID field to MemTxAttrs
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Jim Shu <jim.shu@sifive.com>, Richard Henderson <richard.henderson@linaro.org>,
 qemu-devel@nongnu.org, 
 qemu-riscv@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Xu <peterx@redhat.com>, David Hildenbrand <david@kernel.org>, 
 =?UTF-8?Q?Cl=C3=A9ment_Mathieu=2D=2DDrif?= <clement.mathieu--drif@eviden.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, philmd@mailo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb133.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 14:58, Daniel Henrique Barboza
<daniel.barboza@oss.qualcomm.com> wrote:
>
>
>
> On 12/2/2026 8:48 AM, Alex Benn=C3=A9e wrote:
> > Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> writes:
> >
> >> Hi everyone,
> >>
> >>
> >> Sorry for arriving 5 months late.  From what I read from these discuss=
ions this
> >> patch has no blockers and all we need is probably a rebase and a resen=
d as soon
> >> as the next merge window opens.  Is this a fair understanding?
> >
> > I think the general idea is ok, did you get a chance to look at my
> > previous approach that I mentioned up-thread?
>
> I did.  Seems like we can use that MemTxRequesterType approach, or someth=
ing
> close to it, to handle this WorldGuard requirement. Jim, care to comment?

No, that doesn't sound right to me. Alex's MemTxRequesterType is for
disambiguating different uses of the requester_id field (i.e.
"who is sending this transaction?". The WorldGuard information is more
like the existing Arm "space" field, it is "what are the rights
this transaction has (what can it see)?". If you need to expand the
use of requester_id then we should work on the general lines
Alex suggests, but my impression from the thread was that you
don't need that. If you don't need it then we shouldn't block
the functionality you do need behind reworking something that's
not really related/required.

thanks
-- PMM

