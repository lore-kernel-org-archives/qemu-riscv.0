Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF3B606A32F
	for <qemu-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 00:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fqwyjd+/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xf5Dt-0000PY-8H; Sat, 19 Dec 2026 19:56:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xf5Dc-0000Os-72
 for qemu-riscv@nongnu.org; Sat, 19 Dec 2026 19:56:09 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <flamboyant.h.01@gmail.com>)
 id 1xf5Da-0003mH-2d
 for qemu-riscv@nongnu.org; Sat, 19 Dec 2026 19:56:07 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-680b9ae988fso3022893d50.2
 for <qemu-riscv@nongnu.org>; Sat, 19 Dec 2026 16:56:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797728164; cv=none;
 d=google.com; s=arc-20260327;
 b=sUBWnx2VnK3LfbacXnujhyi3tJmcrOJBb2qC/Mz/KcG62f5gDPjDWSbxWDeY4YOUH4
 lzZ8q+YTgMIqk31qBdDVmKSl1VVP1IlliXbra5qyfuMvn1Vxpq6z491mgtmr4K5ldWpz
 cSJ1UckfLq2LwtTSl13/uKoXwiATGtUI3zHdtN+YSSFV7N+zOZZG3JZAJeZeHVSBw6wP
 6CmbVILnGYCcg2WrtzYeFxqAXsVf+aqvaf9ocvJIAYSkCDqR9zRL2st/skm2CzM7s0Ov
 Aew10rNpO6hjWN9qQ/GnjNo1SWPi8Pq57+PBuYKw2sJhgIw2oE6BfZ4DRDrWk4oFzbVn
 /x9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1MxZjCSEHqpW0INfSMq/ps/OR2ugjiZXLI6ceDIugZI=;
 fh=vL98ejsFwTrHkbO+dfyt8V0LVZk3q0iEfFsmuqcfKbY=;
 b=p/7i9fkV2tQLuRJRvc4r6fyCzSQmGG52gj9ALp8YNfGKblJDrS+AhxaP8fNLhEjrc0
 3pw/QMe4rblf+K6X11RfOGgYmSNc8+qZzJZXzQoVaPGUoM2Itn0uf+YuflHOba+KKCyH
 NiM3uZGo+A2e+W2614YANiuW8LLoleSiHIqv5lFAN8xitRcmN3+BsYu0vYK0MgB2ncnp
 YWEH6ZQjJgYyx5hM55IikWfTpJ+EdS/0+5K2D2aJ9bhT81LPRA7Gn7GWvzKvZnRkCVLd
 HdDvUPkIeWubCC3k7sRg5BoJqkEYUOqNuJ9TvnUbsJDrBw+qFxCaaxsCIYfB+X5uAKsz
 00sg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797728164; x=1798332964; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1MxZjCSEHqpW0INfSMq/ps/OR2ugjiZXLI6ceDIugZI=;
 b=Fqwyjd+/7Q4pVbcamiIrC/wcBID9QjnWBpsWR7maJO/sTPCUidYT/lEuZT365LosQw
 RJCkKjxmQdSMFNeo0zRuxA0blAMRdAAL+xAuLwF2WNdoOlRtnNyCWtc5LCQsAwmhgo7U
 a5O/P2OPpKUo2ckueoC/Jv3M6dwkRQMBnxFtt6VGmU31IQfEP7ojhONhnvN3oSOjwsa+
 ZEa3P+c7Z9tHr+Rzc/nsAk40P6WQgIpmltLUV0e03NME/OfiQaVAGax3vhM+LSzv4ABV
 dkbP3VyRSuv5dQVViWB89PPtI9WgrqeX8aQbmRWW2XWwdSdXsLzpimoG/jjC/KWkaL78
 2y7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797728164; x=1798332964;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1MxZjCSEHqpW0INfSMq/ps/OR2ugjiZXLI6ceDIugZI=;
 b=iQqqmfwoDy+i/Xfz2wTnjN1JMFR3n4KzXtZZnZQTsyZG1Cj9QdRCLUWyvs7ESxReOC
 laoOz3Trmoch2dDztEh3hN6b36IzsMSVNNdNdR36gl01u4vMTaFTSWb19+YLj2vyFWSe
 yP6s5b14n7ozlW32fXU/PPk+v5+uE2f8NjHtk8RmXbkYvR/BLA4nzLwWFl+CHziDanam
 JNkpXwTELSKrK10ilvNqvoxwWEYDH6RFfzPVbWZozIv+SdswxOTPg/d1tQrBAAfs6uMw
 cnsawO6gdQMkJySP2OfmDdB9FcQM7ZpOtLdKY+FvJX6oUKLCV6CXi+WMQK1NUFQE6TMW
 LDzw==
