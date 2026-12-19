Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1765606A32D
	for <qemu-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 03:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ri96K5Er
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xelb0-0007CY-PQ; Fri, 18 Dec 2026 22:58:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xelaz-0007CF-B8
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 22:58:57 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xelax-0005ZM-LK
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 22:58:57 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-33fb4680717so4387935eec.1
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 19:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797652734; x=1798257534; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fe8TXtWryJd7C7dfMawlMjt2LS9D0G7EoJF/fJbXs+E=;
 b=Ri96K5Erdnba8RFlkkqp/uQVEPOC/0NfRBlxhQ0IGqNQ/cZcTsk7qgMfd5z7FnDSHb
 NwKoxDZ9107MVprr5m8D1NB0Mbb6i+qzc43signcwJSwfsmeg6cTt2KbWTw5c60rUDaD
 9Fp8n4xddWIWzZQAR+zJytZIgmwpO25VBqE63HYatCVGJ5wjAFythGzAvMwaW1DZ5WC6
 ak2e/rQM77K2VQo6+MW9q32axQXXAcBm1aC9/TRhHtHEreSOd9c/vnWIHP3xYZXLLrUC
 5RRIBC7l4qkXoxc+7XD/VzWrMcQlHj524gtXNudBgtpc1TMEw/YRylmNkcpueelD1NNj
 m3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797652734; x=1798257534;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fe8TXtWryJd7C7dfMawlMjt2LS9D0G7EoJF/fJbXs+E=;
 b=NQr3i4GTDZkfMLoB77SxzHiph0uoOj1PdCJfa/FnGSOzxxPZui1Li2eo/UDOGzZN+r
 o1ZLjpHMM1YVR0vXUSQWBzh7dsX+e42X62TiG28zUlibzu3sh7QPhtSVqV5XCd0e1/42
 jVPCJNvYq5kv3+5Y6hK/1ca+kB6dAsZD2K1+k85b59OrXBCutliqiljsUdI3hzl1vxQU
 oC2zc0ibcHXROJvxrOaMg9LPr9plJYI/WwyiI3XFRbuFQd+j7QY3gUJMZwX1yL+JZYjs
 hGBZ2tfO/AawUTmNhBwKAGXf85HPwavuNolJxgjgY4J+0G7CcztkzzxYMH9voUT9MSq6
 yXKw==
X-Gm-Message-State: AB4q+uEZ175liKA5Js8QOGw2oXdJaiyhRXm7zkd/gbP4ywQqnpqpGZhM
 S/Ng0NCsS8RPqltbBBJhUh/ZTTRyzYaJ6ZuLKxPQCgv/ssTbKfnOa9o6
X-Gm-Gg: AZFdTZckmKICG7POXjibmx3EmzgHHQgGydM1WhNDsTrR8CX16o49jsMgenHQaD/OQAB
 s/MSGhzx2wgBM8dxImHLqG0Ay1xolPA7l+V+KM612xPNGlHQ80cqDlvNKFytAj9Phk7w0zNT2Vv
 NhKODrQyc7idHGPr4P0kDTYoZjGgBtMhYdgRyJ41IuvOScj9utWb3hNlgAK7Cy84EwS4mDGXvf+
 69NzYFrZ/GISFLDgKHtiuAXpERsCpSn0clKQKlMDfjmSYZ5hMIWOZq/JyhNpMjkPZ/EKUIebBGi
 xXx1mSn7XI3NClu7uGB9OeemeXKnUBPlh/nlTC8RmB47vTNvea3WOImNvt9zv87hr9L3WIgYlNv
 r9yB4r5I1IpiRsJVt8/DjGZAV2CHUPCs6s1+JQjAN18GrtZuo4eqDeP5pjJJEao7ksKhLdIxgeq
 2NN17uqwj6fHVqPzTPCOA8LW2EICJRo/qReXekqM/fANkSCjlOXz7AtnL3vR9umCzG1K/PZJ9MX
 6HvLcraAENFDpaAp/43qeuLkk2Q6CZfaK5jZqlzCePOFCe7Zr6OtvDaikvQL9ZUxvH8/oXeT4tT
 KjXIm0wYo/VZQt/C78i//ntO7QTyulRiV5cYDjA/p/jNjzNdjoo0Dd0aTf9498xAnYxrHsrtJ//
 uPAFcOIPu7f3KFfHGI1TKz3pi97UteH8=
X-Received: by 2002:a05:7301:1f06:b0:386:ebc5:4747 with SMTP id
 5a478bee46e88-38a9a33ef70mr980006eec.11.1797652733854; 
 Fri, 18 Dec 2026 19:58:53 -0800 (PST)
Received: from [127.0.0.1]
 (ec2-3-0-181-108.ap-southeast-1.compute.amazonaws.com. [3.0.181.108])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a99fea477sm1828707eec.1.2026.12.18.19.58.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 19:58:53 -0800 (PST)
Message-ID: <4837e60b-d544-4cea-86c3-af0965eeb2e8@gmail.com>
Date: Sat, 19 Dec 2026 11:58:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] target/riscv: apply pointer masking to Zcmp push/pop
To: Rishab Pradeep <rishab@rispop.dev>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
References: <20261204201732.254081-1-rishab@rispop.dev>
 <20261204201732.254081-3-rishab@rispop.dev>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261204201732.254081-3-rishab@rispop.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=wxchen0913@gmail.com; helo=mail-dy1-x132b.google.com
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


On 12/5/26 04:17, Rishab Pradeep wrote:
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
The code itself is good. One small suggestion :
> +    TCGv maddr = tcg_temp_new();
>       int i;
>   
>       tcg_gen_addi_tl(addr, sp, stack_adj - reg_size);
> @@ -189,7 +190,8 @@ static bool gen_pop(DisasContext *ctx, arg_cmpp *a, bool ret, bool ret_val)
>       for (i = X_Sn + 11; i >= 0; i--) {
>           if (reg_bitmap & (1 << i)) {
>               TCGv dest = dest_gpr(ctx, i);
> -            tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
> +            gen_pm_adjust_addr(ctx, maddr, addr);
> +            tcg_gen_qemu_ld_tl(dest, maddr, ctx->mem_idx, memop);

Could we adjust addr in place and avoid allocating an extra temporary,

as get_address() already does?

Thanks,
Chen


