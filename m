Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FBD606A31A
	for <qemu-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 08:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EU3Nx3Kv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g28wFr/u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xbZCa-0007Qf-Bw; Thu, 10 Dec 2026 03:08:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbZCZ-0007QP-7r
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 03:08:31 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbZCX-0002jE-6O
 for qemu-riscv@nongnu.org; Thu, 10 Dec 2026 03:08:30 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA5kgcs218971
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 08:08:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 T7lHPONq+jYK2zXEwjaVCrH7/cfW9lviA4oXWK82NTo=; b=EU3Nx3KvCRL/s78l
 tET+0BkLsRUsM4zGX3hGEcMsfN+fP14w4KI66qt1aagpeVaSEfd6yEwaIqGPK6NJ
 KG2URTgtC/kNKmujeZYbe9yIrKmL2Jsoke80ukCojug7MnnDtSDEfupG6Jhg5BTY
 wJ4IuMqVe+PbplKYQkhLd6/K2m2i/y3eXp3zqU7IxzZ+D6fuAS2mqX/uLKfNc5tV
 l4eS9ZFXPUslACxHeSw7UEnlkbN+uYK9fszkxNBFGS57KvWT9iHHGyTcZ8fdP9fm
 VJLmIyi7gCkooZSddueTdAwZnFwpgLE0wvDDAsb8j/4+pWerbgGlg3GLjna4jxBX
 ezuAGw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkqsc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 08:08:25 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99077a0be0bso317635241.2
 for <qemu-riscv@nongnu.org>; Thu, 10 Dec 2026 00:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796890104; x=1797494904; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=T7lHPONq+jYK2zXEwjaVCrH7/cfW9lviA4oXWK82NTo=;
 b=g28wFr/uqENBJYiarBY4L84juciB/J3KTleb8YVTV0Ex3abBOoqUwMW5On0ycmybiu
 +q4BQ2cZi7+Py8SJzANJ4p9wDpNKQcH/hgxRX83wJywgKRMk/b/jLkDN1QvOy/POofHN
 Sy5++X6QH4JgoXhF7khiCv0SsGzY2dtNRy62DB1Ybr3LdwG1NNSpCxuGt4BwyXx0f81Q
 Iy5DWcBr/0YcIIkkrTl3jRfK6FoRSf2L6eUPVGMfamz66cNQjrciVr3nzdlmUT1/jsPC
 WQHzhQoEcfXwnOLGZuXajT3sqdlTaOalEMwgYXPrGvSiHBEK81oFdk5VEAFM8PszAIo4
 lybg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796890104; x=1797494904;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T7lHPONq+jYK2zXEwjaVCrH7/cfW9lviA4oXWK82NTo=;
 b=pwbUXBQDtEnL+hwhuQc8/AfbLY/XUO22zduenyqD1b8f/SNWhyqSbreSEdytMnRVtm
 6W0wLpvxEs8Bqan4x0Nk3icFMN9Uy5tZHnP4dOLyfBc9lnO1o/F3mRkWiRFbhl7Z0GlZ
 9I7zYa/UPao23ISWu9yvAIy4Nmypb6O2guGZ4iT1R5uq+9JJYfNm00bLkfqKUjy2Irpr
 CPA3txPf78t8jST5gCFrPPJ6xgrVlR12Dpwv+Ol0GEEc4JKDEbzHJKbwRsDPKwGSBaIG
 WHAcqXZnpUkTI+8lr9kqjHxDK6VeIOf7mS/UxVd9Ug8x9g7xTv01NVxdXgx5iqE5yqD+
 6VTA==
X-Forwarded-Encrypted: i=1;
 AL+hErHl/7cMcCbYS2DR1Mq3RuAYV5zM6tdvjg8Oed5aeJn+XdBdvcHr1dzdtEcMHEJk19OeN95srr0gJRXr@nongnu.org
X-Gm-Message-State: AB4q+uEvNX2JWHqKHWZzOdaHfKivGn/R++CqhV14X6sbhhddNwdNgxYp
 JPON2jNYjd6+niSroa32U8Tsi0tt/e7WyvDTu8lJVsK2fs72sFg7Ux4JwR+1gpizYUXzx2AzEvs
 jFuBAmkSINOZjTIOlycnpoCJlQzUNU6Se3wA+v1VAB3Rvdmtk0j8jgruOCA==
