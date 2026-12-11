Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75046606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 17:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ow5WWIUZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PqpmMEFJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc4bi-0007G4-Vb; Fri, 11 Dec 2026 12:40:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4bH-0006rd-6E
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 12:40:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4bC-00078k-Hk
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 12:40:05 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuRFX787730
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 17:39:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Z7galt2A/OjLiKfjD7BHG3Hl6knD2pQ96B+Vqc2WsgI=; b=Ow5WWIUZBDnSpK4O
 pfW9k90/FY/xjOGCVrX87ylPfAjoyOaDkMYMWZp/KgMmKlrZgVjVs+prT4ZKXuAH
 EeSfAnoPiiHVdA06IBR1qL2/akkvt5F86EaLJ68S6B3ToVzOI0IM6oSTrGh4H/gI
 Dx3JC94HhUAw9UN3i5K7WCERKLZCELhUf4UOCeBLyIYLBex49CUigbO3H4W4HuQ0
 3mJcoDCXu30ng/JFDmcqFb+7PiaQrouyxkQog2+4DQ1fh1NArV+YNe3BRfKZdbmF
 vlV1Wlh5bgBgC3FA+wdGNKqpqbAwfb1b8OMqSU7Rr+Pn9OQXd0Yf2C2qI55SM6kq
 P4V05A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2m9j-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 17:39:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55ba5fccc4aso27955881cf.2
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 09:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797010794; x=1797615594; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z7galt2A/OjLiKfjD7BHG3Hl6knD2pQ96B+Vqc2WsgI=;
 b=PqpmMEFJAZyAlZJpJ4i4J6nTHygbvNlfZBlyYUyO+maEiQaPq3L3fzREqXvxiWBIlj
 oPIUepAz3SaMJLdjyWTRQAsRdbVjJjc8V7IQ79dKjgZuHQZDMvdmMbvz4nbaYibccULT
 3I4WG4ErxgGeVfC6DYJRf1AClQU5G9vltkhEmjfwENxoJpHQ7smIkrMC+KziTo/L4Swb
 W9Fkriv2TTC2Q0qKIdrngj9dK3ujnKhNxw7Lmu1/+BA0R3UPjlzQjb0QmIpkEQOvUoA5
 o9LbcAMFdew/mbzflJsfXJndcCka9wULuHM70ptAI/cnNyJp4A1IJjFBH0GQbr/Z5l1r
 z9JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010794; x=1797615594;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z7galt2A/OjLiKfjD7BHG3Hl6knD2pQ96B+Vqc2WsgI=;
 b=EukODufVdBhYUBCrlOMXpvvGUw/w0+OAXulIGa1rWmGe8v9rIZARkb0hAc41KHBcIV
 HO8BXKjU3cZrkNV8QMWibbpX599CEwRNgZQ1fNrAre41pwfQybRrBn2ertFGRUBhhJo4
 1aYSMNHsh2+t8aY9pUJ3NZ82X52M428kjjDT2XrUf+pH89d1f4Cp+Jp8bC06esKDU+FV
 Maew98/+7rT8cNruVoFF1q8QsuedlSPM2jC4Z8aCMj3Tpp1cT2lM67Wn+H1/3VUFQhbI
 PQQzBpvQyo0U7gSj+anbKkzuR6qxxzt9SRqCJ01m200udB9rw7dxIfOMMeO/m8Z3XLjn
 xRyw==
X-Forwarded-Encrypted: i=1;
 AL+hErE8PK+ErAAS2hINR8lUcEB0N6KQwHIe/9eXaHdisEOWiay/MBXs8g1XFyJUqcgf8HUzYyWhzY8rpZFS@nongnu.org
X-Gm-Message-State: APuU4Z/hh9KLjWmoIOZrT/1f4aSMOUiLMRALz4Icqiv7t1rp83gIT7ro
 OAwbFg9yyE3Tjl1UkspFsSYg2RMEHmuizzMBX4b3rH7/ujzLf2ypWni2X9/NvWKeM7OUO30jdJ9
 5LSMBzgd4TB/HM+Wsx9NkeP8W/9d/BQScEKtOFBYT55gq8TvnY45aRZED8g==
