Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B67606A32D
	for <qemu-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 07:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skvh4+KL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeoix-0001yV-V7; Sat, 19 Dec 2026 02:19:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xeoiw-0001xS-CP
 for qemu-riscv@nongnu.org; Sat, 19 Dec 2026 02:19:22 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xeoiu-0002dh-Gz
 for qemu-riscv@nongnu.org; Sat, 19 Dec 2026 02:19:22 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8dc85e3adb1so1274376b3a.0
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 23:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797664759; x=1798269559; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=A9T/mQKJCy/hIeKt0MZwK6N6aCCth4ulsnF2C4Icp6o=;
 b=skvh4+KLyKDHBBYTlW+9LQzPQkvw37+CGS3sPmQXL7z7gkFhIYjGkmGc2Qxo6OYguH
 IuQzzysHfv6HR9vi93zWa4FHnkUymI3rJnPtOv3p/8nlzx8XnkJZgNKvbYJk4u0ufHiN
 I3cTPA9zObdJslvqCqoeJw20rYl1MHlaBPPGDmvkj0id50lU+MoV+q+CRRdYNNpIgmv8
 h/69U5O3Mqd/ycHUvGcyOECuAeaWufkK1EJIC7zg11Uw1W+t5LVUZqFSF48HO/bfzO9g
 cIkwQ3unwcy73xn1sYG/woImP0vsUZSaOftAyrDe4anx4uuzztKn4diUjOYxxO/qetAh
 2Hug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797664759; x=1798269559;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A9T/mQKJCy/hIeKt0MZwK6N6aCCth4ulsnF2C4Icp6o=;
 b=lETBaGAp+5ST3Cv+xWvYyNS+UoTR2cCDx7zwsJ6CbYpYsmXTlROL+h9EUamz9siiWD
 fJA3RKuqGFLBkJZEWFnjBl7BrjqWrwtG8oIQTFted5u6NSeBDdJPf7RLUj1p7bzC4Wh6
 EHaLxU9slXNBbpr6IpUG8LOCsPUb8MAg2atzSOyxiEZper4qxJnjOg89utXaMu8sJUxx
 NfIhJsA8E3ZUg0WU36HLDfhjcxRyRZ7yf12A2t/lyJj/tqbVIBDdhKcXmktcDFJIE8Jb
 MWMfIRjq4xyMHRu/Qs7l+ZXFKi1PWZnI/QO4VEgFIUvwwamw7jxKlDOyGhy4EhGr9BO1
 eLNQ==
X-Gm-Message-State: AB4q+uG14k3oz9A5dy/7lAFa3kgDFQhY59NHnR7AxOYJBU8c/LyxgsXq
 YKIssYhsF6OShlqapcaPvaoAoGzL1eQM1YYl8xZHkvsjg/Y5j1VCP81a
X-Gm-Gg: AZFdTZfzECIeLhNIwPS/8tmlDhbQwwtieHs2eMs+dTxf4vteW/SE3veNzjdumEBxc4L
 q2Lg0Uh/C0vLwZWYOldfKiDOzxpUWBfkryAM4z9ldyqAEPMqmg7vm1ks1LQr9KCgrR0301qZRBQ
 bOHsJBfBW7CrQ6NgFM0bVHCCzmCj6yUkT2iTNXvdch5dXG170T0FUPWP+9ZMFuxPKs4o5pl5F2s
 XpovUxordRRv/ZfEWsnEWyuz9npacawx4c1XVpbbT7uiXOkUCH83gCFb/9be6kl/WQJ6oJjtCnD
 ZbFF4Ml747MCvpNplOhgpPPYkO95Aivguvb8BSaGFtnqSlV8LTKY/Swl+6Gzf18vJT5tj3uku2x
 tx2GfN+J6dziXLKFdvF+c7RJxcFwq21p9G453Mpyezok9XFEfUQSbWIMVF1mvw4OdivVdVE316Q
 eTEN4zSDkHeaDD2oOu99qYc5OZbAMqdN5QgZXWrD9e3NG01vrZ03DoJ8RsoaJ70+1WYlTcpgWuA
 qLcD9lmlXTUWhOvkv7lBgtb88urXs5DKexwE0I/M94wUnW19Jnm5J+l7tQ/LgKr4of/9ecK+Ahc
 YTEowgDbNYrRprmpEXu1L75BGpNJ5RnvaOj6rYD98Eq7a375wp6nxe8Ys8GQ24RK4l+f9lOKbJ+
 hQ/4JYH+w+Y+rcM1N5a1S6U/kBtQJx4qwlvM=
X-Received: by 2002:a05:6a00:348b:b0:8f2:4149:ce5e with SMTP id
 d2e1a72fcca58-8f246d629ddmr587501b3a.32.1797664758846; 
 Fri, 18 Dec 2026 23:19:18 -0800 (PST)
Received: from [127.0.0.1]
 (ec2-18-138-241-32.ap-southeast-1.compute.amazonaws.com. [18.138.241.32])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628b576sm625461b3a.44.2026.12.18.23.19.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 23:19:18 -0800 (PST)
Message-ID: <2ed919c5-c1e9-4bc5-ad5b-6c668fefc7c0@gmail.com>
Date: Sat, 19 Dec 2026 15:19:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] target/riscv: apply pointer masking to Zcmp
 push/pop
To: Rishab Pradeep <rishab@rispop.dev>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
References: <20261219044336.30784-1-rishab@rispop.dev>
 <20261219044336.30784-3-rishab@rispop.dev>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261219044336.30784-3-rishab@rispop.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=wxchen0913@gmail.com; helo=mail-pf1-x430.google.com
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/19/26 12:43, Rishab Pradeep wrote:
> gen_pop() and trans_cm_push() used the sp-derived address directly
> for each stack access, so with pointer masking enabled a tagged sp
> raised an access fault. This affects cm.push, cm.pop, cm.popret and
> cm.popretz.
>
> Apply gen_pm_adjust_addr() to each access address. sp itself keeps
> its tag, and the cm.popret jump target is unchanged, as it is an
> instruction fetch rather than an explicit memory access.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4967
> Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
> Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
> Co-developed-by: Christopher Elwood <christopher.elwood2024@gmail.com>
> Signed-off-by: Christopher Elwood <christopher.elwood2024@gmail.com>
> Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
> ---


Reviewed-by: WX Chen <wxchen0913@gmail.com>


Thanks,
Chen
>   target/riscv/tcg/insn_trans/trans_rvzce.c.inc | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
> index 71b4ca5473..b57b7b88ec 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzce.c.inc
> @@ -189,6 +189,7 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
>       for (i = X_Sn + 11; i >= 0; i--) {
>           if (reg_bitmap & (1 << i)) {
>               TCGv dest = dest_gpr(ctx, i);
> +            gen_pm_adjust_addr(ctx, addr, addr);
>               tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
>               gen_set_gpr(ctx, i, dest);
>               tcg_gen_subi_tl(addr, addr, reg_size);
> @@ -243,6 +244,7 @@ static bool trans_cm_push(DisasContext *ctx, arg_cm_push *a)
>       for (i = X_Sn + 11; i >= 0; i--) {
>           if (reg_bitmap & (1 << i)) {
>               TCGv val = get_gpr(ctx, i, EXT_NONE);
> +            gen_pm_adjust_addr(ctx, addr, addr);
>               tcg_gen_qemu_st_tl(val, addr, ctx->mem_idx, memop);
>               tcg_gen_subi_tl(addr, addr, reg_size);
>           }

