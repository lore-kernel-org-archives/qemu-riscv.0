Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6642D606A31F
	for <qemu-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 12:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oid6Oca4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FQUzY+aO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xi9Qi-0000o5-0B; Mon, 28 Dec 2026 07:02:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xi9Q4-0000m9-Ku
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 07:01:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xi9Py-0001Aw-Oc
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 07:01:38 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBpVZW909872
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 12:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vbkGLLkM4PxaERV4JAdlAnUkM6OveUZLxOUx8YJbw6g=; b=oid6Oca4tbsBsZuK
 yd0r5YlEHn+RBs09hiLSq5u1tvDrPxblGZcy3WcskHm3b0aSy8B3KJBYQwMAFCRj
 cwIy2bWal3QCSZ95IgHqOG8693RpBBjhi+yk45WxnVGYwxOkQFaAdLJRIxpXe21H
 V7P2CyHQuL9Z8/wuww7xaX+35+9zLY6mi20DmDcqsuqIjhzDDFinwR+4HTZ2an1M
 TbVKxJLg9TeCjBYTVnqQKw5LeciV0w9hUpt6d+3jolxplBLAV2ef1NKOpBbSa0mH
 Iuu1Gf/d1IQzd2AUuRKbPOpG2PMjuPdsZ42J9S79fjMXHJuO5BeH1FTqb6rf3JCo
 JbxIDg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns52u0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 12:01:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-953314b4437so1033254885a.3
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 04:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798459288; x=1799064088; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vbkGLLkM4PxaERV4JAdlAnUkM6OveUZLxOUx8YJbw6g=;
 b=FQUzY+aOXQc+tTBUWp2j1An/YNwygKGR87C4a1IjCYFcUFLx1vOAQSY9Tl6ImDItq7
 gvKtFY+KkrwuWrJTACV7Gou2W71xbqXfboGtptanZKqi43pl/TlbwyqtRh4l4yW6Qmwy
 o0CSNq3og99DXVE1/z+cYVhCY1We1RAvPhkRMmWeY+QNaJcXlvjVhABMaiDG5hyQGjqB
 TjJ9Vt0c53x8+BHzuopnLy20QtOWBu8x27ID6ArDzxNsDJpPL2cijj3tUhqVjN2p+q8H
 oTR6mTfhvrd/aZB+TcXZzytJfcvNCz4kH2/V63ZvNjgJon1MSK1NjLuRws/6Wf3K/+yn
 WKqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798459288; x=1799064088;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vbkGLLkM4PxaERV4JAdlAnUkM6OveUZLxOUx8YJbw6g=;
 b=sNS6qvUhilqWvU6cDj8r8U9gX2H+rt/eYPnhbKrlR7Jt5lrZDe/KB3s9R2ID6Mb9Lc
 mv8957YTDE20OCCniAyejdG+XHgyTinrBuKIc+PO83tREn3ZGIuyzbxgZ6HVkrj+cG81
 1LhYk4mwQhe7lhPuj6IawmlhpLP9Rvj36l2OZI53kxZdFV5Yvx9jPcH21bx7RuTfzBEl
 N74mGlgdrHFo5jaDBRemkFZXICSrzfTp6EcoY8tr4GEC/WrxYu/7+KFY6OzlbMw3Q8k3
 MNCYF/V3fv/5HE8cLnQ8WEybwbbT4Ayg610kHlHyhbqYyOB94Ou8N9uhySec4oobDkVr
 lGzw==
X-Forwarded-Encrypted: i=1;
 AL+hErH2TlsxfhCM1GOs97q4gdcVWKKcfsoqCwkBHRkbL7NmVGJicFwg4vpb6tiEovv47XBxJWZ/1K9iXurp@nongnu.org
X-Gm-Message-State: AB4q+uG0Eb2NF3m1GYobrruheQELS6FDEHx5Ra6uWBhgSU2EJoaftrfD
 rp56ZmSZxZGY1949alpppBlcSio/XHpcLPkOBdkjAE7oQTLfviD1aef4uQQIORHfip3AttfT38E
 8X5EQoihDB9U57XRthzcWrGwkRhwIcLaxx4PXU7ViSkU5GOCPVnYMJ1vBHQ==
