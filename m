Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE673606A31D
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 20:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N539OOSK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CIDmkWXu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc7gs-0002cD-Re; Fri, 11 Dec 2026 15:58:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7gn-0002ae-6S
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 15:58:01 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7gl-0006HI-Kf
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 15:58:00 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7jcM1598641
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 20:57:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Tfjv7/uIpIh+q6c3PVDTpKMe57YyRfH/pyr2XT+kOxs=; b=N539OOSKAGQDWUKm
 vKBZtM9NhOYgI1CxxAxZTfeH+SCvlB98XEz1K5GznV0PAuGXXdoFbeeNhTJ0Z+UL
 aYCKHbEycKNdIiXXFOydN02yfRF2knTIPJj2sxudG7Lg06/Vy8g0Bg2PDB3ga345
 SHUpJOAN86gkqQvxOZCdMWVakfZH/mVxXZLEx6Vk/FHNjO3uKZ0RZPl2jv64rn1U
 7cry5QXLy8RjV4oxGxw5Jp3D+4NTDDMwJEYMwfHSpTHh3Ak+ZNIBCCG2kyHyVLOZ
 NUj9r8l4gXS94ZOI+aCaY7Znxk90fcaMbYUaGCWVMScGRHnVuQv2z6Yix66PjgHx
 crOokA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt938g5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 20:57:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-537548d4bc0so33700091cf.2
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 12:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797022678; x=1797627478; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Tfjv7/uIpIh+q6c3PVDTpKMe57YyRfH/pyr2XT+kOxs=;
 b=CIDmkWXuqv2ApaSGhJYPD3oIEQSZmx4nAruXmqUk4WE3/58xTCkNJtjZMxnYmMk/m+
 jDRtpunKiEIVB81oCQ5pU8a7lETdEdxr87lHoNn2q4cdkayAspl5kSYg0KG68CT1I4v/
 PvXeJdQqpgDUoim1OOsmF/5XWYEtT7ZiC28lyVKKJaXEfGzbpgLQbQsOExqdk211GEZH
 vLchY5XAE6VqKvd1DOLxspnZhCR1LuoqEZ+rB6DBUanV4fK3we8aBTt5ehh2Cm2spy1q
 SFcJomSq1bmQ7s7fayYSeUT7UawS0GOIuOX0StqbKnIinTHbglxA7uUPhqZ6h6JhfYAm
 c7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022678; x=1797627478;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tfjv7/uIpIh+q6c3PVDTpKMe57YyRfH/pyr2XT+kOxs=;
 b=NCYjNNr0WMr2I0i36p71qP3tKp1+9DRgvhfSxzzf7HxjZ4IL9CBdMEgzjZX+Qo3CVH
 34hvtnNDZYdymvJkHXMq7EOf22yGQ4wbTp4zKV0bTdlrF7yXrep7i8Gyq+tpm9dwLWfF
 ynJ34B6lEvm2jszYXlNgXAK2jfhTA9z3GDvj821vzHB4iXUb5YgtrL5AiImbktTWHb6v
 xLrrPA+l+AQLLDf5Lqp5t5GX9+pTbo5d7CjR8FoBXcMCUkBuR85pUwdO6GPmzohhaTJt
 UNP0zd6hFFIVpXril27no0jbguGEYLQH3HLTCdPH4110YJtHYTEBab+sElyxRmS0kWGO
 w8qA==
X-Gm-Message-State: APuU4Z9nIMLwIRHSjmu3UgeRsbImQWPQRxIa8MGyZcUvOtL6UMj5TRay
 76NUyZSfKAsixWZGjzHe5aW3F+/ILaCHds1C4BDw+j449/owojKflN1cNI04SChpLUeaZ10Mce3
 ir+TGSYRZJe3Y4XVqMqshHaBn1yJM0tym//hFAYv2dC87cY1JzpPNF4ExzQ==
X-Gm-Gg: AZFdTZcjJOXN6SmVsgSbIMFL981xnXSJ0L1XRX4IbDJdllCEjklzaP83B9jY7cmZObW
 watiVcEgsUt8JsPrIEA+KRvmIoDp4fn2NsApec3/rfyErVLXc9lwDFW5pZ90tRZkTZDNGwm7QD1
 5MIaEuTcLFjiu0ewRf6/uG6YF+GBTknhsIJXo3E2PpbGw8j0M6NZgwzn5WMMlFxaJXVS5gZPzxe
 63st/A8p/hql+DVUhI9a63Ewy/6l3x0ZOp12Nv45GBRPYkXw5xxdPR+WkGeouPq6/dzqgO84u46
 NxA9p6T0TdRDD7yyzzExcsCvFNr6/5jW9I3DVedNGTK9wTre7W1CNOleeflq57a+lxLC5EGJVXG
 BY6PWkAP6oKcIflFgw5jX0qq2mbBWzlxk/u4BKNR5cKluDCTb1iAVKRBPcAJc2bcccNLRIg4vs3
 28gAD8z/brng==
