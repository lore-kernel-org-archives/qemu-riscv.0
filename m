Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C79606A32D
	for <qemu-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 13:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TBRT/SCK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbHTN-0002Ij-Iz; Wed, 09 Dec 2026 08:12:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbHTL-0002HJ-6d
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 08:12:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbHTI-000159-6Y
 for qemu-riscv@nongnu.org; Wed, 09 Dec 2026 08:12:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796821954;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vSej2Omw6QwtZ70vbEZ9MscRVAqrmzN0IlpG1Vh9UhI=;
 b=TBRT/SCKpYkWmeAPVbJI8AhmzKDO9dop8YbzEqyCpM8kQWs5hKkPLsdajCEplT4piJXaWS
 yQ4QjZN1bSVpndUKIrkjNhxlrilSeSrOMcxsoyybJ/vg2DT9FHQsCsGNQePmoJbOXwpWFb
 HQPqpvKQX7fp6fTo+yMOCe1qWSFYut0=
X-MC-Rep: binary re single
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-198-a3VsM5-wME6dzewy4aextQ-1; Wed, 9 Dec 2026 13:12:33 +0000
X-MC-Unique: a3VsM5-wME6dzewy4aextQ-1
X-Mimecast-MFC-AGG-ID: a3VsM5-wME6dzewy4aextQ_1796821952
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-cd5fd34fee0so638549a12.3
 for <qemu-riscv@nongnu.org>; Wed, 09 Dec 2026 05:12:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796821952; x=1797426752;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vSej2Omw6QwtZ70vbEZ9MscRVAqrmzN0IlpG1Vh9UhI=;
 b=kDPpolydFgT45l6it70ZKjgK+lyBCzXGpYs0ugewVlD2gX2lbyGRLiRNqMqZ8Nw1rv
 65N8X5q49IIWQcnL+LzBeEGY0uHbvFhTmmiikTkx9K24dTvssDDcKrXTD0NXHy/TNgcc
 KAzGvmZCdj7HaHJZNUYl+J63+gdFkiYsxapwYXSnFvHBnXIloAsp1WlOWnr67uOD1hQM
 VIPpcg5bwKQq493lMFzfcS9nnZEe/m4okChnJuo76Q6I/F9tY7jOIPQ5pFdTD8JbivKD
 ElcxNbOB6jDs9lGGgtyf3ICSsma92YVOqFl5QL2DIwKDRJTXrhnpU8uVE/T5w4zuAvY/
 X8lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF1/v79k2lGcV+7vLVVz3kV4VGD2r9ujbk/WZpl0QeFpWaqMsv44R5sYJSgYr/XoU8WMP5pRS23+yCw@nongnu.org
X-Gm-Message-State: AB4q+uEnX28R2HfF7vjum9v4LZBUQ8TVGjM3yquIRKibPYhHinbe4YQ6
 qNKyc1m/4Mvp+Z6C2sRq0ATqe9r2L8InGSIPr4nHmYOm9WJDQKJXrSDrpVZBFNQSJ/oXnzlnqv9
 v8s0lKgNL02xuWSG7wizX1mJzOXvrSHm+8gGOHmuErTuP30facs8m4BZyK0r3hCdcWJ0oYdNFYU
 /WnEJV7jyDL8s1isp8E35aouhZi0XLVFw=
X-Gm-Gg: AZFdTZcxqJ/ew3CX6dzwxiGEMThchehxFa4tVgFvlaMrSh+K9QVcDTZ+FbO7Shduo1y
 wr+MJ4EhNHhqTjDgwKyOepF/4BTEL9f+pWQJ8pc7tIxBwM0ZcRdBYABmctF99memNFaeCMm5DdU
 HZAxSXf1LIfJb0NxN9LdIRrRphZwJejiIc/b1hMJC//4fSifikbSu7zIZuhyP3VgVXhwSoAsiL5
 uiRhc0807W2UG3msenOHepHUbV/VRE/Y3dov4RK2a4Ot6w8WafROa/tYPKI11kb/HOqC0D0dt5r
 BQ==
X-Received: by 2002:a17:90b:6cf:b0:39e:21a7:5df5 with SMTP id
 98e67ed59e1d1-3b86f6ebdd2mr2990122a91.24.1796821951905; 
 Wed, 09 Dec 2026 05:12:31 -0800 (PST)
X-Received: by 2002:a17:90b:6cf:b0:39e:21a7:5df5 with SMTP id
 98e67ed59e1d1-3b86f6ebdd2mr2990096a91.24.1796821951324; Wed, 09 Dec 2026
 05:12:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261022-query-reg-v3-0-7ad902b9a7cf@redhat.com>
 <20261022-query-reg-v3-13-7ad902b9a7cf@redhat.com>
 <9b038f45-04f7-4753-9ac9-d1836d16058a@vivier.eu>
