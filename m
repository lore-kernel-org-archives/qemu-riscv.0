Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193A7606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmxCWP4i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbrGM-0001pr-0g; Thu, 10 Dec 2026 22:25:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xbrGB-0001h5-TC
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 22:25:28 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xbrGA-00033Y-3n
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 22:25:27 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3ae1da332bcso198583a91.2
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 19:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796959524; x=1797564324; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SSqxXIlCQ7f6BYStL+d6/jws/5o6wdUCHkRRztu5isE=;
 b=pmxCWP4iu7hE0urQKMXqalI8z+VGAF//PWgcieyTshd7ps2lm9oN+bl/fMV447b7rf
 K7tS1xyc+TlNJ4kla5L82uA6SLBT3eYlcNP4XfOgk1A+NTFf6UWmNOUXv/nbp9SurSpd
 hd6Yjkd1ciKNR9IvezGHlkVl9hOLsR94ejGle3xPiYestU/4FyHJRNzDehxIbH7PDGuP
 r4nS7i7jDeQiuatwiUzSByUW1iFWNRwf5pfLCl1ekddy6Y15jenlfEPExzTHxhNMMhJP
 OrBnjnw3p+ZkOj0yo+JdSHRFanQxEsyOR/wfuPkIGtZAEcnZyMHBFaYfReyqt1kPpGDV
 xXHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796959524; x=1797564324;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SSqxXIlCQ7f6BYStL+d6/jws/5o6wdUCHkRRztu5isE=;
 b=OK19EwblrVYYkKee8DAtZlK6MK6PPjzaJuQoE4SBwULQHxg/e+CKBy8k/JdfnlFLhF
 F3HAwaCQAhxq9T8Lg9rNNPrJQb8paBw6E4IG3TUPyGotDAsEX9Qs5Hc3H8EKKwQEAkLy
 1VMvyWH0+pYAfwnflTCNDZA3ac1S4o4FFwSxJ+fXuYOpIQ71/6X7n/slz9KksZ0GKjUM
 Ivzwf0Ln9ChMCYRP+sXZOcqeATnq/Ps4RZpl6NBAiSyGZO8IPblSUKnqPPqVFKAtwlBl
 yef5jspigriw8C2OTBJRNa3mwIpcUYUlUc2X0B6cFHPndBeHO9r6rRFacx+38w12Idnw
 qAEw==
X-Forwarded-Encrypted: i=1;
 AL+hErFo9pxx5JbPwCtqWwB0cIgoRX0CseP7fHpHaAwNfFBfLa0fPeWb2i2TbNzDqTwHhRWrX5UmCZN/yeuK@nongnu.org
X-Gm-Message-State: AB4q+uHdGFYKg1gKM522Cxzx2UBSXASxwaCnAxGah7ZTkbueBYaswyzR
 s2XmzfkgjNAslPoBWYe58wisXUYq/rVS+l3LForJBiovAdDEezyKw82c
X-Gm-Gg: AZFdTZd/jZOSY/MBpNSFuE5kPiLqRUHgml91SZHcR5jbS0DDu+NOgLVvIjpeYgQjcyJ
 ifd9jdzlILUQ5Z227ouL6OsP2wMtvKLv3sKGNNJ+ihGzUtNmTdVAYsW1hyYw6L92lzm+cewi/qD
 GPc8ucu5MRwg5Fw6nz9IWJ1r6QFRlYiB/s1aC0p/CzecEImqDvJ+FXT6AIe+oV3vmUDgfESJC5o
 jduFYnP22iyA2Ao6sEj90f//iXbx5eEPShbAvkqXoPa7O/l2CNQm1fQGsezUaLFr1jrUY6hNMg6
 Uw6AtrakZvNwFP1SCsLNeDMFVPjVoHf3jAgT9yGA2bpyR2BCe8/OOhJoT0G+p2+65w6R0obkEeO
 +s4UwhZDU6CVDqu1vj01GZuB4VaOHrOSwS31T7pIWFkBsnZUcuKV8s7iPG5nkjcHZ3AvwUKvD7C
 dO8TsrkA52u4nqQS+GmXQGLowX3ac8n7VW3YO2lI3+3T/C/XkLRqeP33iwbYRmXpTdAv3motVod
 2Bac36IKyeyUq/Q+viLRW8oagyNTp36N23kDzrgnwJent1cqQGazvWNByzXBI86Yt+6hJUmDVZR
 0T5jkzRbX9mudNr+tjHj1ttFC4slqW7cWmI=
