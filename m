Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70790606A338
	for <qemu-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 09:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDt7nuMN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4OPwD8Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xYKQG-0002GJ-QY; Tue, 01 Dec 2026 04:45:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xYKQD-0002F6-AV
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 04:45:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xYKQ9-00063n-1w
 for qemu-riscv@nongnu.org; Tue, 01 Dec 2026 04:45:11 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B16nTcL1232512
 for <qemu-riscv@nongnu.org>; Tue, 1 Dec 2026 09:45:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 +lWaQi5LENu9tWkLsuVcJyMmn5Fi7DI2ECyLLILjH0U=; b=iDt7nuMNxCDqEZsH
 aac04fzwnZbgVK7XOrd8WCiar7/TWjjOj5h+C6xSBQQBaSFe/nb3+fzmmWlN7c5a
 tz9WzpfU96BVQEwuwA4noncbOBwl1lb+fb9fEcjHwfTXqBYjvrUexPCNCOM0PQsx
 H3lasSnAPntUGOLU+DpjZfE2hGxRASvzio3QLE/1kQ3s3qpMQLyiJZzozRccw+Zw
 4atdNck1+W/4TZyI9TZHZz029LayGJw4xAZIU9WJ5Fu8kYTgoyf4YTa7W4R+ZK7h
 s6XH4ZwhoC2BVNnsLirIMsMqVE6CPXLEN1xAoAQS9OU2dfyT2entqX94nzhP2Pq6
 Qy5m/A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgr3u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 09:45:06 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a0f79047so12790975eec.1
 for <qemu-riscv@nongnu.org>; Tue, 01 Dec 2026 01:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796118305; x=1796723105; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+lWaQi5LENu9tWkLsuVcJyMmn5Fi7DI2ECyLLILjH0U=;
 b=S4OPwD8YPkrSQccZ/VWtWEO62M5e3dP+3yyXxB38xTQVn1It4fqBCoPTFeh+jlapD6
 /am0FHOnB3b03a5/jFf4t3yIvxZujYd8eJtXVPZ+qrx5KT68q3VFDfNtMCzW2Gk/da+Y
 Jkcl6jX5obQ9GTJvu0fBCzaSl4YaSeRLnHchTpbullL7sOwcSzIDUbxZ1l6Y1dnerK6J
 MY6Sd9ewvPy/R1fOgbwjBVmiSlzORX2opBt+wDqiQlmRLMk65W6uzIKLSCUX9DtEQZHn
 YXiJRCrSY+OUfQIH9NYpgvF8PfsOUndT6ie1tCbL+Q5BdgaGY6CLf6M68lVLrWuvortY
 GyNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796118305; x=1796723105;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+lWaQi5LENu9tWkLsuVcJyMmn5Fi7DI2ECyLLILjH0U=;
 b=zDvigBcAbhtvH02NGW06FITdhHWLtomDjoSsSK0KX7fCAYCvwNyhHAOtNn/zLIBscU
 xR15dXYAVCKjGIkPsyB429NDdRh6UeYcLxWgmfnyPob+V7GUWwkifoG5e5pOzVlOdpww
 x9B6XnuhaEzNeCtbea+z95cZNw0AHLgPV5too0lDCWz2+3sIp2im2FttpS5SFnumeBET
 xdPDlumQqSlJqLI15HoqgBa2kgIWID0gGF1b6GfagXzMIO3Wt88RfoLDFwUSCaL2cLvp
 v3WYH92vzP+EdPpH+M/nizpeh/o2C/fEYGtdq48lLOsm+qqlgTIEHrzROVWoq+Ym2MCu
 SDCA==
X-Forwarded-Encrypted: i=1;
 AL+hErFDGAmIOOKizLyhpLDxC+S6wR6tT4YAM2u/U5TygraBpxTQn83PVRL0bJdSbU+b28nrqFMKDFlZgjWJ@nongnu.org
X-Gm-Message-State: APuU4Z+j2GLCmiKw15MQ+7j2TZgkGj1St0qQxyEz5RcQT3ZQKmEZkfpF
 cGCKhMg3frWeOxvFRpqsOu5VEOTgC6ZT0BInP21dFHHfFSSxsie9sPD3hfBw+b1+X08NRMpNO2j
 S5J38MhC3g1NetnKu7jTpDp1UASXwrFYcGlDyF32xc3wNYDZGZb38so8AZA==
X-Gm-Gg: AZFdTZcYkHhAyxVvF4ZLbubbZzeMiI9J3566pEsY41kr+iH0XXfaruoaors31RRs5uz
 O/yrrI8ojcANwmZ0wGEIHqaDWSCK+KTIM+K67o68ctjLXjk3SJU5ApKY9tjczd4R4693KrROeme
 zW+3QP97vo1CkwXBfT06enkSu/LC533bhRcJLCioBess5nr6J9r+Kyd7q386OQ0nQp0MUramSHk
 r1JnJ3b4HMkB34duVNYRN3r/PpcRY+3go6ck3ZF5xyHu1NpG1R9ha4RQ1Nu7vcFdsoj6Gb+k+bx
 HQ9jIrIdrenAUVzezYlzhHljW1dnIal8yEZWUhsNVcnYHYWj9hmxMiYMSDyYTMY4b5k5Xe0CE4n
 CwE+OUfxog0vpgjwTX38ONM3sq65dHYqGx8g+8xpVaotfNs3qsaxrngxLzq3KjAad7SluyN5gmY
 jY0Op0yTgo
