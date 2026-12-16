Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A977606A31D
	for <qemu-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 11:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SDyYvoFa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TE48gL5F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdnVH-0005HK-Jp; Wed, 16 Dec 2026 06:49:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdnVG-0005Gb-58
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 06:49:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdnVE-0005Yz-8N
 for qemu-riscv@nongnu.org; Wed, 16 Dec 2026 06:49:01 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb9c93380568
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 11:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 85T2c98I5JSUm9+oF2wBqSBDBhE2OjbFY0aoIbnlXNY=; b=SDyYvoFafcMLV4yP
 32ugY+ILa/7/au6b17573J4rEF5Wra+S1cGaXrJfoC09vhAGwVdgCElUGmA+4pKL
 IXcBIWUL9KgrRvKvfwqXIhPVt3aZqHCkfr6rSI6GN/dekp1aI0PMgaiiD0T4l50m
 UylmQT7G1JCYphy+U5ShUPspBc41gRpUrXMErzFlmmb1t6cy7jW5p/p4B/1DYIXc
 S9Z6R1DvE3OO0ir7pwEi4LC9LMUVv0vFuifiZ7P4odbEsnoTFmvnhaSUyEihbRaW
 mosisnL55Irq4puPKbKvVn49TVCbOW45qVpGKa1qNyFB19QzU3+5T5YklAGAX1xl
 y5W35A==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a8x0u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 11:48:58 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-923d5f78210so36953766d6.2
 for <qemu-riscv@nongnu.org>; Wed, 16 Dec 2026 03:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797421737; x=1798026537; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=85T2c98I5JSUm9+oF2wBqSBDBhE2OjbFY0aoIbnlXNY=;
 b=TE48gL5FL2FRLaK73RMM4r8WrjFY4YmcfxF93STeqGAy+Ox8ridpjYf5PMEdEtBDdO
 Yjn48fcZjKqo88hO6KQioE6ZPRG4/8piAIvNHayexc3mbvGG+urlcW3PsruVHtXC5r4u
 p4SoUa1AbOIAkYU2wlZaMMPcjr2s5jvwcno2TLVQdVfREK9ex8Dh3WOQ+5R8YRDBRWgH
 4M/HeNcc8nyhdUNpC4CNovzXwp+vIsLxDHMei7ASRqzoNUV0dqpYs128o4U9d4iO4bGf
 fFBOSwdiRGzxJdJo01DYeylSigCWORbSj/paGNy1ZFn50A9LVMo8zqYTlL6XcbuPi+kg
 +BaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797421737; x=1798026537;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=85T2c98I5JSUm9+oF2wBqSBDBhE2OjbFY0aoIbnlXNY=;
 b=EFt1yMhsxXYHZ1BOoQR4kXIZjdlE0C7jBEg5Um+9kRNwctYtRLNZhJgV2Ct4aCUnVQ
 sNGsUnZa3fILtiqvpWOerZhtL3z4xEuH1WICjYQUGIueFvCKqHkg9hKzYqLz3CaVMN74
 XJ9Veh8lNkka8dVFt1hwvSsPHZPl35lltbO0gFu2vBu8y7r1N1qK65ZT+u+jgTBHHBhc
 5nqbHkYPk1A5XIPt2KvkY3woSi1Q/UaEtzsgICW7fpl2pXm2vlHpaIxnG5mn0+cjtvEF
 A7kksHVszPtmJGc2Zwi0PKHbPKyX6KP6LxxNiklJUW41YleWUqzC8qNYE+X/G8SkksD3
 PF0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGrnRD4TyPTDy4pwiXVfdWKRuP7pJcWvL4/wOWcQ9EkU6l58940Lf8AoVHF99SpCA3L+RVX42gi3r0c@nongnu.org
X-Gm-Message-State: AB4q+uGat4kGh/gGXbJkEj97EKl0DeCxLn6LcFsIFo4OzmOS0bd14QiP
 INQBi98hsaPInDYOw1Dig9Z+gJrd+xvStt+FYjTE8M/PYs1Fpf++8rwtL2TgRisrDcw3RF6Fupg
 v+07eFyPtB8zccLGifkDVsyEStS73RDHzVphqp4lMtjNNgF8XnpKOC66Ajw==
X-Gm-Gg: AZFdTZf98GkbdRQL1tiDNGiv7Yh1U1k9lDubHvOWBfR+lgrB05uncVPDvToqPLt78Xd
 CnZklL7Wnr961QEZTzmuMULwRUVI0ndtgeJYDmBbfceTjsFDgZ8nye7Vhg+BLw9qS2dN25hcIWO
 Xarty5stdzqU8MYLa2dLxR9qlcLxOA2q90Qw59nvDVZ2IQrqB4Uz2ms0eSzq18DsOZCiouCwu6U
 T/ZraGhKrvEIcTJasBzZ9HfyoPljiit4kEb2dvhPkl6+3NMs9NTcf0VjIqBdtVIa6zJwQYbZRey
 MArIKyV2cMlgFUzPtPnPc5g2hYQCFB4xUfGg7xW3Dhra2jSUThc3NTO+LO9NG9rlu1FkqwjmAxn
 SBOVvkdhBk1rC5j0SkhMS/nBibqUHZcw6DY0i4pEWOdX1G2vrFg0IkTg0xAL9Wx2pbnrD4S+FW2
 XQEQ3yjCrcJJHg2NVxSp/2eUpb+1B11lsTPLwvv8QwhXt+UsjW0eY=
