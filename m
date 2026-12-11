Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD803606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 18:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LiCsz4GP;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HTLwYgLo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc5AJ-0002DO-7L; Fri, 11 Dec 2026 13:16:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc5A6-0002Av-K4
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 13:16:09 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc5A3-0003Fg-3c
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 13:16:06 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuT3B297942
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 18:16:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JvktdvoNv/k2A6Tsz5N49E4UhAtE3kktmzLeVVaRXBA=; b=LiCsz4GPlKXpJ8X5
 7ctuvErtorPq5Cu1IjypyshWDA0NQKy57MjPI6uzkwGx4FMdOFudRSKHAuseBAuT
 /+gnpnl2xh47X2BEwI1BTLBzt04AtsO+Zw+Z/NJ6KsBin7OcPgaIZtwMZ9w0V839
 ZbskdnAf9Q5pfQSM9yNVKyehTv5EdxgeYVijROGTj5RDg1wYmRcUfilQAAARnGDc
 mknGHKKbDK/5kR6aBbCwm5aikSeGLVVdh7mDQfhk5p3WXazF0Yv+sRnAbTTPnfFC
 Cv2eWVP8rvD4Jpc4WTTAMzm0i3HUvHyQ9nPQVOeBIj7EreyWlQnNQLMnUsNR/1jk
 Fablog==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbvkh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 18:16:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55e8d663d7aso44804551cf.0
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 10:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797012960; x=1797617760; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JvktdvoNv/k2A6Tsz5N49E4UhAtE3kktmzLeVVaRXBA=;
 b=HTLwYgLoyhQQuFqy/Axle814F6j9CTNxWM4dnEowcAsvwAuDgPZw/HPtNfn4uxiIpr
 T1VABXWoXHcrv9GpX5OwEJ8U+X+e9VxPYuuy/iSnBqe3JrHixtVt+TD+HQzo86NgiM60
 lk60E3SwHJPhIdkbzs1w7fn+kJLdGkrM9zM2G2XYbxIalQrT6FoUlViwoRKwiqtMZeEk
 am978QpEgJfOhCWUe+naecdOn8nCHYvNRHdarsrFegev2vwjlEFOW64iQO1NYfP8dqOE
 SxP5zDvQOKUEgOdLvGyuT2LTo4mVHkON0BwcpfD7zQd6AtxKbgrB6fLmJ9CNGNEuefAu
 04yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797012960; x=1797617760;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JvktdvoNv/k2A6Tsz5N49E4UhAtE3kktmzLeVVaRXBA=;
 b=PaYp9MVYTloAq62hJbawHaJSqFsM7bmPk8xLn77WbXwb8mXwAqv/HKjGN/F2m78f83
 F8ct0RxFnoi69nV3EVJpwOJo0hD8O3Sshs8wa9Fxtl7wKUNCURzDIYAMkZtT0L6NdNnE
 3zgn18dKh/ysPhgA8D/kI0FcMQaodKziFK3TIvc3A+fdM9cGNsYvtEFhyE6YcdwBhbA0
 9DLYyYQKjOfXRD1G7f5gqhLmNm7YCuNv8XccpwI/OLMxJx2fs39S9FzddxwBiDv5rX5W
 Of322Z/THFweFYeiajCUSSKPvYcV0YLu2T58TnPhCqF+NDm3vhbKPe4vsgXmZ+VSbB7e
 IWjA==
X-Forwarded-Encrypted: i=1;
 AL+hErHRzwGotMNnmeMr+PUP3m0d61/58HCv1Hm3j2Cpvfro/YY1A0kvIKx+ywwKsUHE0iLdw3TwA2rWka9K@nongnu.org
X-Gm-Message-State: APuU4Z/0/AtqSAHz1Jyw/a0CglnNLN8ddksAN3f+5Ry6v3FzHDyEWdB+
 NT00CDEdCsj6KR+lo7f80iCn186dtYEpCWYH6kU5X63TakYIrcnZxwvnya5WOoN8OuBIUtq+onx
 VjgLXxGKP3a0o6xn9YFi3I40p1Xl1LbLS/ILRJGjUVsMyQ7s7Ryeg7iMCAg==