X-Received: by 2002:a17:90b:5608:b0:3ac:b867:81df with SMTP id
 98e67ed59e1d1-3b8ba6e1ac5mr899395a91.39.1796959524269; 
 Thu, 10 Dec 2026 19:25:24 -0800 (PST)
Received: from [192.168.200.201] ([14.19.79.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bc431b44sm778569a91.4.2026.12.10.19.25.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 19:25:23 -0800 (PST)
Message-ID: <40268a82-58ce-4617-b146-079eba2a7e2c@gmail.com>
Date: Fri, 11 Dec 2026 11:25:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/20] target/riscv: Add packed SIMD arithmetic
 instructions
To: Molly Chen <xiaoou@iscas.ac.cn>, palmer@dabbelt.com,
 alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu.zevorn@gmail.com, Chao Liu <chao.liu@processmission.com>
Cc: nutty.liu@hotmail.com, max.chou@sifive.com, qemu-riscv@nongnu.org,
 qemu-devel@nongnu.org
References: <20261119074345.866125-1-xiaoou@iscas.ac.cn>
 <20261119074345.866125-4-xiaoou@iscas.ac.cn>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261119074345.866125-4-xiaoou@iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=wxchen0913@gmail.com; helo=mail-pj1-x102d.google.com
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/19/26 15:43, Molly Chen wrote:
> Implement addition, subtraction, shift-and-add, and
> saturation/clipping operations.  Cover signed and unsigned,
> saturating and non-saturating variants across the supported element
> widths.
>
> The implementation includes four components: instruction decodings,
> translation functions, helper declarations and helper implementations.
>
> Create trans_rvp.c.inc and define the GEN_SIMD_TRANS_* macros used by
> the P extension instruction groups added in this and subsequent
> patches. These macros provide common translation paths for checking
> P extension availability and invoking helpers.
>
> Update vxsat when a saturating operation overflows.
>
> Signed-off-by: Molly Chen <xiaoou@iscas.ac.cn>
> ---
>
Hi, another report:
vxsat CSR is used to track if any saturation has happened.
In my local test, I used an RV64 CPU with MXL=2 (MXLEN=64) and:
- UXL = 1 (UXLEN = 32)
- MPP = 0 (mret will go to U-mode)

Then, execute `psadd.b t2, t1, t0` in u-mode. The psadd.b is:
- one byte per lane
- signed, with maximum value of +127

The qemu command is:
qemu-system-riscv64 -machine virt -bios none \
   -cpu rv64,x-p=true \
   -nographic -kernel path/to/repro_psadd_b_uxl32.elf

Since UXLEN = 32, the computation on the upper 32 bits integer registers
should not be observed by software. which includes the vxsat CSR
mentioned above. That is, saturation happening in the upper 32 bits
should not set vxsat. But for the current implementation, I made:
- t0 = 0x7f000000_00000001
- t1 = 0x7f000000_00000001
The lower 32 bits do not saturate, whereas the upper 32 bits do. After
this instruction, the vxsat is set, which should not happen:
```
mstatus      = 0x0000000900000000
vxsat_before = 0x0000000000000000
t2           = 0x0000000000000002
vxsat_after  = 0x0000000000000001
```

Then, I cleared the upper 32 bits and ran it again:
```
mstatus      = 0x0000000900000000
vxsat_before = 0x0000000000000000
t2           = 0x0000000000000002
vxsat_after  = 0x0000000000000000
```

Hope this helps.

Regards,
Chen

