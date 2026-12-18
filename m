Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD42606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 13:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6qul7jc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHdnAogc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeYHk-0004dx-CU; Fri, 18 Dec 2026 08:46:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeYHS-0004ax-Kw
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 08:46:00 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeYHM-0003HT-JA
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 08:45:51 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBgAbg1084964
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 13:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JKknqUfIhSf5JcRme/9WLmbMQQkXHlDi0uBPvYViiKs=; b=B6qul7jcmdjq64Pg
 6CnbNMI5MQg5n4jLqr0I9TxqJ9stCDXQmVqHIKRyc2E5iWuBI2ThGNl56tGR8qbu
 ojF6GCrYcM47NeXRnmwVJOEAw0rjBVtSqCYljx1e48vjgJRtso79Nd66NVllFbPw
 8MiBMOSkjUh4qzdMAvfbXAbkKiqicsDAaZXE4MsqxI8hnbxcCje0pa5BtZFvojBW
 gIBaTVJphsRL82ioo8b61pnmMRed8K4o9IZkNHBfCz/iN7IjOQcSHXIPhneIFqvm
 tj3kk0ta+H8sTNuh7fcj5YRiyz8xarHmaNA1OdhT+dRpGlH8RgSzd4gxN7oBxUKh
 /InHbg==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbykr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 13:45:46 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-680acf52d3fso3272225d50.2
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 05:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797601545; x=1798206345; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JKknqUfIhSf5JcRme/9WLmbMQQkXHlDi0uBPvYViiKs=;
 b=jHdnAogcIyBE9NosMwl4by9Y63DH5Y5w+F3/1qPhBF5bYXss014r51wX8DOfJzdA3q
 m10p34d0iaclI4tVwbQY2BdaSAdRyst5AHW55cDH26DFTVCG3hAQcriOHFDLGhNseerL
 yhLtZXzVaY3AfKw7U6sB2YeLZDoacut9GlyMrRWuORUAJU8L1sgafjxnkbx0l5SMCOKp
 A/9BTJa2wbfV5tVIrlOMZJOm3eBYSMGTs3ikW0YRR2bP8uI47orVN8SpYY1sb1eppeL7
 fPd93apP1ySn+JMgafbzp94zLByP9o6KVfhr1ly9czmEZmjZIkKxXGzqQ9yEprqVb34C
 fgQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601545; x=1798206345;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JKknqUfIhSf5JcRme/9WLmbMQQkXHlDi0uBPvYViiKs=;
 b=hvdfIQkhU6wbJxYabq9dRGkltM9W8PbJfupiHQ0uJC7gQTtdsoKyWCVODcdaztabMU
 IFilzb+EjvyuxBo/4p/iIgAq9/1zgHtLOAHpAclBCImngSwuuNt9IuI7SBnyVn7pPTaG
 3IZLL6oLLv+bpyAv2kboKpGBhYVGLH7JCc1e08JE4jOytzIoiPc9Q4HS7qlkEqBhG1OW
 cP009o7h3flX6agRM+e/CjBroLb06GDT29c62hTtAVA63INySEVN9wI9XT+r6yWvFcEL
 Lvvfr6GaL9ufuiWZDQfer5M1JoMVZyTZqjDQfdSS4+f562fdvuLyRz5Kl5Zzd7VV2wJO
 Zu0A==
X-Gm-Message-State: AB4q+uHwW/9zxhjCJZO5/dxdZdSNLCc6cEjS39gOqorw0UthzgzQgLpf
 MMHxaMd58A0XAc2EfPuXpD72jdNYE8mLLWLQpRHK/oO/Vme/zPkppnQfgyaYFuMGOMG//Tn2ymF
 CdPqs62efOdoZZ1R7IVlb8IKXLQ7WwDGe5iYs+t2AUrc0LXI1vDAwi9+nqQ==
X-Gm-Gg: AZFdTZdja7jO/d3eUFW9e9r4OIXKhYwC89NaGyAV8ih66BY3OLVbbtnYvbC824tssXB
 VjRWczLGJrgWSfsjMCQ6aQqKXeObxt0V3IXwRUU54ia+C8H9V1PtQXpaq7POiS1zZ4+qOZJZtF9
 tX9K175zLmQ6a8NkmTMSjCtoFvo9QTzgQWEakxuCedAOpPyeZWGqpH+V2ZGm4+tGYkfYm6qZ+e4
 6L1qg86vmjz3bNOMpedN61eUEsQsIBXKoql7f2AAQxzoyMHSX6Dt22urZVIJAJ8Y+VVLWmbHOGc
 JBV5n+UkpoHAVTACDWQ5RXnrp3p7V5PTYgjiuPpFuurTP0unC8CIe7gjtTC4/HxtFMfoNHvea73
 9JcswgcuBUehXADNoEI6LEIvTDLvQ8d2SB7GhXtXnZe2kzWZjWhk3y8+K8FTd27pqKE6MK+Hpp2
 heqykLkHMvHfiCw/rwkJHH9Om95gGHBIWFoGAgnZ2zdkRTuiHRnTE=
