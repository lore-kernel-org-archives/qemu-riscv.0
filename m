Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0694606A322
	for <qemu-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fJyHd7Ki;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JGgqd17G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZAwd-00089B-FP; Thu, 03 Dec 2026 12:50:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAwb-00088r-NT
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:50:09 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAwZ-0005Fr-Ii
 for qemu-riscv@nongnu.org; Thu, 03 Dec 2026 12:50:09 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmXcB2433220
 for <qemu-riscv@nongnu.org>; Thu, 3 Dec 2026 17:50:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dh5g4gP2lg9RQ9nY5fJw2MeqPLHxmMa7q+Z4PFijVKc=; b=fJyHd7KiABWKTlef
 iK6SXsVwm/zMKbV0GP61/1Aj5LzoriV94+Z/T+RlBYu8s+YVc30zscpdRmHN123X
 LNPvT3QeBuHcVvsVAN1yh08+ApZNEglunGVWtrlezC2kdspiM42KwCdTFtAF5AWJ
 efdl+gVav0O0d2cn3t2bhM34DTPQa9hquG7GWW4lWzJHiVMOseBAM8YlCSqcpotg
 3jOSmL3epzPgkTMtpUZWPJ4s4yKa2HkoSULyOIMrghWlAEbK0Q2Ohatoc4fAjxzO
 MeVcHbi2dqYxIlQQvhzNHTriU/Mkk9LnFzuw+z7v2Vx2mhUdGUInyWclW6e4uMy6
 p6Y/cQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dusyeb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 17:50:05 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b588e4bd7fso87692c88.0
 for <qemu-riscv@nongnu.org>; Thu, 03 Dec 2026 09:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796320205; x=1796925005; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dh5g4gP2lg9RQ9nY5fJw2MeqPLHxmMa7q+Z4PFijVKc=;
 b=JGgqd17GtZBrPByfMI5X2iHjHyt1DVCusWEegZ47aeVqgbqBm8pUjf8wyHnMvXQ9ro
 qSJ80wWjwXjImhqQKUeBpnWoQ+yqszqT+i4Q3qNJERQffTWWKxlQVXk74OAYFzXr0/G6
 zsGdHZ6AP1RH22lPNMJCjLfOv6yesdLVgiXe8yjPoB/aqCvb89H2ieXh0VqWyVGvY2A2
 3NnC3Qms5xz3cF622Ok5PR0s0RW2NueBSeKBJweOiCz+br8wR5AQdRCim7wGpLw8U91n
 NGjjT4/0ERhA8knB0uAbIDozqfsY2ACc6KaU1HqYdOmQ8KMaCrn/SknPd3XK2IoY9mwa
 rqUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796320205; x=1796925005;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dh5g4gP2lg9RQ9nY5fJw2MeqPLHxmMa7q+Z4PFijVKc=;
 b=b8uitD1YGGS2xM1iXg26pZPL56eycrdguE2dEGvhNCY65qVR1hz19eZjsYZ17eHkBE
 IdjLq8fav6bBgqBYk5FbDbkcZOeLI9ib/7Rq81yAS5pOlhimlkReFzb5Xz1tSXh0Vo0r
 W1+NLARmnqYtOEDScROyDebyeagY1M1LObF5TzMuzdU9chEZ+TFgDXq5UXQBBC9+HU72
 1/PBhLAaIdb8s2dDRa3mqXxcn3+CfWIgoSJQEc40OAbG9YnEJ0R7tF2Ms+DYt+Tv3ula
 OBXlNUFJ7sCXoM3oIgNJpx5LV4gjCjV9Puua2W8tVS3ZaRoIlOtu5FkQF9q4oyYiP2Yk
 IolQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGXidW0RUz0s7jFQKEs3UpRrExSVbeIY2QXkYXEPDtBJaNs1+81NPqQfD8E4nAV+WMbZqbRj2hGk4Eq@nongnu.org
X-Gm-Message-State: APuU4Z9LVkOpPI2eOzypLBpyAtwYwb2g+wj4KLFjO1mn5GdjMEwaCMl1
 gACpRdx+ZqTFiRbxbCpNcrehVMbQjoMrffTYQ25Cvm/vDoudLXBdAyG8SkCiiFkySVmQ8zRcVqy
 p634jnE6XLrH8ScRZgbsdsT05fxsLvIMvG49v6qbOn9mKZ+GBf++8/ZlBng==
X-Gm-Gg: AZFdTZcpel83B7t0RZh35uGkJCsdTg3mlzekcLoUfZMU9Mgo7p1VhR6+sCpi7ZYuec1
 Ace8UhOsFF/cdJRoDCJPohzhDrmeXZEiV6XxvCSzVa61fjJWv/fZosCfjV672vzZPAj/XmkRrah
 XlY2+SjZGMEDpnua5PDXDSjZxc0AxmMpZYjVlHY3BLNcJ9kIxij1/pcS81bmqTOtnaekg7Gzsb5
 5cwY5dBuyBhmsE8d9jY0Ln4nCAcyRfSU1B8BeOZgnXXKWXry3GABgdtLUXOj0ESevgahPGXQCy/
 YHue/u/488ajIco7giaLUcdnXnFrNWHSc8pUfQvrQmfSF07DK3s+2yi9YtC4XvEx8knJzZWQchK
 au6eSoi/Lo70yKXTdPURcnMgmH/8ztU6ZjaGdUvdqLTvTauUDMqlgsImPKvPl5Lrqx7Ug1u+Hlv
 c2+q2UbYA=
