Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33537606A322
	for <qemu-riscv@archiver.kernel.org>; Sat,  5 Dec 2026 10:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CGITXPRJ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZpYuYIq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xZn1W-0001ef-BY; Sat, 05 Dec 2026 05:29:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZn1U-0001eG-TH
 for qemu-riscv@nongnu.org; Sat, 05 Dec 2026 05:29:44 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZn1S-00072G-Qj
 for qemu-riscv@nongnu.org; Sat, 05 Dec 2026 05:29:44 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5960Ln1324815
 for <qemu-riscv@nongnu.org>; Sat, 5 Dec 2026 10:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FCVOfrnG/eF4rSATZMNuU3rF8VzEZcD2JUvTvQeGr/I=; b=CGITXPRJ5UoMzhrw
 ihE5/y0oUbZVRgX/MeShnyNKoRYm7EuG9FZ/H1cFyZP1GOAOisOcV2nCNlpVhkZS
 Z8UuqAV8PAUYKvErFkAgIN4TqrPNE8B7hV6WFHZgmszEGh80bTvdDpPM4N4Y2G7J
 YEFLzopsDOINTiOmTvn1rs7QzxnqptVjJZmrviaWvi4c1TS6HMsjS/HuAYOx1poR
 /lYCgXvrwfETM7xQDwmopbL+GC9bPToZydAMjP88EDEgDP+CAo0q7OwV4zhDCH+u
 AOEkiYYeo6SuqpBQpNqyAr2I8j+JU+sB/6ybKG4iLxfzLT7Ff72fNtT4ck8uk0Aa
 vENd8g==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk50n24-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Sat, 05 Dec 2026 10:29:39 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-139b62317d0so5773129c88.0
 for <qemu-riscv@nongnu.org>; Sat, 05 Dec 2026 02:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796466579; x=1797071379; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FCVOfrnG/eF4rSATZMNuU3rF8VzEZcD2JUvTvQeGr/I=;
 b=bZpYuYIqrv8SfubW4volTFgjHt/p8F4XyTBlxDHMkBJBa+wYVYoqmMHcvhUX/4K6Z/
 JdQUrn+9ohi7Epeq1xNVhjWAOfs3dOV/J+/Wb+fNecSVfFZAMU/HUr41HHabDJJjpqUp
 ZWsbWEc+2+2DWpX72SexepKXXzNjjeeIUTGjPrQnYEnkerA02GnCT/5NqGygyHqlEPWJ
 9bYH+RD3V9ICVwP85PefFolidTVv3sKcXukPgbhJuul0eAA3Th7CoaOo6GWnuoG6wVzY
 OarqaYHXg9H9SuisBgjIstZ90c4zb2tozMD2GH/NzR1aUrd5x4ZQjmoBpXNBFSe2uOCC
 zrDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796466579; x=1797071379;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FCVOfrnG/eF4rSATZMNuU3rF8VzEZcD2JUvTvQeGr/I=;
 b=HOkdHd6DxRGCbBO/eEmf7ag5WPtUOrnSDnrUWEwUM1CgnsYu8gEy3GJGzOY2Bejjbz
 UaJyNlN9bG5HocCmVzK0DxZ0fPBYvG0vHzklpVS5JzoqedRONAqUQoEffF+03oySOVR4
 AsiFJ68k8bW6B/rASJDLyzBC1QFB/9eLKmHgKAFfKirAf4oC0Cci15+WFz/Ip/7kUH5R
 2SCLnjNeDZQ1ASIOEvI8fagfoE/rPLiuoDrlRvxtsDUF0jrL8QLOwSC7F8XeAH+0KzF3
 53rCLM0A+YK6rx8gleuG180O1vxucugsdbYKj4LAwAaIUkmsUkjjb1x6wR3YaGQkrWIj
 gaXg==
X-Gm-Message-State: APuU4Z8fJjB22ebuhJ6vEbxwquDehviRC1dsxiJiouIIGHBzbMIefgmx
 pSy7TmQVAlKsGr0khpGwqPG1n2X93LC2xhbG2kgsRD39n0yzidLGvSe2EDFCa5c7NiqeCrQTWQd
 bC6ek5UVgSPcKPSlzB/Tm52uc9p+dZpxCS3rA3aRQLH8GIqji/+bkRrlzBw==
