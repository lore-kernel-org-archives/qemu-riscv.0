Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B578606A333
	for <qemu-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 14:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXo8f0s3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJiEzIWD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xfedU-00076Q-GE; Mon, 21 Dec 2026 09:45:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfedJ-00074r-PG
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 09:45:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfedH-0001lL-9L
 for qemu-riscv@nongnu.org; Mon, 21 Dec 2026 09:45:00 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUvV1095557
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 14:44:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 b/S/RhSSj0Q7PBsnFHFShvhZX6oDOQkkD1rhGWkGv8k=; b=AXo8f0s3HknJ+cRK
 0uYomyMacvdtuTvdzLKE7Fa5DXtO3E42m0EbUFhTmCATW+wvAQ8sC78M3ivMyZqa
 m0dNqkjgEC8PMkYQLzkXmzvIVVYU/H5T8nSki3wnABSRILa0FkMRIXb+quIYMpZu
 vj3DfNmaoyGn3U6WwFNbSdNfFIoAiby5TU+uEeKdJ/H+Nfhj7PPUQWaqJ8JF2K71
 u7IhIsSp9McbEa4XKd2799QmAM7/d3U5aJnH1rSxXcfF0aWIDUDUrpcaYjULVB0A
 6wrmBgrOfabtvUCaRUZrlpnLbRs7lAUGWwsuUfhNsbFM5HgzmHY1SceMCs/zwfKs
 0Ske/w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ahkxy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 14:44:57 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9248854f1a0so18977876d6.3
 for <qemu-riscv@nongnu.org>; Mon, 21 Dec 2026 06:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797864297; x=1798469097; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=b/S/RhSSj0Q7PBsnFHFShvhZX6oDOQkkD1rhGWkGv8k=;
 b=SJiEzIWDVH3BLQxmNBIYMiEQe2iGNnABpIztWVrDJ15T0LJz1AuEaRGc0bDEJ+vx/r
 J77JZmRIIqwONA6L2gJVrh4J35488+zrnRnUfsrxGg2g9PE2QesKxotSVYT6ADGzBcfT
 vE+EcblfYgXf9ngKw/mP50olCeyia9v5DEoVp39m40kHW3HveA+NmJRuUs7G5amMQsG9
 MIyWLn1L71z3jMvboXwoGGQd2NzL1avln6+DU8Z6irVwKCX7QDnvuGYdIvFTmTHjS1jS
 hqkSAjkChtc6nu1eH9WhRdnJYkYPb2MWkgWRIv1L2II1B66eNl8xUcZV3eVIgwIwQYn+
 Is2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864297; x=1798469097;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b/S/RhSSj0Q7PBsnFHFShvhZX6oDOQkkD1rhGWkGv8k=;
 b=0H8piibdffRnj280K4IXgIZJ38kZvju1jRZGA2wUAdySKCwrSPcmwu9gB25voiZKk3
 YCXQ6SYE2P9aKP0IPtiYJwfUiM+IT4sghCk8BHUKLgDVPJmB/0MWJpKOAbh+u+caKyGS
 klfkyP6HiMVLWSFUGbIfXquTRdYMdRaGB1QMKTz85P66d4TiNjRGxQrJjdKShaFTwK+i
 +jeFB91ydF5lUufHjEAx+KxCTQgsaImjqvdONsSa0yZK0b3I1mNdvmzhw5d08yuVZQUG
 tCYsUlAosdArcBWQ0HVkcaBXbHdLAtu1sGkkayxFs1TULICunzeFosxMTJTeNtEWVpKl
 NyEA==
X-Gm-Message-State: AB4q+uGiBS2Sa9sHBbX4Lfw7WOrubI4hLsBcK6+wCb95IdMyj1WhAcXC
 bttaG669tM3YxiteaaoFh5Cz2lWKnZJWqaBwgU8JKkFo3XHSWSR8IxzCLK7DH6iSYEF8AgcMKEq
 bEw+Fsy5smGdrhsJ/xCRYoq2uCkvSmefRu0bdvzZcCYJPM8PAszFUAc9X0w==
