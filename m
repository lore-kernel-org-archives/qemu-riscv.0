Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E002606A339
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KRvoG2iw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RXUmMAx4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeYJe-0005Yr-6x; Fri, 18 Dec 2026 08:48:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeYJc-0005YX-PW
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 08:48:08 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeYJa-0003nV-EX
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 08:48:07 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BICSBWv1633913
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 13:48:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hTJZqD7koGs9rdKYfI2frXtfypq7dgshSpWIe5fbREE=; b=KRvoG2iwQWoKrVKJ
 ikCd69dp/H7PSVpYDc+ueYNT4W/CAhq8O0OQSTQ3zSg6qbPLdgMWm5+Uot5x8Hzg
 90+xSvkzq/yc+QVXQDR5Wirra8SMks8ohHL2WnEOSLRJwzjAZYq9sPAJ5GawtSCw
 0Pb3c1+YiEURcMxAyUyCbLa9Dn0hxg7GW5mbrLlsi4rDEE3rOJBoZcnPpy8TvSfd
 Lvnq2zCTb5s64MqPvIzY1AbnTboKiccAPe9VjOtOhwhrBYZkQXE/0wrU1LTFRYnv
 5gzo5j2BJuCQK8Nc1Hc3pxS7aHLyPoZlgWKHbMOAmmZTgnHJ3Y0d4SG9Q2tlwgvF
 vDMmnQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r9rh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 13:48:04 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55effa881b1so31976741cf.0
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 05:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797601683; x=1798206483; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hTJZqD7koGs9rdKYfI2frXtfypq7dgshSpWIe5fbREE=;
 b=RXUmMAx4GIHIKvCm8aJGan/vDlwgTrtyWQwmlL06CAbpYFL7uD3DDG8U26QUZ357j2
 hjMpzeaWNy1VtC38i9tlYWlNRzqm0ALK6PhCrX6YUbfd/bxG/ExzTW3XQorHWNBuuPTd
 AWIOlWG7uHj1aHFMu1TAdpxAUWlYAHFVWOwEj8A8GioBwYliOESznDzNJolzHwYU2kUa
 5MqnH/FVQzSwfxluDDYp84GysNyZqkHyqGVZbLdewdriz2Kzf6W0m0pn6FrBCQ4MC5V3
 mVajoksEXcHX6xyPQS7YMfGEjEbh3RwFNsK3DB5XRIZzfBh7gsladdTFfeJdZ0m+TpcT
 egKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601683; x=1798206483;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hTJZqD7koGs9rdKYfI2frXtfypq7dgshSpWIe5fbREE=;
 b=Fy3gIqlpjN93ATsYWN6KtjchcA8EXIbE0e51/1CioJGN+Grs29WgEL+FdO1/yhAe6O
 C3b7347Nk9vSa34lr5QFTl9ZuzAvTQU4Qpincj4jNpr8mBqpVarON1Cke4Kc95y9BBQV
 ppp6/QDDzXX2HyYnBljOGsZubuXaGr92YeJ2cQeMALwOhpEB78Yoaht/h7/vWUSBU7f7
 YSufjSlrJQV4p8S9h0y+5mwoTGK4UQft1Gq371Th3Fw3CwF5y0PZav4hvc83NW/04eae
 4rddFBFDuw34I8BMhFr4/2HIrKfPvu7AUeJ7d60luRR9uaLQz5es4KqkS8A+ImRv4Zu8
 ERjg==
X-Gm-Message-State: AB4q+uFLOMagTF+VxXAsbRrVphfncZjJodHixjkTXUJ4D+ioCAd7SNzl
 Z+WyXXZNd06dcz7GZWRGMiP8EbUJRwWOpbkfMctBJ4aB6dC9cze4GU2xBLg/AKbSjPf6Dd1pGz5
 A+xdS/+6HFVQnArinKd8b2O/rPJ0U1fOuy9B4dMGywRSKkBhhnrtquyXIFA==
X-Gm-Gg: AZFdTZct/RE0kCuUyt1UDifmnf3XRZTehbRrO2zmcQLlXiDhdJHT5R+wzQuL6buR2iZ
 UUMj0x0iZJbE6SJ1XFHz8E672c0tOnDoi5QD4Go3ax086neTcbyWllEAbWqUVMUr7olNUH7+KR2
 b3uxF8ib2TPTJE9qOJEik/5E9/yb3ipIGBkjadDSISfhf1Xy4LAeoQL+0YMEwnqmuAn/Vwud9nP
 CMiG7PtSWYDJ3KPYFjgGhU/8XS6GhwqzxA9o5Wqe1lDQBFmiWRq98s9cr4IQkOth9NJUGsB/08f
 7jGky+U3/aa/hBbsJzI2yljqzdbaKt3NwGHyfWi9cF36vyIwqTr5ycUNedVAevlfaJ9czAg/XK3
 zQdVp9tWq7aGDYtG3u3ivwJ0lY6nuSOxfPLB3/hTaFOC6D5wTD7DM31/uWOimzZq6TscbI7aMH/
 X2n6E/UBdWnyiCESkQBtxyTESUuKLDsuqRcfEPeQK9MZe7VlN2/eg=
