Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190AE606A68B
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 14:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGvHMQWT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc1YV-0005Fi-FG; Fri, 11 Dec 2026 09:25:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xc1YQ-0005Dw-JE
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 09:24:58 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xc1YN-0001bU-6G
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 09:24:58 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f03eeda984so5430385ad.2
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 06:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796999093; x=1797603893; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J4gIf1MrQ9GRQKtmJs25YF28sXdQBS8dVjwAXeEWN3w=;
 b=UGvHMQWTWHb9X78ZkoJDEv73sqk+VceOHZ6Tdgny/C1/a7uHE1yM4fs5uSY2SXzxpz
 RmNfKo+7JCtSRwOs4Gsj8LSkI9pv5V6l7kpeqemipWaAUGY3yvCTf3VTlAsl7brxeyt+
 nOsDstedL6NRjYfOrJZMC0cNNCZxebqe+79SSR3+WP+CN8l+208HH+pZsepa4GhAIwJp
 j2NUKaSzven19m9oOeIV2Yus3R6WR8B56XrZF8IoqBH0yE/ooyaQffOYFpX6cCtmu7kl
 q9KTWBygdsM3p3wZxZ2k3Y0W+rZEkjY3p2MUl+5nnWQJnQkbgbvKpXbrhYVr/LAL6di6
 mwtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999093; x=1797603893;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J4gIf1MrQ9GRQKtmJs25YF28sXdQBS8dVjwAXeEWN3w=;
 b=jsjc1hZa13Ib9GdugBx7ygg+yw42NvlW8FjpfcLRpq42GlLcEhSSYHJ49vluMvpluK
 7pXp+D14zlVhptLiEiBHxSZLgSFOBPPl+PBknS7ME8ZFB9L0sdfKHzoMmylIo+G8X0l2
 Ca+qV25VgN4sHkkmCyuZI0w/0GqvDyFOQ79wg0yPb3Wxwa17yc64a9v3i4dvtEXAS5cu
 WotJq8rJz6eMwgSBfI1pmUiWSvJNVZixvfASeKt7ak2l1DX7LgaSlmevQNZYLUOydDSz
 TF9q0lHLu5N7W+ryDQwkA3Dkn/KJM8onWdMKEzSm6YvxzmIt7cCADcSgrMO4Ckcc24q5
 hC5w==
X-Forwarded-Encrypted: i=1;
 AL+hErGcZWeI2SdoIWKG+Oc6xkDzJREt4tqG/Lpb99RPQ63P1cOGv+KSwb5GBmqx5HYJ2Q/unV7SG+m6ddOG@nongnu.org
X-Gm-Message-State: AB4q+uF/B1wW6TQfqKhlQ5zjPN9TfwBPQJtKf1OVPCncfKGSWBG8h3qP
 L5T5J6uowO10Okrs2H0Omeb+mBd7OQprcOQq8HD/RDqvrocIRDtvTO9v
X-Gm-Gg: AZFdTZeAtEpU/iXy2LCnxsb8o0utn8GmIwbeQWLw4wUCsHAmDytLfo6HdHmhzcLkrGO
 NZPDvmkikIdyfN81emtxneoC1FDmAzqMAd3p07ryyUK/O4WghJAxzX/x5L3hu76+V52frllkqHZ
 gonXRq9jR6Pjjq6iFH7sn31nxGReCSfDNocnWVKy2Hq3uoYwyiYPUZSq8ax7AuaPPYuEeGOkFsT
 uxUZArWo/n679qBrNpNavwPEcx8V0jd21Gh3gnIZMVURJPQw1eOanNug/YhvVVoYrIgmldZXtFk
 Ccb6vw16ly6OiN4gNa3bF26Wx2oG3t16LER49rOnCWis4o4+7WmHwdxlY65rO6z1ApvWfyz9dNc
 NqMMxNK7xy8Rg5Eg7uNZI5aN8EoYTE129soFC17G13qq4lfKt1fhVCwnXN+Pv95dL6TkNpdn9If
 o1xS7zy9idY6+lQGfnLJk8it/ikgVfNQz8wDOaOMD2+AEPMJyz1w+sRgojwutvP+OjMlmkdm/7X
 zlPv2hJQN19R9nGp5Nb9KArCkKLixYK9BPKHmvYlC1fG5DV3kZteG9fdNYlZKyFDfk36s27jHZX
 ruqvc9vczrgQrobzh7+GWJVizvEhtKs=
X-Received: by 2002:a17:903:fac:b0:2f0:7707:2294 with SMTP id
 d9443c01a7336-2f47bb30158mr30051365ad.22.1796999093318; 
 Fri, 11 Dec 2026 06:24:53 -0800 (PST)
Received: from [192.168.0.111] ([14.19.80.33])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9a2d89sm20122785ad.47.2026.12.11.06.24.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:24:52 -0800 (PST)
Message-ID: <2b960fdb-6517-4364-9729-7b74215d6d47@gmail.com>
Date: Fri, 11 Dec 2026 22:24:45 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add RVTSO memory ordering for vector
 memory accesses
To: Chao Liu <chao.liu@processmission.com>
Cc: qemu-devel@nongnu.org, Tao Tang <tangtao1634@phytium.com.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org
References: <20261211034226.92784-1-chao.liu@processmission.com>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261211034226.92784-1-chao.liu@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x635.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/26 11:42, Chao Liu wrote:
> On Wed, 25 Nov 2026 16:11:05 +0800 WX Chen <wxchen0913@gmail.com> wrote:
>
>> The RISC-V Ztso extension provides default memory ordering of:
>>      R -> R,  R -> W,  W -> W,  without W -> R,
>> but ldst_stride_trans, ldst_index_trans, ldff_trans and ldst_whole_trans
>> currently lack the ordering listed above. This may not satisfy the guest
>> requirements on hosts with weak memory ordering.
>> This patch adds the above ordering in these functions.
> I noticed that we have some standalone patches fixing RISC-V TCG
> instruction issues. I suggest grouping them into a patch series and adding
> related TCG tests.
>
Yes that make sense. I'll send them as a patch series next time.

Thanks,
Chen

