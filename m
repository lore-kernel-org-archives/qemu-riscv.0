Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEB7606A31F
	for <qemu-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 17:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia7sl22R;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z9qE7/Ic
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xix2b-0001Hj-RK; Wed, 30 Dec 2026 12:00:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix26-0001F9-KR
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 12:00:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xix24-0000TV-IM
 for qemu-riscv@nongnu.org; Wed, 30 Dec 2026 12:00:14 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUGrAqg2334643
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 17:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3LG9AzJEb4SgYebQNv8EEF+9Yh48uJsS5yoT6zTMnsY=; b=Ia7sl22Rpn2NS87t
 1zJ8nTaC7YmpZFzxddLZ/vCRYb0VA65+Dyq5a3n0o4gytN3Mm3jSGDJKS/AGeXTM
 iRiJrWPir6ruxH57VeKUt08NgBkG+yAWxdqUmpAvhiMaktdNEFpB7IIVdTZIFS1U
 J0pyrQjKJJR34669VuzNdSGR9Mnf7Vmh82CxrTO/VWjpKo6AMF03eRJZa1OkzlyP
 z1RA7bpZDA8SPo97aYFYOnaN51HKYeHgZwbB3zBzDebED3TNdn7llPQKl7QRKhBP
 5IMdPtqBnY+dojQzljWspD/n7hWSubGFGEUBQtA7UbQv3/UihE7k/QntsbIEsaPk
 OTOIxQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayt0kc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 17:00:09 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-926551e1f83so108139646d6.1
 for <qemu-riscv@nongnu.org>; Wed, 30 Dec 2026 09:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798650009; x=1799254809; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3LG9AzJEb4SgYebQNv8EEF+9Yh48uJsS5yoT6zTMnsY=;
 b=Z9qE7/IcNQYCic23iA7BSqO1T/iRTSlgSc2LW1HJJlmCLwERPkNRqtkzdQak8GfaZs
 zpckUCqEpkzpaMMK9gzISvLkOrXNgzeXDmTVJpTizYsoKjUOSJoghrrn6N++IPpPbCwg
 J9uwyaOFFg66cqr5CCLhdWqqyMye54LywdDK2KkyDdymPsfixX1iB1PVsaAZY2xZUGS5
 Dq06nie1u9KVqY08hFVJucsW5m8PCQrsmrCEv/HcXdbHIcWPmI/lAE7FTktOg9NKunK4
 gRhVY4IpuhKY6IpvoHw1b+rBk5v3vLse+cMCkyJu+3bmf/033LoppWxPNlSf63MmTKXO
 72aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798650009; x=1799254809;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3LG9AzJEb4SgYebQNv8EEF+9Yh48uJsS5yoT6zTMnsY=;
 b=O8Y3bxGARjBGfjno6+VjhwiJV8VseBuryRJQrCcZAGlcq04E9h69rqvIzz+AVqAOng
 va3kBbAD2VPAhXUmJ02VKQf9rqkonfwz6oJfv2mU3F+uMoH5YQ/Pqy0kYyEdecGIP1Rt
 3nLA1UZ/qnp3mLEiIvAx3ftESlIV7WvuzBseipgzcoxbo+3qrsQi3JJ07V5Tcqoa8yj/
 tghthimNhRFm+tXvN462UpHOUZ9GZErfoXty7jYPFatldWdFb1qfOe+BMOhkynbUlYIQ
 421SSI8Rleivy4YpgMhOgWsD6pQNYiBr0zRs7CWyoxeNGqK23fh48+w7TbHFEr87bbjF
 cytw==
X-Gm-Message-State: AB4q+uENrtYsAhY3eCTOIGO3ppttMB89mQUwtVn/uQF4boldeLyPxWl6
 BD7Yu6kJccJLwyl/p678JUcubghyb2UKmyEhTB+5tQ3PV7qX0lVwVCO94jM2dSLRJINiWAgdzKV
 VOhzOA2jU6di5+HgBJOuiPJ+c84JCUKM891XYeU79g/QK3dN6QZrZ1WB0Iw==
X-Gm-Gg: AZFdTZeUSHigzqU42oqIGZpNtPXBNiNWVbBsl6dyox7t79bIFVUgyGj6UQZnWBJOvDv
 wUBz1Bg8WQMdySKVq/1xKCQVPPy5bPdQJ9fhF56Hf/XFx0WhsoOAPb+IOTmpOqGBUtsQnYG6j5b
 FR23BY3tfUh8M+woGAUgcIC4CmpHQJWF2FFGyBQnPaKlp7aThaFao24oAPtJKl4LJzr1xNlBdNl
 lhsUn90GUuBegiuzdgGHtxBzVGEjvdwGtFDHYN92I57Ae/kYpmB1B33kaDSYs0+8ytqZSanIod3
 DBP3iM9gsqcm48g7bwn9yX8n7o//GGdlIA1SgLvvh7b7ovFdPDPvLlWeEoIePsDlHCTygVU5WbD
 kWIfUy/3pOAGyRlKW+bIUJs94LVnRITXvNV3DReQMRYEEgqmPK4cjFMkdfWObWuqYMBj9ig6+zh
 r5jZBM0Q==
