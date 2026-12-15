Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0355A606A68B
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 09:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X9aDBNcs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TxMPr4Lu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdOcj-0001rC-Os; Tue, 15 Dec 2026 04:15:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdOch-0001lH-Hx
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 04:15:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdOcf-0008EB-Va
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 04:15:03 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF973x42932279
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 09:15:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 WgNccuF5Mva50YDvomxdZPQdvfPD0tN5pvS6p6+2V1A=; b=X9aDBNcscsOiHYbK
 3G68d8wnZW5gj72EcCfKsR/fruRXF9SrQXN/AxoDdxoBABFEVFvaU6J7U4AWErBR
 icpes4Bd0aytRk1TsdEgryTr/m4PfPT/9ywa06hygt8Fo3wC/8AHZ6vk8kOvvmNU
 yhHBRHKDs5v1yYXwDBxIFnxA50Mmwc3TB75FBW4K8GwTeE+iBlUxM/jVUCYCxfn4
 pp6bcqK1ZpwmM4zM5EhTgXF8u+CTkR14xkOVFsLWLlvHnUJ5pMZffYd3HgEc0qhI
 Zdq0zZARgTcqA6cZTyTC6CwIa14j7Lkkv4m/4krrJ57BA+3UBcZRswkVT9ZPdNS7
 8QJ+CA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51a86-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 09:15:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9308eafb465so134693185a.2
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 01:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797326100; x=1797930900; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WgNccuF5Mva50YDvomxdZPQdvfPD0tN5pvS6p6+2V1A=;
 b=TxMPr4LuRbRge2HacGsr3R5wQMEmrSeQuF8Nr5iWc4VyR7f0jmOqo3/0UwgGgo07ii
 J7+g1mw4kWqqMzlDKEO9yegJCBwNOP6XXuJT+yC8B+3czfnNhZ0Hn2flkDEAvv3QFNde
 7NpLHzZCf53Ssa3NzYPa0KvBnuHwgWABQWJYvp768I6s0Er7BX67URO4PETpgtc0t1JJ
 icxzMzxtZSJy/Q3OP+U7BquXhENUuuzc9ycogduSL76zSZ25NqOfEiVfjuvM4w2/WYNM
 MPqwpbvGev4Bg0Wq+JSt5dzGbq5EswhO2iJ/rNPJU9SoSybVd0YJHPnCIPmi9Thjo6Bn
 BJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797326100; x=1797930900;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WgNccuF5Mva50YDvomxdZPQdvfPD0tN5pvS6p6+2V1A=;
 b=vEQ++PuKoyQdNxKeaGJ6T/9L/NUG2jRqN3t7rmbGvlAC5XKgrzHKlPvn+0tZrnzeYn
 gj8kBbDPtD4f6w4KsHT7G1aC9FeqkYHkkv31+HZGzyG0Gn7HgEj3nh3qU/G+Ip+lE5Fi
 cCtGotLGhSxzgaZV4APoAUAPcwhuylbgyXVSJEayn8CTpG8O2sqhgxqh0bjTz/7cHEkN
 WJcXtup3yqjZPuRC3gVfaP9XevS8YsdcXBJ44kmbWq74i28jjAp2uladEXp+bwrTcnrU
 y46LkG0nmdEHaX6Ru6w3LbayYgcLyZtXrQbjpbqoaCmh04aXt7WdGg4Zblo1W9n96wP5
 KWGw==
X-Gm-Message-State: AB4q+uGYJK4VaW4vuKZ/aL84lV/wBiZ/nuTYn0Y609XRgUdUuTi1CnN8
 Y3Yde8R25s1waGP7XxHLv9TqhuC2w//cmxIYyNZ7//1XUzCeXxDqvOk6c9MsEPEojmBR6h17YJY
 Kvv8PwzhW5Bl+9gEtYxYVvPGXGkSe24X/s7HIomlq6CCFQWklChmvaz2Eqg==
X-Gm-Gg: AZFdTZe1iwmVoY1XFtaK149Mo4MOMqEP8b0Y1S8UljIH4ZjCbWwpVOcfn5sF4UfSCLq
 FvPKm/ncwcUNx3Hnr0QoVk9D1RY8plziNocB4bSDzS+pc7z0wiJaUns33W1oKXOIhigO03mYFWA
 IKVDulHOxGxnsw68WjUybfuAbfMrFoaUAqwueT1WX0rRZFnq9vKWusBR1Hr/qNrD1fVvZnC7RUS
 PBgEUtLoDYMZK6b5Hmg5dL74kxJJ1cgw/YDPh8c0USk5KfO9ai6qs4M11VLEB54K0iJiL8uVfVC
 Uy6xbXzoBkLXAOLgUaG1PDZ38eKfHl9XWS4op1QeuIEsUUW5ye5j0S5bH2DXzP9BL6wncGucrvT
 YyWQoNzVDz4IMOXMoa/fnJhZMgfpFw4sFCcupwIBf3u6+y0qDJk8MHNQSfIVmxZcU458xiqWRKH
 lUsN607bRzJ6NVmv6tCbASdKB3pifBVSE0IesdqfGd
