Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D09606A32D
	for <qemu-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 20:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UV4zDSqH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDF7PSL1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xY86j-00034g-GC; Mon, 30 Nov 2026 15:36:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY86R-0002rc-SK
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:36:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY86F-0005m1-Md
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 15:35:55 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQDKB2820214
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 20:35:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xk+Ud5+OrnqfO6F8XRYi4vYGJO+CuV0UuArV4UAgR7Q=; b=UV4zDSqH9v8Nn7Fi
 ezs7aE0IZhH3dIFXnedUd/YUlXFpWhwag0HoKQWggJO6fM2q9I6IfVCiVgSAzXMP
 Z8GhJ8KDB2c0oO66T+wlsQuXq8lWy5mmJ3uy1F84X/OZEjm929gcYUQc/jc0zuJ7
 qladNTQheeD+i7t4kKTvQiVz59e4q7Xxs/KEkQFoXrXM6Q5ibZHLNsugDDOBQdfc
 fqWIBsc8grgJPn5qeoBKi9sI2ER9iEz7rzKuZrl7wgQtwZYt3+G12TCyr8VUitq3
 jOUYZ66/nEdwtg8yuOmcGa6yrgKKILf8niXWUscEiQxcOlM6HNAF+sxQUPZApDB9
 qF8LsQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dthr8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 20:35:36 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3854627c1c8so14084856eec.1
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 12:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070935; x=1796675735; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xk+Ud5+OrnqfO6F8XRYi4vYGJO+CuV0UuArV4UAgR7Q=;
 b=DDF7PSL1touinERMdIIiLZvZCpCLMlSdJ8dKeK3MDxwAc/tDe1MYPuoSqiVykD1AVA
 iXZLV+RRnEAH6Ry/KnyRfl5qvfuRxtztEUNqGg0s7GqvQTZPJ1TRwhVnFcj6NqPOCVkU
 Jqlk29v5G5ly9+1PU/c1CfSytGPDH1hrkgGW9C/E6vyDdBMaJeFFIQgy44L2U1pM5sgL
 akQhvfFGzQLWb8Hdz0zmEkZfnoSeMwN9GQJi16O3GA833Lb2jbQWnzJmuSpoXh7F/6WR
 mqEhK+7Dt8RZQOs0kfn8vuWPTEhlzpYbuoiS7m81gfmnmWGSeSlA8qLdim/9uCkGZyW9
 TCaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070935; x=1796675735;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xk+Ud5+OrnqfO6F8XRYi4vYGJO+CuV0UuArV4UAgR7Q=;
 b=VKvXD4WMnBFjzN00RgYifqJ1eUVH38yUGRGjpceHyayT8PumjlBNexRLgXol2SaHhf
 ApRdQULujk/Foc0v78RAyJKJVCWmWi+DSUhma6SK79nCfFcnv8TZg1nEf4hrum2kHLF0
 iGa34C/kO0/lGjKjQ/RPboww2+H/RP8J7owqsQXYGIPIhvMK/oPQvTu6L/s9fP8w8xnk
 R9KAAeuaLECaOnSbjluGdkJvx/hV0qCWMUeScsOTX/yytuafoXfj7+ng5qY9/sWRhdin
 t2tm4VpDrr2wKYiaNBfP5QBuD1mfuFEEbD6xVq85isduoTUImOtZSJJojVLl4+J7PZAb
 h4cA==
X-Forwarded-Encrypted: i=1;
 AL+hErHnGS4Sdb0TSanajM8ooclbXJJrx5Cpdff9JLnhlu9SYeD1QpeoG6A2PU8y8BNMH9ThIMAr/+3fKrfD@nongnu.org
X-Gm-Message-State: APuU4Z/9RFIjVaG+eZgozoPQGk/ps2dyxNfngZ0WX+DbnlJHdh2lXSfL
 qNMNjQDonuqFQzH0KYS4dba0mdhK+MWdYIdCjM2B5GSbTQBd2wie0ZICjgzNzDyENABCH9UYS77
 OKOOeiu2u4+hPvH/I/HY0sGmSLAI4xl4m+8UJWsatiMWqHDvBBnhm0lrOrQ==
