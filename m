Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E943606A31A
	for <qemu-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 05:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2xNFdS8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfsKk-00041h-Ag; Tue, 22 Dec 2026 00:22:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xfsKi-00040r-TE
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 00:22:44 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xfsKh-0004LH-Ct
 for qemu-riscv@nongnu.org; Tue, 22 Dec 2026 00:22:44 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so444421a91.0
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 21:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797916961; x=1798521761; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SdulX2ipm75slP4lpv9gUrPMIk1m2ua8SlmOM5sSYJQ=;
 b=m2xNFdS8ZkZyw9arZ3ZbU4a+rRrqk/MzsWuTs3iuD0yWJ1i96NHnVusJJCPfXDLME9
 OvNZmk3wVEp3zE97fExIhw6EX6S1jATVbsfVDoHDf6LHUmr6Bkyoui0xcQyXWJar1Ccx
 MPgDt+/+MYpW666x5dKEv3E2NW3HpC5S428URMgjOhWYImf2lMSSrf1atKdpSGHEbjEk
 Y1WLNid/L40LwWLp/yFAtM7HqVzLLlUyWkp0yehBEEUy9Aa184yYrMRO1+q7wxtz+MMl
 7T7TIfu/PQz5pkl4v0venoWkBpbc2DEgnMxCxm7TQmeIzbIu3/Vs+KxfpW44MNK35XpH
 rIVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797916961; x=1798521761;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SdulX2ipm75slP4lpv9gUrPMIk1m2ua8SlmOM5sSYJQ=;
 b=CXAhq5i3W5hhQcpudYNbnOESUoCe0OgHoVjpy8TC2WXlSDuPp7vKTWta19yJoPlwkR
 prG8t3ilLtZQhibpfIXuvk6UTpSFWv6oY4BYZEcon2nwVsOh5C0IjsdwB3po31K6nC9D
 eg3RFvxk4AHluWPJLaU5/isWDdfILURSZWjTNfEU5KJ1fjFQMZGLw3SDRGKpt6hXT/Gn
 v87eNuji3HwLxta4b1HQipbo8RwANAq6VUk2TDFiu7KvP7vJnfb3JhjkF830ZoIF9/eZ
 AVzRN90n0chzf47mrD8dH7NkzoZXQchMa36BUFoKnYSM3qLIkDCTgdYA+qKRdenzcmap
 6pxg==
X-Forwarded-Encrypted: i=1;
 AL+hErGDeyUtpphlj/Sy28ih93xdrbcVcrHD/dMZPkQhIL6ADiMXQzwvXbI0beo/c0FZO7s48AVc6ZXi6erC@nongnu.org
X-Gm-Message-State: AB4q+uEWWw2fNt1GdAL684fyaVYMQv54s+9QJVjwfc6Sp/Ds54tMwPPi
 GOgDLCcdzQYN9IRy5jWnW+ASx9EgYavGJF4solQP0basYNTEXlAgdGdW
X-Gm-Gg: AZFdTZcpiSmEAEONdPJETZIvMcDlY1QLLbdSkcjtYGMgyVjFfgzVyMRfTqAPDMYZqdn
 addbxS71L6Uv/629CudLCUxNhzO+HeEIsBnympW9I+TQa/4mIek2pRM1pPwJXuYmu9HsL3ZPgtU
 8NEhjKS/YEj9KtR/Ol43aCP3OnvCB2bQl9VPChl4m6RQIpK6v4IWbzwkjn6D+vrKaLpTf+SH+gb
 KCoVu9hg7wjuKiYjchlmvgbOaExxXHVX6bpe43QwbjUOFLmXfJCXZRm1zKfmLmWJM/b5oZ5RMRz
 48jWpH+hzTK2hMXQJ9A/LjuZ5Na6SNWrunON96x87LWiy/PdJ1p6pv1f8usV2Z7Lm1CYdpLaqHM
 fIjbJ6k1JfnT6+UKJ1WTPhkiIhdoeOjj3V29v2h/MtrDspE7IQ4OqjxQGYz+tnXAwHJ0n8L0fGb
 CIs2dc+fHY07aDMTTZr4iSYe8N+3sULH58bmAM8FJoXZ4wjRNNQF7tgqLhrXR+zTb8oji4mXOM6
 iV+q7Elv9/oQokssZukfWP0sifR7A+v9WX1At9d3MXfOvTYqtLi2ltmuLLbfzGNIBFJFcnQ24+C
 I5nynFT0lBZknOYEUQgXVtYK+0uLC6wAjWoht12ag37pPVTrRY6O
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id
 98e67ed59e1d1-3bbbb7cc8f8mr677734a91.34.1797916961370; 
 Mon, 21 Dec 2026 21:22:41 -0800 (PST)
Received: from [127.0.0.1] ([2406:da18:1a83:a300:e55a:8996:260b:de30])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c41db686sm12682334a91.10.2026.12.21.21.22.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 21:22:40 -0800 (PST)
Message-ID: <b3fb0c3c-7d45-4dac-891d-89cc9b5b8ed8@gmail.com>
Date: Tue, 22 Dec 2026 13:22:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] target/riscv: fix release ordering in Zalasr
 gen_load_acquire
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Tao Tang
 <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
 <20261219-fix-riscv-memory-ordering-20261211-v1-3-f14e5172d1bb@gmail.com>
 <a758800a-9f95-4f58-9ebc-5d12f8f0b228@oss.qualcomm.com>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <a758800a-9f95-4f58-9ebc-5d12f8f0b228@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=wxchen0913@gmail.com; helo=mail-pj1-x1034.google.com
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


On 12/22/26 00:52, Daniel Henrique Barboza wrote:
>
>
> On 12/18/2026 11:27 PM, WX Chen wrote:
>> The RCsc ordering required by RVWMO Rule 7 was fixed in 
>> gen_store_release.
>
> I think it's worth mentioning you're talking about commit 1f19e0dea1 
> (IIUC).


OK, will do it on v2!

>
>
> Please also add a
>
> Fixes: 26154585c6 ("Add RISCV ZALASR extension")
>
Ok, will do it on v2!

Thanks,
Chen