X-Gm-Gg: AZFdTZcKInFWBXC6bu/WfSB1yk5Y72ZHulZRM7tNuSP8cm6VMXatc42+f5GVFnvUiia
 9bSBoZ9VTnATgDX2HnEfblnL6RZLpI48UnfuIbsEt7zxbpDreXv6Egjfb5IvSgTbxvoSuTC2TT7
 b3yjK7eh2RUuCwi/B4VALLEliv53TsVM1F+chzhFPbw3u8dZPHe9gaBsAfRaYvYrp8hojGGaRZs
 KcVcJsiMqC8jCGxI9DeFxaODe/SU/kol9+++Fcxy1c7IsxMY/qWwRQv1xpIYMGKz1srUndPFvrE
 Wq49LuEpBwfDvtW7IFfDED/qxsrwIoqthW0yWZ4M/WDXTmcGNA4MGzqg5VydNaP/86g2ZHSY2V9
 JU9ZyE9ecjrwWgh+XOsFN57OM4SiwmZnM14nZcsLy6L89O1YoEgTLbot5UvELmPlYwtGQlfbq7H
 1vRdyTceGn5A==
X-Received: by 2002:a05:622a:1650:b0:55c:3b4b:45 with SMTP id
 d75a77b69052e-55e990a63f1mr59769461cf.24.1797010794182; 
 Fri, 11 Dec 2026 09:39:54 -0800 (PST)
X-Received: by 2002:a05:622a:1650:b0:55c:3b4b:45 with SMTP id
 d75a77b69052e-55e990a63f1mr59768961cf.24.1797010793585; 
 Fri, 11 Dec 2026 09:39:53 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a762c30sm21474051cf.14.2026.12.11.09.39.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:39:53 -0800 (PST)
Message-ID: <23be4b1f-1fc5-4c27-b0fd-844b33fc6e61@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:39:50 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/4] target/riscv: Update machine state
To: frederic.petrot@univ-grenoble-alpes.fr, qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, peter.maydell@linaro.org, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
References: <20261203192759.470258-1-frederic.petrot@univ-grenoble-alpes.fr>
 <20261203192759.470258-4-frederic.petrot@univ-grenoble-alpes.fr>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203192759.470258-4-frederic.petrot@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ZIKhM2aH6hewIL9cGPjWJ8a_lV8GgYwM
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c356b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=t__lsSUNOElJMu_GUswA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX3d/pz5+mRrKo
 vc1sDHHChCXGYRtobyW5PRc89Bb7yh34fL54IXPDEfEdDjZUVHYOVo9QxbXG0JkQLW5EKCXw+Ye
 pbdySYyi2yCUkVsNzlVpy5M+Dav/fsJFDXPXKQLHksoyR7IJqm3mSOaRmq/ChWHKIE4abZrCj4w
 UetlT+fR63ursdNuomPKU+TnHouLhznSN4me1+BTAjMud8tupsi+Udd/ThIOoyZHUdMTo+VQH7U
 jm5ibW6ViK8H6nk5fPZd0bGyyR2xyHsL6+OPye0A1F2x74+n/kWv6lBtQGuwduuKEEef3BqR15I
 SEfnACpW4zoVS4kIAKeNqf7bbRXlYCm2WAVNWuDc/r2aSV0TtuijZrzFZ82ZCTx9SjQgOkS1fLH
 ZQyRIVeN9pGWM1Jqb9nmz9THYlkD/MVXqJbAirk96smCgC5VAt48OgRZOMOTzfQfzmFjvYujVR4
 52N/OmET5Y6Ca0+oehw==
