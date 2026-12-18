Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC039606A32D
	for <qemu-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 11:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dopedPpd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G+Unxlli
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xeWXx-0001QR-9p; Fri, 18 Dec 2026 06:54:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWXv-0001JZ-4E
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 06:54:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWXs-0002wf-D8
 for qemu-riscv@nongnu.org; Fri, 18 Dec 2026 06:54:46 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfkfE3727355
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 11:54:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nO3EBV9ETnxtRLqXvojUn766xSKEyWhcqP3cq5JsdaI=; b=dopedPpdi8nFezTw
 NePlK09JImWy/e7aJR4k1nhq24M1oFE1XsGUXIoTLyAjfED12vhgV8nYp0zkCO7s
 pd1mFq+DHI4rAzt1KganeLsG2ieMLiVd/asYlKbJb67z3NtOC48AJY59TV0mvL3p
 2CFSMsHM7Ifvni3FNd4xAF8S0r+TszShyDDeNuznlbuHeQEQ3ky1BsSP+Uns6Ur3
 +djSSKwLDFzRgy2hJR9IlUIrOfTQxOs/jBUnfEuHIRkqB+4+hI1ack0vzKQ8t3oL
 BGi0SC0zSWostn9wzfNyszyKuZSbMd7TvIWwLJoV+Tk42eweYT9nWkJG6AJi3WUL
 fTz9vw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea99tj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 11:54:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495c71055bso433224785a.2
 for <qemu-riscv@nongnu.org>; Fri, 18 Dec 2026 03:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797594881; x=1798199681; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nO3EBV9ETnxtRLqXvojUn766xSKEyWhcqP3cq5JsdaI=;
 b=G+Unxlli1MSIf03vwCOQaioOieGhJxKzAI2MyOcDIEO29gZ85LtQ823FZZNFE7ZOjh
 tMAgEUv1C+NPIZ9yvxDyCtHomBErM1So0CPnp0ToLKf2b/wVEsEsakv5nvCHYv7aTz6H
 hz4A3PHgvkHAsRHzpE3pk+N3N8GfIG5mmDwSa1sJDeCQTWGkIJxxQbD0aVunFbBubeCa
 NeyrxcAM90w9RoW+x421XehM2G6eVphrg4gEww+qUjaYlDnOgJmsOwK7lfj35Z5SsCPL
 PCJPtB1hKvb9Z8ls4MyC2WaJPaEnbiwBxI2ASByM5SLIdNuqIh2FH9mK1p0zZQcKYiJg
 d4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594881; x=1798199681;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nO3EBV9ETnxtRLqXvojUn766xSKEyWhcqP3cq5JsdaI=;
 b=0eJj1C8g4IHr9+in+x+NGDVOsyvkw0gaomRTmEKSY3MuyS6k8Fi5j5d8Wuuh7aX4dC
 iq2H7jTKsO4s4X89K8+VKPPS3T/U9Be5yBLCck45x9MD/Ka8DYjE20K5zijY5zWbNNUt
 TlKou/vTgzqc05yzU5y4AOp2OVTGLpqrYFEsRzti4KzO6zCSbbFfIyQc6MH1G46WWIWu
 PdyPFa44Vz7NJbZ0RVZsGjPJ05HCPxnp0Fs/Wrvt0zUD7RFMn6RF6NRciThcMvqO3Tei
 d5Y1O3DS7y58S/b0q0Yeywm3mqHKfqSpprFZanZ/bSHFK5O3yc/0QgcFzIoUoy2ulota
 JAmA==
X-Forwarded-Encrypted: i=1;
 AL+hErF6z7Zg+SJu9WLd57cXPB5f9EWSqx+vkETxb4uYGfmKCP3Td5vP2SkdyHq2xHvu581rylHjv1ACFZB/@nongnu.org
X-Gm-Message-State: AB4q+uE1PIMZpxoooaPoJDK/hQ1QiJfS7kiHUSZnQMbhi7Ph7rT70yLe
 DoLfAFcdED3FXSjVpe2ZpanhWI60LBvdgLKcGm6JWyOigUsOq8UF0DUFKvRZbeuJJg1FFHfh582
 rLarKGXbe6/oIrbhTXAa50ggukg7JWVsT0kwiEv5Cbf8fZ7oOEAqnKAL12Q==
X-Gm-Gg: AZFdTZdR2ZCkkvA7NtXoWUY34kC8GDCJew6PyhGjV74TddO5au7qPbv93PWYmkfatWE
 XAYG4GW7tjIOxo6nq6JOnkY0iLE/f43oJDgzMLalw73e0FXD4zBo6F86AcjoGOnJw8TFMRanmmt
 9uJFx7pqu0e2O2VPmqr8BjDezSCLEFF/lzYoxOTxPJhqfTCVC3gC1PIUSnEHFxWGYHAga3wuSF0
 lyomyu9shUiYSuCsTjPDJxQ/mxUfK3Rygqy2jcC/lRH08PnHb8hSvAMEOv1ErckUZYfMxz4tNn8
 Xma1b3f7oqgncUFxvWVns4USz9Yxts7zlA8qOhfp88/o4ONg0ZqmHHi2QxgcHErIoWaw1SavWJj
 C5od5mKB8rYolx1OwVdMEk0s8fMb2FHWYzdx+WgYhfb0zO/9HIlYJPlTC9R8R5T0yb8+QND9YM7
 ZkKgXJHuY+ODLeK9NtvSh/nWtUn4NiheyBAYFLs41s5zXdTdSYy/8=