X-Gm-Gg: AZFdTZfSmspnTCfjdlmcKGduGqnOqQMi9Bib8lmxLNY5rphFHxr6FudBgkFQwpm8Mr0
 mJGEECX7y6M4YPnJ4RbqYGAUpqT2B4brlykN67Rt43253BH/oJpoxgyrNduxhA8gwYXTrWVJX6k
 bDXC+mjF3JIdVmU5x7iYg73qu65NwDg85z+4I0TvoUleaHHb0+wt5swGVENImdqJHKJqYwgdPsu
 jusVXY67jVgOq+xe8VUunBpRf7jemSiKj9q6m2vIZylrqOH6jTxtYFO2cn7oF4dH7fH5KugwFwO
 QY0fqECMtLMVEabtuaHUfGOtDZa3F22jG9AmKaArjrcFZMwm5BuLkFm9cXkjvLMPENDlS1QTS3C
 ki+X42f10fyKVeKwSIT9tP6rgnqOY/q616gzPFthVImcMPoBqWiUTY5ZfKhAXSjMondFNXPNd63
 eDKwEX/OwnPAkG7BEffA==
X-Received: by 2002:a67:f9cd:0:b0:7db:2009:e9c7 with SMTP id
 ada2fe7eead31-7db48f402b8mr2377135137.9.1796890104102; 
 Thu, 10 Dec 2026 00:08:24 -0800 (PST)
X-Received: by 2002:a67:f9cd:0:b0:7db:2009:e9c7 with SMTP id
 ada2fe7eead31-7db48f402b8mr2377111137.9.1796890103569; 
 Thu, 10 Dec 2026 00:08:23 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e19cd08d38sm4704755f8f.51.2026.12.10.00.08.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 00:08:22 -0800 (PST)
Message-ID: <2e5f3134-e55a-4f9a-a046-b2cfc5cf39fb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:08:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
To: Alistair <alistair@alistair23.me>,
 Gary Zancanelli <gzancane@qti.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: "Fea.Wang" <fea.wang@sifive.com>, qemu-riscv@nongnu.org,
 Gary Zancanelli <quic_gzancane@quicinc.com>, Jay Chang
 <jay.chang@sifive.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Frank Chang <frank.chang@sifive.com>, Jim Shu <jim.shu@sifive.com>,
 brian.cain@oss.qualcomm.com, Mark Burton <mburton@qti.qualcomm.com>,
 Max Chou <max.chou@sifive.com>
References: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
 <ae751facd905203b610202ed5d094126f2a52ec2.camel@alistair23.me>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ae751facd905203b610202ed5d094126f2a52ec2.camel@alistair23.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a5df9 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pFyQfRViAAAA:8 a=COk6AnOGAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8
 a=4rEyeT3ng2D-XmkKOyoA:9 a=PRpDppDLrCsA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22 a=oJz5jJLG1JtSoe7EL652:22
 a=TjNXssC_j7lpFel5tvFf:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-GUID: UKKFInhNK9wYyFkGXdBrwldb2FjqhY5v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMiBTYWx0ZWRfXxMRfj32x0eoN
 0Zmrqqk3Y378RvLQ9wXqrxwNHtV8c5RWF2fNmTyhO524DHgN1J1LoIxxeC4TV4E46y9IFXr+24j
 8kLjVmRt8yHzQk96RZGv0H4d+FviEXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMiBTYWx0ZWRfX7T60MqaW+f/1
 jF5fj6eU8nGOzgzNQV7PbaXgVQMVhUGdH2xN3YVqm6hCK5dcIgpZuZ/P5cMxCwpVBh1ocPYJgQm
 yvb2bj+HOFBEOcXfYGV44GklDsnZentjD5LWbcZHunxcwUn/Mry2nYTiq+8C2WHnnHiqNNoX0gw
 6Oy3iBU2i/gqz21rO/J+11/4lQrxvMtIVP79Nc3CBm11y7VQDxV5UUtaiYvyF0tKc++NzGbx+Ug
 0UjFDv97Yol6X/+VZpCli5WCKhtImmAozTpp9EQC4EjaEpqgQzJEffAqqNfN1jTaUXjSGkszJJy
 kFW0mmWRUjVkE24OBFekhLdu0wmkh1RTwmTbasfsx8Ht24J1QRCP0zmaXcDcx5a2l/5wuwGP3T0
 DI/Zd3YWkoGlf0t9E2lAcKCXoo7+wL0VNLyyXjuCIhkDh3Y9YZLM1ORDJZZVTcXKcs0u9/WaolS
 i9zw050YhluisxeZNOQ==
