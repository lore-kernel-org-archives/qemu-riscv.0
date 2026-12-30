Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4069B606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 11:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aQB/gdw+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OqNllf8C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xirh4-00028k-A8; Wed, 30 Dec 2026 06:18:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirh2-00028S-K0
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:18:08 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xirh0-0004ID-Vf
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 06:18:08 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU9lw0n768898
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:18:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pksg+Eq+O2KXEpjn9D5oNtYU1rPDQk7S4u1nC4kdNJc=; b=aQB/gdw+DYC+Jf7o
 r0+VgpMZuSj7+tgjgvL0566dMjaaSP5YYMNLCHXIDYDmTKntNuYmEiUiO+cKSs4U
 rPADOYTJ0mkImo73jOTK2edThr+JEJ8keVIkiYs53BR5bQR116aw9DqwqJjidR+K
 2Xws/Jx2LQQHiz4WdUeOohtEyHEXBF1WO3BnoUoc/suI0/UdWcQg6GmVkLID8ELG
 TfGpiRTRIqj1KIUhoHF2D8kHXineOZAkFpJBYlg/Hf18MRxYOylo6U5MiBDGvsoN
 ioI2mlFHPZVhu65yNAL7n2skMV/lSngdtxgK+g30ge5YPDIU4pRlZFpklEfSPJ2y
 0gFHgw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnpajh4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 11:18:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-562487839f0so17211621cf.2
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 03:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798629484; x=1799234284; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pksg+Eq+O2KXEpjn9D5oNtYU1rPDQk7S4u1nC4kdNJc=;
 b=OqNllf8ClDMWt1FDLxhKX4OHb0fzZk2GMBkX7LOx89RSZs5QFqCbj04uxwYO9cVJZf
 Kq+6r/0gQUV8ij4UQrKJD7f9uK8onXUrUbPjv/r2qyZYLebjJn2Rfa0Q/oua24yd1v/C
 0aJJNaqDA8PZxRA+qbXpEvryabWARk9ZHMq0Q4T0VYYL1EPCyEMpP3rIiO4brlpuUClT
 fe2NHxmMI7s15m3GkjPPpo1IxH0PefSDYs3ZHiqpnU8LkXT9giVdK//2Kdmsyi0U2sqf
 sUm5DHnvuONmj93Q0uFzv+pmfgiFNdXPZb0aohSJHGFhsUfiHlQLFnAfSxyjANyeIYIJ
 /BLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629484; x=1799234284;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pksg+Eq+O2KXEpjn9D5oNtYU1rPDQk7S4u1nC4kdNJc=;
 b=wk6YlBmXdDEG1tjEFZU1FFo4F8sIXSUwr39895xRfcTCBOUoYS0VDHKoIWMgxeFUz5
 QqHyQtYrtjdcmK+pyLDYXCzarSD+VWf0AxclCEZeF4YNv/YjStAMQE/gJSjXFfdgyZcC
 VbDiOL73NiiuaaNkfJwk2buInj4bQr5o3i2UXe1qCZDQQCaGcVXlM6vOpUuGRln1/Nv0
 em5HvRofHTi/D3q3MXjAUkcNRQZe3y8Bi/AuFi9k19CdWswK1Up9zxLfEcTtAmePV9GK
 uVGT8vjey0mFVu+hj1/X+3JZk7DKVo9NVAYdIE9wb7vuJb/hhA2C192DL76K57m8niRE
 8tOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHrAOYyssiMqpdj0IEMtAjNhpQP7j+JxKzJT9LwDUZPWKj8cYs4zFjk6aFKeDgKeYkvPPysBsGcSRXb@nongnu.org
X-Gm-Message-State: AB4q+uEgnHyIZoBZ80DQ2GE8XhfF4KaK977tXYz7shEX23MrzKprX3Lp
 wVYQHDs9BtkgoMTZPA6T6Qctoh5d+hW51Y9GJn+NsiF8wTtQ4ib/+1ePEBtleYcyKfC0q9QEbsb
 G9zzsw1lG1ICnqlaSp70Sl55E0PO/mjYPR9Srpzi5B4TiNvwTXNM9BeorfA==