X-Gm-Gg: AZFdTZcmMX/0IoXCerIMD3PgBISCNPn7c7RAj57+MPkrmO5BL11YVHsncjLr1kxJJzU
 nDgyTuTkVW2U7hwwEB5st1out3yUIl0wCa7OlXH0rAY3IeRFiesHrjRz2cN8nP3XU+KexKEeFul
 Si7c7jw+DFNzQVE/y/RJD/ihLt+Bw+73ODurnqaebjVNB6Ix3izFi9rDguoiUmTKaw6fZXECHdt
 dUkOp981xmRmggFaIMNd0DzFwHOJ+v5MTWLk5wU/AunxLtREhjZSTX6meqU2GGf8+opPuLp73kv
 mMl+AROzwoNJjJGFoD/IZ+liiTjWAA/FLcKFlrkLz6OLYEMtAV8tiIopUJ+kB8I55dCWG5v1I9E
 TDMs3ZeX+Q0zq/ItIiS/NhdMcgpol46r0wfnMb9Be9rsKACMhT1Fd2RstE4HvOX+QJobXAHzt4A
 Wu74BZgDnaH+7KeTHEkXNl
X-Received: by 2002:a05:622a:4c9:b0:55d:25a1:72a9 with SMTP id
 d75a77b69052e-5608f46b2d3mr316744331cf.32.1798459288026; 
 Mon, 28 Dec 2026 04:01:28 -0800 (PST)
X-Received: by 2002:a05:622a:4c9:b0:55d:25a1:72a9 with SMTP id
 d75a77b69052e-5608f46b2d3mr316743651cf.32.1798459287432; 
 Mon, 28 Dec 2026 04:01:27 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5607be11020sm192788371cf.10.2026.12.28.04.01.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 04:01:26 -0800 (PST)
Message-ID: <455ba160-6ac9-4ad4-84bc-b9f6f1e06b25@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 09:01:22 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: gate ziccamoa on A or zaamo
To: Trevor Gamblin <tgamblin@baylibre.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261222-ziccamoc-v1-0-bbdd8cb24e8e@baylibre.com>
 <20261222-ziccamoc-v1-1-bbdd8cb24e8e@baylibre.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261222-ziccamoc-v1-1-bbdd8cb24e8e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfXyV5aWt6WavrN
 7A5BxJ2ghESf6MSFGxGWf2rNdTm2AE/S5IpblKFgX0Zw0wT+5Boi27H9WSa1N7gJnhPkfNrBCqL
 aIHeKInlS8wU0yekU9jjuvtRvgwqmZo=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b324f98 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=xvfqbYfxAAAA:20 a=HwFc7jivAAAA:8 a=IpJZQVW2AAAA:8 a=wSg65gezt0APhKGw5bEA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=kr7TZk85JJIQSqC0cl8G:22
 a=IawgGOuG5U0WyFbmm1f5:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: Z8QAqlrX-WVGVDM5F7Twbvbud3Q9W-hc
X-Proofpoint-ORIG-GUID: Z8QAqlrX-WVGVDM5F7Twbvbud3Q9W-hc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX8Aq7pSno5JzH
 4lLAePtS2CWza1nmvB1zA7XHw5Nt7k+XTTXmXfZpjncAEpY7md8uH0vLzaRuGtLMWScsx7AMEL4
 4FayaNbpSOO7TxAk1Vg4P63YFxCPdgDPE/wpEyWLrShVkZ0JAQe6i7jLhry1WGiVBWJtLJa1rkA
 pH0sBBonyYldQFF2UWl9rBFtQvUxs1t6s7ZgCCEi1T4Z3tNEujUylV1l0WaHpe30Us6deVaQzgw
 SMHMVyVk9W8Zj7pN1sIqTDbFQSDq0ABm6JrI89BZjTp+WFErhqYBphTKDSNsWlFhGot6d4Mnz63
 EjKq8aLvREOQ7S4S0KtJ7uHC4ch3VaPPLATYZHAm7CCwN3zcg+3mFAg4tsjSxdjDh1RqxKJIyxW
 5e52tIWis8YSdSqy34Y+fT8vqxHIwaegp8cbUXqlOmvVzxqV4d9cxP1qXqatELB4bQ+PsccDQWz
 mCE0IJXp6a9VHHu2Vbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280045
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/2026 6:13 PM, Trevor Gamblin wrote:
> QEMU advertises ziccamoa on any TCG CPU with priv 1.11+, even when
> atomics are turned off. The ziccamoa extension requires zaamo[1], which
> along with zalrsc comprise A in newer versions of the spec[2].
> Advertisement of ziccamoa should therefore be gated on zaamo. However,
> QEMU's minimum for zaamo is priv 1.12, so gating ziccamoa on it alone
> would mean existing CPUs like thead-c906 (1.11, with A extension) would
> lose ziccamoa in their riscv,isa string.
> 
> With this change, CPUs without A or zaamo no longer advertise ziccamoa.

I appreciate the intention here - we shouldn't break existing CPUs if we can
help it. In this case though I don't think it can be helped.

