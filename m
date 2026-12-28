Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085D0606A31F
	for <qemu-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 13:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB2MY0Gb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZKz/cfc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xiAtf-0002ol-PI; Mon, 28 Dec 2026 08:36:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiAtd-0002ny-MD
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 08:36:17 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiAtb-0005dn-IN
 for qemu-riscv@nongnu.org; Mon, 28 Dec 2026 08:36:17 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBpBEt3771069
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 13:36:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jqwYfOUN6cV0jk/FB2gb7lx0gnPS8zMTJNhAQa2HoK4=; b=VB2MY0GbWDNUahNF
 4TIj0/HKp153Rl5GeZBn8gp+OyBbIAxSkIkSrhkKCNvtpNsyIujZMw3PGozojU0e
 b99JIIgFDzt732EgXzu4YfzBTquFrKMlmN8lQGGXxycKrcqeV0Rhh3JcX2HlqGLc
 b41LvpRw1itNtCpVLeumoBhybwk/4YybfGJgHYQT8dBywQBLrwTreTcLZ9ne7d7Q
 NSHjz5cgt7oeMWfhBK5sVilmdZtZrYzK0jxpFhb3VHnfxgJwgodXOOHBKqLH1++b
 DoTr0UGURSVhyfAdw4kDcA7scN2Z24zliZz5IbKqjLuQfsVRoObfwJpFntiMKIP1
 pPwroQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrnfy2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 13:36:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-934963b2bc0so969726285a.3
 for <qemu-riscv@nongnu.org>; Mon, 28 Dec 2026 05:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798464972; x=1799069772; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jqwYfOUN6cV0jk/FB2gb7lx0gnPS8zMTJNhAQa2HoK4=;
 b=jZKz/cfc/V5Jen5KEFCGkNPSgcBEzXX3CUM+Llh28tnSL8JtJ01k/AspZVWNLmw+aI
 iulEQrWCAYwE6j6nnanXdDaZVygTpiJHDKCQj8JYiZEr/4RV2xAueO6iY2aNWqsXLQiC
 P7Hl4iI820fYZcO+Awg5nOVEZeBrpsmWE+rT1mBvh+EJ+G0puwJswM4Umo6+LByX5iJc
 1PAFALxO9UTgxp0pnvUQ2qXlWaXzAEpQdWIpY2ACKOxLvk262LLHChepA5XCujALjeBJ
 h+RuW50bVpv6/9Rev74rjlBs9QpZLXnjw3fEV9tQVDkfzHSeRxbndTMBhicbX7/cNh8w
 Q9Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798464972; x=1799069772;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jqwYfOUN6cV0jk/FB2gb7lx0gnPS8zMTJNhAQa2HoK4=;
 b=ajCm8DCrieViGhHWPIzwaYWFCWSweYt+z9l6RXpw9FTwePf60mNR1Ejt4oogYlvIMK
 LFFnFFnyGZVGQIIClog23ninhBzP7ky3VeRkjceeGArn1/WgKJw9ePFQ0YzYQRzHPZYf
 gQpj6ZNrpRAakH+12A2HrymSnZA+rQgMTBGoWK22sk37IcjEk/Oh2hrAOx3n8YuWqyet
 txV/qtw6l7c/KleMx67QlzoyorAhVPtpqeQtRCklKw6oB0NZ0W96F74SkRmXubTYODta
 UM21sbJHKowDYntSWNI+7ovcjfT0+aBDt4cjVKnBlDtEieGjklJYFDgXOiJPpHQKYS+A
 bI6w==
X-Gm-Message-State: AB4q+uFPhjd/zJkUBZHIsKdDW6OMZE9gJhUCvSk9FVBTEvk96D2goatd
 Ook3Kg8VnoT8jT2vkY8cD8oMiFr6bIqKWrTveWGJ8SnaFExaJG+xRVKBJem404po2CxA1T4AV+y
 rlgLwbLZRTRccn9BJ+3JdVLlx3vITkOTgBh72nhVNd3QqHHvPtZ5XpS8rEg==
X-Gm-Gg: AZFdTZcBePnkvA2Ql82us0m1G5NUGVatGXa34RbAWKmwkzkMSlSbnGBVzyqi8fkSAEo
 ChmaJ17gvLmw0V6mBiyylLnmT0IZsUZtj/bm0MrjsCO8TBMoYxqy0VhjDWjm6rFcItoU/AJ42mp
 uEbgXou+BEbEaCn4u+vI+l+I+8AnDzWZzCXgOe/5LvvyAOUZSX79diUIdfgQOzva21xFPN4/MIb
 KDzdfAbaA/KWGVykAaPH12au7W/f4gKKDnUFfjsbRD8Im0by4wHVTL/HBotNMbLIeenQ4QbPfTy
 OzMSIL51GbaFagXfI6GNii0ZQNn5XA3G79vLScJJ9VKqkoWh9REriLOLidKwJJbeHS8zqhSAteo
 UZSyd2gAfG2T3G5SQJMTK8e9u+J+QTwgov4WDkWDmx/Ng4Fez6YBmQWFC2Wfhm5Nql1e9GhZrCB
 Lmb+zqg4ef/skiqGC9TkWx