X-Gm-Gg: AZFdTZeMCgu4QKRvAKyrbJmd1cFL13lYymi+rPc8tgQKs4obRE5MfM763jhaaoPxvLb
 paBP1q6jsmEE9ZQVltDNZx3jwUi0XYFKtROgN/RXhrrDNrgIMhMJhRt2+iNGnhcyDZZsdE66Rs3
 EaMvpSu1SSHKxU8FZjxIx8b+7kCLA7D++uyJD6rgpP4tCGnCgzjCgedNvhVcVkUpMF551ujulfy
 Uz9V03S+42074MJsfELOAFq8IGB2+l1UZS65B7uTsLJkI9JFaM5skREVKN5TgM/dSkSXEmox2/w
 XA2i3G0B4hEH9Zzo3O0l6YCtJMmfah6cr84fmw3qiPw69KDKJiRB5H7YJJyXh5sq4SyjuWjaCXt
 g56yU312r8Nyj+LLs7TyT7jWkVdZGlYNunddvAJlCxmRKyeh4ZybcksWTIk3VUrTRna+agf+6BD
 rHhsiuKbvpVA==
X-Received: by 2002:a05:622a:4017:b0:536:6047:5223 with SMTP id
 d75a77b69052e-55e990e8c07mr60672631cf.49.1797012959784; 
 Fri, 11 Dec 2026 10:15:59 -0800 (PST)
X-Received: by 2002:a05:622a:4017:b0:536:6047:5223 with SMTP id
 d75a77b69052e-55e990e8c07mr60671891cf.49.1797012959080; 
 Fri, 11 Dec 2026 10:15:59 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3db147esm26804386d6.4.2026.12.11.10.15.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 10:15:58 -0800 (PST)
Message-ID: <4d62425e-2bfb-4785-b24b-afaa3a11b28f@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:15:55 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: fix VS-mode sireg access to a counter
 exception
To: Juliet Mathis <julietmathis2004@gmail.com>, qemu-devel@nongnu.org
Cc: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Weiwei Li <liwei1518@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org,
 Chao Liu <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Samarth Sarda
 <samarthsarda@utexas.edu>, Dana Coates <elladana.coates@gmail.com>
References: <20261206025510.245-1-julietmathis2004@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261206025510.245-1-julietmathis2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Y6xOdBXKkPm8vxZsxa6kgoy-Xn-qbu3f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MiBTYWx0ZWRfXwqVvtqTQEWJW
 975hc8OsHUoLwgbk49N38opvho1yxLh5Z0Fzw0FA2kqq+E8VDIH1gSwLDSaNQToX63K7TxYwvmZ
 jOprXGYC5bqdeCG7Hu0G8Hhfpt3Sy3Z411S9marr2DwCdjH1xSfa5rGpf1/dko19jHmXsFk49xl
 ITBd0/c4+pLj8cOJ4x2YSmB7570ToOrlIOOBg54IBKnlcW4X80hK0UJU5kSWWDY9W5w+OZfEJms
 AdfJEOVNqRBHyKcgnj0GCDfZMRXexKF/xl13c6NLuWTRKo/GTd04UTF7PrCdGlS+LMJBxN6rAbh
 hvO2uKjOjWYRrK0fAfKB8RjrRrLMURzKvQzKyLNfL+8NubLgDtYLbI+l/lpUUkIBg5hySOsGUcA
 71Kb+GbQNnD8u0VmYdvE7l7oK7YOEinKSbwJtjuAZ52eK2IqAC9aTEgCwaOJCnsp/5X0A0gtp8l
 TV40qRs2Z892U6rncRA==