X-Gm-Gg: AZFdTZdJBeztLjien4gYiduNOBLr0lN8l2Ki1zWURxMLiOaEf5siSP0H4rYOyiVVoB+
 akfY24vlEIZpt8WDuNekAwIhBZikB8jzlW5aaFwqYUYCnu/WD/HLl5gKp77NPa+B17g9YLRtdUo
 ZaT77FLo0hRLN2gC32oNZDGUAlv/Tviww/M9BMJ6qsF5T1LyfX05tx+uRLjjBGgDbu4nn/ZF7hd
 aU333Hijzn7FgLRSNCdiOSF1jH8DgOxs6gHL1GbEA+srUHw/xCjRbMPvOA34nNySuIzZZzRChxq
 cs/BBcqnL6KxoaI8nvCfHtnbij2cc72mgcAuy+d/L2OY04Qlol+q55n1Ym9N77bqpDb//uYnIzK
 E28EQFPU9lN1HFhdqVrDI/Bsi/g9IhOiR2UA+9kRd1sEwWailXx0MWvz01K3Iflb2PcIiaJuCKZ
 ElfScbHx960uThJBaBkg==
X-Received: by 2002:a05:6214:d42:b0:924:9b14:b2eb with SMTP id
 6a1803df08f44-9249b14b3d6mr13018456d6.46.1797864297038; 
 Mon, 21 Dec 2026 06:44:57 -0800 (PST)
X-Received: by 2002:a05:6214:d42:b0:924:9b14:b2eb with SMTP id
 6a1803df08f44-9249b14b3d6mr13017956d6.46.1797864296597; 
 Mon, 21 Dec 2026 06:44:56 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924782180b0sm50849556d6.13.2026.12.21.06.44.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:44:56 -0800 (PST)
Message-ID: <7729a6a1-a72e-42ea-8722-390d54a03baa@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:44:53 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] hw/intc/riscv_aplic: zero APLIC target[i] reserved
 fields
To: irtaza-10x <irtaza.hyder@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
References: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
 <20261218202231.563025-3-irtaza.hyder@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218202231.563025-3-irtaza.hyder@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX4zNkCvCAYEd1
 a25gb+enJShLJ83JrC+XCHDoTI7qcJswbyTh+mfP0hX6LZjb2V2uBerFM6Haqd/6iP1j5/vMNFt
 4RE14lR5O2nE9HY4e0GQO68ZNi6dK7s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX+d9YK8+7erXK
 k5cEDPFtg9ITmJ4rEJ71BABofUsSpZWRdepiX63Fyz83XRmYSOZIDiP1kJv422LN4Cpace7cOFp
 Tyu3g+PpRjW+bTmPr7DwgPfngVvUeCpRrx65cANnLtZOkvbif49yRY/uPEzCLKtXp3Bpu4iaxc5
 dFNvAXS7P8RavCczP4Bcwj4B8RTY2dW+NP5dSQm2lISvZRPTw2DfcIIm4D3RbLOGj9qe5+8QrqE
 vgZQDboKdyorff7n8Lg7LDvB3OxcQoM0lL85wHWxhhqCiMgkrG6yEU0QpN8QrpjRQi99j0cq8aC
 V1Lv8LAQm9R3gdDi+LGB7Llvp/2JRr51GJhYuqSXOAxEG9ZoIO3VcmIxf62ZxV7pnDtV2ZB8cJP
 SJcispUL5aq8C87RA5TLqZgUTaneORPNwwacAPqJ0BxpMtW44Rhin1G+DylkjuLb1/kPp/KPLFW
 BVtOKngZ/73o3Qn8alw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b293b69 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=Zo6S9b5H0W90ty_PQeYA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: s2P_7zfMgiX6ZUEg8JHpSBXEe_eKn36b
X-Proofpoint-ORIG-GUID: s2P_7zfMgiX6ZUEg8JHpSBXEe_eKn36b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 5:22 PM, irtaza-10x wrote:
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
> Fixes: e8f79343cfc8 ("hw/intc: Add RISC-V AIA APLIC device emulation")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5183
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