X-Proofpoint-ORIG-GUID: UKKFInhNK9wYyFkGXdBrwldb2FjqhY5v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100032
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/26 04:42, Alistair wrote:
> On Wed, 2026-12-02 at 21:33 +0000, Pierrick Bouvier wrote:
>> From: Gary Zancanelli <quic_gzancane@quicinc.com>
>>
>> See https://www.sifive.com/cores/automotive-s7-ad for more details.

"Double, Single, and Half-precision floating point" is detailed,
shouldn't misa_ext have RVF / RVD bits enabled? Or is FP optional?

>>
>> We are using this cpu internally at Qualcomm. After a conversation
>> with
>> SiFive folks, we publish this in case it might interest upstream.

Hmm. This description doesn't add valuable info in git history.
Besides, RISC-V 'profile' has another meaning. Read nicer as:

---
target/riscv: Add SiFive S7-AD CPU model

Add the 'sifive-s7-ad' vendor CPU: RV64IMAC with S and U modes
(privileged spec 1.12), Zba, Zbb, Zkt, Zihintpause, Sscofpmf, 8 PMP
regions and no paged virtual memory (satp Bare mode only).

See https://www.sifive.com/cores/automotive-s7-ad for more details.
---

   ¯\_(ツ)_/¯

>>
>> Acked-by: Alistair Francis <alistair.francis@wdc.com>
>> Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Having a SiFive Acked-by could settle the floating point question,
but my 2 cents.

> 
> Thanks!
> 
> Applied to riscv-to-apply.next
> 
> Alistair
> 
>> ---
>>   target/riscv/cpu-qom.h |  1 +
>>   target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>>   2 files changed, 25 insertions(+)
>>
>> diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
>> index 61234842e3c..0aa38544094 100644
>> --- a/target/riscv/cpu-qom.h
>> +++ b/target/riscv/cpu-qom.h
>> @@ -49,6 +49,7 @@
>>   #define TYPE_RISCV_CPU_SIFIVE_E31       RISCV_CPU_TYPE_NAME("sifive-
>> e31")
>>   #define TYPE_RISCV_CPU_SIFIVE_E34       RISCV_CPU_TYPE_NAME("sifive-
>> e34")
>>   #define TYPE_RISCV_CPU_SIFIVE_E51       RISCV_CPU_TYPE_NAME("sifive-
>> e51")
>> +#define TYPE_RISCV_CPU_SIFIVE_S7_AD     RISCV_CPU_TYPE_NAME("sifive-
>> s7-ad")
>>   #define TYPE_RISCV_CPU_SIFIVE_U         RISCV_CPU_TYPE_NAME("sifive-
>> u")
>>   #define TYPE_RISCV_CPU_SIFIVE_U34       RISCV_CPU_TYPE_NAME("sifive-
>> u34")
>>   #define TYPE_RISCV_CPU_SIFIVE_U54       RISCV_CPU_TYPE_NAME("sifive-
>> u54")
>> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
>> index 15c27f4ce46..87b15692326 100644
>> --- a/target/riscv/cpu.c
>> +++ b/target/riscv/cpu.c
>> @@ -3608,6 +3608,30 @@ static const TypeInfo riscv_cpu_type_infos[] =
>> {
>>           .misa_mxl_max = MXL_RV64
>>       ),
>>   
>> +    DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_S7_AD,
>> TYPE_RISCV_VENDOR_CPU,
>> +        .misa_mxl_max = MXL_RV64,
>> +        .misa_ext = RVI | RVM | RVA | RVC | RVS | RVU,
>> +        .priv_spec = PRIV_VERSION_1_12_0,
>> +
>> +        .cfg.mmu = true,
>> +        .cfg.ext_zifencei = true,
>> +        .cfg.ext_zicsr = true,
>> +        .cfg.pmp = true,
>> +        .cfg.pmp_regions = 8,
>> +        .cfg.ext_zihintpause = true,
>> +        .cfg.ext_zba = true,
>> +        .cfg.ext_zbb = true,
>> +        .cfg.ext_zkt = true,
>> +        .cfg.ext_sscofpmf = true,
>> +        .cfg.ext_svadu = false,
>> +        .cfg.pmu_mask = MAKE_64BIT_MASK(3, 29),
>> +        .cfg.max_satp_mode = VM_1_10_MBARE,
>> +
>> +        .cfg.mvendorid = 0x489,
>> +        .cfg.marchid = UINT64_C(0x8000000000000d07),
>> +        .cfg.mimpid = UINT64_C(0x0a231123),
>> +    ),
>> +
>>       DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_U54,
>> TYPE_RISCV_CPU_SIFIVE_U,
>>           .misa_mxl_max = MXL_RV64,
>>       ),
> 