In-Reply-To: <9b038f45-04f7-4753-9ac9-d1836d16058a@vivier.eu>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 9 Dec 2026 17:12:19 +0400
X-Gm-Features: Aa3M54qyB3Q41ZTt_To7-P7952Abk8GWVCUw3O8-wT6q1bnMXQ5_SMyWrNYPZ0E
Message-ID: <CAMxuvaxLqnNYA+VjTmY8V5THtKq2NytC30i=KxFxi6afC7ULhw@mail.gmail.com>
Subject: Re: [PATCH v3 13/18] target/m68k: expose system registers to monitors
 via gdbstub
To: Laurent Vivier <laurent@vivier.eu>
Cc: qemu-devel@nongnu.org, "Dr. David Alan Gilbert" <dave@treblig.org>, 
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Peter Maydell <peter.maydell@linaro.org>, 
 Chinmay Rath <rathc@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Glenn Miles <milesg@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, Max Filippov <jcmvbkbc@gmail.com>,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Artyom Tarasenko <atar4qemu@gmail.com>, Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Warner Losh <imp@bsdimp.com>, Kyle Evans <kevans@freebsd.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9USvbj0toMnZW3g3FC1CHQ4SIZV_Pdl7UHfomCO4PqM_1796821952
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Mon, Nov 2, 2026 at 4:00=E2=80=AFPM Laurent Vivier <laurent@vivier.eu> w=
rote:
>
> Le 22/10/2026 =C3=A0 12:56, Marc-Andr=C3=A9 Lureau a =C3=A9crit :
> > Replace the HMP-specific MonitorDef with a GDB feature that exposes
> > supervisor stack pointers (ssp, usp, isp), function code registers (sfc=
,
> > dfc), MMU registers (urp, srp, dttr0/1, ittr0/1, mmusr) as read-only
> > system registers through the internal GDB coprocessor interface.
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   configs/targets/m68k-softmmu.mak |  2 +-
> >   gdbstub/gdb-xml/m68k-system.xml  | 32 ++++++++++++++++++++++++++
> >   target/m68k/cpu.c                | 22 ------------------
> >   target/m68k/helper.c             | 49 +++++++++++++++++++++++++++++++=
++++++++-
> >   4 files changed, 81 insertions(+), 24 deletions(-)
> >
> > diff --git a/configs/targets/m68k-softmmu.mak b/configs/targets/m68k-so=
ftmmu.mak
> > index 0bc889f326e3..f3ac9b74c862 100644
> > --- a/configs/targets/m68k-softmmu.mak
> > +++ b/configs/targets/m68k-softmmu.mak
> > @@ -1,4 +1,4 @@
> >   TARGET_ARCH=3Dm68k
> >   TARGET_BIG_ENDIAN=3Dy
> > -TARGET_XML_FILES=3D cf-core.xml cf-fp.xml m68k-core.xml m68k-fp.xml
> > +TARGET_XML_FILES=3D cf-core.xml cf-fp.xml m68k-core.xml m68k-fp.xml m6=
8k-system.xml
> >   TARGET_LONG_BITS=3D32
> > diff --git a/gdbstub/gdb-xml/m68k-system.xml b/gdbstub/gdb-xml/m68k-sys=
tem.xml
> > new file mode 100644
> > index 000000000000..0a91be0edc00
> > --- /dev/null
> > +++ b/gdbstub/gdb-xml/m68k-system.xml
> > @@ -0,0 +1,32 @@
> > +<?xml version=3D"1.0"?>
> > +<!--
> > +  SPDX-License-Identifier: GPL-2.0-or-later
> > +-->
> > +<!DOCTYPE feature SYSTEM "gdb-target.dtd">
> > +<!-- System-register values are read-only; writes are ignored. -->
> > +<feature name=3D"org.qemu.gdb.m68k.system">
> > +  <reg name=3D"ssp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"usp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"isp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
>
> I think ssp, usp and isp can be type=3D"data_ptr"

Yes, let's treat them like "sp"