X-Received: by 2002:a05:6214:46a0:b0:921:d9d3:8135 with SMTP id
 6a1803df08f44-9243668241cmr35645546d6.9.1797421736942; 
 Wed, 16 Dec 2026 03:48:56 -0800 (PST)
X-Received: by 2002:a05:6214:46a0:b0:921:d9d3:8135 with SMTP id
 6a1803df08f44-9243668241cmr35645316d6.9.1797421736479; 
 Wed, 16 Dec 2026 03:48:56 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924355bea5bsm17053856d6.4.2026.12.16.03.48.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 03:48:55 -0800 (PST)
Message-ID: <8e1def01-b5c8-4685-9cbd-835b90a6080f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 08:48:50 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: Generate access fault if sc comparison
 fails
To: alistair23@gmail.com, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: qemu-stable@nongnu.org
References: <20261216052759.902340-1-alistair.francis@wdc.com>
 <20261216052759.902340-2-alistair.francis@wdc.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216052759.902340-2-alistair.francis@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b227aaa cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=JF9118EUAAAA:8 a=69wJf7TsAAAA:8
 a=EUspDBNiAAAA:8 a=72GHzkRuiaeA-LY5khEA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=xVlTc564ipvMDusKsbsT:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: TD04wP3Lz8xp7YEvzmtn0sGp5CzOJ4NS
X-Proofpoint-GUID: TD04wP3Lz8xp7YEvzmtn0sGp5CzOJ4NS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXxn3L3fA1Mfby
 QYuhtYKHf5/dPkTGiISZ4zK0PawUn6WlOSbQuGw9x1dRo27RMNoPze4i6JquIDLIbzSFkp4pFO4
 AAJPA/qXN+zEM90XHpZTpHcfZZvPRPk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXyNMGRA8WCjsb
 oK5Q95zvKa2Wz7x7snz86iXG7o0FXPJ+I7d8UNRC1WI4czcuojooF0TNzbOACZYIyjFsGrMOTzl
 hvOHYCOxzIAlInA8R9viT9qb23tIVKyyZzD1jJkpWh+dVixbXRkgPMDhC3NUSDLw9HN/m6AHv9a
 JIvehmG5tUoPo2da18t3TvjYwooAEEsKKaREgLi8enEyPx31GtGLRuNYkOiAe2zhwj6f/vZ9iPc
 1wmGV2goqost0EjfSYBWVAtHwwu6EqCSZkTfeeggCa428SsUOeWyxw0yU9Pdp1kmYMPtEI/YJld
 IpcWMH1IZQOh/H5c2UfFcta6QTUfbUGY9ahEQuvOQMgS2N+wcCTgFAjHh6vzclgFih2Y+Iev9l0
 Ph8vLLc6s/vgfZ0LiD6EYaPyzgmhjCobHoMjEGc/4ALe+jssCqUmxSzGm4W41M4HtFeck5gF8Lq
 hE72laxLxytZrnSolnA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 2:27 AM, alistair23@gmail.com wrote:
> From: Alistair Francis <alistair.francis@wdc.com>
> 
> This is the second attempt at fixing this. The previous commit tried to
> generate access faults, but didn't correctly handle TLB_MMIO. As pretty
> much the entire empty address space is system memory we didn't generate
> a fault if trying to access that, when we should be.
> 
> This second attempt fixes that by using probe_access_flags() and
> checking the return flags.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: d107b748072c ("target/riscv: Generate access fault if sc comparison fails")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4100
> Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/op_helper.c | 12 +++++++++++-
>   1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index db4cea326a0c..e9c0207e46d4 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -295,13 +295,23 @@ void HELPER(sc_probe_write)(CPURISCVState *env, target_ulong addr,
>   {
>       uintptr_t ra = GETPC();
>       int mmu_idx = riscv_env_mmu_index(env, false);
> +    void *phost;
> +    int ret;
>   
>       if (addr & (size - 1)) {
>           env->badaddr = addr;
>           riscv_raise_exception(env, RISCV_EXCP_STORE_AMO_ADDR_MIS, ra);
>       }
>   
> -    probe_write(env, addr, size, mmu_idx, ra);
> +    ret = probe_access_flags(env, addr, size, MMU_DATA_STORE,
> +                             mmu_idx, false, &phost, ra);
> +    if (ret & TLB_MMIO) {
> +        env->badaddr = addr;
> +        riscv_raise_exception(env, RISCV_EXCP_STORE_AMO_ACCESS_FAULT, ra);
> +    } else if (ret != TLB_INVALID_MASK) {
> +        /* Success: readable */
> +        return;
> +    }
>   }
>   
>   #ifndef CONFIG_USER_ONLY


