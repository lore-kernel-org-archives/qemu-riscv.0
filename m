Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FC5606A31D
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 03:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HH/X3qxa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbrWs-0006H1-4A; Thu, 10 Dec 2026 22:42:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xbrWm-0006Fg-RB
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 22:42:37 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xbrWl-0000f6-8G
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 22:42:36 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so1279085ad.3
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 19:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796960553; x=1797565353; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0y7eCzM8BEGnhtpm90uaVuBqsOLfSoMmXOPuaZ216uo=;
 b=HH/X3qxaKe+BIfZ4ZrhMjzQ8inx4JBs+aThfgYGizF0oBUnSNmQu0cgpkDgrlC+f/M
 8CpJAbqN2mtiNWAapmIrzR0Wal4PJwpKSRLzkz/YV8dGTJ1GJYCNlonfCG77HHErxV3X
 l21ZpTxmBNw2nlnXpMP6peKuvnuBr9ZR/NHelQR2Ji9lA6N9X2NgQMZeOmX/2fYj9LhA
 UXG/W0TK1JdR3PwOmz5iC4UOzJTG2rHmD8zhIg4FAw2DhOKFgcT430YIJWGAfZPjUVHv
 x5ZOqnTtPibblqQVARjmLmep11P9uEvRmlF8YYKb/euRcm7oa6VcGs99Mr616JvbroSe
 frNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796960553; x=1797565353;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0y7eCzM8BEGnhtpm90uaVuBqsOLfSoMmXOPuaZ216uo=;
 b=bqAGdAMAoezPotUC3maNO2CMHB7xYaqOlRpunjo+vQ0PgpmpCDwgIaBt2txRqKSE6+
 LtFnFJbNDC5Jg+5xhzrjlazTlWHwZnnhjDS7l7I+Y4Ndgvh6bvVUvNHirwG4hYZ8+kHF
 gH921WsrhwKRCX09jeZPjoDfqUO/M+sIz/IYEwK204iCeh6ZaVjuv1qaf+CYoFuYvcg6
 ZlxL+dKAaykBHV364CyLLZ76kcZI5IwCu4QcdwxKT0FSbcwegY2iCp+NonZHUKeNv1Ku
 vdy18gNDva/IF8f6es3XTZYk1Y7jCrKaLTC/JAhZngfesnyzkprvDtqZCi9/Qfq73Q8N
 Aijg==
X-Forwarded-Encrypted: i=1;
 AL+hErE5/vMViujaWRnWkRX3Yx9N6GuT/Gt2rPP2DAMiyKvYjOmwFu9FR8H7r+m9DOvxRt0s8cijWxah0kSa@nongnu.org
X-Gm-Message-State: AB4q+uHc5ggWC2VdV03WO9Jw9oSIzKMq49tk35EIk27GRDLza9eLSULk
 C7Jo6+W/OpKkpmH+a9VOPFAuhEiIeiOW80gBQAowtvfGWjWfFWxLb/5P
X-Gm-Gg: AZFdTZcahc0H6MwdIBMQeekCsaBF/D9bQ2B/c/Rz5sPZniE3UjrZUz7KppoRC1/a/5R
 fnS4vrd0rRU3I2uL82/z1NWU66c5Yo9A61zeASZR6m7bjPb1A1C++jkpCS7awO4O7hepkFJuOX9
 +LJFgNTx5whrIbEFtjngUOd4D0Kfk/2a+UAn9LzVZ56TsY5AZ9kUy8BhTpv57sn3909Wi3tzqYn
 OdqIGyixY7I2v9kiyrz1nKWLiyVRI8uGesc+mYSkQKCj4rtOOilmkHXjBAGT00t/C0GSRNkMVKl
 eqQOSI4ekfHAkOPVP6J/KzBOxOHTab1c9kXLh4oFeoFjIfDmKyrovhqDi4pDwBeoNQ3KxTwXef0
 nqpSO8sxWfeB18H1PskU83R9u5WcOiAmQdIxzxPZSQSIpGj+NkaRnR7z0vfrQtN4IWmdCa5IjtY
 j8LCtR31oIWlF6lj9aG0RSD70Tk2KCZUYiLz6RPJomaXDpRS1E7xp/OgAmHT0sFPb4ms+VktPvx
 J2l+6OrGKkldpG7vd7vLSO/PIy8LUSg8GxfaTLrsKwvS/V/vPWcv24FBqyxpCz0cOj54jLiGrU3
 rs2XFItLOHA2A3diA8Y3GPkUf1slB9WRCZIj6wDXcCQors8IgNQKhqBMhw==
X-Received: by 2002:a17:902:d2c2:b0:2e9:5c55:c472 with SMTP id
 d9443c01a7336-2f47ba0834dmr12588545ad.42.1796960553351; 
 Thu, 10 Dec 2026 19:42:33 -0800 (PST)
Received: from [192.168.200.201] ([183.6.125.102])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d8d0ea4sm6260675ad.1.2026.12.10.19.42.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 19:42:31 -0800 (PST)
Message-ID: <1f2e61dd-8f86-4d73-91e1-e08460bf72bd@gmail.com>
Date: Fri, 11 Dec 2026 11:42:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: add RVTSO memory ordering for
 floating-point memory accesses
To: Chao Liu <chao.liu@processmission.com>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
References: <20261211033044.85609-1-chao.liu@processmission.com>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261211033044.85609-1-chao.liu@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x632.google.com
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/26 11:30, Chao Liu wrote:
> Could you add a tcg case for this bugfix?
>
> Regards,
> Chao

Hi Chao,

Sure! I will add a tcg test case on v2.

Thanks,
Chen

