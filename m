Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E67606A332
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 11:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+23KDDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EER3QPFE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZ5Ew-0005Kp-Ue; Thu, 03 Dec 2026 06:44:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZ5Em-0005JB-EI
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 06:44:33 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZ5Ek-0006ZB-2O
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 06:44:31 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AG8pW3965853
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 11:44:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 S5bLM4iT0k1BjoRKzvFkvX4O1rKHChOhs1I8Ew4wEys=; b=S+23KDDoSuh5ZuvT
 KJqFrpDwDB7zQysUT5TD+U/PObAbqzySTi1jpKz4u3LBGm/zjZ8Znpz59BQ6COpG
 ukPBuNLKoKkr/V6cU09LKF8XG62YfXybOEbUKpChaC6X6YcRTvHe8HhTM3UAwAuW
 okpvp7xquu3K8zXmn0KZ/uQVaxxdmto+FeJAo2UteF+ZhNc1ZM/i+oeMZ66nSr9Y
 rnf7cGB9jf8VMjYIGK8N+oqRPRGDr5JA0CFmlRolse3+TQ1hjVnECiq9rSbXuabe
 z9ITxbJ4sT2WSWP9UNn+wTKl/f9q9Upbp6ykkXMBi+++oLjUbOBSeQg9ibkIXhU1
 DO0JZQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395havf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 11:44:24 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cd66551e02cso13764874a12.2
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 03:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796298264; x=1796903064; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=S5bLM4iT0k1BjoRKzvFkvX4O1rKHChOhs1I8Ew4wEys=;
 b=EER3QPFEyJfQDx56mr9yZkG7ZP7GrPBHii9LijZs4xGvmvBiEtzYkb/UL89qYeS3Kw
 3K7Zdo1YGd1TT6GVQj+aQMRmLWLSyodLPqyN44+fygc7pfHEnFkbLIavw9uSQsL9o47f
 rlGs85D+XPhCf7Sc15Zbo+x+ITs23INvVW5hpKbqPEeP1VqHDiMNdTfnUoYcXw65qnPX
 ++s+ZoPz6FxhRY3up3e47a9dFLyLHCqTs57Kl+TfT2rO0Kt/3mr8hQKV9a/UXFejS+oC
 K1UhEiavM3HKrSodkX6xcpNpnO+WmcBI7BhY94bU+Gr+d8vyGECbZ4G27VAcxnpbabGK
 pY8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298264; x=1796903064;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S5bLM4iT0k1BjoRKzvFkvX4O1rKHChOhs1I8Ew4wEys=;
 b=tB3LFofXWAlMMfNFLWbLCSTuqFMJGUnJR/yrEnUfxa6XzVA3G71gk+9LY0mNLOAZ8L
 jgzJ15bERdMNcpTVblC94rgeu3xNGnkq2Yj7aEkAP/ymnKcDKPPTiCQXtuWeC/dsR2HQ
 tYGxcT52Px6i6JprhqNV6cfbiYTrkFBsGq59HTo71hrpxP6Yt12wSQyAuZhIkrQt2HhR
 GPYtHXcQmctlvjLNuZtCvwje7AnHYwjXmzwPeYMC+U/z0S1hqlR511frZR5d0Q9ESu0D
 VFJVHxTcXbvyamNpGo5J9chylRY9Q0KF3kpYOjqtGMpdsWaIhfhRp/o+KwY9ffJtk0oi
 uSAA==
X-Forwarded-Encrypted: i=1;
 AL+hErFtIl7RPFgDnTUy4sSnVZKJWCp1SWOIK0I9rYV/blJZlmSNd5g8PXaS8RXTQIgaAynKlAzig0WpOsdk@nongnu.org
X-Gm-Message-State: APuU4Z/+l/JEN33yVkBSKa3ISG3x257Oc632trkgGUjbMX+wLSFcO8wj
 Wlm6EO5ssZ7Wf4QWf9ooOQC6j9wI9Kt19u4YqIWDrdRRQRlyp/4C+NUMR6R3xztcUoMaGDLiyyk
 cDgvxuAJ6sW1Fubui92yLcB1DfEKu1za+ivTie7kBFxOgw2Rjk/CpWQDt0A==
