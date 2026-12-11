Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A14606A31A
	for <qemu-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 20:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnaIjfvV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kF/yoABi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xc6uj-00005e-3L; Fri, 11 Dec 2026 15:08:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6uJ-0008H8-AK
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 15:07:57 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc6uH-0003DU-Gi
 for qemu-riscv@nongnu.org; Fri, 11 Dec 2026 15:07:55 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7pkX2973065
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 20:07:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AIYJg3xyk3eZ3MB6Q8BcOPp3R7gZPAiXhB0LMFGboO0=; b=mnaIjfvVV6+zSgPq
 i66kDtAZ+jzDcWl7sBXQILL/QM5oI53NF9y0Ptxf0snEpuec5rgX+75PaTn+/eCv
 2wC2O+ji9OjSrQmSy1FYy6x20CPPgzeTg8L9j508g2LRS5UivN2lsJ369eti+Z71
 sXF8oEsvOOMATOaoIq8kY1PBEjWFwjLCyeQoOmMjQnaInJQfKYbFh3Nvc2bnNCNw
 p0W2e7VGMcgf2SLRVNi+TOzqvd3ALbP2XoXfWUpQP2l3Heqday6ZYZ18fRiSeL9s
 WDxQ68eKVeatpNznrkvg4ZXlRGxmSqIe3otuVYr42uXmrgCdR+ZGogrCq/ZW98yr
 ZznsmA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf32es-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 20:07:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55e8d663d7aso48568631cf.0
 for <qemu-riscv@nongnu.org>; Fri, 11 Dec 2026 12:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797019649; x=1797624449; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AIYJg3xyk3eZ3MB6Q8BcOPp3R7gZPAiXhB0LMFGboO0=;
 b=kF/yoABiqXuPWxPbfX4CzLFh9SDqLjmoofutzMk7qr6O0YVRjgzMZCbVETBNsF3vcM
 oIzKFqBT8xdSCAoeuPtXmHvnd85qdYQwnsLNQANdPGCxuLWwgZ5Per8+LHjwn0agQxjT
 kr0nsuVi8HZAxRIbWa4bCfMorHV9zFZjbUC9AJD3r1vWhH2Y6PMZM57n4jdGRmBZpeZa
 Gy00lrzsoVSXdz4FYsptr6n0D/GSvagcmunz8PDZo6s82zZ12KuqAXbbmr9QrkCvZWez
 kknqesL8NtnBtf9kOsPm/A4Fv1x166zGjoWaaT8D4wtrjVhf2wg/YbEUL8fVy2rpZb9J
 bQ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797019649; x=1797624449;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AIYJg3xyk3eZ3MB6Q8BcOPp3R7gZPAiXhB0LMFGboO0=;
 b=fwdVDwoYbd3uMZ3QXRdHaE8qOw1OYvzZV5xuSyPOqHPpHfcsgKkwJodd5nrVhl7ofX
 pAF38OAJNtWrJ3E5uFB1C2/5feBNvnbC56z75kBw5ss7fcRyqlKy3+IUFu+L2Bi3VgZE
 M1JH6u+WCL1KDJNsv7jSWoFQSQX1BzukvFPKYVQ+WecNCKXlkuxgbeu1ydVqAZ+iZlJd
 NL6coznxJNj0dGsyVDrvCE87wUSphHJZOkk+cww6xDefJz5VA36QYslIvrPPmBWLnlO1
 YJUTKLS3NwFI6QKa3Q3EST43XtY0ko5L2MymMO7VEYnZ4hOQb6brahEFO5bSZFS5V0U3
 ILkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE0dMpHCCiigMvjRCTEVj9JuaIG4JTuboqLpSydoRmcF7HWtPTAt6Bv91RtT6m6CX1+YTDsLFqjl6I/@nongnu.org
X-Gm-Message-State: APuU4Z+GJSuaAc0jEkGJpbEY2kFJW75Mc2a9bBPWHQMHwN65KpjFIC/2
 6SeFeoGQ1ai40zYod+AG45loEVjEb0ecG0R8YdTjp9SHY0wGxw8xDMyRI0rJEoOUreCWHtTsvJF
 Cn7J1SycqqNQOSb1NkAfIdo7CVn8a64lZ2TPIsuKfY3SCxgsT5kHJtjyAyQ==
X-Gm-Gg: AZFdTZdxmV19br1WNFcLj0CFKfTmh5WaIrqd9WFaFUm++OKbFwNYusOb4uOVaDlRrdx
 p8/e5lVl036S3ELr5tyUROe0VCstO05o7IG9zWvMCa4+N0xIKq2mQJpYlno6Gr9wZbO94pza5Rr
 ze1PqzD/Pg2ZOThKeNi+NeKPaKNtxZnbQwmaX7LTb5tvnr42xLtx9EjIKp1Gib565WZ1eqld/wv
 CJYpSE7LxMJMnxn3QiELKTyWBy3hSigeBDhXVc7Gm/U7ca03kl06wtgWH8p5xzQL2oIJXSfYIf0
 DetkGu6gVou97nrRecrsGf/H3WLqvQ24knhHg1ZHcJnbsysjtISoo0YOiyipqj3JxHFGIxcZNq7
 9IJ8aXsyUSWFcvvrMhVvhj49ZIoBPJR+sLPuddZdemOjzN461+WWXS8AEwkjchCrzzp8q9RtQei
 b/jaFWGDdnUQ==
