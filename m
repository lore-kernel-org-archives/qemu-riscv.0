Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1274C606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 13:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CKtmfzy0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKxM4etd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc0YW-0003b4-JI; Fri, 11 Dec 2026 08:21:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0YH-0003aI-Om
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 08:20:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0YD-0003pR-K1
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 08:20:44 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p4OB1473627
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 13:20:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CkHevuh0tQS/YTJSvgiNFPgJYVG7d6QGsoR7qCHC5Es=; b=CKtmfzy0WuxOecck
 1xUp/3vqlSy6SSjyika5culbE382lPkc+fEwxSsLYNx9g0sJk1D1EvleMhMZ/1a/
 9FajP3hpRhXyURMjpCNS+f+y0J7IaeL54Vx+7SGA2k7YGncr+Ir1agk21aOOqQmA
 ivn282r2MKLYE7POOH2kdsloqDtUVHjU2TE7GYlcamPMwlbFhM6FlNaSWgg8kxLn
 myXOvUO/12NiyZdp4jNK0WSyVIZgs9z3b/LUFEDiQ+t+jLnWRJ+HZSWl7ylUxCTF
 tRkvBd2J7Aog60sucRj2gzYfscHeResM0I3og5W+BwFMH7O/vs8HoWyGA0JcFNfr
 xmmbqg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1d01-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 13:20:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so199514485a.2
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 05:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796995239; x=1797600039; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CkHevuh0tQS/YTJSvgiNFPgJYVG7d6QGsoR7qCHC5Es=;
 b=bKxM4etdBdDGYCSWKigA3id4mjk/bZfZDohDor7Z6aP1bzUCfgNB2+jXfsvbyRS2Wd
 L+wrjZPH3u56z9GFza8Faq35idQrQIRpH2EnjFrlgGqwJ5LeP8z1qDgQKUKcmiy7L1/+
 1cLFO2aoO7PS9chBtJoZwZC+WDYUpg/DtbVdtJXkcAI9+YRzbLvmEjYaD+BriBfVEdLu
 eRsU/2bUYHgJtiZZktWQpc2YgmsiQ1Kw5xunbuTUWV1QUaxeDWKwBgwuqGh5JIbsYENx
 RqfBZvZ7hZyVX8scfdV1P0U/VuAnP7fpfqeeMAkfFBDqMZzSs9hJk1BiH9a059Uy2eQD
 2CyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995239; x=1797600039;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CkHevuh0tQS/YTJSvgiNFPgJYVG7d6QGsoR7qCHC5Es=;
 b=nov7MEkM/GnSu7CrMWo762LwWygD2xmuLfIBhcNJ2cYKYhjJnDPVZzsKrfAHH3HYuT
 TlRAgl5vSXcOS0CgLEuMAKN8FIsnewTlMAp2OLGgieBJ3hp9CKNHw/ZUjxgXuMr2/+ZV
 K6Qj+N0Fj43pE1io3d2yiQUZmAi/1Q7Ihf7n6eCGQq8zWYjEj8zM1dyto9eXOvwFn6Ca
 ZeesVnAPG9NGwjVQCSs8ayT98T0avYCMIK/+MM8jjrHZTEcJEoW2q9SqxDsnWAv7lowy
 nJL328H8U7+Jp6MJmlxX8+/zhDm+iwO1VdhlXhfOp6OPRvg+1JtkCnrt1uPFLxuhLQpI
 OiLA==
X-Gm-Message-State: APuU4Z/BvBJTLWiaRGPuj4s3lgs5hP7Rxd/pVVOidur8Bei/xUWcFncx
 sM5WFyMJrjaDgZuAMZsrUuIFsnsS1New5I9qISFUIiNNfGUw09z7DCjKRo6c3mPHhQS/daFKAiP
 kHzx3o+fqUn5CIl3/10rNeJ1AMpKStrA0bw4tgFCqcd+B9o7gNqOXBT4mYA==
X-Gm-Gg: AZFdTZfHrN0/rrg/L+V0oFu3ZsEVI7+q+RhFmuPU3XJWSePMJVyFnTQ8rdSxat9qIOm
 Q1aHwERuyIX3joaW9DqZK1t5IPxhAwL6DWAGONk8yPxklnKabcRKfp4wfJASderqpax/s+XGV4W
 Xv1J3NUcnOO+mKLaN4hpFkdKgqQ0Cht3yN/wksjHZRsE8YIh2bQgDVDovVLSM+Ki/mP58NksCu0
 Nkm6jUzRfFX7YKFPzixFLXR774m/Cct8VwKU8mOAp6t0BZXFW2uICK3mNFxmG1qM3IsaUbo+zu0
 EDnm8ZVx7L0LPes/uuQltbZz2O+tgK2/p5zGf7/V5A8cILlMgjDNXtCF4rwEBzpmZdml3NYnw25
 Z7BEgKKOxiRndtY/e6wQOVXjBQ5rJpo2ZUTuqo1nyKNADGUuLdix7xT2dvCs8gvsJl4piSx27k0
 DrnwM2+IRrkQ==