X-Gm-Gg: AZFdTZdPcvUChoOv/FLJDnj1vkvF48KDkywY5wWJHIzBXGyjRq1NYTghNMUUadF/Rm8
 1HGriZ77xZwKTw6DgI+6MxcH2GyWtKht+cSFbPnaF66E9wrTqDW2J8EP+c/nV4XAMU4Ve57vyaB
 nvUoKlwOM/iqOPsQADIwXzw/Xs74pL1TxT3eimJ0wrvHUl8RS1SypyF7+I35fKeQ3T5R6qKtSk8
 r/+d3kf/PJJh65737hKVJvnJd5FdMogFCVKlVlsI/lv7ZatvyKlGlWmsa1s6NXOVEa590I3jTm+
 73w5nmfCb+DbYUarDWuSUtEwy5UpGDN9tP17j4E8ZGAJ2UxDlZC87o+1z9IDlu0JN6TNUEZPqrh
 olTM5nCCgc5jN0CCcwJfDE2yACCF/OdYABuwikOnajKZqGHf2byXxeT5gY6Bdd5QJ0Y3Ctol9al
 8+ebzh5zo=
X-Received: by 2002:a17:903:b4b:b0:2df:991b:4368 with SMTP id
 d9443c01a7336-2f03f1817ddmr487769395ad.53.1796298263647; 
 Thu, 03 Dec 2026 03:44:23 -0800 (PST)
X-Received: by 2002:a17:903:b4b:b0:2df:991b:4368 with SMTP id
 d9443c01a7336-2f03f1817ddmr487769075ad.53.1796298263189; 
 Thu, 03 Dec 2026 03:44:23 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c1f42sm218804485ad.25.2026.12.03.03.44.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:44:22 -0800 (PST)
Message-ID: <6c82fdf9-d2f1-476c-9f9a-9bbb6df37d9a@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 08:44:17 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 "Fea.Wang" <fea.wang@sifive.com>, qemu-riscv@nongnu.org,
 Gary Zancanelli <quic_gzancane@quicinc.com>, Jay Chang
 <jay.chang@sifive.com>, Gary Zancanelli <gzancane@qti.qualcomm.com>,
 Frank Chang <frank.chang@sifive.com>, Jim Shu <jim.shu@sifive.com>,
 brian.cain@oss.qualcomm.com, Mark Burton <mburton@qti.qualcomm.com>,
 Max Chou <max.chou@sifive.com>
References: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b115618 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pFyQfRViAAAA:8 a=COk6AnOGAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8
 a=BqJZJqZYYrQzY3mq5tYA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=oJz5jJLG1JtSoe7EL652:22 a=TjNXssC_j7lpFel5tvFf:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX8vJPOV8Nxcma
 5swOdRUl0adxDwkDvFSZX3dfTqgMNfe+D5KrkatOx0vC7r2A1Z6xKejxSSYM9EzQ3xaKARWnGWw
 Q9qTqNKOUA/qtVZfbXmmrWwHHkIKPEs0yRsGEh83jlPXDKdeobeONj8iCBs63lCDODoxMX+BiMm
 olW869C9+aezD1eZBPys9UH3Y3kl7/Seom/EHqs0VzkqsyFfUKf5bligAkFpXMHGh59Nk0zvOEB
 lqzUvlGo7Pa1dQR8eDhiQhNPLmnAcctt88e+iLUlL3vuetoV1jJDAsezFfx9WrJMje0EtvCbqT6
 rznebhnxc0GNRKFi0+282RfGvnKRrtRvMYLSuxw59iEB9rkkawEpmwFJ6+L4796ro4gF9VLaITp
 KPNP9y5AqCKA94Kivq6CTvjaU0TVAs5rrXfmE1UicsCXhzM1ih6RMXk4GbMHHvQdWt6Ac2ha02x
 4LOtJXrBi+OFCyQJUig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX3Ww2f7JdwWfl
 mp1p7JswNq5cCihDmcBBQZJ6gaaMRdQWN1M1jBaed8eQTXVIQa3/Sqs495s8yI7nhP80H0pRfNQ
 rTn8SvITOEIJYsndkxAcqrO84WRMPCM=