X-Received: by 2002:ac8:5a0c:0:b0:55c:840:1303 with SMTP id
 d75a77b69052e-55e9908fbbamr69035061cf.14.1797019648619; 
 Fri, 11 Dec 2026 12:07:28 -0800 (PST)
X-Received: by 2002:ac8:5a0c:0:b0:55c:840:1303 with SMTP id
 d75a77b69052e-55e9908fbbamr69034581cf.14.1797019648015; 
 Fri, 11 Dec 2026 12:07:28 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a776d2esm23795951cf.20.2026.12.11.12.07.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:07:27 -0800 (PST)
Message-ID: <97e71c01-b118-4572-83ff-dae027f87757@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:07:23 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/6] docs/system/riscv/virt: Document smp-cache usage
To: Sunil V L <sunilvl@oss.qualcomm.com>, qemu-devel@nongnu.org,
 qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, "Michael S . Tsirkin"
 <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
 <20261203173358.992632-7-sunilvl@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203173358.992632-7-sunilvl@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MCBTYWx0ZWRfX0y2+jtoC8btM
 dsOueOHA5OtY+KvcVeiYhIzEWd6RT6kpiXjV5ieNQ2dd7m0o/o52Ul5VM5mi42VjS3+nqny1J10
 kkdf+MCqQwpvj6UanFefYkw7pfchTXk=
X-Proofpoint-ORIG-GUID: XUhlNDw6WGNWNx4AYzVB1jVsTyobohXj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MCBTYWx0ZWRfXwFik6zAszGwS
 uny7XWibZt3TVLgmqM37OL5P73rwxo9XZGuIjsiGYROGVCNmcupuatyuz0xi+vZYqu+3EX3jW59
 33y0j64dAdbFcJOfq7o2stx4m81eAMsk8nnbgroMUPKkTY6uiVf5LAV/fhyLJCYL2zFa1c1kjVB
 y68fGE/ZBNn+1LdQ81V8QmLO8Nki8+JximPVZ8kl7cy3qiuUyFI0ICezStt3VvAIY4RTeLChoS9
 lAbK47/UtS2Wok9cPuGjPkvRK3jVHdyAbGUBH+YMr7sj3ctLfXyVSZN29RimLfJrAQFgLggUtG8
 QgWk6Jv4JiuVNJrHA+Tss2CvmXiU/G4XPjAkLJj1r8BC+pnKaoiQCbwTTzssvWzm0FCcuDlhQus
 B8Jz2+Nin7TUwrHaM8l1/dAE90poR3vN8VMq1QLeL6ICJEjStmYxcRXfy9PbitFIDWXRDi7zav2
 nwhelCV0gQkZ/vDBVAw==
X-Proofpoint-GUID: XUhlNDw6WGNWNx4AYzVB1jVsTyobohXj
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c5817 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=bONCXCVloaZbIlxZViAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110080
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 2:33 PM, Sunil V L wrote:
> Explain how to configure cache topology on the virt machine.
> 
> Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   docs/system/riscv/virt.rst | 30 ++++++++++++++++++++++++++++++
>   1 file changed, 30 insertions(+)
> 
> diff --git a/docs/system/riscv/virt.rst b/docs/system/riscv/virt.rst
> index 3c87246891a6..18b022524e3c 100644
> --- a/docs/system/riscv/virt.rst
> +++ b/docs/system/riscv/virt.rst
> @@ -257,3 +257,33 @@ Then launch QEMU with some additional arguments to link a TPM device to the back
>   
>   The TPM device can be seen in the memory tree and the generated device
>   tree and should be accessible from the guest software.
> +
> +SMP cache topology
> +------------------
> +
> +The ``virt`` machine accepts ``smp-cache`` properties to describe which CPUs
> +share each cache. Set a cache and its sharing topology using the same index:
> +
> +.. code-block:: text
> +
> +  smp-cache.<index>.cache=<cache>
> +  smp-cache.<index>.topology=<topology>
> +
> +The ``cache`` value can be ``l1d`` (L1 data), ``l1i`` (L1 instruction),
> +``l2`` (unified L2), or ``l3`` (unified L3). The ``topology`` value identifies
> +the CPU topology level whose CPUs share that cache. For ``virt``, use
> +``core``, ``cluster``, or ``socket`` as appropriate to the ``-smp``
> +configuration. Thread level cache topology is not currently accepted.
> +
> +These properties describe cache sharing; they do not set cache size or
> +geometry. The selected CPU model must provide cache descriptors for the
> +cache details to appear in the ACPI PPTT.
> +
> +For example, this configures separate L1 data and instruction caches per
> +core, and a unified L2 cache shared by the cores in each cluster:
> +
> +.. code-block:: bash
> +
> +  $ qemu-system-riscv64 \
> +      -machine virt,acpi=on,smp-cache.0.cache=l1d,smp-cache.0.topology=core,smp-cache.1.cache=l1i,smp-cache.1.topology=core,smp-cache.2.cache=l2,smp-cache.2.topology=cluster \
> +      -smp 8,sockets=1,clusters=2,cores=4