X-Received: by 2002:ac8:5dcf:0:b0:562:4b73:de36 with SMTP id
 d75a77b69052e-5624b73dfc2mr90061501cf.43.1798650008427; 
 Wed, 30 Dec 2026 09:00:08 -0800 (PST)
X-Received: by 2002:ac8:5dcf:0:b0:562:4b73:de36 with SMTP id
 d75a77b69052e-5624b73dfc2mr90060701cf.43.1798650007768; 
 Wed, 30 Dec 2026 09:00:07 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-56092fcebf6sm197156311cf.11.2026.12.30.09.00.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 09:00:07 -0800 (PST)
Message-ID: <c7828874-8f32-4f5f-a1fd-f96c5464550d@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:00:04 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] tests/tcg/riscv64: test Zcmp push and pop in U-mode
 with UXL = 32
To: BilalAli10x <bilal.ali@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <68a123b7-ee65-4651-9abb-6e7ec88b08ea@oss.qualcomm.com>
 <179864750622.2823261.6061266329501088981@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179864750622.2823261.6061266329501088981@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXwpw5vysNkszk
 S5wQvnrhBy89zp+/4rv2LWI30i5a33xufNn2YPEuAZZsBnywBl8V6khAK3ha8zhlxs5xVN5yThC
 GDiOFhtqj3QGYIIRUEzX1GXImvKR4lY=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b353899 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=FuGsT99wPWljzW37MAUA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: qwO77A8Vo3i1gx1umeRuOappS9gQr9U8
X-Proofpoint-ORIG-GUID: qwO77A8Vo3i1gx1umeRuOappS9gQr9U8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX1P+J9Zwyt3rn
 m4O6Zhrl1/XVTx5AGY5eASZwZN0lQXq2OXm6+MR0NV23s2DzNvwN/vnmBXDDr+Sb8B6JBA9ALR1
 3lRSLHffjpji3QgPpyjLdH3H/g/aW0dnpMwLLooqbQ++UTF8osMEl2L86HHgRgQaSCi9KZ5qYgv
 8y9OrTFKvNrM6ejveePc2sBBTGVvvqdRTTsnQa5uyorhIAT4Izxhigr1AusIlN94E+6DjfD02/L
 Wny38jwFCGDh+oiSOxH0gqFlNij+xCg3edvBs7k9L1qpi/vJCrP6nWmJkQCIknPds23eQgjdrMr
 3bavs6CL1gqZUsMFnAZ04a87VlvwC8636VJYPbno/UuJ+JkSr5z1DyWPBN8NuJhu5pm7DJq405B
 lo4TTNmIAUTBEm5BM5mU4qvJMH4hVCNSYgvty6nUQ7TD9KXX50w9YTGDpUqaN/PpRO7L0Y20DfQ
 me4SRl3jkPrJe8yKVlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/2026 1:18 PM, BilalAli10x wrote:
> Hi Daniel,
> 
> Daniel Henrique Barboza wrote:
>> The new test is failing when running with "check" and "check-tcg":
>>
>> 376/494 tcg+tcg-riscv64-softmmu - qemu:riscv64-softmmu-test-zcmp-uxl32     FAIL  0.13s   exit status 1
> [...]
>> I.e. 'mcause' is not '8' during one of the traps.
> 
> Thanks for running it. The test needs Rishab Pradeep's "target/riscv:
> apply pointer masking to Zcmp push/pop", which the cover letter has as
> Based-on, and fails like this without it.

Oh, my bad.  I failed to notice the "Based-on" tag in the end.  I'll apply that
patch and try again.

Thanks,
Daniel

> 
> With UXL = 32, the sp written by cm.push is sign-extended to 64 bits.
> Without Rishab's patch, cm.pop uses it as the address as is, and gets a
> load access fault (mcause 5, mtval 0xffffffff8020010c here). That is
> the trap right after cm.pop in your log.
> 
> Here, with this series:
> - master: aborts with "temp_load: code should not be reached"
> - this series alone: the test fails as above
> - this series plus Rishab's v2: the test passes
> 
> If it is easier, I can send a v2 with only patch 1, and send the test
> on its own once Rishab's series is merged.
> 
> Thanks,
> Bilal