X-Received: by 2002:a05:7300:c00f:10b0:386:c3ad:dc25 with SMTP id
 5a478bee46e88-386c3adde30mr25708812eec.34.1796118305462; 
 Tue, 01 Dec 2026 01:45:05 -0800 (PST)
X-Received: by 2002:a05:7300:c00f:10b0:386:c3ad:dc25 with SMTP id
 5a478bee46e88-386c3adde30mr25708784eec.34.1796118304907; 
 Tue, 01 Dec 2026 01:45:04 -0800 (PST)
Received: from [192.168.68.101] ([187.101.184.216])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672ce402sm101529665eec.16.2026.12.01.01.45.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:45:04 -0800 (PST)
Message-ID: <5169f168-5c4c-4390-b5e4-16dc1987689b@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 06:44:59 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: add SiFive S7-AD CPU profile
To: Alistair Francis <Alistair.Francis@wdc.com>,
 "pierrick.bouvier@oss.qualcomm.com" <pierrick.bouvier@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "fea.wang@sifive.com" <fea.wang@sifive.com>,
 "frank.chang@sifive.com" <frank.chang@sifive.com>,
 "quic_gzancane@quicinc.com" <quic_gzancane@quicinc.com>,
 "jay.chang@sifive.com" <jay.chang@sifive.com>,
 "gzancane@qti.qualcomm.com" <gzancane@qti.qualcomm.com>,
 "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>,
 "brian.cain@oss.qualcomm.com" <brian.cain@oss.qualcomm.com>,
 "mburton@qti.qualcomm.com" <mburton@qti.qualcomm.com>,
 "jim.shu@sifive.com" <jim.shu@sifive.com>,
 "max.chou@sifive.com" <max.chou@sifive.com>
References: <20261127174640.406897-1-pierrick.bouvier@oss.qualcomm.com>
 <011f230320ee1458615f3d6a6ab40de8ef3b9125.camel@wdc.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <011f230320ee1458615f3d6a6ab40de8ef3b9125.camel@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: KqGKkWw5e83O87r-bBIu9yc_6rqs5WHy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX7DPtmqa+ewqn
 m9JDa4tMMfnO6I3MHTf3VZndu8hEGuoS4U1FjBDMpfJPyfc6T/CtX+LGZvt4dLzGoMTdJn1FM1N
 AMxDVEIAojuAioEO5IKqcwmARgkO9R4qnwRKO0gP6m6sMRteSQ6jH/qSJ0uWNVtZ+y6aoa1MYCx
 1wG0F6As7+0LRQLW09FB56clvmFb0kPIGn6p+a5vAor1lWk3njseqQvnDzXaSkv9QcqQkRtGku3
 Re31LOmMYLcqatVxXC0JWMvZgtCqB965ugWWTMS7VJzYSmWRpiBMNL/T/5VAcqHuqXaAonir3/j
 WK8O/YjZj+NIrHSppWRXMmd5nY/XgVQPwH5zcdnjlZMoVfsgIjc9yERGh7a/6pjXL2sJ3I+vIaU
 WWiCrApc/Y848lsxZ/NnngH8EroCnV3lAWxjmS6wSoakMjx255Vviw1a/ggtUUdBuLtzyf1ya5P
 HHGzZYydcNqKeHlVUqg==
X-Proofpoint-ORIG-GUID: KqGKkWw5e83O87r-bBIu9yc_6rqs5WHy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX6crhgt8vzrrF
 a+9zlYR1ADmD8kXGT8HRAIIAAEBkxflNu0edYuhXyphR0+yqBFnOvSlStkwx8dCWkphBgNsg0E5
 XHfNapR2TcEEOStoY3f+QD3ZhzR0hBw=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9722 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=oV8YuB1CG/W4MzZqpn4HVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pFyQfRViAAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=JF9118EUAAAA:8
 a=YA3gvu2dXrO20vuQZ48A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=oJz5jJLG1JtSoe7EL652:22 a=TjNXssC_j7lpFel5tvFf:22
 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 1:54 AM, Alistair Francis wrote:
> On Fri, 2026-11-27 at 10:46 -0700, Pierrick Bouvier wrote:
>> From: Gary Zancanelli <quic_gzancane@quicinc.com>
>>
>> We are using this cpu internally at Qualcomm. After a conversation
>> with
>> SiFive folks, we publish this in case it might interest upstream.
>>
> 
> It looks like you are missing Gary's Signed-off-by


And while we're at it might as well add a doc link in the commit msg
too:


https://www.sifive.com/cores/automotive-s7-ad


Thanks,
Daniel

> 
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> 
> Otherwise:
> 
> Acked-by: Alistair Francis <alistair.francis@wdc.com>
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


