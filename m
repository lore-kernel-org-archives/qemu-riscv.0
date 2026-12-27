Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B03606A32A
	for <qemu-riscv@archiver.kernel.org>; Sun, 27 Dec 2026 21:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pilus.me.uk header.i=@pilus.me.uk header.a=rsa-sha256 header.s=google header.b=b6I+/1oA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xhwEf-000128-EQ; Sun, 27 Dec 2026 16:57:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <slav@pilus.me.uk>) id 1xhvFO-0000Jb-5f
 for qemu-riscv@nongnu.org; Sun, 27 Dec 2026 15:53:42 -0500
Received: from mail-oa1-x35.google.com ([2001:4860:4864:20::35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <slav@pilus.me.uk>) id 1xhvFL-0006r6-Gy
 for qemu-riscv@nongnu.org; Sun, 27 Dec 2026 15:53:41 -0500
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-527dbe3ac21so890119fac.0
 for <qemu-riscv@nongnu.org>; Sun, 27 Dec 2026 12:53:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798404817; cv=none;
 d=google.com; s=arc-20260327;
 b=baf08cru7KzUi+0m0axmgus3idGlhbPZXb9MOyWn4DML3SjpQ2T/8g8oLN71DKC/yH
 75Wt5IuWeqSnh5Yuoz0EUsrjgc4MaO7B6Ry5Q8e8im3/d3pKopPe5lIhQjSJNLuyXlt7
 oJdK6foe+aYgb48rDvocdVZWHP6C6yN1lNqyCiOObOWTPnIb7X0FUr51k4psXk1i3uD2
 aSNss0x0G9spAcIHLCV7D1gQcvhFMsbOh2QbJESxmfLy6ZWDjl/FjKrPikGpHJ12bFOs
 FspGqnlQd9iJkWpRBiN9YgKqlYJ5gaAYmRCgHj11n6zXDWD4f3xSmLRcam7+/sJN1/W2
 +bIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Z0Ad4uDQb+50+KFlsPuvbySN2RQKNimhUzw7+yF8FPQ=;
 fh=pYSO5oK6Q+KPN9oS9aGApimDc3gG7ldlc5rGQ+gsqDc=;
 b=rIwnnQeHhUoXubMdKQpXRlaxYI6yZ+7kTj2dDFNkvRcm3R2RH3syrwqrA13KdWCd+D
 iVMo55QlzbvF9ZVhge8bTBnYzpVhkJUD+0ztDZrm/ijvr14iNkcQN1FbLXMJ1sKTzGNg
 CCpNQ4PGmijXeYKbXshGk6qzRThrb0vVwqydfDr9j1MNzCoX10tdYALUoaf8b7SzALOI
 w3HC4ijrnOpqpE++N+QDCw8WqHlFmfGZRkGUc3vMcbPldmRGsG9qjWKK+Gy50NJZ3pGJ
 PbHswhko7IFwvMUeKwUyS7ZmshfZuAQF+qjGojqPAzPsCkFTphwZw/aByLB89MuV9a+W
 YhfQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pilus.me.uk; s=google; t=1798404817; x=1799009617; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z0Ad4uDQb+50+KFlsPuvbySN2RQKNimhUzw7+yF8FPQ=;
 b=b6I+/1oAykY7edKyI537qZbHtP+UBjD0SY+IRpQxp4zaL8i2XWDpKZ4HBxayrsxzpg
 xr1ydjDqRVsycM0Z2C5/ICMSR/UO+k54IEzwNCpqqTD1zn3HctYGRUAjrBmc3o9QOQPh
 qAnKNpPVd7DAl95D515QK8B1Jg6qYpPOczSEzmLTG+7MtaRq2QknKe5WC8i5MZThxW4W
 3XkiZph3kCigavouaDacAjWBN79ucFJvNPOdfemccSGTKOWLXm/1v6l99yDuDMYyZW6y
 EBDfgOS79nqEvYf08/2RSx4NKQrBSU7E9yuTV8oMqeeGL/snNGs8KTd2Si0BiX3fTn3C
 g8kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798404817; x=1799009617;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Z0Ad4uDQb+50+KFlsPuvbySN2RQKNimhUzw7+yF8FPQ=;
 b=BnX+ar62xWgMODOTSSrxBE3hzTkyvFY6M29Xs6JyNpWyxkA7VlMjhwK5TabFHaThI7
 VcQt7QleIs8MrQDCVvFKSBulOHE0HIbs/2gBZsAant62HjXgWS6ENl2LM/UsmXFLajAv
 wlYwMPSI/0zMJLFnjIGwCSD8J+sFh0spTR/vITx+4+ZPkl5954ZeKPhC7om4bXqeNrzJ
 Q6W1rZZPodS4jq72WknD1Uaqm6g5cuxMCUKLv1/gGv5C5nnnHKDD4YMw5wqEvEAy9DYJ
 UOKJAxAMkvZXrtj99YF9AcyxUHud+Iq6uMM0S4PziAxg37CV92WnPmmR568ZKYxAErzu
 /70A==
X-Forwarded-Encrypted: i=1;
 AL+hErEU1AmPOgCvN0Yhov/TjPw5FMFkjJ4mkAiuSAgFVWaEbRhP8cuTAUv0ejVs2dumlNr/V/h5KmHIhzMa@nongnu.org
X-Gm-Message-State: AB4q+uFCuK5xdnP+dHMGtp9DK6G3JP52LF8OgcJQQbVhUT7E5tF2tkjf
 HxuQsbzVEJ8SXE1ujDX2TjIo1ZEViA1i0BMuYmN2Nq7GDuO9FzYOROeRZQtRWb9XPXU7pDCk3ii
 EZ1xdulW+GwQj9GT0cooEFZZPFh8LlJvW92ta08r32w==
X-Gm-Gg: AZFdTZfoM6+bTUkOzA4Xl9EughXL1fFx8WGwaRMzayrQu9GFb/wjBpDNRvAnDFF2v2g
 mIIfbXX1q/q75AW/TXRsOwGIGbAg0vBLKeHc/Q6G3JrdeZMQJ0kumhe9ACbEd6D9wVBQbtqdLAx
 2RHSl+UsubLuRy7C374oBqGOzJg5AVrEHyUkeuykAC0CDfbYtCQVeMAaOElau9LXDA4vzrTy+ZW
 HvIJxc1W6HJlaq7HznCNsv6rW8KkO6PQVBObDJ+pdufQxNP6uNUWB4OJ9jl12JmsBH79GXbbQly
 5LTbAajFfug7gC0hR/jAdD2aX6pBahkdAhWxHfpbJPQUkCtv0lcf6wO8oVE5i4esIbQ8WdOtqfF
 WhYc5vx6YzEv1Vzkc5Y8yojeCGwh6TgYbDwRAIEC5SZJz4jz5LHDhYuS8rdij/m1oECgyucsZ/F
 JeccM2MoJtzsHo1gYjwKBk8mSa0Ib7SG8u1YW1/wf/TR0=
X-Received: by 2002:a05:6808:1384:b0:587:3c88:6deb with SMTP id
 5614622812f47-589a3a8b3camr15908093b6e.63.1798404817359; Sun, 27 Dec 2026
 12:53:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: slav pilus <slav@pilus.me.uk>
Date: Sun, 27 Dec 2026 20:53:26 +0000
X-Gm-Features: Aa3M54qNMRh276qSEUFAgl2-9UbVkz4jbAUdB0srusgIOZ5w5FKmsXhTso5Gkfc
Message-ID: <CANmFG9sKp6z5s8a3o8OM0RMESQ2mY8JZi-KpkObriC=Hsa9GdQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] target/riscv: Fix icount trigger exception PC
To: himanshu.chauhan@oss.qualcomm.com
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, palmer@dabbelt.com, 
 alistair.francis@wdc.com, liwei1518@gmail.com, 
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com, 
 chao.liu@processmission.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:4860:4864:20::35;
 envelope-from=slav@pilus.me.uk; helo=mail-oa1-x35.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 27 Dec 2026 16:56:58 -0500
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 20:51:50 +0530, Himanshu Chauhan wrote:
> + riscv_itrigger_update_priv(env);

Hi Himanshu,

With this series applied to master (90f510207e), QEMU segfaults here if the
CPU has debug=off and sdtrig is not enabled, for example -cpu rv64,debug=off.
It happens at the first MRET to U-mode.

riscv_trigger_realize() is not called in that configuration, so env->tdata1
is NULL. env->num_triggers is still 2, the property default, so
riscv_itrigger_enabled() reads env->tdata1[0].

The bug itself is older than this series. Master has it since d55ea4cb4e
("target/riscv: add 'num-triggers' debug property"), but only with -icount,
because the call is conditional there. Now that the call is unconditional,
it also crashes without -icount.

Keeping num_triggers at 0 when the arrays are not allocated should fix both
cases. num-triggers=0 on the command line avoids the crash today.

I filed the details and a reproducer that needs no guest image here:
https://www.google.com/url?q=https://gitlab.com/qemu-project/qemu/-/work_items/5286&source=gmail&ust=1798491002014000&sa=E

I used an AI assistant to find the cause and write the reproducer, and I ran
the reproducer myself, with and without this series.

Thanks,
Slav