X-Gm-Gg: AZFdTZdXh/VwNBswzGK3F/yg4eL9ApYYUSKXGyTuSliGP+4G6iJG13w0ziOhXpSt/1l
 LmnX99/JS6OJ39w8tgPrgzKZzR+Re0Wz+4BaDpF5h0fwVEYngVZMKZsArSHtQd0t63BXW/vOqNv
 iHXv8ZjtzbXfB4m+6u/NM2bnoakc6GlwRwSsfrRtG9F1Ncus6N1hwhMXqRjJWeR0/WtpBBAdndJ
 DOvdCDLAktaiypbMXInrQR0siZJVvZCfAj4wuS9/x3Z2+SbT/HcBjK68kPEsrwK20BZP1fRTGhQ
 I/MNuTIRbdTGboKKqYv33yT8ecbBbRjIv28ywXMXQduuxdfoG22dq3cJcCSpPfJ9W49dp694PDb
 9Y9IhfafYuZ0qK2zGOdnJBazCzqZQt4osLDDcB6sb7Kxh1znFB+gpVzdqwVWyi3VAFf1y5eKeL0
 CPSyKnL2sRUDMelXQ6SGeHZ6xaDWy7oVdb9Ot9DkW8gys=
X-Received: by 2002:a05:7301:714:b0:379:730d:db52 with SMTP id
 5a478bee46e88-3857045098amr32096886eec.32.1796070935395; 
 Mon, 30 Nov 2026 12:35:35 -0800 (PST)
X-Received: by 2002:a05:7301:714:b0:379:730d:db52 with SMTP id
 5a478bee46e88-3857045098amr32096843eec.32.1796070934884; 
 Mon, 30 Nov 2026 12:35:34 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm128368387eec.11.2026.11.30.12.35.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:35:34 -0800 (PST)
Message-ID: <ebc418ee-ce35-4e58-b3ef-91c1cd328876@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:35:32 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] fpu/softfloat: gate hardfloat on working fmaf
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 Laurent Vivier <laurent@vivier.eu>, Song Gao <17746591750@163.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Helge Deller <deller@gmx.de>, Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>, Chao Liu
 <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bibo Mao <maobibo@loongson.cn>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
 <20261130201623.159433-5-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-5-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: VOOGgg2IMI5fW8Zl7DG7oBgLvDLzjilp
X-Proofpoint-GUID: VOOGgg2IMI5fW8Zl7DG7oBgLvDLzjilp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfXyPvGTRs6O9IC
 x7fV7JcC1Gwco6k+8edd4Zgn2kEUr68IZD8Y9ZczXjm3cTrAf/lSZ94FRSC6kKjB7MZgN0dylbn
 4N3E0WvAOYhHkiqpiNbhrbqIx5IH8Q4xbosUQwyRuTc0/Y//WQisSShvhNJa6VKM+/1xls2fyZO
 lF6ZttxzKZAPB4wwjziXtRxkuE241UwiCJsT6FMAHJc2dT077g7WIKtGWYUdRl1y+utqaWd+Gn2
 Y9oa4Idm4hKGgbt1R9PCeDGqoFAsP9BNWTXkfINC39xJkck2Ib+f2kscIPfdhRFxl7glJwFptyB
 60a+a2FQcVRAzDHMp0lBV+fgTbvGtdEqwNstd1BD0db/7snS0yM8/c6Mtj4xfHoXuhuXDMo/oba
 SgXbh4FX6ewf1AusB4NJ+3VFxaxfqqAYcehetdwuKqkmkOXM41dk+8VUHqBO3+tjFzojBIJoUiF
 Or6R9TG11YKXYLQwUjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfXxDRx3GDCnm3r
 3LCy59cyhTK6Mmo6OZ7OwhB9RjmzZ5DZNEyY8pGYSsHvWFcOu8VB/1jvjGoyhGm1++xjawka2Ay
 /l3MmIhNKOgCclQL0p2LyUj67NPZRjo=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0dde18 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=p0WdMEafAAAA:8 a=FP58Ms26AAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=N4OGZTMSDflNM5m9YrsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300081
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 12:16 PM, Alex Bennée wrote:
> We already had a test against fma to catch broken glibc's but
> apparently there are mingw64 cases that are broken for fmaf on
> Windows. Add a test to softfloat_init so we can disable if we detect
> the brokenness.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5023
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  fpu/softfloat.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/fpu/softfloat.c b/fpu/softfloat.c
> index bc244a44ffb..4531de5e6cf 100644
> --- a/fpu/softfloat.c
> +++ b/fpu/softfloat.c
> @@ -5161,4 +5161,14 @@ static void __attribute__((constructor)) softfloat_init(void)
>      if (ur.s != 0x0020000000000001ULL) {
>          force_soft_fma = true;
>      }
> +
> +    /*
> +     * Test that the host's fmaf is not obviously broken. For example,
> +     * mingw-w64 can perform an incorrect fmaf on certain hosts; see
> +     *   https://gitlab.com/qemu-project/qemu/-/issues/5023
> +     *   https://sourceforge.net/p/mingw-w64/bugs/848/
> +     */
> +    if (fmaf(FLT_MAX, 2.0f, -FLT_MAX) != FLT_MAX) {
> +        force_soft_fma = true;
> +    }
>  }

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>