X-Received: by 2002:a05:620a:2987:b0:949:75f1:e5fe with SMTP id
 af79cd13be357-94ae6f0c192mr358634385a.73.1796995238508; 
 Fri, 11 Dec 2026 05:20:38 -0800 (PST)
X-Received: by 2002:a05:620a:2987:b0:949:75f1:e5fe with SMTP id
 af79cd13be357-94ae6f0c192mr358627485a.73.1796995237861; 
 Fri, 11 Dec 2026 05:20:37 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae50f3232sm233686685a.37.2026.12.11.05.20.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:20:37 -0800 (PST)
Message-ID: <27e0de97-d1a0-426b-8adb-0100f1f12645@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:20:34 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: fix scountinhibit clearing non-S-mode
 mcountinhibit bits
To: Juliet Mathis <julietmathis2004@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Chao Liu <chao.liu@processmission.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Samarth Sarda <samarthsarda@utexas.edu>,
 Dana Coates <elladana.coates@gmail.com>
References: <20261201181301.2133-1-julietmathis2004@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201181301.2133-1-julietmathis2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX22bcuCEC9F2S
 hAkWv96TlgCxhvcQPKnXcWiYXDkQI0k6R5VLzAIkGR0GBBunFdbOKG8yAqHcbtdjCyxGSKme8RI
 NR056/OOqFFuFCWMMrvzublmtBCEiqM=
X-Proofpoint-ORIG-GUID: LNBVtnFntiWQNS9iLFJjsUbn0C7EyF15
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX1sVFu3sfE5cV
 vLL6+/BuUmfA5anPAIrfRgNYDGjIyOE7W6gZssKvhL9uNdC9l/X4L6q16DkaSW4ZS1f+xzzmX8z
 bpX07LyCdnw4sRC4pAq0Z8e9GEtUY7MAZYO3tY9ZwpbpydS4teP/5UCsLSDOMIo7wFk4uYRlM9+
 VhFELQef018/TlvKgVtdS2pWTXznQoUGC8psg9Lt03I53jbYCW7QuI50e7FQW+4rfoJgH6fRDrC
 N2+R/D9V12TfvuHO0PlulVEjRPU6ONuC/vZdlodpSK1iIxAfd0Mj1NxjAngo05PytVs4Ikh5lWW
 y/Mt/es3Zege1u2mx2JqGiRjFlw3dcjGxXEk+bAYVGr54srJi71LCOurEPNMDXAx2aBSFjcnJqx
 EO7bQwgIqRMF63f4Adwyz/MhCylxPHwiHSsMo5b34r9ruXBw/l6SRpeYX5UqxmMYtSt+xl0F7k7
 Nca6ebrZhxHWBjkqQug==
X-Proofpoint-GUID: LNBVtnFntiWQNS9iLFJjsUbn0C7EyF15
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bf8a7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=cAX4G5e2tEKqstUlm-cA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053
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



On 12/1/2026 3:13 PM, Juliet Mathis wrote:
> According to the Smcdeleg specification, scountinhibit is a masked alias
> of mcountinhibit. mcountinhibit includes bits for counters delegated
> to S-mode and counters that are not. A write to scountinhibit should
> not change the mcountinhibit bits of counters that are not delegated
> to S-mode.
> 
> write_scountinhibit() calls write_mcountinhibit() with the intersection
> of the value being written and the env->mcounteren, which clears the
> mcountinhibit bits that are not delegated to S-mode.
> 
> Merge the bits that are not delegated with the bits that are delegated
> from the value being written. This preserves the mcountinhibit bits
> that are not delegated to S-mode.
> 
> Fixes: 6247dc2ef70b ("target/riscv: Add counter delegation/configuration support")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4831
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/csr.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..da2bd767c8 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -3164,7 +3164,10 @@ static RISCVException read_scountinhibit(CPURISCVState *env, int csrno,
>   static RISCVException write_scountinhibit(CPURISCVState *env, int csrno,
>                                             target_ulong val, uintptr_t ra)
>   {
> -    return write_mcountinhibit(env, csrno, val & env->mcounteren, ra);
> +    target_ulong inhibit = (env->mcountinhibit & ~env->mcounteren) |
> +                           (val & env->mcounteren);
> +
> +    return write_mcountinhibit(env, csrno, inhibit, ra);
>   }
>   
>   static RISCVException read_mcounteren(CPURISCVState *env, int csrno,