X-Proofpoint-GUID: Y6xOdBXKkPm8vxZsxa6kgoy-Xn-qbu3f
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c3de1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=yJv9NmXLwbjXFyBoxyIA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MiBTYWx0ZWRfX/57o62cPmTom
 sJf5psZTHOwYsPY4Goxfb4bH6ViGF7vAHGKnc8ilgSVE5l2b/6vHYtJSFuqg8f2xW6gqvs+OyWw
 MFkOI4B+kzWcHU1y8OaCTJ9tsWymegY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110072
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/2026 11:55 PM, Juliet Mathis wrote:
> When counter delegation is disabled, the counter range is unimplemented.
> Any access to a counter while in VS-mode should raise an illegal
> instruction exception.
> 
> Any failure to access a register in VS-mode raises a virtual instruction
> exception without considering the value of menvcfg.CDE.
> 
> Our fix makes the registers unavailable in their CSR predicates instead.
> Accesses to vsireg* (and sireg*, which VS-mode reaches through vsireg*)
> now raise an illegal instruction exception when menvcfg.CDE = 0 and the
> selected index (vsiselect, or siselect outside VS-mode) is within the
> counter delegation range. Additionally, had to insert a forward
> declaration of xiselect_cd_range() in order to minimize the diff and
> ensure functionality.
> 
> Fixes: 5e33a2082715 ("target/riscv: Support generic CSR indirect access")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4830
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> v2: moved the check from rmw_xireg_csrind() into the csrind predicates
> and covered sireg* too, per Daniel's review.
> 
>   target/riscv/tcg/csr.c | 43 ++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 43 insertions(+)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..cce7405a59 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -431,21 +431,44 @@ static bool csrind_or_aia_extensions_present(CPURISCVState *env)
>       return csrind_extensions_present(env) || aia_extensions_present(env);
>   }
>   
> +/* Forward declaration to minimize diff */
> +static bool xiselect_cd_range(uint16_t isel);
> +
>   static RISCVException csrind_smode(CPURISCVState *env, int csrno)
>   {
> +    target_ulong isel;
> +
>       if (!csrind_extensions_present(env)) {
>           return RISCV_EXCP_ILLEGAL_INST;
>       }
>   
> +    /* In VS-mode a sireg* access is redirected to vsireg* via vsiselect */
> +    isel = env->virt_enabled ? env->vsiselect : env->siselect;
> +    if (xiselect_cd_range(isel) && !get_field(env->menvcfg, MENVCFG_CDE)) {
> +        return RISCV_EXCP_ILLEGAL_INST;
> +    }
> +
>       return smode(env, csrno);
>   }
>   
>   static RISCVException csrind_or_aia_smode(CPURISCVState *env, int csrno)
>   {
> +    target_ulong isel;
> +
>       if (!csrind_or_aia_extensions_present(env)) {
>           return RISCV_EXCP_ILLEGAL_INST;
>       }
>   
> +    /* siselect is shared with this predicate: only sireg is affected. */
> +    if (csrno == CSR_SIREG) {
> +        /* In VS-mode a sireg access is redirected to vsireg via vsiselect */
> +        isel = env->virt_enabled ? env->vsiselect : env->siselect;
> +        if (xiselect_cd_range(isel) &&
> +            !get_field(env->menvcfg, MENVCFG_CDE)) {
> +            return RISCV_EXCP_ILLEGAL_INST;
> +        }
> +    }
> +
>       return smode(env, csrno);
>   }
>   
> @@ -474,6 +497,15 @@ static RISCVException csrind_hmode(CPURISCVState *env, int csrno)
>           return RISCV_EXCP_ILLEGAL_INST;
>       }
>   
> +    /*
> +     * menvcfg.CDE = 0 makes the counter range unimplemented, so a
> +     * vsireg* access selecting it is an illegal instruction.
> +     */
> +    if (xiselect_cd_range(env->vsiselect) &&
> +        !get_field(env->menvcfg, MENVCFG_CDE)) {
> +        return RISCV_EXCP_ILLEGAL_INST;
> +    }
> +
>       return hmode(env, csrno);
>   }
>   
> @@ -483,6 +515,17 @@ static RISCVException csrind_or_aia_hmode(CPURISCVState *env, int csrno)
>           return RISCV_EXCP_ILLEGAL_INST;
>       }
>   
> +    /*
> +     * vsiselect is shared with this predicate: only vsireg is affected.
> +     * With menvcfg.CDE = 0 the counter range is unimplemented, so the
> +     * access is an illegal instruction regardless of privilege mode.
> +     */
> +    if (csrno == CSR_VSIREG &&
> +        xiselect_cd_range(env->vsiselect) &&
> +        !get_field(env->menvcfg, MENVCFG_CDE)) {
> +        return RISCV_EXCP_ILLEGAL_INST;
> +    }
> +
>       return hmode(env, csrno);
>   }
>   


