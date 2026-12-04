Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02971606A33E
	for <qemu-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 10:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjPNWQux;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hp50sMHf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZQkN-0007Mr-NF; Fri, 04 Dec 2026 05:42:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZQkD-0007M2-VV
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 05:42:27 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZQkB-00014k-9K
 for qemu-riscv@nongnu.org; Fri, 04 Dec 2026 05:42:25 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B45GJj41059700
 for <qemu-riscv@nongnu.org>; Fri, 4 Dec 2026 10:42:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DS1QWGKUidV/qn0wLVpcdZlWFZ+M8Bep+a3o75LEQWM=; b=XjPNWQux9v6VKJPw
 z4chhLkvdL3WHYONOZYha9Di4kx6rtnGjs1ZNrVAn1kc+KpsNM+O51hUp0GUSnUc
 AxO7PD30SidTfJbUGSspzBKPJW5yF+qT14WZOT+eSbi3wm7ei8tRHqBNmnBIkQoU
 Ajl/tMq/mwuOewahZnAwCUi+nhp00DJDBT9QDnkhxC/pHrjQvZEWIG66DnFlT0HS
 ntng+0wPe65qIk0y9zaRGcgZ2JF2yLjhTjt27Bfs+mX53tjo1QWn3aVozbLklAXo
 mmVtZaQQhalCOhxS2XVggIDC1zm+DL1F6ip5+PtMmTcAFLsuqbQeNrRzOlpakfUT
 4FsbdA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0xmh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 04 Dec 2026 10:42:21 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-9997828d6c2so103727241.2
 for <qemu-riscv@nongnu.org>; Fri, 04 Dec 2026 02:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796380940; x=1796985740; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DS1QWGKUidV/qn0wLVpcdZlWFZ+M8Bep+a3o75LEQWM=;
 b=Hp50sMHflKsbJF4x6p9wZsq41V4NNwQRZ9HxAOjTJ0tHkdf5jdMcf6XdUaY+fF107x
 x68UyNFfeLSSqmbxX4z+IgoDWJtMfRPh5cwhtZlrW0H6o+ZpEMozYijEiajNiMail6aJ
 xdSAKkqnbf/fon9JuuVSAAqSTomlPiQ+IIOkYnQECfcNJ7v8dIWDtGt24RZ3M9rKUNaH
 Yld9QVtOX20/7QpyucpOHm0B21QVSc/tB6NYcmLBzmaI2Le1vL8HevJSW3eg1Mw/knrf
 DIw1sc1/fmQXFaGqacoYVAHGZbOLj14CR/BRrQhLLwt3Zux934W4cx/k/VDWvrb/X7Ds
 M9zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796380940; x=1796985740;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DS1QWGKUidV/qn0wLVpcdZlWFZ+M8Bep+a3o75LEQWM=;
 b=E1GO6SHhe5SXaHfVzfVCn9xLEhhofSkQtAMb2Y3o0qIPPqRr7ex+HO40SvUtJrWGCH
 yHPLEOXPGU1pctTpbfixTQIybeoRdC5hN0GUvHkzhWAUrxeXIer0P4Zz32rous0zwFOn
 +YOSh3m1ZKgigOByNGp+Ktpcqk0CC3kMu6yK9fK9EaN8KaC8LTKLNM1aymLvAkyHS3KD
 862CcvBhpXMVhfa4tufredHSLLQm8y3oJ8QikISePwCny9LLcVmVBlDolRgYUPaPIz/0
 noVHlh5BskZY4q9a3YTYucP4Muu1QhYYJcpyenvpfRO7FFiNhwF9iYjMqKiRQ88YbeuD
 BR5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEp2vMPj+EQy2l7g/X3CEfGFsONfYySFKbR/4YJqF9zWhpBvIOyLZyifaNc/A6s9ScFyYoFB9qHHgMl@nongnu.org
X-Gm-Message-State: APuU4Z+GkU9GQ+VpN6RAQJB4VH50KMExtpZBeWaMrOatjKkneCnom0B1
 vTVh9CN940nH6fmQDeA70UyRnCb6+yAQWSi++P2uyfiTh2EvcqTbPPBxdFVNnW2uhEo1qYckBi7
 PK91lQrtTqjC5eOLNsSA9Zp566V1RWe5SxsQ1idbKytRmSnjatznzK+PE7w==
X-Gm-Gg: AZFdTZfBrQvsQ1IhXvA69/qdKH3UZhW+XCVyUhW2Una6Twh35F2yXTxlOYGX960n49M
 xxyGyltl76kOzA6Ymm++KfcVqj97AJAQr6zLLffakcu+3NMii2vdj6LMCt9VIH3aIiOZUn/JrfE
 J36xiNzrPV16xOtxsC1p82O5LO542I8ZJmTOJ4ITkJBrsj6aZ0D9XPOZCIXt/VMY8B54+eguLFj
 F6jtJRJsdRw0O9Vcrb/MnnW7nX0F7G5dyAqiXqAQlD+q8dEVd2Q413DDcT6pE4zcyL8tuFIM4SK
 qAGOnJfkYN8QlpzbuaOgZoijskvyMzXF3Ov8EvhH5HGX7mS3AIUvAKCV+R4nMEJrft1gz6KKyTs
 n76UtJqtA0o2cBwqP9cma82JotSVDBP76qB+TlaSNMSXfzrGlXe9lMWYpyipb7rBjvyjckBMPBR
 IpzfscUzJJNjisZ9DJgw==
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id
 ada2fe7eead31-7daec7ff565mr1040671137.14.1796380940071; 
 Fri, 04 Dec 2026 02:42:20 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id
 ada2fe7eead31-7daec7ff565mr1040653137.14.1796380939612; 
 Fri, 04 Dec 2026 02:42:19 -0800 (PST)
