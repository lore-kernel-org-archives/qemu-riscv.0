Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AC4606A680
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrNiwqL9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hTWcjnK1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZAPX-0006tE-Oh; Thu, 03 Dec 2026 12:16:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAP4-0006Va-Oy
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:15:32 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAP3-0001Vo-5H
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:15:30 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmWj5953879
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 17:15:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 R/5i/dO199gmilCa6iJ5N75AGGNQnQ90aTRtDHrIY18=; b=KrNiwqL9WCD2oRns
 Eq1/m82j7DfrSFgaPYhzFLyrlsY5B4yxBe7IctWjwTPYxup6G9dvc8+muLPQFhmX
 CxrxezMwCp4z6o03BqIlHrgVnfnPTofXjkIMSgSB/g9tBLoWkEhf8Affva2gW1zk
 JTS2dQ6gYzl+rK/SRsIhLd3jOYSPDjJ0zuf7BuRKrjykOUkMjUjXX0quWYTeBmT0
 dR+enqICDf9j5pM6jFCD3XLhLBh7jp8u4/KKwR3OL/i5TzkfTXnYVFQTiPV/BIZP
 CtpaFbX2NoqZUczIYrbwL5rRu2V59LCy52GzZo7rVZ1qKBU05w9fmxfkp/3sVirZ
 2mJqLA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnsuc4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 17:15:27 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f0329e57eeso684265ad.3
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 09:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796318126; x=1796922926; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=R/5i/dO199gmilCa6iJ5N75AGGNQnQ90aTRtDHrIY18=;
 b=hTWcjnK1Pb3JacNM77k3CKOCepB6ncKgQO6HVIMRhu3LUZ8cOgOZwaR0M+ZisAOQBh
 YU2Mg3apnuAQAhubSXfjEs7ELLAl496VvQTi8tunnpSfXY5+o8Uxx/dtqCn7cGapl9Xn
 TEyWyGS66ZwCNY/QvaAkV3dfDR5lp73Ft9FUuAREef7Y+da0l3iILzU+RNzlcRru+sPV
 6Qcms2ey+u/iOdgVlo1IjS3oiQgeCBhdhybz81xf53fMqxWkw4zkH5mdsAiDuaqRfo1+
 v1RHeXk3q/vL6kpTCNFZUqIGsJvGlWwbHQC2d6vgLrVU2w3myU78K9Y3/7CLei4sImeH
 5fTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318126; x=1796922926;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R/5i/dO199gmilCa6iJ5N75AGGNQnQ90aTRtDHrIY18=;
 b=uRqnsVefBFIS/oInStRfYASLNh9gOGVA7/IIp1OmvXliTgIlalIxE9Yk0om0emF7D+
 qL5BMGcrt2Pbps1F3+sLP43o3p7LnpwnXKsVW4edBMnybqZjl4YQOcCUUNHjcyLS316j
 rBnXFB5HONmjas3OkoYgCXTMR/qEBjnNOS110jrSBs+gUcCq3H+ydmrxiRSxYxiE7kuD
 hSF5hnLrO8skUUTrmEXQmLUliLtcJWdm0pjLD/XES834+2t/VjUQ9KcUVV3eoFDiSdlx
 YXakz5RUnG994ffLDlEDlM1e5QlXh6qE+FfsvE8w5W4IOILmIeZb12iGz4Nva1NZ+lAW
 ThUw==
X-Gm-Message-State: APuU4Z/HzEAlcQty6kSJswFWmQpQIJV+/dOuDQRAwZO8UZhGRs3S553s
 fTgTHwzGfJR0PxqOXRyAYwBa+JQJ8qX5t6EB1Xl//xEOnuVRoxx7hzu2ky1ACzvNNGXvcrsZamI
 gWiRwTGDVEQMsU2itR4hqmovPN8uFM/w3g7MY4Wl4VrXK+McqS/fia3a64A==
X-Gm-Gg: AZFdTZelQq2sTn+vVuQtSZKMwWnbgtxCJSDRaz85NymzdkEP7fybrC1cGg4vg6IZTmW
 wtq06LpzTLv2KAwcsTq8MtTibkuxgeuke6UtUOS21VYy+PdatQbGvVZykVjFsELmmAauNO0aGfw
 aWMUOIVj3Nmkh+hUjY8biyuTTqgq5dKWNpnqu9Aay8Z90EcXtQwbaRWkP7dGE/ytNih4kx1CJ7l
 ZApHBH6V8KxBsfwZco8TyVAcz/yQ8Sr461cNfKzFvL0jvNUH2tliaILw3P31J9wv0lqrIGTnsVg
 aZagoMnA0Rz475x1STpONw68pyPNQ45V7rhVtlZsYjCITceZONNwy3brAnxiNp5DYhfiFlyWUaL
 JDuijQl9ThOwDNKli2YzLXLSr8te+A9EaGNZwXWsVW4FX0PgzwXVHLDHig8I6/+2iHlsdq593QZ
 9suYjUlNI=