X-Gm-Gg: AZFdTZf/crisThfPMmacGuxj++W3D85lZxf4gYNqfjgNJavsDzDlupkRoxsEf86u6PA
 73p5axFdFBF6j25+UJcYX72NX8jrc7J7oq1gOFQ5hPw+rWXVAPvQD0T7XBFhZJbp6VWOFZpGTW6
 HtJbhIboUkw1FGfYIgUYL6mWTtz7M6vsPsxJ0k9pky1G/4f+0GYb8dpmzfn/g6y39J6dAyogHCU
 wpPltOVPbZgTCAsXpzTNjX+9aJXiMlhpkdoQZuqO/4jl4JFoYrnKy9+dhxOqmLf1aagiQj09snR
 tp3IP3QvtCak4Pm87G5SNnADmOZjfbJH269EIwtwFa6kj8Tzi2gxNpWPl1Ox9wAtJJ59nTikmIw
 NBu/hyYC7FKaT0SmTe2nqzuO/b9AhHyv9FuK82rNafQb2EMBsq69a+UxEqGgQX9etbmNxw/fG6U
 T1i+pty3g=
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id
 a92af1059eb24-1b5d70f9515mr4372767c88.20.1796466579241; 
 Sat, 05 Dec 2026 02:29:39 -0800 (PST)
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id
 a92af1059eb24-1b5d70f9515mr4372754c88.20.1796466578725; 
 Sat, 05 Dec 2026 02:29:38 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6455949sm15641004c88.9.2026.12.05.02.29.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Dec 2026 02:29:38 -0800 (PST)
Message-ID: <aae34534-1070-44ad-a42d-1e9436cd4320@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 07:29:35 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: tests/tcg/riscv local failures
To: Richard Henderson <richard.henderson@linaro.org>,
 QEMU <qemu-devel@nongnu.org>
Cc: "open list:RISC-V TCG target" <qemu-riscv@nongnu.org>,
 Alistair Francis <alistair.francis@wdc.com>
References: <1840da85-ef99-41b7-9b9e-7bb95339596e@linaro.org>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <1840da85-ef99-41b7-9b9e-7bb95339596e@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0MSBTYWx0ZWRfX5gHmVg1AwGcA
 QA3vVAok3cqvnZT28vhklAAz2Dnbp09OoN4u0G88OfMwDY5y4QzQR6yXqmFJntJEzFjmIv69hfS
 domHx+/EdhAslPSDUbSa8p28ygbziNk=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b13e793 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=3B0B8Kx22IU9yV9tNikA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: Nrogb5AxiPIt2SLGTpkrDJKUoZOnhDN8
X-Proofpoint-ORIG-GUID: Nrogb5AxiPIt2SLGTpkrDJKUoZOnhDN8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0MSBTYWx0ZWRfX0UBXJoogvD6J
 h2Urq9bbOKx+G0sB3IEEEMaz8dRLNlO5XavNd+w/wSU/JLEq3bNMSEJBpUJy8T2GdR7W8U1cIb/
 pymQFPzN875L0H2/gWLYgHQAOwm/JwJNdPZ39uTnIt/X+k6kL9IApj2sqF5sh6DjIZLSirkTQGL
 fzukx++t/Y3bTXbXdqa0BjpCQF1cY9v0S8BI/KUiWqGBBLu1RqvxeltOFJmsF7voSUmb9dVyWtJ
 yihtgnv3yLh8tEU2GTUHGx2LZhUTfReW7vUM3e2e4S13aQEu9xvTgUxqjveniftJu7ajuAHyfqm
 xvYwTijULnER9HDdX0S6A9x2Xj00G71vA+EH7DFjPGr5DzjtCK/wX09NGsqudtQ/5g5uWWK5xdO
 4XnaYC8PKWH8Z0EK8kpy6SEJ4/BFQoaiT0ln9vRlHNrtKaT7udtUJbjjNG1nw2B6/ftrCSuvi2N
 VghdGfXMDGYGP2/mBpg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050041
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard!

On 12/4/2026 10:16 PM, Richard Henderson wrote:
> These are
> 
> https://gitlab.com/qemu-project/qemu/-/work_items/4473
> https://gitlab.com/qemu-project/qemu/-/work_items/4474
> 
> which have not been failing in CI but do fail locally using the host cross-compiler: gcc version 15.2.0 (Ubuntu 15.2.0-16ubuntu1)
> 
>> 2465/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-aes                                               FAIL             0.27s   killed by signal 4 SIGILL
>> 2467/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-fcvtmod                                           FAIL             0.25s   killed by signal 4 SIGILL

I don't see them happening in my env.  Both work with the following cross-gcc:

$ riscv64-linux-gnu-gcc --version
riscv64-linux-gnu-gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0

I checked the files and nothing jumps out as wrong (i.e. opcode changes) that might
justify the SIGILL.

My hypothesis here is that the version difference might explain the behavior.  In a
quick internet search I read that glibc is now targeting RVA23 and the linker might
be enabling stuff by default (e.g. RVV).  If the binary ends up including vector
instructions and the test CPU does not include RVV that explains the SIGILL.  RVV
here is just an example - can be any other RVA23 extension that -cpu rv64 doesn't
have.

Can you try changing the tests cpus to 'max' and see if it solves the problem?  If
that fixes it then if you could change that to '-cpu max' in upstream that would be
great - it's a matter of time until other host CCs will start failing this way.

If that doesn't fix the tests then I'm wrong :) and at that point I suggest disabling
the tests for now.


Cheers,
Daniel


> 
> Any chance we can fix or disable these before release?
> 
> 
> r~


