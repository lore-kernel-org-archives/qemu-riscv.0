Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D032D606A68D
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 09:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gKr4h40D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuIAu/Ih
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdOcW-0001Gi-9I; Tue, 15 Dec 2026 04:14:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdOcU-0001Cv-CK
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 04:14:50 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdOcS-0008Cr-NU
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 04:14:50 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF53Icn144741
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 09:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 y8tzvf9RB5iz9+d5Wr9ZRca4s60ReVnQnBwchLI3Gj4=; b=gKr4h40DwTIWT85p
 5Hlvz07XTAU6VEu5k6IegOdRrua3JSOLc26nXsryo9wfV3OBC/iwNm5eJ6+DkUc3
 f5hlma+U6nYvy9EnNIEJI13HOHu7Xl0vM/LPAPvOpKyFNnPtVi0txKXvgkswm+o/
 LyECOGk4y32tglXquchpcXYk4Mx/6+xHYV3J9gHS3Ug+Am5ELO0hyoQVBuEp6yQq
 8CZXQ2ca69THupQa9W0Q3qxuMiTiVUvms6NmUCrlnWzZ5jbJRwgXXyrOqOGhbl9w
 pOwI4huBoitKNxbDpP9C0Q0lhku0Ob8nfzAxt0FnMpIFiw+XjZKfJqwzBtDYjvqt
 22pAEw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgy17-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 09:14:47 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923d5f78210so9483186d6.2
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 01:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797326086; x=1797930886; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=y8tzvf9RB5iz9+d5Wr9ZRca4s60ReVnQnBwchLI3Gj4=;
 b=KuIAu/IhXtZYTfh3srF0z7Dn6ewlM1hV6M7GvvKny6k1S8BcpvBBfHU7SBa0ASqWln
 n7kIYA31dBc8NgZH7A2ov5UkvT0XLs7FUBbY2rgWULcpG0AxTc3cFiRTO/OgG2oe3E5O
 onzpJv4K+qpIiYBtGonvDp5UHfVYZi9SaSs4/ZcPESfDslslS9hxkIySLF46nWOyRtbO
 Gl8Uts4GfCEGVVLXZ3yTYKEaX0IY48XmaHTgWfA3WcyCvzI0mJhbhoyZNEcjQQUeSZyf
 KEuT2PVoYDsvSqs0bRs7TIFYMIcGXwuQr9LlBeJZCO4SX1GGFXPY8WVMU4IX10X5ZiVO
 UorQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797326086; x=1797930886;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y8tzvf9RB5iz9+d5Wr9ZRca4s60ReVnQnBwchLI3Gj4=;
 b=oF+QeZC2cU9v1FihpBmO5DbxhjpLy0VLAbLDcvlLZost1iHKgS8WvOkSTSs6e7hAc/
 KC8p50a0runKcm6n0WtooKEFg/PDLLwjp/qGQta6+Kw+ZfgEk5ZBOgKhanVXpa+Yj778
 L/tordD5r6gfcNPsQNNoZaos8mKPzcIrzCY5v21G0JDGHawCqvY/vHNCLHtr3IpqClJv
 7Wi3lm2rmTCHhc94vXfRNdbuXo2Ty1m4KoW4uOoJafCrvhCLQCmypbKwrAfxVWHPiVUe
 IKCEImP8A+HNMddsFS6kAYHjQzopaPyz3p8Dbg0Ba6EzZzIEt4nuRisjNvRrgjhd4GaF
 +lSQ==
X-Gm-Message-State: APuU4Z8Y4p5bco/Q4sKCQx8fXtyJywB6FIU0sX1l6DMr90b4V9whUbbW
 VbeLRd1RAcyQ7vkxMiL8rfb/ahMunsNXzc15Sq13uyCSImKET/BrB0yl6UUsbkmufctnK23lJ5H
 4mkQBh4rrK0IXI6CrBIF90rxowjZW8qo6RnTrIi5dSwICqcqLgiRBJTDefw==
X-Gm-Gg: AZFdTZfr/aqhIVGSQgqzyxZJxfmaQq72k05PBwE5SDf85v46Hc9j53JzV+AFrH8KkV1
 Vc7K0X2tNuCBz6Ot8/80y/HoB+FfdbeorCnpk1dClWZVrFxd60rMZG3gGDfImAVvbpNqTK/LspL
 /8JJFbfzsBdcRbG223RoS1LGoDCzx/SzBO/mDk2FDQeL7s9iph+d2zatTbXShttOKWXQiDcach4
 Ck7aO5rpRRAOGvgbFwvs6EjJbjqDWXO2opktgep/aXXssRcvDMjgPTqCgiV9OMYgLXCfqLg8yBX
 LRhyGUNIWrEE+JXwHscnfy/G8dI5nTwsGlZ6INvQIjS5Mi7oeoKnjp3/wIa8/W24loaCIukthU3
 mKt1tUn93urnRCTQDsvSci/ELY7GQEgGLh0jRF2W/BUztqADM1lkTdHmlPjgIHrXpzSfjB4FpTq
 okwdI3QAenWrjPfFCts89XQqxv2qdA7pPw76I3/5Qu