>
> > +  <reg name=3D"sfc" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"dfc" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"urp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"srp" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"dttr0" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"dttr1" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"ittr0" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"ittr1" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +  <reg name=3D"mmusr" bitsize=3D"32" type=3D"uint32"
> > +       group=3D"qemu-debug" save-restore=3D"no"/>
> > +</feature>
> > diff --git a/target/m68k/cpu.c b/target/m68k/cpu.c
> > index 9b52ad5fc234..ad7303305848 100644
> > --- a/target/m68k/cpu.c
> > +++ b/target/m68k/cpu.c
> > @@ -25,7 +25,6 @@
> >   #include "disas/capstone.h"
> >   #ifndef CONFIG_USER_ONLY
> >   #include "migration/vmstate.h"
> > -#include "monitor/hmp.h"
> >   #endif
> >
> >   #include "cpu.h"
> > @@ -666,32 +665,11 @@ static const VMStateDescription vmstate_m68k_cpu =
=3D {
> >       },
> >   };
> >
> > -#ifdef CONFIG_HMP
> > -static const MonitorDef m68k_monitor_defs[] =3D {
> > -    { "ssp", offsetof(CPUM68KState, sp[0]) },
> > -    { "usp", offsetof(CPUM68KState, sp[1]) },
> > -    { "isp", offsetof(CPUM68KState, sp[2]) },
> > -    { "sfc", offsetof(CPUM68KState, sfc) },
> > -    { "dfc", offsetof(CPUM68KState, dfc) },
> > -    { "urp", offsetof(CPUM68KState, mmu.urp) },
> > -    { "srp", offsetof(CPUM68KState, mmu.srp) },
> > -    { "dttr0", offsetof(CPUM68KState, mmu.ttr[M68K_DTTR0]) },
> > -    { "dttr1", offsetof(CPUM68KState, mmu.ttr[M68K_DTTR1]) },
> > -    { "ittr0", offsetof(CPUM68KState, mmu.ttr[M68K_ITTR0]) },
> > -    { "ittr1", offsetof(CPUM68KState, mmu.ttr[M68K_ITTR1]) },
> > -    { "mmusr", offsetof(CPUM68KState, mmu.mmusr) },
> > -    { NULL },
> > -};
> > -#endif
> > -
> >   #include "hw/core/sysemu-cpu-ops.h"
> >
> >   static const struct SysemuCPUOps m68k_sysemu_ops =3D {
> >       .has_work =3D m68k_cpu_has_work,
> >       .get_phys_addr_debug =3D m68k_cpu_get_phys_addr_debug,
> > -#ifdef CONFIG_HMP
> > -    .monitor_defs =3D m68k_monitor_defs,
> > -#endif
> >   };
> >   #endif /* !CONFIG_USER_ONLY */
> >
> > diff --git a/target/m68k/helper.c b/target/m68k/helper.c
> > index 5f91d206f596..1a29eaaf37f6 100644
> > --- a/target/m68k/helper.c
> > +++ b/target/m68k/helper.c
> > @@ -123,6 +123,48 @@ static int m68k_fpu_gdb_set_reg(CPUState *cs, uint=
8_t *mem_buf, int n)
> >       return 0;
> >   }
> >
> > +#ifndef CONFIG_USER_ONLY
> > +static int m68k_gdb_read_system_register(CPUState *cs, GByteArray *buf=
, int n)
> > +{
> > +    CPUM68KState *env =3D cpu_env(cs);
> > +    static const int stacks[] =3D { M68K_SSP, M68K_USP, M68K_ISP };
> > +
> > +    if (n >=3D 0 && n < ARRAY_SIZE(stacks)) {
> > +        int sp =3D stacks[n];
> > +
> > +        return gdb_get_reg32(buf, env->sp[sp]);
> > +    }
>
> Why do we need stacks[]?
>
> Could it be:
>
> > +    switch (n) {
>
>         case 0: case 1: case 2:
>             return gdb_get_reg32(buf, env->sp[n]);

yes, thanks for the suggestion

>
> > +    case 3:
> > +        return gdb_get_reg32(buf, env->sfc);
> > +    case 4:
> > +        return gdb_get_reg32(buf, env->dfc);
> > +    case 5:
> > +        return gdb_get_reg32(buf, env->mmu.urp);
> > +    case 6:
> > +        return gdb_get_reg32(buf, env->mmu.srp);
> > +    case 7:
> > +        return gdb_get_reg32(buf, env->mmu.ttr[M68K_DTTR0]);
> > +    case 8:
> > +        return gdb_get_reg32(buf, env->mmu.ttr[M68K_DTTR1]);
> > +    case 9:
> > +        return gdb_get_reg32(buf, env->mmu.ttr[M68K_ITTR0]);
> > +    case 10:
> > +        return gdb_get_reg32(buf, env->mmu.ttr[M68K_ITTR1]);
> > +    case 11:
> > +        return gdb_get_reg32(buf, env->mmu.mmusr);
> > +    default:
> > +        return 0;
> > +    }
> > +}
> > +
> > +static int m68k_gdb_write_system_register(CPUState *cs, uint8_t *buf, =
int n)
> > +{
> > +    /* These registers are exposed for inspection only. Ignore writes.=
 */
> > +    return 4;
> > +}
> > +#endif
> > +
> >   void m68k_cpu_init_gdb(M68kCPU *cpu)
> >   {
> >       CPUState *cs =3D CPU(cpu);
> > @@ -135,7 +177,12 @@ void m68k_cpu_init_gdb(M68kCPU *cpu)
> >           gdb_register_coprocessor(cs, m68k_fpu_gdb_get_reg, m68k_fpu_g=
db_set_reg,
> >                                    gdb_find_static_feature("m68k-fp.xml=
"));
> >       }
> > -    /* TODO: Add [E]MAC registers.  */
> > +    /* TODO: Add [E]MAC registers. */
> > +#ifndef CONFIG_USER_ONLY
> > +    gdb_register_internal_coprocessor(cs, m68k_gdb_read_system_registe=
r,
> > +                                      m68k_gdb_write_system_register,
> > +                                      gdb_find_static_feature("m68k-sy=
stem.xml"));
> > +#endif
> >   }
> >
> >   void HELPER(cf_movec_to)(CPUM68KState *env, uint32_t reg, uint32_t va=
l)
> >
>
> Otherwise it looks good to me.
>
> Thanks,
> Laurent
>