X-Proofpoint-ORIG-GUID: ZIKhM2aH6hewIL9cGPjWJ8a_lV8GgYwM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX5sYDiEHlPFaH
 D3iTSeDJaIbteUMPU8juLlcvKxg2T94Q1GREbFaxIu/+MtoDQyt5S1+g2Fh224yMDBqM/oTbL02
 +N8SghuD3h6hRayfEVZ15SqQELVIggY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 4:27 PM, frederic.petrot@univ-grenoble-alpes.fr wrote:
> From: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> 
> Addition of the interrupt flags of the cause registers into
> machine migration state.
> 
> Signed-off-by: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/machine.c | 12 ++++++++----
>   1 file changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/target/riscv/machine.c b/target/riscv/machine.c
> index 0de06e9588..0443841ec4 100644
> --- a/target/riscv/machine.c
> +++ b/target/riscv/machine.c
> @@ -88,8 +88,8 @@ static bool hyper_needed(void *opaque)
>   
>   static const VMStateDescription vmstate_hyper = {
>       .name = "cpu/hyper",
> -    .version_id = 5,
> -    .minimum_version_id = 5,
> +    .version_id = 6,
> +    .minimum_version_id = 6,
>       .needed = hyper_needed,
>       .fields = (const VMStateField[]) {
>           VMSTATE_UINT64(env.hstatus, RISCVCPU),
> @@ -114,6 +114,7 @@ static const VMStateDescription vmstate_hyper = {
>           VMSTATE_UINT64(env.vsscratch, RISCVCPU),
>           VMSTATE_UINT64(env.vsepc, RISCVCPU),
>           VMSTATE_UINT64(env.vscause, RISCVCPU),
> +        VMSTATE_UINT64(env.vscause_int, RISCVCPU),
>           VMSTATE_UINT64(env.vstval, RISCVCPU),
>           VMSTATE_UINT64(env.vsatp, RISCVCPU),
>           VMSTATE_UINT16(env.vsiselect, RISCVCPU),
> @@ -126,6 +127,7 @@ static const VMStateDescription vmstate_hyper = {
>           VMSTATE_UINT64(env.sscratch_hs, RISCVCPU),
>           VMSTATE_UINT64(env.sepc_hs, RISCVCPU),
>           VMSTATE_UINT64(env.scause_hs, RISCVCPU),
> +        VMSTATE_UINT64(env.scause_int_hs, RISCVCPU),
>           VMSTATE_UINT64(env.stval_hs, RISCVCPU),
>           VMSTATE_UINT64(env.satp_hs, RISCVCPU),
>           VMSTATE_UINT64(env.mstatus_hs, RISCVCPU),
> @@ -574,8 +576,8 @@ static const VMStateDescription vmstate_mseccfg = {
>   
>   const VMStateDescription vmstate_riscv_cpu = {
>       .name = "cpu",
> -    .version_id = 12,
> -    .minimum_version_id = 12,
> +    .version_id = 13,
> +    .minimum_version_id = 13,
>   #ifdef CONFIG_KVM
>       .pre_load = riscv_cpu_kvm_pre_load,
>   #endif
> @@ -615,9 +617,11 @@ const VMStateDescription vmstate_riscv_cpu = {
>           VMSTATE_UINT64(env.stvec, RISCVCPU),
>           VMSTATE_UINT64(env.sepc, RISCVCPU),
>           VMSTATE_UINT64(env.scause, RISCVCPU),
> +        VMSTATE_UINT64(env.scause_int, RISCVCPU),
>           VMSTATE_UINT64(env.mtvec, RISCVCPU),
>           VMSTATE_UINT64(env.mepc, RISCVCPU),
>           VMSTATE_UINT64(env.mcause, RISCVCPU),
> +        VMSTATE_UINT64(env.mcause_int, RISCVCPU),
>           VMSTATE_UINT64(env.mtval, RISCVCPU),
>           VMSTATE_UINT16(env.miselect, RISCVCPU),
>           VMSTATE_UINT16(env.siselect, RISCVCPU),