X-Received: by 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id
 a92af1059eb24-1b55ff0e104mr38797625c88.31.1796320204529; 
 Thu, 03 Dec 2026 09:50:04 -0800 (PST)
X-Received: by 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id
 a92af1059eb24-1b55ff0e104mr38797599c88.31.1796320203890; 
 Thu, 03 Dec 2026 09:50:03 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556840494sm103412855c88.12.2026.12.03.09.50.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:50:03 -0800 (PST)
Message-ID: <738030d1-df8e-4ebe-b2da-5991eda96bc6@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:49:59 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: weaker memory ordering for guest FENCE
 instructions
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>
References: <20261125-fix-riscv-fence-20261119-v2-1-89c8558ae091@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125-fix-riscv-fence-20261119-v2-1-89c8558ae091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8gVtjnplARotudejlyh7dKDs18S2Wj7X
X-Proofpoint-ORIG-GUID: 8gVtjnplARotudejlyh7dKDs18S2Wj7X
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11abcd cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=QxFdwG9AeuzbvbumJb4A:9
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfXzoyUYlP3cQVx
 wnDiuJ8UfK76Cr9ll3FQ+FBb79Ceaf5M9i1+nBPhIyVMhkfF7xxVUYh8/wVZPGrSuW/J1usthk8
 xJ918CZZlXNmB9t37jmhpB47T2SoctcZ1AFU38XWG6oBuaXXHBON4Nb6G49pOxKjTiKBgdgBk54
 lo3NMcozA2I/UheoLjd6k/ou05Qpx8AqSZgHQECMlTaPxmnITTSTsch3uPrmBBFRYB6qciv9GvO
 VFZF6FV9C1Vy2k5AuEMOI69DODvQDQVSacH+feWMDSGSF+197+D1frixXN4qYytmJK0/OXA3syn
 WkTiSlNNuExrdNp2jl0B02g25zFuEUU7MIZvKy+NN1f69i8Cd7pEGB+z4L4oaJrplEaSLW7GUP3
 DbNY4mKzl7Lm5HuqbTVGVbv/FYRjLQZtrOosGUxg2WGQ1ZugxiktyqHhZzUsPIYU6Pw06U0OHPs
 TCTwUPtinmvCh/fLOlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX1NSyPFcpsPRf
 6rOdQ447kAfKpBqJ9EY1kxRI8kWLz4O5qFBktgHB9ERxBCYUc9hHwtmQ7jZl4XD6HwslUx/Cp1s
 Li5F+7XqJ1t0JOrIP2XWk32tNxNmq8U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030070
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/25/2026 3:19 AM, WX Chen wrote:
> Currently, they are implemented as full memory barriers, which may
> introduce stronger host barriers than the guest actually requires.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> Changes in v2:
> - Place the var declaration in the beginning of the function.
> - Fix the commit title.
> - Link to v1: https://lore.kernel.org/qemu-devel/20261120-fix-riscv-fence-20261119-v1-1-aeb9ba142598@gmail.com
> ---
>   target/riscv/tcg/insn_trans/trans_rvi.c.inc | 36 +++++++++++++++++++++++++++--
>   1 file changed, 34 insertions(+), 2 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvi.c.inc b/target/riscv/tcg/insn_trans/trans_rvi.c.inc
> index 4784ea1607e74eb5b0076425a732b5d3817b3482..a096da48cb95c69f56d12fd6f4f19061b74a1620 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvi.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvi.c.inc
> @@ -968,8 +968,40 @@ static bool trans_pause(DisasContext *ctx, arg_pause *a)
>   
>   static bool trans_fence(DisasContext *ctx, arg_fence *a)
>   {
> -    /* FENCE is a full memory barrier. */
> -    tcg_gen_mb(TCG_MO_ALL | TCG_BAR_SC);
> +    TCGBar ordering = 0;
> +    /*
> +     * FENCE.TSO orders all R/W pairs except W -> R.
> +     * For TSO, the pred and succ should all be RW,
> +     * otherwise it should be treated as normal FENCE.
> +     */
> +    if ((ctx->opcode & 0xf0000000) == 0x80000000 &&
> +        a->pred == 3 && a->succ == 3) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_SC);
> +        return true;
> +    }
> +
> +    /* Reserved case, choose the strongest ordering.  */
> +    if (ctx->opcode & 0xf0000000) {
> +        tcg_gen_mb(TCG_MO_ALL | TCG_BAR_SC);
> +        return true;
> +    }
> +
> +    /* Normal FENCE. I/R for BIT 3/BIT 1, O/W for BIT 2/BIT 0 */
> +    if ((a->pred & 0xa) && (a->succ & 0xa)) {
> +        ordering |= TCG_MO_LD_LD;
> +    }
> +    if ((a->pred & 0xa) && (a->succ & 0x5)) {
> +        ordering |= TCG_MO_LD_ST;
> +    }
> +    if ((a->pred & 0x5) && (a->succ & 0xa)) {
> +        ordering |= TCG_MO_ST_LD;
> +    }
> +    if ((a->pred & 0x5) && (a->succ & 0x5)) {
> +        ordering |= TCG_MO_ST_ST;
> +    }
> +    if (ordering) {
> +        tcg_gen_mb(ordering | TCG_BAR_SC);
> +    }
>       return true;
>   }
>   
> 
> ---
> base-commit: 08ed97c33c3818ef51a7c852347a28e9f66807b5
> change-id: 20261120-fix-riscv-fence-20261119-10a425b78673
> 
> Best regards,