Received: from [10.60.206.224] (196.153.128.77.rev.sfr.net. [77.128.153.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm5766384f8f.9.2026.12.04.02.42.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 02:42:18 -0800 (PST)
Message-ID: <f7abfd1e-ad57-4f9a-b788-887141f79d40@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 11:42:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: Fix mnepc alignment for Smrnmi
Content-Language: en-US
To: Samarth Sarda <samarthsarda@utexas.edu>, qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, qemu-riscv@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Dana Coates <elladana.coates@gmail.com>,
 Juliet Mathis <julietmathis2004@gmail.com>
References: <20261128191946.5054-1-samarthsarda@utexas.edu>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261128191946.5054-1-samarthsarda@utexas.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX1bprC9DW5M8R
 /xPUo2D4kii5wbJRVgZFuwGQcXq9Aj+eWcRf4/+dvpdWpj0AuPNX3Vi4rUjCS78I8ysUiIX2+kj
 LJB7CYFldlQdk24HW4RkmCrtBc+3aq80VwDkGB8OsSEQ8iu3R9GWjxz7XLIGtU0+RLdC3IvsuJn
 HasXExxrkSbpBQxmGYIzZUwmZtM63STnt5ksxE9mUwIPO+AH9OASeGcWkaF1WoysL8h1as+Xg0F
 yaQz2GDfqfFywjCa2LTqVewMQf8zKqxMnk1J2Z40Gc0UR4+LwZNB9cpx3h3qmn0zzXgleOsVLN0
 /YURNv0hIxG7CObHO5Kvwkxm+tIG8bgoQ9tK8VYcjMoj41vdZTMilixuGfvbWBnqddeymuwH/me
 eL/T26JhTiNCOu2FLw4EZi5H7w5i5TJ8Y0sxZ09y21IR9+AzqWuYxbCKH9cA+ExDSiKfBR9wyOF
 4SyZmI9rAlXx2vcv8nA==
X-Proofpoint-ORIG-GUID: jetajhEDorQ1TZVt_Uup0AwqkmKLjYOd
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12990d cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=IQ6KZ/e+kiAnNLEYD3dqHg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=Xcm-tC8OQnr1qLPRjiIA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX53HfwoCwGMs5
 wF0wKWIP8m6ujp55lTT2rtr7pjypPjOTHWZbXlDoi/Fn/oYUPU1uxmPRnHRZFZLwKWPlhudYhNt
 2Xzh4MJcRMMh2/Zradi1Z6QvcGZTgW0=
X-Proofpoint-GUID: jetajhEDorQ1TZVt_Uup0AwqkmKLjYOd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 28/11/26 20:19, Samarth Sarda wrote:
> When the RISC-V C extension is enabled, instructions may only need
> to be 16-bit aligned. Some RISC-V implementations allow software to
> dynamically enable/disable the extension through misa.C. That means
> IALIGN can change while the CPU is running. When switching between
> IALIGN=16 and IALIGN=32, bit 1 must be preserved when written, even
> when IALIGN=32. However, bit 1 must appear as zero when read under
> IALIGN=32. The same masking applies to the implicit read performed
> by MNRET.
> 
> Bit 1 of mnepc is being cleared permanently when IALIGN=32.
> 
> Our fix preserves bit 1 of mnepc if IALIGN is switchable
> regardless of the current IALIGN value.
> 
> Fixes: 5db557f82bff ("target/riscv: Add Smrnmi CSRs")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4825
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---
>   Changes since v1: Added a Resolves tag in the commit message in
>   place of our incomplete Reported-by tag line
> 
>   target/riscv/tcg/csr.c       | 11 +++++++++--
>   target/riscv/tcg/op_helper.c |  2 +-
>   2 files changed, 10 insertions(+), 3 deletions(-)


>   static RISCVException write_mnepc(CPURISCVState *env, int csrno,
>                                     target_ulong val, uintptr_t ra)
>   {
> -    env->mnepc = val;
> +    target_ulong mask = get_xepc_mask(env);
> +
> +    /* Preserve bit 1 when IALIGN can change from 32 to 16. */
> +    if (riscv_cpu_cfg(env)->misa_w && (env->misa_ext_mask & RVC)) {
> +        mask = ~(target_ulong)1;

Please do not re-introduce more target_ulong uses in target/riscv/.
Set bit 2 directly?

           mask |= 0b10;

or simply widening mask using uint64_t and call it a day.

> +    }
> +
> +    env->mnepc = val & mask;
>       return RISCV_EXCP_NONE;
>   }


