Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DBA606A31C
	for <qemu-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 16:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ExYGMa8n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hI5Lz+Ct
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xY3yK-0004rt-KY; Mon, 30 Nov 2026 11:11:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3yE-0004ot-FD
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 11:11:17 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3yA-0006dH-1X
 for qemu-riscv@nongnu.org; Mon, 30 Nov 2026 11:11:13 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjvLk3449402
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 16:11:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CaaNw/+/GiMfM0ftH3rGUwTGaTF8nTqqySjNXVzNwYw=; b=ExYGMa8nyFdi0Sr/
 D6Ao+0HDwWcpQJsIWU2REfrGylrzTHW3uuJHNFm1JwV1vKmjs/XOtwcuzSdqlj1t
 wzzNq+6gSZQb4KKUESlhmc5XYUaDeG9Z3jqNR7z1eq6tJcDsCh4C3hOYTA09SfiN
 4dBZpW7dUtjqJ18Oc5AOkWVVigUNv5yeA/qc7nzUc+ScfmEV5lsKC1t7LuzzXqzx
 ToWmv8KIO4ZnNYWwOnue2o0RwaQZWu3hWXJf/PEfJkfswdvq8z6IfuK+LOMJHJbv
 nrYs8i9aoj8JHt9HX26qCnuOHFcKZ7lN7O2jXRd98q9HWDsPbECN8j5DFkBu6Djf
 IEuPDw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud90f4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 16:11:04 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b51464f007so129042327b3.0
 for <qemu-riscv@nongnu.org>; Mon, 30 Nov 2026 08:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796055063; x=1796659863; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CaaNw/+/GiMfM0ftH3rGUwTGaTF8nTqqySjNXVzNwYw=;
 b=hI5Lz+Ctb0kPJD3uQvWFFBcWjBOeL3+fw5tGnBHooC7tlmdSaoBiHvKi+zIl7Qs2Hz
 mgfYhskEmNfaEDwNvBy4mCP7+yeVILn4sMYxU2TtJz/S1nx4ePjVgbdRsww+wRUYRNaa
 XetHkZdTL6svB9GkjPtAEsmC+NFcv33Yannxtku1xpWnPKk3Le33OldUKfmZ6MLGTHWk
 UMjmF036Vu51A1EhxBbitaapqTbJu1CL6QBc5X4ma2A1S3ztfqvSEAX2TPd0EadvOcLy
 tDcp1l6fjK/k145W5MkfuMEnE7DAFJ/QtgMOFMJcR7yih65cib6GtXWWx9wnmoGHpGEU
 g2iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796055063; x=1796659863;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CaaNw/+/GiMfM0ftH3rGUwTGaTF8nTqqySjNXVzNwYw=;
 b=YYuPKUyD+t85ctsq9JiMdWI2XQNVah+wl6x/bZsF+xrVuZnNJcuqNI3KdmMK/qckjX
 WG27mFOwJdnhWIi7e/0WYAQvSxkzflNkGD4qJxYOhAkWmGu9jLh7NOR/QZmw2k55rEBR
 Sdsq/OgQYOZ4KJqsuSH/GNRNddePqElSUlbOutEWXiX0Yr+BPTG23BkPC/+VPXMi8kOq
 o7CB5iCbL2sJW8NFxM91jzmIsZlVNQ5v16XMiROLoqX7o5zQ4FMQreso45JyY4ZmLuAB
 vnvJhdkNgBjjk5+0w6co0eonAKsuy+tk1qfJdCDvjSnpyZbp8nWWGOPjFJQz3Je+9y3n
 ZoEw==
X-Gm-Message-State: APuU4Z+6s45aVK0JuI1/ODtDpSHxjRCEje7fIkTIyMPkeFNQXf6I0p+z
 ycFHl2ieZKim/ulh+MhGRPwztuCbvrmNwo1bJy1AkWNFoUYh8MKNTzS5039/acBtPsE0StGfBtc
 MSQ6U4RNSt3aAuYqEqrBO9WAiKGKepUJeELJIbEGzB6W3mNnhf1TkBAvX+JjiLEeN3A==
