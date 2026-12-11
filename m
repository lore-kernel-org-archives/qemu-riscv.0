Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F15606A325
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 14:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dabbelt-com.20260707.gappssmtp.com header.i=@dabbelt-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mvboGxIG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc1Ww-0004kO-Nb; Fri, 11 Dec 2026 09:23:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <palmer@dabbelt.com>)
 id 1xc1Ws-0004jZ-EG
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 09:23:23 -0500
Received: from mail-oi1-x234.google.com ([2607:f8b0:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <palmer@dabbelt.com>)
 id 1xc1Wm-0003FX-Bo
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 09:23:21 -0500
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-4af173320f9so573000b6e.2
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 06:23:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998992; cv=none;
 d=google.com; s=arc-20260327;
 b=JXX4zZiujL9P8/uO59rAlbtJEk+EshXKVVX/yMQ7CqbzgIgxbu0R9Ym2EFtNLE04yI
 KgwxF3Ql8B7F5ZtxBgtfrP4E+8Af9TNsJvmBqyDFzQEyHL/ZCZ4CYMG1o1RkTNVAPLTJ
 R//WRDEx7jvDTNiLTxNNWxe2bCeMePLM+jNKJpvsOetJBERYLgWpaCiPqSIyPLQPWxQg
 YJtXLYITZzIk/0pAPznvqH+Iw4IQE0PmDGTrDRrhDvH2FfAlE5bHb25/9WCo4VAuEOdy
 k/DJSCP7vN1oM53c8CzeVURRFazVSe1CmYiZ4S1hYty1pLhwKwGx5vxd/4O505IJwPMk
 WAFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9KK1e7RgOFvDWYEumOliEl4GHGgyAMpNqTlG6BY60pY=;
 fh=J6cQsaIG/uVVas9Mnj/2zsrkm3Tu8YybEl0Q8oqo3zk=;
 b=aaadulnGyp5jdQT1pM+7Ijf5PLuJojlSfrYjL7G8QTS5KRSX+psoHel5Og6WHVJmb0
 EiSpM0gH3GjHufZYlI+MFgUDVgRhWnxWdFEhxDkzf2zvtHtOLeDOw+AJh3DEiQNm1aJj
 kmga492VfjGdm2lshpO/Rn1inkya4cCb0vSdONfRQ3LRbUhTYQ5JH7hucqm6uKe8bmCj
 SoPhbkH0cQWvspfhfdqdhWg7vBUy3U1LPhZFKPZwBkYwkF9fCdrY7XWrYxd4/VzWh2ty
 CKJcB7uP4a0EL/zDh1X83XmLnrj9idird1ITnVDqzTqISC4OqKYBmm9gjvY+kzx9oZUL
 chJg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dabbelt-com.20260707.gappssmtp.com; s=20260707; t=1796998992; x=1797603792;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9KK1e7RgOFvDWYEumOliEl4GHGgyAMpNqTlG6BY60pY=;
 b=mvboGxIGLCNpJ3K3JaDIfm7jWN9NuQPNWyvi3bcou4D48PW4ZEpI/OgJdv+EcwK9tP
 I5k15KEYc+VM9kzmN3fsxNkTm+HGoeApYvJrM3s+cePil+ck7d3MvWRx+IRviYoY6ENx
 cY13wKcu5FLZmLtl/YCVJgfZJanpuxVlrbC7DPtWENQQ3pSVeEaiph7N6fgn1597VyYq
 e5Es5ZMZNSX0jRmZOqgJrPdyp+vwnCrOZOi4FIGSKTs2szTdr8FNAnQtP11vcMViyol2
 TOkT9DF3/O6zz2BpXKdH6gaekzzT5upYfDnxG7VJlJPC3KnrkiP9j+dFoybLdfr2gQGN
 DODQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796998992; x=1797603792;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9KK1e7RgOFvDWYEumOliEl4GHGgyAMpNqTlG6BY60pY=;
 b=Ic/4V13sAGDXkk+FqAOFV9eJ1MVruwU4k2T8dJspjW2d28CaNbTPTZp+4PC9cNrxHz
 6mD2S0jtkhC1DxSp1Hdw+iVmgyR+4zaX2SFiVlvq48AZB9ClYQTdJRJmZbd8c8gSRaQh
 ISuJZujXnvIrcm68KsMjcMJSvB2uWCFsXzPMgVmK5F0O9sbQ0MpxaoTBS9Tx9viJ5SGs
 Xk9xBHOkPK2SIszNXmjKDUQGwipidrb79tWNnI5+mANNuKTsMx/Au9GmgJnu2mqzzSPb
 s7jPJajC1xF1AdOoYD8P1fv8fFOYCZG02Dc+Bco551F26fg8lg4eWcxjLXnHmY5cK5sj
 wiCg==
X-Forwarded-Encrypted: i=1;
 AL+hErG4kPTPDr3cjhSrt+dwmr0oo19QCCPTl33rnkcHXIqssZ5VvWbTzW2wGs0xjdfg/jYtnY8qqxO8KYN9@nongnu.org
X-Gm-Message-State: APuU4Z9mTik8fCFFGVBVZm8VpCnaCV6tuxJsYrDlgRJNMjkdfY2Elv8b
 BIKpDceflXpVtNnJkK9bqNZ5iq+VYqE9vLdeLBWEKhTM6R+01XhyK6OfmoIKxO9vYk1RbO/7O3+
 y9FmQ7bUMu2a+lvhpLyUYQ6iE+Wzpekd63TLlo6ua6A==
X-Gm-Gg: AZFdTZfxdYOygnwmx64DjQ7UVhMM61cIWIVZ32nrMfkPQloJSdyzZ1/mV0e5mGMy9Nl
 EWIVzUkXXDf03fz5CPBsQqWGSafD2TVC4RkCAKLPPbjV6IBYqropGbS3mxWaWKkCJLck/0H1a/t
 /Xr69R9V1SMUyRpakLNppxhzx2PWW0ezBeWlab852j6UIjbUNPc0w+RPL2uJq3BnB3//eh/l7rI
 Oo/NSKQAbNQj7SogCvcl21Sy4WvcARL3zOFQ9n44IvqNLKxOCQUHqpSVkVHIqUChtYVWIHo6VsU
 P9kGdKWaXRk+0DqGYb+9qZWfiO4q/1XeIpgP4dmlCGSki8nViJvbHyX7za623ULgSCpK9RFa99k
 3IH32wQfvrflPrFA7k5It3Ig1KRr9mwwDjZVXy7MeGJ/gDESMyd60yhK2GC/CTuGr3ak/E7khWR
 KVioleqW5kDYYdIJY2
X-Received: by 2002:a05:6808:c1a5:b0:54e:7cf0:c0b9 with SMTP id
 5614622812f47-57fc63bf948mr2456976b6e.64.1796998992371; Fri, 11 Dec 2026
 06:23:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210054854.68042-1-chao.liu@processmission.com>
 <c056c4aa-499a-4944-9009-13302b911271@app.fastmail.com>
In-Reply-To: <c056c4aa-499a-4944-9009-13302b911271@app.fastmail.com>
From: Palmer Dabbelt <palmer@dabbelt.com>
Date: Fri, 11 Dec 2026 06:23:01 -0800
X-Gm-Features: Aa3M54oVXo9nn_OzlzJGieLheyw-VbmIoE2KuWh1NrzBFUay0vnJR5qdNObS8Tg
Message-ID: <CANs6eMkPoBMSMUEjW2JERxsYyRKQyGm_fOChkmSjmznAezTDNg@mail.gmail.com>
Subject: Re: QEMU RISC-V Community Call
To: Alistair <alistair@alistair23.me>
Cc: Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li <liwei1518@gmail.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::234;
 envelope-from=palmer@dabbelt.com; helo=mail-oi1-x234.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 6:54=E2=80=AFPM Alistair <alistair@alistair23.me> w=
rote:
>
> On Thu, 10 Dec 2026, at 3:48 PM, Chao Liu wrote:
> > On Thu, 10 Dec 2026 14:23:11 +1000 Alistair <alistair@alistair23.me> wr=
ote:
> >
> > > Hey,
> > >
> > > Just a reminder that the RISC-V community call is on Tuesday.
> > >
> > > Let me know if anyone has anything they want to discuss
> > Could you send me the meeting link again? I'd like to add it to
> > my calendar. thx :)
>
> Palmer needs to do that, he is somehow the one who created the
> calendar event that everyone is using

There's a little button down at the bottom of
<https://calendar.google.com/calendar/embed?src=3Dc_74d113e64fdf22e98d2290f=
31c6634b1f6986abe9ef44bbc6246ae7e2959bbc1%40group.calendar.google.com&ctz=
=3DAmerica%2FLos_Angeles>,
that should let you add it to Google Calendar.  You can also get an
ical from <https://calendar.google.com/calendar/ical/c_74d113e64fdf22e98d22=
90f31c6634b1f6986abe9ef44bbc6246ae7e2959bbc1%40group.calendar.google.com/pu=
blic/basic.ics>
if you want to import it into something else.

I can also add people to the invite like a normal calendar, just LMK
if that's easier.


> Alistair
>
> >
> >
> > Regards,
> > Chao
> > >
> > > Alistair
> > >
> > >
> >
> > Sent using hkml (https://github.com/sjp38/hackermail)
> >