X-Received: by 2002:a05:620a:4010:b0:944:192:85ef with SMTP id
 af79cd13be357-94b0030b027mr1965803185a.22.1797326086292; 
 Tue, 15 Dec 2026 01:14:46 -0800 (PST)
X-Received: by 2002:a05:620a:4010:b0:944:192:85ef with SMTP id
 af79cd13be357-94b0030b027mr1965800385a.22.1797326085822; 
 Tue, 15 Dec 2026 01:14:45 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2b4d698sm76247685a.0.2026.12.15.01.14.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:14:45 -0800 (PST)
Message-ID: <0a24e56e-5123-421d-97fc-a8f0bf552c08@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 06:14:41 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/6] target/riscv: Keep the guest fault address zero
 for G-stage PMA errors
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <f8341da73a9783c88c6788642f48d1c858b46f73.1797002765.git.zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <f8341da73a9783c88c6788642f48d1c858b46f73.1797002765.git.zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YAhUh6BS5jQwvZ5d0pPWkohL2CIvrLpu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX13OXmUVsH6at
 UHmmhBZoD30m+k5PyLx/ZP8DsXltpARC0s17QLVgXwREPIgsNf8GyCug5gPCm8TlqD6SDUSom8T
 L+YTWRxoh+lWRl8JWzQbq1gYqo5E5zGa35FC1jhTMkhwN9cEvhCcVHH+OiemxIZ1rQSWz/+I865
 YL26P3IHZRR5G17MzmwKGmJ3rphekWNifrDFXqUGkZRljodGHaQ02p1Ut4wf9jYgQzRrdh+bYNG
 ZrOBxGvahvNrXNf8vc8NwbiqlJezNHa+iWCnpOO02+ck45z2F0iheVkaS2LC4E/bzskBD4OMsdB
 Cll13KrqLv2Tno4AkWywTmO3+/PZy7FE1JpnVNbidKVdcchsj7s1rTfO58YHa3fmyWo3CY/wP9w
 Ok1RKCRHXRa8D4bZzwK1mcCP05HAZYxDq7RMN5bhwM2E+SSuZ79CLmmP10DAyY50TNQ2CWmTeAm
 ii5LJkcMEn2Kw87LgkA==
X-Proofpoint-ORIG-GUID: YAhUh6BS5jQwvZ5d0pPWkohL2CIvrLpu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXyxZliwS6/7xt
 HaHd9ZHJcYo4Znwi5R3AtolbRj+wkwA59XFmFm5yrE9RFnDOEYJOyGk0bel6cjHow7TuUlA3U5Z
 +JwTt0eamFjuH1oLpQaKiZgGEF5Suw4=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b210507 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=6XeE52OUF5Egdugy894A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 12:56 PM, LIU Zhiwei wrote:
> In the direct G-stage path, a failed physical PTE read returns
> TRANSLATE_PMA_FAIL. TLB fill already classifies it as an access fault.
> However, the code that fills guest_phys_fault_addr excludes only
> TRANSLATE_PMP_FAIL. It therefore records a guest-physical address for
> a PMA access fault. The trap receives the right cause but an incorrect
> nonzero htval or mtval2, suggesting a guest-page-fault address.
> 
> Commit 8e090ecfa9e5 ("target/riscv/cpu_helper.c: add PMA access fault")
> added the PMA result and access-fault classification. The direct
> G-stage fault-address condition was not updated to match it.
> 
> Use is_physical_access_fault() in that condition so PMP and PMA errors
> both skip the guest address assignment. TLB fill clears the field on
> entry, so skipping the assignment leaves it zero through trap delivery.
> Real G-stage translation failures still record their guest address.
> The PMA detection rules and access-fault cause selection do not change.
> 
> The next commit tests this branch with VS-stage translation set to Bare
> and an inaccessible G-stage root. This bypasses the recursive VS PTE
> paths and isolates the fault-address problem from the earlier fixes.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/cpu_helper.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 548879ee6a..0755582402 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1854,7 +1854,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>                    * level exception
>                    */
>                   first_stage_error = false;
> -                if (ret != TRANSLATE_PMP_FAIL) {
> +                if (!is_physical_access_fault(ret)) {
>                       env->guest_phys_fault_addr = (im_address |
>                                                     (address &
>                                                      (TARGET_PAGE_SIZE - 1))) >> 2;


