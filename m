Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC363606A32F
	for <qemu-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 00:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCvpbYLY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xf5AY-0008Bm-2L; Sat, 19 Dec 2026 19:52:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xf5AR-0008B2-Hj
 for qemu-riscv@nongnu.org; Sat, 19 Dec 2026 19:52:51 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xf5AP-0002pr-S2
 for qemu-riscv@nongnu.org; Sat, 19 Dec 2026 19:52:51 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-681d486e02cso902141d50.0
 for <qemu-riscv@nongnu.org>; Sat, 19 Dec 2026 16:52:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797727968; cv=none;
 d=google.com; s=arc-20260327;
 b=AV5dE3FvzmHqefFyarx9NjsQg0Sg4/nDIfOxg77DU8j6VY3+QizoYaN1r0WCmM010M
 6PaJBbEpQCDnC5oVGXycE5P+p9sQS49cQYHa25Gg/D/YhRo63RrU/53B2Om+ADsa6f5p
 NBLJYs3VsjkGbheAbvNQnTgNPT9+LOU8jzD2M1l7ik7jkJsnSUmsNoruI01Szy9AiVOc
 9g6HXF5MWVrKGsfMqWGLZxvOr126j/LI+wQyj0RowPxJbfz/pf3uLH14Y4nIZ3q4a2AV
 YtfpE46n3gxksPU+DZ405r/ShC5KN+wx4Z5G+YiDvc8yctIIcLkutrVatDC0nlh9P4cU
 v6mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=BCmr6DPw/ruBE83VZJTwPFHqLOmrugVbENWc6U0LnKg=;
 fh=WfZK5ihPYEMyJBuFFXixA4hlLe6ftAbAmgflgjQKK3I=;
 b=L9vnEVT7fkpwr7ao7nTZqWIDjq4hk/zHPBN1rqOcZ4tRk6xJEedCtEYsdTu8OHaza9
 C22xKA8NPJmqU08kHVnz6juDIRkMP+MnP9hAx/kFVT1lKI40obuP85sKaIoXee30Ss2s
 8qVHF7QELGqXa6RCR/AjVsLNUj8ORkSUyMGvGd/ga/gSgH/G4EYIaLxB3liPURqqzm+c
 TQ5ZZYsQhM/5O/XNP4RG1OC0TTB09BLV4oh6N4rrJTafz3VaTL9RCwSvm0kNw6VfP2yn
 Zfknq92CbUdQ62kN72mSsaFrY5Vr9+BwTHa1XbE6OK9RpTarBp1REluftLAyjyy1YeBw
 3gfg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797727968; x=1798332768; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BCmr6DPw/ruBE83VZJTwPFHqLOmrugVbENWc6U0LnKg=;
 b=mCvpbYLYIf0FAlXbPLt36Ds74ZeXTfzw3qu2E4wNFq89svT0k6vuDUT+cMywQvqyRp
 N+Prkc/pbacd6VHx0bSd/iLvg56gBx3MABFvaksBsTV5J66tlglxELeCGDznTMZUA4yq
 Pv8gloilSCYIWXVCkdWEDlG4ecybjZnfLXs/4seEck+uKVOJk4Uyj4PuHb16NjJO5n/z
 Rbw0XqHbr2WP5lzuSjF26ZhUIdO1Lf9bLB/o6REyq4uhQtOY5LLxV32ZLy0Nyho765Zm
 zjxYOk+iuN3wfgvY14V0qbrqVEtXqxWcHutDZKWOcHZ/VFndEPMgBxK9sJQr01Tf+nTv
 TKJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797727968; x=1798332768;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BCmr6DPw/ruBE83VZJTwPFHqLOmrugVbENWc6U0LnKg=;
 b=0hcnyE9JrvsszUQWvXLIDf3krAZ1kFMFSHSNRS0WH8HO1ecniNOKxZBT03Avm+WCsZ
 uDqvO3+g/tqUUj4p8Hrp2j780ma+qLAQzChaYtm48rRi1chrTGsdIydYfNGhp4TKHpfC
 EBEfg03mg+3ZBIHDYjqWBzqVd+vIbcQTmRE8RIShlaI6iM2q4Kb776MSRLwQ4OmHrg2h
 KevWQ0Q7X/GuShL34HToXT7gogl2c0+LvNYQWV3ASMQCFsQWZyEZ68zBRk3dwSJh2dVR
 BpIjo0sp5Vbj9sQXlto45KC+Wi524K9dG4kVPYTfd7LKt++1ph+MWyMg/ye9O4ZG7n5i
 411w==
