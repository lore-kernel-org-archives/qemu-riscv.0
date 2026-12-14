Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17395606A31D
	for <qemu-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 17:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TeEhxUZc;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SK5puZFx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xd9sT-00056n-3W; Mon, 14 Dec 2026 12:30:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd9sF-0004yq-Bk
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 12:30:07 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xd9sD-0004A4-7b
 for qemu-riscv@nongnu.org; Mon, 14 Dec 2026 12:30:07 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBDKV1748272
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 17:30:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Bm/JmIbVdPLr3Ht28BNsY28Qcb4fx/10CWj6lb1d+5w=; b=TeEhxUZcrgrjIQqj
 0BzrShZ2Wypm5Fe+MxJ3OSuSe2qm7jroocG+XDSZtX9G2XhGh6hb1Gn+osbdqRD4
 eTco7u3YvLHathMyydTqQlOGxwGCnHE9GNe2QPa/jb2Xw6EYWbFbBIBOd/zE+9a6
 NbEga7MaMatEJNdyKvOXGO4EFyg9coH+UB1ibqZmad+2LXt6ZvmUsUmu37o2YPCa
 nUgyjlzVTL18kkq4cum0nlU4BQLTMRErcfFDq9eYdjvHYOhagLqccJZH8XI/UttH
 CscZ/27WGS5UJxUqo97hCnQ7T+tAokHQxH0fLjjpICEfd3rzD8/V0gZsQ17NdGu4
 Exn3Kw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gsjc7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 17:30:01 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-923b3f67766so42990476d6.0
 for <qemu-riscv@nongnu.org>; Mon, 14 Dec 2026 09:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797269401; x=1797874201; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Bm/JmIbVdPLr3Ht28BNsY28Qcb4fx/10CWj6lb1d+5w=;
 b=SK5puZFxc+dy3JYuXJMvRSVFnA1lSuco/lzbaYlIzh9u/dghsras6WknYIucSrIq+b
 GTvlTyRCfGDXNW9dJ5phMxFR43w2ahoj4kejc6Y4jTNG0oSlqqtvPdGntsOJPq2LTGPu
 USOqQd5ndx2Cw0Gc86HUybkhv/A7LREJ5+AwevyGxAcWVoiAVgvCdIFPH0P34FYo5EmC
 thaGfHzLiDX8buMngK1VwudDo+dckN5GF1VIG+QjJZy9Bjs/zcbFxM81SZiBUDpymGbH
 XEsiYvwPyGi7g/z6TM0KD4EqkLre1NJx7XRuWd8caf+OpPRA8UYe/Ces58r9ydIGKlYl
 4A4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797269401; x=1797874201;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Bm/JmIbVdPLr3Ht28BNsY28Qcb4fx/10CWj6lb1d+5w=;
 b=ZmGSb9Dm/TPMSsbnEKSgVoUyf8yBJYgWiBwur94QhJgE3M3eAgUgtvYb5wAvyFmVxM
 JG9BlDjWkxDvIEmzsdd10XwfdzUheaf6RtJIkjTSlELSIbUFnXvXUsdAUxRmm/vxOEUp
 66+bqlGHpS/jf/XXmEQpi503TMwBC7McFRvXTWtJXmvoh7j7vOKOsE4NTAHVPJW4+4i5
 FjpUPGl3fvLmU9aAlpddhMWTUlIKL7XZP8zpUMDLy0kq0guPQuGTtM4ZVvTyaXdNgyko
 CzISihCnCg204gvIOzCH/9v4klX7Mts0i5iLozn/NzwBZnXrAhbLSodgHj0DD3MrC/JX
 8t7g==
X-Forwarded-Encrypted: i=1;
 AL+hErFBO5sQeIJVKatrzaUY8nHteJ8dSDbFeNnh4OyJJ2TWRMW77xFMsF+i7f47hfAkp1vIqBd6g7XCDEal@nongnu.org
X-Gm-Message-State: APuU4Z/xEaXQVYqTb88n0wHItv13YcYQg5EGCfVQCFEE41NZMDvYM0gU
 xCN4Elsf2gO3eCfk8FAfhoH1QpsXFI+b+lAphqGmSnTz7+oCXamxcPfVnweKhYfa9zjof5ZTkkf
 FtcgVYC45nVgy3/TDngGXVGZFmcx4mQZEYDEY8soNtV/fazFnxCUKi1NupA==