What we're doing here: ziccamoa is now "RVA || zaamo" in an attempt to not break
CPUs that uses priv spec < 1.12.  But now we're adding "ziccamoa" to all existing
CPUs that declares RVA, like sifive-e and sifive-u, priv 1.10 CPUs that predates
ziccamoa itself.  In an attempt to not change the riscv,isa of thread-c9067 we're
now changing the riscv,isa of at least other 2 CPUs.  I am not sure if this is
better than what we currently have.

Even if we amend the logic to something like "RVA && priv_1_11 || zaamo", avoiding
changing 1.10 priv CPUs, we're still wrong spec wise - if ziccamoa depends on zaamo
this means that ziccamoa itself is a priv_1_12 extension.  Its current priv spec
version (1.11) is wrong.

If the absence of 'ziccamoa' from thead-c906 riscv,isa exposes problems, that's good.
This means that software was doing something it shouldn't and it was counting on a
QEMU bug to make it work.  We have conceded on certain cases (e.g. wrong DT names
for interrupt controllers) and added deprecation notices and kept the wrong code
along with the correct one and so on, but that's an exception.  Unless proven
catastrophic the priority is to always fix the bug.

My suggestion here is changing ziccamoa declaration to:

 > +    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_12_0, ext_zaamo),


I.e. fix its priv version to 1.12 and enabled it every time ext_zaamo is enabled.


Thanks,
Daniel





> 
> [1]: https://github.com/riscv/riscv-unified-db/blob/main/spec/std/isa/ext/Ziccamoa.yaml
> [2]: https://docs.riscv.org/reference/isa/v20260120/unpriv/a-st-ext.html
> 
> Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
> ---
>   target/riscv/cpu.c                | 2 +-
>   target/riscv/cpu_cfg_fields.h.inc | 1 +
>   target/riscv/tcg/tcg-cpu.c        | 8 ++++++++
>   3 files changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 68ccd67acd..57526ae118 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -167,7 +167,7 @@ const RISCVIsaExtData isa_edata_arr[] = {
>       ISA_EXT_DATA_ENTRY(zicbom, PRIV_VERSION_1_12_0, ext_zicbom),
>       ISA_EXT_DATA_ENTRY(zicbop, PRIV_VERSION_1_12_0, ext_zicbop),
>       ISA_EXT_DATA_ENTRY(zicboz, PRIV_VERSION_1_12_0, ext_zicboz),
> -    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_11_0, has_priv_1_11),
> +    ISA_INTERNAL_EXT_DATA_ENTRY(ziccamoa, PRIV_VERSION_1_11_0, ext_ziccamoa),
>       ISA_INTERNAL_EXT_DATA_ENTRY(ziccif, PRIV_VERSION_1_11_0, has_priv_1_11),
>       ISA_EXT_DATA_ENTRY(zicclsm, PRIV_VERSION_1_11_0, ext_zicclsm),
>       ISA_EXT_DATA_ENTRY(ziccrse, PRIV_VERSION_1_11_0, ext_ziccrse),
> diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
> index 85fc3ad8bb..ebd7694ecf 100644
> --- a/target/riscv/cpu_cfg_fields.h.inc
> +++ b/target/riscv/cpu_cfg_fields.h.inc
> @@ -127,6 +127,7 @@ BOOL_FIELD(rvv_vsetvl_x0_vill)
>   /* Named features  */
>   BOOL_FIELD(ext_svade)
>   BOOL_FIELD(ext_zic64b)
> +BOOL_FIELD(ext_ziccamoa)
>   BOOL_FIELD(ext_ssstateen)
>   BOOL_FIELD(ext_sha)
>   
> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
> index 5834ec1524..561371294d 100644
> --- a/target/riscv/tcg/tcg-cpu.c
> +++ b/target/riscv/tcg/tcg-cpu.c
> @@ -513,6 +513,14 @@ static void riscv_cpu_update_cfg(RISCVCPU *cpu)
>                          cpu->cfg.ext_ssstateen;
>   
>       cpu->cfg.ext_ziccrse = cpu->cfg.has_priv_1_11;
> +
> +    /*
> +     * ziccamoa guarantees that main memory with cacheability and coherence PMAs
> +     * actually support arithmetic atomic operations for the A extension, which
> +     * are implemented by zaamo, so gate ziccamoa on it or on A, which
> +     * implemented those operations before being split into zaamo and zalrsc.
> +     */
> +    cpu->cfg.ext_ziccamoa = riscv_has_ext(&cpu->env, RVA) || cpu->cfg.ext_zaamo;
>   }
>   
>   static void riscv_cpu_validate_g(RISCVCPU *cpu)
> 


