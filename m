Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1687606A31F
	for <qemu-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzGn004P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxQXjDdG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiAYy-0007X3-Hm; Mon, 28 Dec 2026 08:14:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiAYx-0007WS-8B
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 08:14:55 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiAYv-0002QN-BB
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 08:14:54 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBpUW41100968
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 13:14:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eECajTt1qSVIz2CJLKcvwWkXlz9sbZcakWRmEFrXIV4=; b=gzGn004PPRByFEUH
 lbRF3fq9QBzWIf/IZ/Mg7YYeSuhaVzjanoHdc8wl3ZrWuXTr/TuUQX/fjyAM+0RR
 gPebPwCJg6jhagkGW2wonFgEfwxY5eRRfzsgdeX4SlLKxtCyM1RDad5d6eejMaSd
 bUlNswuEiw8J5HfhCfqX9V6VfVgfyMBfY6xL2qu0yeFCxnYeJFGnPd/46a83lbo5
 nxt3rnN2kAddT8uicznLsRa/xhuOLUJrtfAuTCDPcy/d/zK3/Shx+1YO0+CWI2zg
 FW3Ti0QixbfoZA8253WIPQmrNEtXSVNZ0cUXG2l8bXBvIoejkH/u6/ZkWwLLtqaU
 I8g8Ew==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjw5mk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 13:14:51 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5608cd83ba6so61920421cf.0
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 05:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798463691; x=1799068491; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eECajTt1qSVIz2CJLKcvwWkXlz9sbZcakWRmEFrXIV4=;
 b=QxQXjDdGThItw3+dYpPZVgfi/ydtIF9hT3V8ZAaILAtewSVEDF3O2s9kYO7smXQe6g
 RTrzP1oIkQb/hJml2e3VFBXwOdQdUgmPM1QPrhaBHiOsxa73iQz/ADLEbDwZp/alzyP9
 qejbVIogcBYwVo88AvUwmSlzCZZPOum2lRgZzSfhSmq3oI5opccQ0wu8fOSpaOrXEiVO
 bclm8fwnp7msq5efA/F18brF7HMyNqL5plzauS0QZhDKAiIiIObjKFqtPZE04V0NmfiI
 I9/zh7QzHyKbcPsMc1oGkIIdQZmsZdG0ZDVOnEeEZI4lIJzE9P1yLEw3sWsO3927GQaZ
 N7xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798463691; x=1799068491;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eECajTt1qSVIz2CJLKcvwWkXlz9sbZcakWRmEFrXIV4=;
 b=qDJecbu+jMWHXK+OUFBpZ5anqsu11ZGccUSGAPWFinBUfrounDvD2hUXVLh4zhacdz
 WlgMRWLXwsjEN8Ba1Qlz7/pjbWlAy8DubKvPYzhCsoERErKeUDcGrMdgNcnt2owxYo7C
 a1JHcEDXaw6kT1GBLX32BSjM1/zm9j5YiG1ip3eKjm4UY3NSXyGFCnNZVqwdKHas//JX
 pISHNhZ+ov6w+4NXPcNwxYB3RQIg1bqqdF/HDbGBKint1LnnI7WZbCFR1/3n8kXOAxbR
 tEMXAd62RUwmHmR6A4XwFL5qQPllP7aAUANEv1WZ28RJSYor9wAiI1iSqvVZMxG6168j
 kaNw==
X-Gm-Message-State: AB4q+uGzdhpBw4b2cvrZj8yKclM6RU85X+TgpwX7x5Y/lZWHfuvzMj8f
 r9Kfrt2BL961Q63Pkb4jh014K+If7kxZ9ASJ5ZdaUFDfEfIwGG1H+CZb8YBC/8uBfk2cmHMdN1M
 W8wcmpso3Su9dMDDMxLOy5deoTTpQ3URye6aVEaTkwa8SWISQVmr01nMY4Q==