X-Received: by 2002:a05:620a:1a25:b0:943:faab:a149 with SMTP id
 af79cd13be357-94b00390b44mr1722900285a.63.1797326100331; 
 Tue, 15 Dec 2026 01:15:00 -0800 (PST)
X-Received: by 2002:a05:620a:1a25:b0:943:faab:a149 with SMTP id
 af79cd13be357-94b00390b44mr1722895185a.63.1797326099793; 
 Tue, 15 Dec 2026 01:14:59 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb302cc9asm72031185a.42.2026.12.15.01.14.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:14:59 -0800 (PST)
Message-ID: <de727466-42fb-42e9-ab69-9fc3dac3244e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 06:14:56 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/6] tests/tcg/riscv64: Check PMA fault metadata with
 VS-stage Bare
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <8b6f5f9f4d80752564c680f882d01998a018253a.1797002765.git.zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <8b6f5f9f4d80752564c680f882d01998a018253a.1797002765.git.zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b210514 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=DLtI0E2tbKcWciL1-_cA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX5M+Cd33QonEU
 l6FkBBmF94+/qR+Gb0w4lh1ttoiffu3B85ymGXf+gP0JWShlRWcQKeAtExuDGfWRCKUQM6oxT3Z
 O+0NG1Rh/n0AGq6p1S56yz6Ga8GvNinjHtshs+8waJDer1jSyMw0m/7lASOhMgyM9wiRmLtIRjF
 MU3o8FAd2N821DJplIPb+zJo6EDU88Wi+WkJFV8N+NhfMe8qbb7McMmpE1JyW7HeMol+k7RzcvW
 Qc9Ea9tT8OYwkN+nhj1e6N5X7FMTRSyMD64XpIHBOz+6mrBdQyT+IqH5NB2KTk9waOhMcMBcSKx
 HROopHYThkP3jIfFSfee2beQL4Z3n4DrtzqQAsgkJAF2RXVsN2OBG4ZinxFxPQCbUSGkQw8Nm9w
 IkENuJb6aYJZc1OvqzrnAorlRHPDuXk+c0u6QepH8zAKDxQHHquZFqRpyj9VAQc13s6UJVwZgQ5
 /cG65osli6tWvHrcBNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXy2R3sAGGzT/+
 2QnvpGf0oTrHUZOmbB+RkIvR2iZD7RBLvhxRJYl9SPjnevpm12lerfwbhnD13mxXPsX/nh4OffY
 ZVH/pq08i9ErBVx9LJYekHjgneiSR0A=
X-Proofpoint-ORIG-GUID: iMh1vaquPqeLAwzV8c4vaQm5mZV7fK7A
X-Proofpoint-GUID: iMh1vaquPqeLAwzV8c4vaQm5mZV7fK7A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
> Reuse the inaccessible G-stage root from the nested PMA tests and set
> VS-stage translation to Bare to exercise the direct G-stage walk.
> 
> Check that the load reports a load access fault, preserves the faulting
> virtual address in mtval, and leaves mtval2 zero. Before the preceding
> fix, mtval2 incorrectly contained the guest physical address shifted
> right by two bits.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> AI-used-for: tests
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/test-gstage-access-fault.S | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/tests/tcg/riscv64/test-gstage-access-fault.S b/tests/tcg/riscv64/test-gstage-access-fault.S
> index e8ebb4b684..28d425808c 100644
> --- a/tests/tcg/riscv64/test-gstage-access-fault.S
> +++ b/tests/tcg/riscv64/test-gstage-access-fault.S
> @@ -209,6 +209,10 @@ _start:
>           TRY_DATA 1, 7, 13
>           TRY_FETCH 1, 14
>   
> +        /* Also check PMA failure during the non-recursive G-stage path. */
> +        csrw vsatp, zero
> +        TRY_DATA 0, 5, 15
> +
>           li t0, 0x8000000000000004
>           csrw vsatp, t0
>           li t0, (0x8000000000000000 | (G_ROOT >> 12))


