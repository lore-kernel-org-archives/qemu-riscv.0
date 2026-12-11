Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118BA606A31A
	for <qemu-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 00:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Na+nEv45
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xcAWo-0007pZ-W1; Fri, 11 Dec 2026 18:59:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAWn-0007o9-Fk
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 18:59:53 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAWl-000333-P2
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 18:59:53 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so680259b3a.0
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 15:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797033590; x=1797638390; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=52qi+u/rLZYhOttA4PmBGbUr7V8+pF5S8vog/9rcpX4=;
 b=Na+nEv450HZSLxKcdnYpzifFPSIn7i/uHrIo6GrKK40RajQ3dUKcRiSSIS4qiO2I6l
 jE9WtgQAa3IWKnEcvLKBxgUZPnvhj4XVPa2RLsFSrcSMdxpiDLOozCe+CDD+i5hdK9pI
 uFFjAa8QvPmlqJDJAF9irt59jQGtK4g3TWQ3MZL+UCOALJQoqYMe1AEKudxJUsXPQJbu
 qlj9y6JH8G41E08lIlr8V5wFzveeS5pqXQX9h9bflipIOpUvmgCMsriwogj4k+N2mVw5
 8m9fZTa5n3B5yUEGi7PCbmBb5W6PSWowKjAXexjAz/EST7toVuRRxq/n/5nort81h8DK
 Sxbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797033590; x=1797638390;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=52qi+u/rLZYhOttA4PmBGbUr7V8+pF5S8vog/9rcpX4=;
 b=nwdB+9EOvAPeMBB35qE9JfFcT0MurNoQ3NI0Kg/U3hGQfD79Fs456CsZpPNpUTRr3G
 khwIPIjhPn7mrd0Dz7SZD2J4//D9eVIrVxYe22EW+dWUvqyBINtAzSxb5AgPdy65gEGO
 YVIeUlpg1k7R/vu5tkqkpBtkX/+EgUg8/+WFW+rUSqoh4nFI4qGQGWXHSFzCUNB9sXSa
 pK40HdC6zeb8wfkaEiRwihourzSszYh4huwN88wA6pv1KvQzw1hHxtZT3ejdbE9POtDj
 QIdAaxBjlOj0up8kgOutIHchVxCJi88c1vpWXurUSXwOf/Q64M2E3a2O50BuPunvr6C7
 mZ0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFeA1qsFHL+/bO4BQLj7KI1XgErUtUotgx4J5XXDy2njz73jDlVCf7PxerWNdm13X9/A2UVF5cCflEb@nongnu.org
X-Gm-Message-State: AB4q+uHpFgW4rh7lp0m333xXKdYPU2pABgqtyO1dxM59Z2fzVeyGRe1a
 6trmj3qM0FtG4YdfKgv4pleMETps2ONKOP4AYFiyYhFDJTFcJgFE0lhYGibtMnKewyM=
X-Gm-Gg: AZFdTZfel8HC/dgjocEHZ8Dga9vxe9PwI2iIka6zkOdm6Hyvx+7gG5zWRZIy0AWjEwv
 FD5Pp4V8NIiC/QKEATzutJt9qRDT1BJZ37pveNMeVSlaJvn7Srn/lghzp5ZggGINOxA9PlnpClI
 gpsxSdCOIVxcUfvyF/jVK3RDSjW+Sj6LXZ85YnBp8VGK5eLJc+ePFaeZfoCF3Ls4YofnQkfl/rJ
 rspXczyZlfGxDZPIpfM/0VfxXg8KuYOGXzegeb84HBYymIw/b2MbOaHLDRW2zTQGN6oZSbHj+6z
 6ZC/V/jaKs6mFkt0FgdrBqzPaFvgDGTcVX0k8oWYCm9M+kJgquTz9n3R555sxC5KwNZuWNrcAcH
 Mz3/cubFndBegT1gc446aUU3dFf5I8apz8QSjegdpq/pQ8OKDmVliquSLxGfuCH37OGobeGOPgB
 oEvBTQBJW7NXceJm+oqPZtlevtFuBXZ5tpAvGFo7R1bg2i9Efstoq9wue9K58dmYSHXK+LH8Ncr
 6NRZC82w0Nh460vDSA4BTfCMDkUt/nzOtZEuJ6oTN9wGtb28xco2JNrE08y4fZ2q6mjjfHq/pGy
 CvEgdOdTXZHiLtg5s3ByrWbvD1LJ+84Vy7pPqCjvefsBygXDF34cnLdk6plUZk6MXKy+jKWdr4O
 kD2WypTfL
X-Received: by 2002:a05:6a00:17a7:b0:8e0:bf84:7187 with SMTP id
 d2e1a72fcca58-8e93ccaea07mr502825b3a.9.1797033589872; 
 Fri, 11 Dec 2026 15:59:49 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f2841c67sm2746762b3a.51.2026.12.11.15.59.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 15:59:48 -0800 (PST)
Message-ID: <14971519-becb-4dbe-b6c6-cd69abe67fe8@linaro.org>
Date: Sat, 12 Dec 2026 10:59:41 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] target/riscv: return leaf size from
 get_physical_address()
From: Richard Henderson <richard.henderson@linaro.org>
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
 <6d2bc255-141a-48d0-8922-769d66f90d3a@linaro.org>
Content-Language: en-US
In-Reply-To: <6d2bc255-141a-48d0-8922-769d66f90d3a@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 10:17, Richard Henderson wrote:
> On 12/12/26 06:05, Trevor Gamblin wrote:
>> The RISC-V TLB fill always passes a page size of TARGET_PAGE_SIZE or
>> smaller to tlb_set_page(), even for superpages and Svnapot pages. This
>> means that large pages aren't properly tracked by cputlb. If sfence.vma
>> with rs1 flushed a single page, stale entries would remain because
>> cputlb doesn't know the real leaf size. Do the following to fix this:
> 
> Please convert riscv_cpu_tlb_fill to riscv_cpu_tlb_fill_align, which 
> fills in a CPUTLBEntryFull, which contains the lg_page_size.
> 
> You can then pass down the CPUTLBEntryFull pointer to subroutines, 
> rather than multiple pieces (&physical, &prot, &lg_page_size, etc).
FYI, I did a bare conversion without logic changes here:

https://lore.kernel.org/qemu-devel/20261211234202.2345016-42-richard.henderson@linaro.org/

as part of removing both TCGCPUOps.tlb_fill and tlb_set_page.


r~

