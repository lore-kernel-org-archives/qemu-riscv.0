Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38552606A31D
	for <qemu-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 02:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=nuSBu3q9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zAYsbOjm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xcvWq-0006Mu-7L; Sun, 13 Dec 2026 21:11:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xcvWl-0006Ih-2K
 for qemu-riscv@nongnu.org; Sun, 13 Dec 2026 21:10:59 -0500
Received: from fhigh-b8-smtp.messagingengine.com ([202.12.124.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xcvWj-0003dP-EZ
 for qemu-riscv@nongnu.org; Sun, 13 Dec 2026 21:10:58 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 5E1837A02A4
 for <qemu-riscv@nongnu.org>; Sun, 13 Dec 2026 21:10:53 -0500 (EST)
Received: from phl-imap-06 ([10.202.2.83])
 by phl-compute-04.internal (MEProxy); Sun, 13 Dec 2026 21:10:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1797214252;
 x=1797300652; bh=m67QCMGhOCEcuE92u/SQbzteeDjqPNQsNJBP7Mni2kA=; b=
 nuSBu3q9MPHJ0VsXaH1UgjD+pnan05Ii5AXufTvCPvl5PIWNmjeEM1xjjaPnxCfq
 b6TswO35fYhwqpJvmvKtLp4bLCXmitVQ8kV+pg02vYTBSu/EtkmGnisf/FB4CNw1
 Bo1X8skB89+U7+4AFJpmlvyY/LAwrMexbje4jann7tsLeO6AWNrDmMONBc28mw3y
 aculNOAcKG7OM26R8m+71NhBNzhNgy0SX32FJDfXg1ZOeVAiRFnEVNl0DdEuaLOv
 QsSwWGzreqg+y0YdtocvS4UXlYyJuOpbEviltBUduXDXM81h+rYdVgC9h+Kb7s5/
 Uaq5N0gyn+lt627eLnCEug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:content-type
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1797214252; x=1797300652; bh=m
 67QCMGhOCEcuE92u/SQbzteeDjqPNQsNJBP7Mni2kA=; b=zAYsbOjmpwYkMcg6/
 Su+xdcYHFMyK/m3Y0AelMW9FPBXZ0Wkg/R8AnVGNWdQex0/s8lyEOXKbQ72d6N3o
 mTlRn52nqigzxy4m2Xc7pj0pN5U8fVvY+sV5VLtznmOt1odVBWaaJ057NejBGk54
 gq55nq3bkJFKPgLfcqKK2ryh7sqPJE5M0Ge+PKh3/aYr/QGV+lTCwYLtk04aKWuV
 YoDojQ3HyIdCXngKTfudOVqGfyiyP1rvQq9AS/dBqtcMJebPwbOTqXuVIe1IboCs
 I2NEVHpeqeivtmc92wWsgpSV0sF4Uf80CICNQa4L3JhXVHS3hwwVKc4j6c5N/SKB
 kXXWw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797214252; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtcmlzY3ZAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:yjAhzQKNTXwoIBkM7ybWOx8UtGCOXo42CslKdWTooI2Ow9C
 D2J7XFNhMCwNQgey3NvvfFNnAhRmtQZoIeywYA2lhNJ7ewptceCdQTJ1pTZLxtfg
 ZaZdM1hlaPezcmWofrEcurxs0KbuB9nO2R7HOx1fmjir2yhOe4c8PJbQoUDwxZTz
 hWhJ6e5lFWNUv/Fe/9gDookLvEBRGyDw6yHNQWcjwS9RkIrLqnUIVgfYOf2tQ+CF
 icE1D/a6gs+SM1Z2urNIK1yi6TXMTpRHTsYEzdFjZjE75HiYr4o7Xf3s5w/tL3hW
 UqdRZgTtwN7emopFioBKH1oFc9mQrlvV0E4jOAA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=content-transfer-encoding,content-type,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:9w1ZnT26+xDrTqmpTjlyB0teYht+8omkmwo/UNSE5ic=:iQJQKSfz05SO/LLOIhXuyG9aqVzxmG2rNc+QcPtpR7E=;
X-ME-Sender: <xms:K1Afa1LXUtC9-ktqydxZZlTOdQ54hIigWzL3oIEtDKNgW-MTYNQNqA>
 <xme:K1Afa78t4Jd81GeT7TA5sZtpsSLqcK2VXpfuOHQm1nmz49acTYPLt-Dt11LqtFQQ1
 MQCQd-Vq7BONq3l8E3xQxwJDkboMe7Wps29qcLdl4D3xY2SVCFuXc0>
X-ME-Proxy-Cause: dmFkZTGZBD+5BFSz/nh01bdaB1c/DcDZKL9fb1A5ddG30VcZngzcW8e2uVYUr4fRpl0SKd
 E5JNsbCr4DW3Awlpr9D1ncfYSMkiQLp4dr2h/nXrgSC5m7siRwBhlw+yxsfr95UmhUZ+jN
 jO8VzFvbQU1niRrTB3WSZiV2F4t4tcc4yXSZiBf8bOgHlestNw6HxiE+N7Slevvhc+0axw
 XqLdHH+Idu5gDBw94CEEsn4jP5MozOEGn075vTlF4JiJhj4bZ0phRkOlk6Iq+EWjwcO81u
 dYz30asO6ZoIHdcwXz8U06alFuNnDCpeVzHoO6fYVtu8AjSJKcboHoPToJ4rD5PgWyHAjt
 2rzX5zlk+sWXDboVj9Y9W1Tcg/9JKq0xooB69DUnLfPelU/AeqUz5UPCvT58xCf87Wu29S
 dZ5HDD27SiomzsCIXxuYhVVUWsTgi5Em5d+cNaRtS2KblJS6E6x12ZiHJizbolWihuljc7
 /h/gBlWnid0wTmGKtwjIf/2ph/9mvOWpMUOn26iJWdO4Vx1GP0o/8T/5pl+606vY3NH6lA
 wVFnCjIV+VVLTkVT6VJrCtN3/fqrR7RNNqBX6CvEwUH+VN0WHdnslw7tyJb5EO+zwnERAO
 evkdvv9UNhVk4YLwviPtJF4fFXFrFofVKnsDBwrDk8rKBRKJJs1NHRbvBfVA
X-ME-Proxy: <xmx:K1AfayxjsYSQ3yBNXjdOYauA3I8v2ee9w1i6ADRhGBZfmQbQMCPZgA>
 <xmx:K1Afa4UhfsV6BpyseBdE-oQ2Sw5bAJnza10KLaTA9EF6gFg5ovv5lg>
 <xmx:K1Afa0MfSBnF0lLAz8VzPVNgCCYZLcEuAExJQdBD56ahEZl64yIBEw>
 <xmx:K1Afa6B8-Ana16R7G8NXE1BBSiTwKuWY99s14cWTub4beRnkCaKkSw>
 <xmx:LFAfa0M8-Sp603NcG3-FCff8oIuGuN-XfsH8YYhHjqvUcG0fBiI94vY1>
Feedback-ID: ifd214418:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
 id DD55F24000A1; Sun, 13 Dec 2026 21:10:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AWG1NXgBXH4Z
Date: Mon, 14 Dec 2026 12:10:31 +1000
From: Alistair <alistair@alistair23.me>
To: qemu-riscv@nongnu.org, "Alistair Francis" <alistair.francis@wdc.com>,
 "Weiwei Li" <liwei1518@gmail.com>,
 "Liu Zhiwei" <zhiwei_liu@linux.alibaba.com>,
 "Chao Liu" <chao.liu@processmission.com>,
 "Daniel Henrique Barboza" <daniel.barboza@oss.qualcomm.com>,
 "Palmer Dabbelt" <palmer@dabbelt.com>
Message-Id: <ee75735c-8b1d-45dc-9df1-f340adc54726@app.fastmail.com>
In-Reply-To: <aeaf5af7172fd6ff7bdb322dae0702fd651ae77f.camel@alistair23.me>
References: <aeaf5af7172fd6ff7bdb322dae0702fd651ae77f.camel@alistair23.me>
Subject: Re: QEMU RISC-V Community Call
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=202.12.124.159;
 envelope-from=alistair@alistair23.me; helo=fhigh-b8-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, at 2:23 PM, Alistair wrote:
> Hey,
> 
> Just a reminder that the RISC-V community call is on Tuesday.
> 
> Let me know if anyone has anything they want to discuss

Does anyone have anything they want to discuss? So far the agenda is empty

Alistair

> 
> Alistair
> 

