Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ABB606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 23:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Veye+H6g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc9sV-0006Eq-1Z; Fri, 11 Dec 2026 18:18:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9sM-0006DB-Jn
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 18:18:06 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9sK-0002fA-3i
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 18:18:05 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-ce17a3fffaeso639109a12.2
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 15:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797031082; x=1797635882; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mWRpd00up8KOzdF1ZV7T+GBELcZRa2WzX+f+ngxAHAo=;
 b=Veye+H6gUEDitbSnQrf/w2E4PmjabFsbyZkkIx7UfRUYv/MVTeWldlE8Xp09kI81rB
 Xn2DdFqgf0WU4AQUwwdL4GjNAApu/h73OEEPGUgIXbNtq9vBudLgz0pgm7VMor+8kFH+
 YEhI7QQ2WIVAviKsVSKSqxV9pgSHmHQaZ7c2Xl9Y/o0wLerfWIC1yNP7lIG87pDI4Q1i
 czMe3Ux0QX1YvW7zXff5ROrV948CzG/iLqsh+zNE7FWodj6vpZn/8wfjHIAXF0d6TT1v
 dPNRIaJXX0hQlV0eEN7rG65SosE5gRjzQCb/fKh/yf3HnUCmKKpwg+3gh1USc5FU837H
 zTrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797031082; x=1797635882;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mWRpd00up8KOzdF1ZV7T+GBELcZRa2WzX+f+ngxAHAo=;
 b=BEW3efvhjh2rEEsskb9z8EJdQJJT4FVopD0sHvISHfmlRRN788Ze/VzLPL6SbPpoz+
 2FfqrFIo9ak8Cpy6lv21jlocyDMgz7qpaVpk8osgZ+MGtEACsgvlmFPVUT4Q+ORTx40m
 p4LOcbqeAzOg8Bxytb2aE9QOq/VzYsvtXa7pG07coj0hwZbFQKy9O3LX/ghod+OKSC3G
 bXO6248YQ4T7vhDvLdEvYH1c6TSnD0LXcalgYDyNC/ESPE1VjaBI7IlXDghI6qYT0XiJ
 EVZBg/xEZ/wV19JtzMet03zhsLCkKIGjPcgNsVjBEiEacJoBRcEWU1qWTganB41EOsgm
 LESw==
X-Forwarded-Encrypted: i=1;
 AL+hErHgy16YJtGVLzoTGD5yASGXvP1v1fEs9J4Zj9EjDCcywj1rsbhxm9SZawK2MYRaTaeXE7ZYbzmZQGlF@nongnu.org
X-Gm-Message-State: APuU4Z8TZO24nG9db1figb0OTsVYWKXO382gA/f5IY0JJhrOXRRGkRpt
 SqxkSXT/fggj9w99xdFISFAHqJ/jtZoJ+FkZOUb8Jc6hhGG0LTuGDW2yBYFgM6SZdac=
X-Gm-Gg: AZFdTZfwUH1EId45D7WKBnAxmyVGVj6q1cKIX66hcV1zaqAhYp5uj6nW5JdC/mIpehN
 7kpVfn2a5RIl9D2Tz35K1bPKcO+T/YsRKPyKdiB06VrmPZwTW0hQVfZMEEriqkZoMCUEALcZJb+
 B2FaOER/43tOCxqFXcljtyRjOoF1DjiWHvOLXyuaKlYQ2hZd/HzoM8kvo4tSxl8aXgvYB5fuvCd
 gaMQYDB+LSmjscn69WJtrj0S6Zp7OPRrmiEtupog4t5eRF7/4Z5rlZA6rAIoth8cXnA4XpP3o79
 7KuJ0F91uZdqaMQbIRWurUKoSBIaGAGEls9AFQVN2Qn9VUnGih1iGnl1l7/NJWf94uj71e7+YK7
 fp9dMTIniUpq+1wZIQ4ojC1Vnl7FJfiN3SKnX2H0JNCF7CzZtR5Yr+ooTclVlgfcQOIUAYiuy+F
 CqqHTspux7u7kN1EtLs2ooUQNpJkCdscObRJvGA6mKFbQmg79RHG+KOQ6jwPPcrSmJMhNjgmV91
 mMUYElOlUeH3dcdDHWpJsBAnMBHWq9dCqjRcA9lwUyxDbcl/nvzbc+JznVGB2Nb3SYIyUCSET6d
 a80jl2RClpYOOotpytk4XpGw2kWRxOQXbg05+MplWRCgOFBB20xixj0XQG6PYG98FzbkgTOu6BA
 2M6EHIpOl
X-Received: by 2002:a05:6a21:8210:b0:3f9:6c3:4c12 with SMTP id
 adf61e73a8af0-41f3147b87bmr4934479637.15.1797031082043; 
 Fri, 11 Dec 2026 15:18:02 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce195c8b55esm2351134a12.22.2026.12.11.15.17.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 15:18:01 -0800 (PST)
Message-ID: <6d2bc255-141a-48d0-8922-769d66f90d3a@linaro.org>
Date: Sat, 12 Dec 2026 10:17:55 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] target/riscv: return leaf size from
 get_physical_address()
To: Trevor Gamblin <tgamblin@baylibre.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Wang Yechao <wang.yechao255@zte.com.cn>
References: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
 <20261211-riscv_tlb_page_flush-v3-1-1b9a6475d9ad@baylibre.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261211-riscv_tlb_page_flush-v3-1-1b9a6475d9ad@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x535.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 06:05, Trevor Gamblin wrote:
> The RISC-V TLB fill always passes a page size of TARGET_PAGE_SIZE or
> smaller to tlb_set_page(), even for superpages and Svnapot pages. This
> means that large pages aren't properly tracked by cputlb. If sfence.vma
> with rs1 flushed a single page, stale entries would remain because
> cputlb doesn't know the real leaf size. Do the following to fix this:

Please convert riscv_cpu_tlb_fill to riscv_cpu_tlb_fill_align, which 
fills in a CPUTLBEntryFull, which contains the lg_page_size.

You can then pass down the CPUTLBEntryFull pointer to subroutines, 
rather than multiple pieces (&physical, &prot, &lg_page_size, etc).


r~