X-Proofpoint-ORIG-GUID: VM6AqBGxkMb3_rQWGbfZqV3N9lZ9TqKi
X-Proofpoint-GUID: VM6AqBGxkMb3_rQWGbfZqV3N9lZ9TqKi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030046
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 6:33 PM, Pierrick Bouvier wrote:
> From: Gary Zancanelli <quic_gzancane@quicinc.com>
> 
> See https://www.sifive.com/cores/automotive-s7-ad for more details.
> 
> We are using this cpu internally at Qualcomm. After a conversation with
> SiFive folks, we publish this in case it might interest upstream.
> 
> Acked-by: Alistair Francis <alistair.francis@wdc.com>
> Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/cpu-qom.h |  1 +
>   target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>   2 files changed, 25 insertions(+)
> 
> diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
> index 61234842e3c..0aa38544094 100644
> --- a/target/riscv/cpu-qom.h
> +++ b/target/riscv/cpu-qom.h
> @@ -49,6 +49,7 @@
>   #define TYPE_RISCV_CPU_SIFIVE_E31       RISCV_CPU_TYPE_NAME("sifive-e31")
>   #define TYPE_RISCV_CPU_SIFIVE_E34       RISCV_CPU_TYPE_NAME("sifive-e34")
>   #define TYPE_RISCV_CPU_SIFIVE_E51       RISCV_CPU_TYPE_NAME("sifive-e51")
> +#define TYPE_RISCV_CPU_SIFIVE_S7_AD     RISCV_CPU_TYPE_NAME("sifive-s7-ad")
>   #define TYPE_RISCV_CPU_SIFIVE_U         RISCV_CPU_TYPE_NAME("sifive-u")
>   #define TYPE_RISCV_CPU_SIFIVE_U34       RISCV_CPU_TYPE_NAME("sifive-u34")
>   #define TYPE_RISCV_CPU_SIFIVE_U54       RISCV_CPU_TYPE_NAME("sifive-u54")
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 15c27f4ce46..87b15692326 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -3608,6 +3608,30 @@ static const TypeInfo riscv_cpu_type_infos[] = {
>           .misa_mxl_max = MXL_RV64
>       ),
>   
> +    DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_S7_AD, TYPE_RISCV_VENDOR_CPU,
> +        .misa_mxl_max = MXL_RV64,
> +        .misa_ext = RVI | RVM | RVA | RVC | RVS | RVU,
> +        .priv_spec = PRIV_VERSION_1_12_0,
> +
> +        .cfg.mmu = true,
> +        .cfg.ext_zifencei = true,
> +        .cfg.ext_zicsr = true,
> +        .cfg.pmp = true,
> +        .cfg.pmp_regions = 8,
> +        .cfg.ext_zihintpause = true,
> +        .cfg.ext_zba = true,
> +        .cfg.ext_zbb = true,
> +        .cfg.ext_zkt = true,
> +        .cfg.ext_sscofpmf = true,
> +        .cfg.ext_svadu = false,
> +        .cfg.pmu_mask = MAKE_64BIT_MASK(3, 29),
> +        .cfg.max_satp_mode = VM_1_10_MBARE,
> +
> +        .cfg.mvendorid = 0x489,
> +        .cfg.marchid = UINT64_C(0x8000000000000d07),
> +        .cfg.mimpid = UINT64_C(0x0a231123),
> +    ),
> +
>       DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_U54, TYPE_RISCV_CPU_SIFIVE_U,
>           .misa_mxl_max = MXL_RV64,
>       ),