X-Gm-Gg: AZFdTZfipp/ZmNSUIdE7I+bbpdtGY2JKrW2E4u0t0EKO6jW2y6IdklsZGDUorroHreQ
 x2afH7lkkB9A68c8UcIXPbQKloj+G9yQaIll9NZNz4eBuspfdzpJPEoFaGrcT28fg0kdZBtrP2X
 Yo1PWUkYl/HxrIf8FD8UCNn8yROesnHqcatMdCyI9RSSvMP3aiQfHljJ+NZScHjKPPlUbpKpsWy
 mrVqKADtTW/1/X3AT4wALdJsQ7lneC0UsJ6jzPGTLti3b3/5m2pPJ8m8HTjXj4R4MvKE6HpCP4H
 3BXDo/w2OvB9kcH9THotd3qC1EWBQTBcFwBgYpSSbB0nyQ2APHW/JqFofPdL35tlgnnpELxrYCi
 8uSBNlmJQ7Ag9gVdKpIGqR260QoQvLY2liEn9/SggRsnlgqoXJYdhyLkmkMJz3oMmr6fBvCMyNN
 2xV5UmV+m5W5g0HgS1uQGm
X-Received: by 2002:a05:622a:648:b0:560:2105:5006 with SMTP id
 d75a77b69052e-5622a081c09mr243275421cf.26.1798629484207; 
 Wed, 30 Dec 2026 03:18:04 -0800 (PST)
X-Received: by 2002:a05:622a:648:b0:560:2105:5006 with SMTP id
 d75a77b69052e-5622a081c09mr243273581cf.26.1798629480751; 
 Wed, 30 Dec 2026 03:18:00 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68425csm263710951cf.25.2026.12.30.03.17.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 03:18:00 -0800 (PST)
Message-ID: <73956ee8-f27a-4c1b-b142-6786bab201aa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 08:17:57 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/riscv: Fix STCE enable check in
 write_henvcfgh()
To: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
References: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
 <fd2064e8ae26faf1f6d575efef039b9b25c26cc5.1798585424.git.zhengxiuyuan3@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <fd2064e8ae26faf1f6d575efef039b9b25c26cc5.1798585424.git.zhengxiuyuan3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX2fAbBDmTFUa+
 +/6EhFFT8ByLTDDDdoHoynp9XHaE8RfptyD8py1lN2JqMM1YV5ty5Ygof8MR428vJR1W3N0awai
 CSq+sTiF6OaKU8vNsC8nlTLwvUoeu/E=
X-Proofpoint-ORIG-GUID: xj7dixCc8eH7dPg5pHFdtJ8zVbBHLKPd
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34e86d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=KkXazDl42-YoH4s1reMA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MiBTYWx0ZWRfX3JBtbvl8Fki1
 9GakSWKeLbanA+7VaQY1sJt4lInYJH9/Fsjgs1URRv5jv/Qgkt+iD8kkcSMpb5/++rJjFaRC9Bc
 Dorw4bhS6LImAkVsQEiWNFo75WolZy/n6+nZedgWFcuN3LMNtHOWukTSRuzEo5xfFY7VI5nKuSX
 AXp0B1YIQBUUuHTSQaGOSH9cButqrlK1c4WeuBZr5liyzlGiI6rVVixEIF+IjjAt81UqNTYoIVZ
 AM2uMCcUheoIklCkk6SbiCiueFCjDh0RIMZn91qHNiphjMYp2FUsvcEJM28hlcDgX5LW/mkv2vF
 j9/st/JQT4WOlguzrYi6wXLKPwj6eFquQa130T1zZgPri96CZrj4RHcPzckf/IdWf0U3cRPstP+
 MmeVrDVTQreA7LeG/2BOrZXcMCDISS6g7pv/0kVCJ47oD5mvRMorR4qqqNrYyEMM1607W6IEfsz
 1LCmrcPUmAKk3C0KA0w==
X-Proofpoint-GUID: xj7dixCc8eH7dPg5pHFdtJ8zVbBHLKPd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300042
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



On 12/29/2026 8:37 PM, Xiuyuan Zheng wrote:
> On RV32, henvcfg.STCE is accessed through bit 31 of henvcfgh,
> while HENVCFG_STCE represents bit 63 of the full register.
> 
> write_henvcfgh() correctly uses the shifted value valh to detect
> STCE changes, but uses the unshifted value val when notifying
> riscv_timer_stce_changed(). Consequently, the enable argument is
> always false, preventing the VS timer from being armed when STCE
> is set.
> 
> Use valh for the enable check, consistent with write_menvcfgh().
> 
> Fixes: dff5f515409f ("target/riscv: Enable/Disable S/VS-mode Timer when STCE bit is changed")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5146
> Cc: qemu-stable@nongnu.org
> AI-used-for: code
> Signed-off-by: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/csr.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index c6e63d6..fcb6e21 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -3789,7 +3789,7 @@ static RISCVException write_henvcfgh(CPURISCVState *env, int csrno,
>       }
>   
>       if (stce_changed) {
> -        riscv_timer_stce_changed(env, false, !!(val & HENVCFG_STCE));
> +        riscv_timer_stce_changed(env, false, !!(valh & HENVCFG_STCE));
>       }
>   
>       return RISCV_EXCP_NONE;