X-Gm-Gg: AZFdTZf+UvuzqwV2Vw61lKtHPrCxkQsHGpphFGFzcU3q/+GAuv+1FJCKOhKObmKLTEq
 +LGA3bvLHlnffvVsi6I3b66u1Lh4+0rx53xsq24b6LFuGcl839XQepnPU80eBQphnFIF19UtXtu
 C9hMlHPv7cisLnC43J8u5SYMjNqU5ygqDd1h93dVJ+zQHI0RngB1KzazPa2lDN7u5zZpXdyDH/j
 EXSCgkNwYfFiCXulozv9KIzGElzvD8lMGqisSiHFvJjk4GkIPPK/7JhwKTeijXeD4HpqbqxBCn3
 1YoUhRZa/KpdwUplf1Jlcy+mTDdGeq7LgwXwhwsMu56PpkSdVw3OW2eG9Z8e/UUN+7wAcysO7Jr
 XQhk4A4vEEVDQbEfO+6NKFrtYK3iOH93kLDuQdzRoLf5mAKe01yBsNtqRnM2WJ8GIz67POe3C1v
 GyWy/Xz7ogyQO/Gt90F/RSNkLHa6DFSac=
X-Received: by 2002:a05:690c:450c:b0:8b4:dc54:1d2d with SMTP id
 00721157ae682-8b52031aee1mr111473397b3.1.1796055063134; 
 Mon, 30 Nov 2026 08:11:03 -0800 (PST)
X-Received: by 2002:a05:690c:450c:b0:8b4:dc54:1d2d with SMTP id
 00721157ae682-8b52031aee1mr111472987b3.1.1796055062656; 
 Mon, 30 Nov 2026 08:11:02 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d60sm66394808f8f.3.2026.11.30.08.11.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:11:01 -0800 (PST)
Message-ID: <d8d94b77-011f-4722-aab5-34c863c493d7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:11:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/17] hw/usb/hcd-ohci: Replace deprecated sprintf()
 with snprintf()
Content-Language: en-US
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261105125203.40320-1-philmd@oss.qualcomm.com>
 <20261105125203.40320-7-philmd@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261105125203.40320-7-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXzXNxUAhRCRsK
 gu8GlbWeF9qZX5vrkeJcUZPjukHCKVo8xsBffrA0YvmDwyUh++ssbmLoavd2IH6e9owO9PNH/o1
 MM85sP8p/nSIsM1iRODGzfDMXSR2Us4=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0da018 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=R-6oIgqtTm9mYedTzdsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX04RwfCooKYum
 6fJpGaoXBmz29TP+k96uj8KO8Spcxjqi171u3XeBWCM0NDlCb24f0yQlhYdfChzhDXPREjRth1i
 Rfu+WBqcENDK/OmbFzDW3xBYxZ/m0egckZz1a0AfwXF2tRU8lUN41blAgXr4VfKbdlFtccWKcMS
 Yd7C7G79yLv3/QIuzxS2eV1mdZgfzoUFOQ7BUFIL/uxoxD1W0w200dG92Ix3FTTDjAQSEO68Sgg
 P/EZwFRHLHrV+PQqAf2qLNhNQ/hegbGnN2k3XC7Ga0ZqZUmyuWX4KVp8t13rhpg1kbNEd+0533g
 6u/t4hNK3W4mVySQsaMuCwhmfdYJCOLwjqTXJ74zIXEtDR7uQS8+VrbTyeVX7bjFAJWRswwW9rq
 OFTtNQI3gYzAuu9LT3fHKl7AUR2fnnqUyNXBaohj0UGGYmqEc0zvv0WaICpVSJ4/0Nt1U5oBZDy
 Rfk555xy8sWi9+eaX9Q==
X-Proofpoint-GUID: jmbWHWXFNzfg_IvA__sZ8l1-nFNpKdaW
X-Proofpoint-ORIG-GUID: jmbWHWXFNzfg_IvA__sZ8l1-nFNpKdaW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 5/11/26 13:51, Philippe Mathieu-DaudÃ© wrote:
> Replace sprintf() by safer snprintf() to avoid when using
> Apple clang 17.0.0 on macOS ARM64:
> 
>    ../hw/usb/hcd-ohci.c:875:14: warning: 'sprintf' is deprecated [-Wdeprecated-declarations]
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   hw/usb/hcd-ohci.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/usb/hcd-ohci.c b/hw/usb/hcd-ohci.c
> index 4d38150a8458..d9fcee6c0b4b 100644
> --- a/hw/usb/hcd-ohci.c
> +++ b/hw/usb/hcd-ohci.c
> @@ -872,7 +872,7 @@ static void ohci_td_pkt(const char *msg, const uint8_t *buf, size_t len)
>               break;
>           }
>   
> -        p += sprintf(p, " %.2x", buf[i]);
> +        p += snprintf(p, tmp + sizeof(tmp) - p, " %.2x", buf[i]);
>       }
>   }
>   

ping?