X-Gm-Gg: AZFdTZcfQBOyFtk5tWHWB57l9hammQ7ct3etM6s0/bFciXGNnxnCqryflzZe1eb7byO
 n/I8Vks9c8I3zPh5G2IZCdXDSPne0gGLSyM2F7lCTUxmegqlMGBWXGeMCsQF/vzOx7tjdTxV9/3
 xeklFzzAieTUXrLKu98+3JadP0Dp+DOcD2WyU+B2GVWyK+6HrlBoL4YjF8zn/HfCrZ0/JplgewR
 2xUaFsZZp2dhkV8mccHxyO8Sa0Zq2rnXua/U27Hi+WC4SB5ycQlc0abaJaRrvM8ok3GP2Zw2LEJ
 lULQHn4co1ubXUkcB/VNNki6MUu8d3iQzbJpt5QwCbp+wZMuk97+kGCZpTY4/MvVvdUF/vzzLBQ
 2lbFGI/QMeNk8AOnH3jGqG/lqog/WzhNtbuzl5K+OYUmCVpr4FdKHCVCAs5S2buA2+8W83nladt
 ZdhHHZVsZ6WFfOcW0xiNDr
X-Received: by 2002:a05:622a:1a83:b0:55d:3669:e04e with SMTP id
 d75a77b69052e-5608f45de6emr315160071cf.22.1798463690767; 
 Mon, 28 Dec 2026 05:14:50 -0800 (PST)
X-Received: by 2002:a05:622a:1a83:b0:55d:3669:e04e with SMTP id
 d75a77b69052e-5608f45de6emr315159661cf.22.1798463690349; 
 Mon, 28 Dec 2026 05:14:50 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a4cfcdbsm228764461cf.2.2026.12.28.05.14.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 05:14:49 -0800 (PST)
Message-ID: <30709241-5bee-4240-817d-73e09d932d69@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 10:14:46 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: use the RNMI exception vector only for
 traps from M-mode
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179830030773.2316723.11989728782522126405@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179830030773.2316723.11989728782522126405@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX7O6g4DDo+Tav
 15kKB6bhHiq+0qxVprff4r4A/7tSfWRm0ji14Q+9sVQu7BUtpAzpCTWhVshzK7Vr03QXzS7rJy3
 X9hDTFfDt2rbx3hN8qQPIWX+Vf7eAdc=
X-Proofpoint-ORIG-GUID: tdy2xohx8rv4HCBWoXisbLGrQwxJZQId
X-Proofpoint-GUID: tdy2xohx8rv4HCBWoXisbLGrQwxJZQId
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b3260cb cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=Q8Z7NTIyqPGQqP0wYokA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX91qaR+zH355O
 N045Le9iwxYyNdPVZYv9pZrjo53C6N0FZz/nm7R0wt/0vdATr/7eruicsVBxynz6/MWYh6cKZgJ
 oebbUnSxMwqqZSOQ/yENXl1dODJ5oka+tZiYLmX44rXp1611+/c8R5wIuJXx4tQcCXQqkoRNRQ5
 zQ6LzEK5b77Bk+3NF8Xq/N3vY46/ISchIgmvFDSya8J682xPvK+O56rUSdYmpBN+3XuhYO4sQOe
 HaxLb5yjhAiHgzhGhld/3TppGOtYbkeFpGb7dE6wqBtY8mA2IhsR42oW1hjr3eAZCd+lhCAee7M
 dV0KtATvukwq3lwLdAqdrKT2VxD9Jm7KcdKWqoD9yQLrPkJIHmnGakFpC9kh7a+F9qpm0P1ee1E
 Q0GorloGiOxJOCfXGbwCng3NeJ1bpwjS1XtMpXPwpjy6ZRstMtoaq89hyV9dtJarrX3Lks5lQ7n
 SrY09fJqvHi2CILB/+w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280051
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/26/2026 12:51 PM, BilalAli10x wrote:
> The Smrnmi spec says that if the hart takes an exception while
> executing in M-mode with mnstatus.NMIE clear, the pc is set to the
> RNMI exception trap handler address. QEMU does not check the current
> privilege mode, so with NMIE = 0 (its reset value) an exception taken
> from U, S, VS or VU-mode also goes to the RNMI exception vector
> instead of mtvec.
> 
> Add the missing env->priv == PRV_M check.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5273

Please add a:

Fixes: 00af7d53601b ("target/riscv: Implement Smdbltrp behavior")

> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/cpu_helper.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index fa891a9..e31b14b 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -2446,6 +2446,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
>            * the RNMI exception trap handler address.
>            */
>           nnmi_excep = cpu->cfg.ext_smrnmi &&
> +                     env->priv == PRV_M &&
>                        !get_field(env->mnstatus, MNSTATUS_NMIE) &&
>                        !async;
>   