X-Forwarded-Encrypted: i=1;
 AL+hErEkH4a93FMEztgKRF0aiqQV6uK9hBEDF36kQQXfKmkF39eB9Dosx4daaOQZLapeOtxDicbnF8YY8XEl@nongnu.org
X-Gm-Message-State: AB4q+uGiFo9R/0s8tA2q1z/txu33qhwH6ywRIbmDO5AqD/sikhV1vpm4
 VUHb/8W2UgCRKP0mZH16k3NIMBoLyW9MXNxg5DLaxfugnzRgZhYVwF0Qtcpt2cPQ91P2JLsDwHQ
 WruRuINRKQlq3tZ1dubtp1qAQXQX3cFI=
X-Gm-Gg: AZFdTZcKR5KJ3uzaLevZQTnn5dXKsQQ3+R9dBuXWfWeaqMazoNI8S+bxCHwcFdvT4rU
 8/9WrmbvHQrlv8NSEDJJ7lyOBERGEIutnBLbBE1Nmt9qCqlTGHT6SzCmP/zXIupalYBRKASuh6o
 ZWegs6lZqjAsRuhEmc9LqUhznW0ELKYAisXPoy7crLWBLGjacQLBU0NodzKu4TQWyL5cVds+GhR
 YDGzjGxGVLMyihNMtXCAHt+PATWEzADcCAi7dabLuV9IjIeQnlinsmiVmNdmhBeLyHsomCc0I8v
 ubldAQUx1qUjMZeg76bNyrZACLW/scOjUMI4pDB7XozXzkZSULK3W6SL7rPtLsMiAsT8CCI2wR4
 IRCw3JbWW/pIxHkhijbrFClK25yuhfWWiegtK8KkQleH2Qatgjwyq6XdNnOc=
X-Received: by 2002:a05:690e:1202:b0:67c:11c9:2d10 with SMTP id
 956f58d0204a3-681d9e7003emr1189781d50.89.1797727967726; Sat, 19 Dec 2026
 16:52:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260831-t_v4_spi_patch-v4-0-370d416f26b5@gmail.com>
 <40f4821e64b7a9791eea8e0e394ad837817b7a52.camel@alistair23.me>
In-Reply-To: <40f4821e64b7a9791eea8e0e394ad837817b7a52.camel@alistair23.me>
From: Kangjie Huang <flamboyant.h.01@gmail.com>
Date: Sun, 20 Dec 2026 08:52:38 +0800
X-Gm-Features: Aa3M54rd1JW5syxPYEJGDe6dBZbEVTGf3jqYeEXDVEppsRLVZdsUP18SF0kT0R0
Message-ID: <CAAW0U4bZPfXSdxL5RW=pC8XmLgMPnyz3nNM=32WtufCVY1t4YA@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] hw/riscv: Add K230 DWC SSI Standard PIO support
To: Alistair <alistair@alistair23.me>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Portia Stephens <portias@oss.tenstorrent.com>, Bin Meng <bmeng.cn@gmail.com>, 
 Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Henrik Grimler <henrik.grimler@axis.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=flamboyant.h.01@gmail.com; helo=mail-yx1-xb12c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi
Alistair <alistair@alistair23.me> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=97=
=A5=E5=91=A8=E4=BA=8C 11:54=E5=86=99=E9=81=93=EF=BC=9A
>
> Thanks!
>
> Applied to riscv-to-apply.next
>
> Alistair
>
> > ---
> > base-commit: 562bae590f194fb590beb5c65da44fc35ab9f64a
> > change-id: 20260831-t_v4_spi_patch-d674c144222e
> >
> > Best regards,
Thanks all=EF=BC=81