X-Forwarded-Encrypted: i=1;
 AL+hErEfDfIHvjBX/pfdrhh/5wCPVx9dAK90Dxz7YYWBPjpz0F49yUUnwcwpcEvs7dPtNd3/VM/N671nFItZ@nongnu.org
X-Gm-Message-State: AB4q+uEufDMAMvI9tT4xUjaMxTM1+gA5rsNqTtV0hHtfChOXSfbbYU4T
 yZs9uC8Enqu/ZlwlA6SEuricacNp7xqJIMpVgKBy/3VdfIYyPHvmweALuHz1GRRYP6xyi6Gb8cC
 +jdsIW2MnsPP6fgCTPCMsrEgd515AmX/mWKYGhp67s9i+
X-Gm-Gg: AZFdTZev142KlbA6g5bdGWj/zZ3UCNrYTzvX6xwRJN3tehTLinH9CpM18bG4ZhqOT3V
 jaOph9d108klhHZ20tRw8uoXYBhs39/OvIBtbNxIff38K4tLMLEqH/LjE/s2giKansVx+/wdUnp
 fawFJA39gFsGLAqiGIkc292xSpkivqy9l5sFFLjG/mwJrnv435v1HbjdQtMrwJcybm9mrV0UE1v
 Vq0aOiwySwTj3ssteCpddAFt/9pILvRulGnZz5ft633qINohqDDphBDUGwWGaT57/kAKmBCYli1
 BI98U4f6gqO9PbLAYaGFKHMjPxdDP2FSHIus/ZL4KytUnlJtlBpZOeNniMXOu9JBhyPF+/46+H/
 5wPyd13VZAnGFIyl42a4IzLpE/rSgLrsvc2/VWJid1RXCEp34ff89gisWD4U=
X-Received: by 2002:a05:690e:4887:10b0:67d:e9c9:8dea with SMTP id
 956f58d0204a3-681d9f4bf4cmr566711d50.66.1797728163840; Sat, 19 Dec 2026
 16:56:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260813135717.2758-1-flamboyant.h.01@gmail.com>
 <179734110350.5774.10025846426628062837.b4-review@b4>
In-Reply-To: <179734110350.5774.10025846426628062837.b4-review@b4>
From: Kangjie Huang <flamboyant.h.01@gmail.com>
Date: Sun, 20 Dec 2026 08:55:55 +0800
X-Gm-Features: Aa3M54rQy04qY1TqNjYocDc4a2ljkZap-JJlb0qLibAfFKrObK0-xThnGHR4JPQ
Message-ID: <CAAW0U4YbCKNs-PYtBjy8xfU3JRWyAaWhsefS=QMc-FNRd-p8jg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] hw/riscv/k230: add IOMUX register block model
To: Junze Cao <caojunze424@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, 
 Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Junze Cao <caojunze424@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=97=
=A5=E5=91=A8=E4=BA=8C 21:25=E5=86=99=E9=81=93=EF=BC=9A
>
>
> Hi Kangjie,
>
> Gentle ping on this series -- it looks like there hasn't been a v4 since
> the v3 review back in August. Are you still planning to follow up on
> this series?
>
> If you are busy or no longer have time for it, would you mind if I pick
> it up, rebase it onto current master, address the remaining review
> comments, and send a v4 (keeping your authorship and Signed-off-by)?
>
> Thanks,
> Junze
>
> --
> Junze Cao <caojunze424@gmail.com>
Hi Junze,
Thanks, I will follow up on this.

Best regards,
Kangjie