X-Received: by 2002:a17:903:19cb:b0:2e5:c563:c0dc with SMTP id
 d9443c01a7336-2f03f1c06f3mr469615335ad.42.1796318126037; 
 Thu, 03 Dec 2026 09:15:26 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e5:c563:c0dc with SMTP id
 d9443c01a7336-2f03f1c06f3mr469614945ad.42.1796318125465; 
 Thu, 03 Dec 2026 09:15:25 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm226537505ad.23.2026.12.03.09.15.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:15:24 -0800 (PST)
Message-ID: <ee68ed8a-b50f-43e7-8988-fc182acb660d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:15:20 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: enable cbo.clean/cbo.flush in linux-user
 with Zicbom
To: Victor Jimenez <victor.jimenez@colorado.edu>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 wangyang <wangyang25@otcaix.iscas.ac.cn>, qemu-stable@nongnu.org
References: <20261124213959.1699580-1-victor.jimenez@colorado.edu>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261124213959.1699580-1-victor.jimenez@colorado.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Y9eMaFo3cGMWFieN6Y30WYC8lddTYNGJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfX8BslVqBdQq+W
 mLZCf0NFiEhe86dpxt460wlip0Yz14G8fceQRvDFGB0i97+rzSkQwh8C/m0KRgdtjx5OR/7w31G
 q7QbuC1bgVRX3NjZ23TZdmpanCuYd+M=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b11a3af cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=S122YuDuOSDkTqsUIgYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfXzMckhSjteZjf
 pop4YMLjHYVts3PVvVrn7nS+ZkmDabVHNR1XejXXJKMLmEUo9+IhPYiwRlsbEzpHCYUCx0ZkjMv
 FF5PDyR54ti7y4eLWWluWAarw8f/tdYh2ooeh46ms+PJ+RtRZyRtyXtgi60JPj238UMTtILPkAv
 H1Lsl+ZjpR1It2jrEg3RlYi0/E9xzeGg5z1K5LnpFhoDMpmhXUU29oDDYAX7j+5gG49zGe6D/vR
 8xlnPH1VkPGJDQD3d0B7NFqE4PEiqA2pJrmDq3rkRBQrPFBRG1iZqaCdsjyKypCZJ5l8ebY3zj5
 BBZ5IkkbFnpZpHfNrXK7h8F2yyk6m/8r+XCY7p+Fly4njtm2PvJPbaYZnOqR8bOq8TKzNWzlygD
 WWdW7yf8kB/5RlwqdvNwczOe2ShG/JWprw1K8OlklctDfKsxsZircoP7aqZ/d9qJRy1+nNO0kI/
 ameqsl96GpUQv3GW0Dw==
X-Proofpoint-GUID: Y9eMaFo3cGMWFieN6Y30WYC8lddTYNGJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030068
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/24/2026 6:39 PM, Victor Jimenez wrote:
> Linux has enabled cbo.clean and cbo.flush for user mode with Zicbom
> since 6.15 (Linux commit de70b532f91b). However, linux-user only sets
> SENVCFG_CBZE at reset, so cbo.clean and cbo.flush raise an illegal
> instruction exception, even though hwprobe reports Zicbom. Set
> SENVCFG_CBCFE as well when Zicbom is enabled.
> 
> Fixes: 12289f2f9a0f ("target/riscv: honor zicbo* envcfg gating in linux-user mode")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Victor Jimenez <victor.jimenez@colorado.edu>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/cpu.c | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 15c27f4ce4..09332cd32e 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -1077,13 +1077,16 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType type)
>       env->priv = PRV_U;
>       env->senvcfg = 0;
>       /*
> -     * Match the user-mode view of a typical firmware/kernel setup where
> -     * cbo.zero is enabled for user mode; the CBCFE/CBIE bits stay zero,
> -     * so the cache-management operations remain illegal in user mode.
> +     * Match Linux, which enables cbo.zero for user mode when the harts
> +     * have Zicboz and cbo.clean/cbo.flush when they have Zicbom, but
> +     * never cbo.inval.
>        */
>       if (riscv_cpu_cfg(env)->ext_zicboz) {
>           env->senvcfg |= SENVCFG_CBZE;
>       }
> +    if (riscv_cpu_cfg(env)->ext_zicbom) {
> +        env->senvcfg |= SENVCFG_CBCFE;
> +    }
>       env->menvcfg = 0;
>   #endif /* !CONFIG_USER_ONLY */
>   