X-Gm-Gg: AZFdTZc22HFGR080tq0k1MFxK83RxlrjwjBwghGjiMct2qwvlVzCKbjN32YbAMnAHIj
 wBY8wuiTP0QPMy+OJUysaZtM9xnCUGGDBdxLPdClUIjgd8RlcBXDdZC+HQXuc0l4htNDRR1UEGL
 +pXQTPPXW19mfVYbnefLqnY2tsqu6OzZL9EQe0GYNR+Mm07aYfBn+A+uSBfiKS+agyJFhf3qlRe
 IzJhBEKLlZKMBfEIEUm1qErJk/hsKYoa1UqLzxWHt9h5Ng8FWXOR6gzrWUGdlE76dGvWENobKR9
 /8CDmgMhqmuaGAWFtMvJrvAeEvxSW3vU7NxCjJLqzeVUlVcrswGJLZtRjcHMH6NuaCDc6weZJG6
 ccVBx1LWsI6i9G8SIPzKJ4IJCZnXpcNQnsqvqrRO5nhVHWuPNijEgJrNuiJA6NS/24Ows6Hfjzy
 qI6YXf7kfqKwnWamW6HTtecao+km+FfOG4aeFNMAgO
X-Received: by 2002:a05:620a:bca:b0:949:7781:6a2a with SMTP id
 af79cd13be357-94b00280c2dmr1370588285a.63.1797269400630; 
 Mon, 14 Dec 2026 09:30:00 -0800 (PST)
X-Received: by 2002:a05:620a:bca:b0:949:7781:6a2a with SMTP id
 af79cd13be357-94b00280c2dmr1370579785a.63.1797269399940; 
 Mon, 14 Dec 2026 09:29:59 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c273227c8sm439371785a.17.2026.12.14.09.29.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 09:29:59 -0800 (PST)
Message-ID: <ef3001f1-5326-489e-8db6-85bdca281999@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:29:56 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: QEMU RISC-V Community Call
To: Alistair <alistair@alistair23.me>, qemu-riscv@nongnu.org,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Palmer Dabbelt <palmer@dabbelt.com>
References: <aeaf5af7172fd6ff7bdb322dae0702fd651ae77f.camel@alistair23.me>
 <ee75735c-8b1d-45dc-9df1-f340adc54726@app.fastmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ee75735c-8b1d-45dc-9df1-f340adc54726@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX86sr92LDedvM
 mfJmlZWCx2Yy+ASTVPyMrZ8964GFamubfvWFse77gtkUJ6b+8mKVcamB8EE7ml8MNL54jXRxhsJ
 Tesi2+e64i6b/GNqKHex1CZaEvyTxYkSGvU66Ue0wW6yg029f+HJIOF/vxlPwZuLrypjq7weOyR
 W6U6v0yGUxqgXa+0Dim5DqTV3+xDIa1+IlzAUHuj2IunIczp4j+EpeWEhkB6cpoS5f73b3wq7dK
 D+8XodcTx8/4+CDGiO8mP7UA10PVL1PQvAOhDxXJrvPC9JXe6YZS9UDYGBJ1XeUUte1RSHeZCQy
 PKHtdwMp31jDpDZNZQkDw+Ttvk3+17opVtdwORZoC73A+JItkElDnYtGEzEYj0H6ET8oEUEH/M8
 n6NMU8xROWptq8WuSbApAwbxE+2qpCRGRPpQGIyraMTDbILKj2zhBCnWzmk/ZwRuHjq3Z0kA1Gy
 difIisb1d/CdVKsGvTQ==
X-Proofpoint-GUID: b5hGvRLnYSTh9OIWFzEXZxZlkj1Je3YW
X-Proofpoint-ORIG-GUID: b5hGvRLnYSTh9OIWFzEXZxZlkj1Je3YW
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b202799 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=rdGMkRCZ6UW9Ays9MHQA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX8JQOxRwKTiCN
 8VPnVSWDtH8opueQOQvizVLgyEjTYMq/3uTruTmHD1aek60sLJfGjbvQzYXPX9j5fcNyEPaUcNQ
 Dr7U8jQ47FI9IrQe6uIOuTdSP4pL32k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140069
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



On 12/13/2026 11:10 PM, Alistair wrote:
> On Thu, 10 Dec 2026, at 2:23 PM, Alistair wrote:
>> Hey,
>>
>> Just a reminder that the RISC-V community call is on Tuesday.
>>
>> Let me know if anyone has anything they want to discuss
> 
> Does anyone have anything they want to discuss? So far the agenda is empty


I would like to discuss whether we need a guideline change w.r.t unit tests
and bug fixes.  This isn't something that we're enforcing (well, at least I'm
not) and I would to hear from you all if we should or not.

By the way, Alistair, didn't you write a patch with changes on how we're supposed
to accept new extensions?  I'm not finding it ...


Daniel

> 
> Alistair
> 
>>
>> Alistair
>>