X-Received: by 2002:a05:690e:484d:b0:680:5a73:a1a4 with SMTP id
 956f58d0204a3-680cf54ce88mr779040d50.4.1797601545399; 
 Fri, 18 Dec 2026 05:45:45 -0800 (PST)
X-Received: by 2002:a05:690e:484d:b0:680:5a73:a1a4 with SMTP id
 956f58d0204a3-680cf54ce88mr779033d50.4.1797601544818; 
 Fri, 18 Dec 2026 05:45:44 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-680b3dd6392sm2773534d50.9.2026.12.18.05.45.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 05:45:44 -0800 (PST)
Message-ID: <df12fa1b-5cc3-4d69-a21e-3ea35458fca9@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:45:41 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] hw/intc/riscv_aplic: constrain sourcecfg[i].SM write
 values
To: irtaza-10x <irtaza.hyder@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
References: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
 <20261217124351.502357-2-irtaza.hyder@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261217124351.502357-2-irtaza.hyder@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX+HJpstv8Qbab
 bnaeIt25k9da0PUgx/5089XivcwkeOrWdZzplYV0yt0+A8u7JGgVj/B66i+KW2EzzluTF/2ziEN
 2JIAl/FSCe6zcw9TzbrIbo/kkYUhyI78WdD/woW4kjoobgotwTxoQWRx2w6/iSnpsTN5wsBuURj
 EfKF5WbK8yiPzNbnJAXQ5tdU8EbkVkplyj5op4BIIqB24OoAKmn8RcJC4UPiUYonBl1b3EcjzPN
 9T3hp8TTYx9bWvSjeUvrBSzGMQDd/adrgS0tCAgHm9VBOjtoh5dcuKiv6PPbKaUO++u31p5ZU6G
 bpCLpW9qR7k1U9qnGiAsTlmIESxPOAlUOq+Zr/LTfzZYOxKEOEfVaGS4wUNWzhsNwZP5XB50v4L
 awp3d+9MBSmdNLN5tPx2tL+9fYxA8MwYc7W1vRd0YJqaikdkqfbiPA9id5/EgSP6pPU3Lpn4KbS
 u8yCkjJd2TCuMl3wORA==
X-Proofpoint-ORIG-GUID: 10CD_ReDoesgfxnIoELapo1aFCRI7kpQ
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25390a cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=BAhqKu1esjLIBdEKIXwA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfXxqqbb+9d7NPD
 AzgoJqSF9zvLuG3a9UwrXJE1v+Jcig5Tv1n6QgjdEpPKzc6LGp6SYEOuvX1D1mLUm51Scco94i9
 LZFx/tneFiqMwehoDXGMUsjptKVx2Io=
X-Proofpoint-GUID: 10CD_ReDoesgfxnIoELapo1aFCRI7kpQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180054
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -14
X-Spam_score: -1.5
X-Spam_bar: -
X-Spam_report: (-1.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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



On 12/17/2026 9:43 AM, irtaza-10x wrote:
> The RISC-V AIA Specification states when sourcecfg.D = 0, sourcecfg.SM
> is defined as a 3 bit (2:0) WARL field. SM modes 2 and 3 are reserved
> (see Table 7 in AIA Spec).
> 
> Updated aplic_write to ignore writing sourcecfg[i].SM when sourcecfg[i].D
> is 0 and sourcecfg[i].SM is either 2 or 3. sourcecfg[i].SM falls back to
> SM 0 (Inactive). This fallback state was chosen because it is always
> supported for field SM.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5183

We use "Resolves:" when the patch is able to fix the bug to a point where the
Gitlab entry can be closed.  In this case patch 2 is also marked as "Resolves:"
with the same bug, so I'll ask you to remove the "Resolves:" tag from this patch.

It is fine to mention that this patch is related to Gitlab 5183.  We just don't
want it in the "Resolves" tag.  Otherwise Gitlab will automatically close the bug
as soon as this patch is merged, and IIUC the issue should be closed after applying
patch 2.


With this tag removed:

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>


> Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
> ---
>   hw/intc/riscv_aplic.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
> index b29a22a455..b35dcf2fdd 100644
> --- a/hw/intc/riscv_aplic.c
> +++ b/hw/intc/riscv_aplic.c
> @@ -763,6 +763,13 @@ static void riscv_aplic_write(void *opaque, hwaddr addr, uint64_t value,
>               value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_CHILDIDX_MASK);
>           } else {
>               value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_SM_MASK);
> +            /*
> +             * Writing reserved SM 2 and 3 when sourcecfg.D = 0 causes
> +             * sourcecfg[i].SM to fallback to inactive (SM = 0)
> +             */
> +            if (value == 2 || value == 3) {
> +                value = 0;
> +            }
>           }
>           aplic->sourcecfg[irq] = value;
>           if ((aplic->sourcecfg[irq] & APLIC_SOURCECFG_D) ||