X-Received: by 2002:ac8:59cf:0:b0:55c:fa5a:b230 with SMTP id
 d75a77b69052e-55e99106468mr76552171cf.32.1797022677949; 
 Fri, 11 Dec 2026 12:57:57 -0800 (PST)
X-Received: by 2002:ac8:59cf:0:b0:55c:fa5a:b230 with SMTP id
 d75a77b69052e-55e99106468mr76551711cf.32.1797022677331; 
 Fri, 11 Dec 2026 12:57:57 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a427cd7sm25200861cf.0.2026.12.11.12.57.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:57:56 -0800 (PST)
Message-ID: <56dce2de-e478-4b78-98c4-9cb89973a3db@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:57:54 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/6] target/riscv: Preserve access faults during VS PTE
 A/D translation
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <4cbd60cb580be63584cf09a70e8480cadac74e39.1797002765.git.zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4cbd60cb580be63584cf09a70e8480cadac74e39.1797002765.git.zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfX8T5I5UFVTYWA
 EljZECEkg919KkrA/e5K6wai9Zfi0lty0YF6MX0gAbHFrdbIjhkS5WBWOUYZ3NpiFjRkvtzsTJ4
 GepjJucE/Q26dWZto4zEj9lK00ei5JI=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c63d6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=WulURwI_Gn-LLIJ29awA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 5rj7J8vFDBsw4L3H1_2BsVHIflcUlIXF
X-Proofpoint-ORIG-GUID: 5rj7J8vFDBsw4L3H1_2BsVHIflcUlIXF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfX/h/v/oFAX5wH
 vIzjnxgkP6IkaIWXxoR6t8Lh+oElWTCt5qXn5MReipXdmZAHD41NmgkdAimMGVKrr0RMcZWnWZe
 w+rqzvLWdeIC8ZDjgOAhxPVU2qcaQvhU+XrDBsV0XQ/BHsSF95a0FurVmlyB+1dzexgflzvvANV
 SmGQz3JDTz8+2eEZ4j84tlp6l1xsVgWt8EGegMSzV4Y5d1RUM0h8nr+w542XCQDSBtVdA3US37X
 GKLMG6hj+lohUBonpHY/atuGESdx/fe91zopRyGU81dtoeu36R+mVbegSadZGpbE13Pek2+3mbz
 RqbHZsaG/wqB7tLb7FZ4oQ0RMARL2ILLKm9IL48e++rT6xesZJlvNxrqxmywux1E+NXu6nuHnRx
 cDATiuaG1V8UyOiaN4NwFgc3wzbxs4wwuSHYuby4dWewj1F7qvfm92I21Qmrwjj4kvxGgGAGG0h
 beYwJ7DFEP5VPzkvhng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110083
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
> Updating a VS PTE's A/D bits requires G-stage translation of that PTE's
> guest-physical address with store access. This translation can itself
> need to set a G-stage PTE's D bit. A PMP denial of that physical write
> returns TRANSLATE_PMP_FAIL, but the VS walker replaces the result with
> TRANSLATE_G_STAGE_FAIL and records the VS PTE guest-physical address.
> The original access then reports a guest-page fault even though the
> mapping is valid and a physical page-table access was rejected. A PMA
> error returned by this recursive call is lost in the same way.
> 
> Apply the physical-access-fault helper to the A/D translation result.
> Return PMP and PMA failures before setting fault_pte_addr, as in the
> VS PTE read path. Keeping the result lets the existing exception code
> select the access fault for the original operation. For example, a load
> whose implicit A/D update fails must still raise a load access fault,
> even though the recursive translation used store access. The guest
> physical fault address stays zero for this physical access error.
> 
> Leave other G-stage failures on the existing guest-page-fault path.
> This changes error propagation, not the conditions for updating A/D
> bits or the atomic PTE write. The next commit extends the regression
> with a PMP-denied G-stage D-bit update after a successful read walk.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/cpu_helper.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 90a3731214..548879ee6a 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1549,6 +1549,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>                                                  MMUIdx_U, false, true,
>                                                  is_debug, false);
>               if (gpa_ret != TRANSLATE_SUCCESS) {
> +                if (is_physical_access_fault(gpa_ret)) {
> +                    return gpa_ret;
> +                }
>                   if (fault_pte_addr) {
>                       *fault_pte_addr = pte_gpa >> 2;
>                   }