X-Received: by 2002:a05:620a:a718:b0:942:a42a:78a2 with SMTP id
 af79cd13be357-9562ac99957mr3063138785a.31.1798464972163; 
 Mon, 28 Dec 2026 05:36:12 -0800 (PST)
X-Received: by 2002:a05:620a:a718:b0:942:a42a:78a2 with SMTP id
 af79cd13be357-9562ac99957mr3063132185a.31.1798464971678; 
 Mon, 28 Dec 2026 05:36:11 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdaesm2094638085a.1.2026.12.28.05.36.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 05:36:11 -0800 (PST)
Message-ID: <fd813da9-8076-40d1-b73e-713568fd7ea4@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 10:36:08 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: truncate vector load/store addresses to 32
 bits on RV32
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <179835643539.875759.8883092922731268637@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179835643539.875759.8883092922731268637@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b3265cd cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=dqWOMavSqSHpQ2D8X1AA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: HasqJP3RTiwHSdlNhJ8sxHhbiHf1UxwL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MyBTYWx0ZWRfX5B8f3FZrV49G
 vpxKtXigI156vIAvzs+UccWv+fdU2zOy70KEF7yco3fRSyNQs7Z+mTJ+rRCh3uwa9WjGNMhOG0S
 FwWsyJ3yVb2FOX+Xdh7A56AGi6P7svY=
X-Proofpoint-ORIG-GUID: HasqJP3RTiwHSdlNhJ8sxHhbiHf1UxwL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MyBTYWx0ZWRfX70Lfhmq6Lm5g
 3iWeEwZcxvoW+mrhQaVLAE2VWdtivkICLH1fPPI4nRmgw+Gv/ye+2AJtvOWrdeLAEFDZRJ1TIPf
 vZpHQwYz2k3/GWs/oesgH0wFRENGo9PJvq1Qn9eu/xoedAmUmX9Idja9Va/CZwK2eigm1KKa81a
 aJCAwofrxwMQAZhb6P7kwD+bDXJZj3pwb/wbkLugjv72/RzLm8aMiGmwGvVFnz/oydjJ8s6qOXY
 YhjptZyXc/i8nnnDlX/2edzFXTKAgVR5D2xlasWzARwbrOCM4/DD3jKIbRZki6rFPsCZFd26QWX
 FsSRh8kshV4FBeGF91tviyjv+yZ5auaVcNjIuD/QW1DUsWa7/J1AUxBRPTilgEmqmty3848oHaL
 i1KTOa8Afq+XGyxq5E1S1Uu6J29udu/hyQLg+gaw5O1o6pFeDWo6o8DIVbVquPyRQU5qPZNtpqu
 cUQXO6LtDKiUhxWRI0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280053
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



On 12/27/2026 4:27 AM, BilalAli10x wrote:
> With an RV32 CPU on qemu-system-riscv64, the vector load/store helpers
> get the base address from the GPR as a sign-extended 64-bit value, so
> a base of 0x80000040 becomes 0xffffffff80000040. adjust_addr_body()
> returns the address unchanged for RV32, so the access goes to the
> wrong address and raises an access fault. Strided and indexed
> addresses that should wrap at 4 GiB are also wrong.
> 
> Scalar and whole-register accesses are fine because get_address()
> truncates the address to addr_xl at translate time.
> 
> Truncate the address to 32 bits in adjust_addr_body() for RV32. This
> covers the vector helpers and the hypervisor load/store helpers.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5281

Fixes: 4d1600934a6c ("target/riscv: Apply pointer masking for virtualized memory accesses")

> Signed-off-by: BilalAli10x <bilal.ali@10xengineers.ai>
> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/internals.h | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/target/riscv/internals.h b/target/riscv/internals.h
> index 2fa4abc..fb20cd3 100644
> --- a/target/riscv/internals.h
> +++ b/target/riscv/internals.h
> @@ -216,9 +216,9 @@ static inline target_ulong adjust_addr_body(CPURISCVState *env,
>       uint32_t pmlen = 0;
>       bool signext = false;
>   
> -    /* do nothing for rv32 mode */
> +    /* rv32 has no pointer masking, but the address is 32 bits */
>       if (riscv_cpu_mxl(env) == MXL_RV32) {
> -        return addr;
> +        return (uint32_t)addr;
>       }
>   
>       /* get pmm field depending on whether addr is */