X-Received: by 2002:ac8:6904:0:b0:560:3c6c:ee4f with SMTP id
 d75a77b69052e-5605d00a049mr33139121cf.17.1797601683545; 
 Fri, 18 Dec 2026 05:48:03 -0800 (PST)
X-Received: by 2002:ac8:6904:0:b0:560:3c6c:ee4f with SMTP id
 d75a77b69052e-5605d00a049mr33138651cf.17.1797601682933; 
 Fri, 18 Dec 2026 05:48:02 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e086eefsm70365831cf.9.2026.12.18.05.48.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 05:48:02 -0800 (PST)
Message-ID: <b1182869-4ca2-4239-8ec1-710c179cff40@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:47:59 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] hw/intc/riscv_aplic: zero APLIC target[i] reserved
 fields
To: irtaza-10x <irtaza.hyder@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
References: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
 <20261217124351.502357-3-irtaza.hyder@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261217124351.502357-3-irtaza.hyder@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pWEUr5IP2IxQVg7oYVhUi8Rf2YbjyLoG
X-Proofpoint-GUID: pWEUr5IP2IxQVg7oYVhUi8Rf2YbjyLoG
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b253994 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=Zo6S9b5H0W90ty_PQeYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfXy4ddzxcPN5xJ
 98RU8jiI3rp+z82x3uNgmu7eaOKkh2teP1jMbC5Xp5BlvsDw0XJqLzi7MELRhReHRVMw1XQoi48
 wnGZbu0DwIYtfJtE0DROqTjbriQlvi1c7c4O2SSPXS/xgZUAECwBM+WoHJAVZWf+A0r9N5hNZPB
 9stlED88vypYjLE0VoXB5dBpcwqHxYLe7w5/P6fvYrWRdWmpmbJUJ+PGuzSpNyqsqXsUmrzOHXO
 5qdq2U/LcPLlF1kg93OsTUxAWyWKz8FbRqYVUTF/tcxy6qk4uI+Rj9H0ELl1+l8tKKQFG6hdu5c
 XneTYADUbddGMjAWNALKlUujGvGaeDSqX4La2RVCbQxb8CZzIcOSZJfgAPAoQ8/vx6Z01J538Pq
 Z96OYN2DpFbM1pBw6Ew4sLQ0ER4l2/7/Cr3wqsVGNEqaVWyMd8Fx3MZ1LUxvOig/doP7Xli67Cx
 +9P6AyhcGfh03gJ9cGw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX9hW8rfZRk+B8
 e4GF8Jzo0kkrn4JOuzzRxUibbVCj9Hr7OWf4MEPN20BuoWnY4na20DE62TmfrHJ6G9eRmYPiLM+
 cXpkftgCGnR549jUknULt+CYIiRSTN4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180054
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



On 12/17/2026 9:43 AM, irtaza-10x wrote:
> The AIA specification Section 4.5.16 defines register target[i]'s
> reserved fields as:
> 1. bits 17:8 in direct delivery mode
> 2. bit 11 in MSI delivery mode.
> 
> Write to target[i] overwrote the reserved bit fields, leading to reading
> the reserved fields as 1 instead of spec mandated read-only 0.
> 
> Added hardcoded masks to ensure writes to target[i] keep reserved bits set
> to 0.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5183

Please also add:


Fixes: e8f79343cfc8 ("hw/intc: Add RISC-V AIA APLIC device emulation")

> Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>


>   hw/intc/riscv_aplic.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
> index b35dcf2fdd..2f12eb0c3e 100644
> --- a/hw/intc/riscv_aplic.c
> +++ b/hw/intc/riscv_aplic.c
> @@ -856,8 +856,11 @@ static void riscv_aplic_write(void *opaque, hwaddr addr, uint64_t value,
>               return;
>           }
>           if (aplic->msimode) {
> -            aplic->target[irq] = value;
> +            /* bit 11 is reserved when APLIC in msi mode */
> +            aplic->target[irq] = value & ~(1ULL << 11);
>           } else {
> +            /* bits 17:8 are reserved when APLIC in direct mode */
> +            value &= ~(0x3FFULL << 8);
>               aplic->target[irq] = (value & ~APLIC_TARGET_IPRIO_MASK) |
>                                    ((value & aplic->iprio_mask) ?
>                                     (value & aplic->iprio_mask) : 1);