X-Received: by 2002:a05:620a:a487:b0:949:72c3:def2 with SMTP id
 af79cd13be357-94f13559a1cmr716582685a.69.1797594881487; 
 Fri, 18 Dec 2026 03:54:41 -0800 (PST)
X-Received: by 2002:a05:620a:a487:b0:949:72c3:def2 with SMTP id
 af79cd13be357-94f13559a1cmr716580585a.69.1797594880929; 
 Fri, 18 Dec 2026 03:54:40 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3e650327sm635845985a.24.2026.12.18.03.54.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:54:40 -0800 (PST)
Message-ID: <43c8a498-72cb-42e5-bc3d-ed3414612f37@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:54:36 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: Use host carry-less multiply for Zvbc
 helpers
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
References: <20261215223623.296-1-philmd@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215223623.296-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX32BQgKYSrolw
 7v7SpY9bOqt6OIqVhOjDK/JbDxtTxKPHe8WptQ6qrGLlG96v86CPleweOiWR4FlJxPexreNxRvz
 Nkz8K9WVE7dX5gINjOrIWyl4sQdCGJFhjO1zPMUSFF29yACVNmQ2IUgq3yNX50lYLzm8qnU8CYJ
 CEHnnsRz2YHKr43fM55SQIMlHWAfef2yTTzItOEEd3sb7aHfE9tmEKaqt6hZBe0puiOjIqq7cPS
 B2hc6kja1kjYiOXawctPcA0Nbb5ZKzKbBwwawHx///R0bOsLWXt63QbbN/fRMP7x10h7U1N9fDO
 KZ6A9x48K5KVmDoKEOlJj3TOhWC/vo6sMVRRzYZcaKp/7calgx8FIpIORMUDIG3hL8MZZ6yz3i/
 uvxpHZEusdm3zF6bo3KxnhU0m3zckizLyyQ+TXoTMkh1V3fqwAmMwqvstwPooLuCsu8d9NeUc3f
 bABP/R4n95opopqzfTQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f02 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Lo7vc7wH-usra2plS0MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: qW7UbwyAkPMODybuAjaMNiUu3ZcDR9X1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5q6E24DF7PmN
 F027KSqQXyIyOqJh/PUmEk7m1+v5+ssSbFZHRbsqBXnBzdEqW+t9IP0jr4xw4cYgTDHT1s78lcZ
 JY2q/BgRZUuR5DJ4WChSWQfEKRUtKsQ=
X-Proofpoint-GUID: qW7UbwyAkPMODybuAjaMNiUu3ZcDR9X1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/2026 7:36 PM, Philippe Mathieu-Daudé wrote:
> Use clmul_64() for vclmul[h].{vv,vx} when the host has carry-less
> multiply instructions. Otherwise keep the single-half loops:
> clmul_64_gen() computes both halves and is slower.
> 
> Note: HAVE_CLMUL_ACCEL is evaluated twice, but the compiler merges
> the two; the outer one only selects the cheaper single-half software
> fallback.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/vcrypto_helper.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/target/riscv/tcg/vcrypto_helper.c b/target/riscv/tcg/vcrypto_helper.c
> index 9a0d9b4f536b..5136ed022251 100644
> --- a/target/riscv/tcg/vcrypto_helper.c
> +++ b/target/riscv/tcg/vcrypto_helper.c
> @@ -24,6 +24,7 @@
>   #include "cpu.h"
>   #include "crypto/aes.h"
>   #include "crypto/aes-round.h"
> +#include "crypto/clmul.h"
>   #include "crypto/sm4.h"
>   #include "exec/memop.h"
>   #include "exec/helper-proto.h"
> @@ -33,6 +34,10 @@
>   static uint64_t clmul64(uint64_t y, uint64_t x)
>   {
>       uint64_t result = 0;
> +
> +    if (HAVE_CLMUL_ACCEL) {
> +        return int128_getlo(clmul_64(y, x));
> +    }
>       for (int j = 63; j >= 0; j--) {
>           if ((y >> j) & 1) {
>               result ^= (x << j);
> @@ -44,6 +49,10 @@ static uint64_t clmul64(uint64_t y, uint64_t x)
>   static uint64_t clmulh64(uint64_t y, uint64_t x)
>   {
>       uint64_t result = 0;
> +
> +    if (HAVE_CLMUL_ACCEL) {
> +        return int128_gethi(clmul_64(y, x));
> +    }
>       for (int j = 63; j >= 1; j--) {
>           if ((y >> j) & 1) {
>               result ^= (x >> (64 - j));


