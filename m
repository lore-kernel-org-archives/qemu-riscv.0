Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE96A606A31D
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 21:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0zgi/jP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6WuNpqu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xda3r-0003HG-9m; Tue, 15 Dec 2026 16:27:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xda3f-0003Ct-FP
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 16:27:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xda3d-0002eD-C8
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 16:27:39 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGt4G1009494
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 21:27:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=pDGqEfRO7PwUTWaUzUbKkC
 dbrjT6g8/EGNk7tq3oaNU=; b=M0zgi/jPRTJPJB6yspEly/+9MZ0IOQpv9MiPvr
 eRv5/7Q6UYR8DU8LBsKD8nLLILsRbiqi+hXNFL+7qcnFrEYpsuVi4cGrA1f5uqfv
 iarCRsfG9TetuwfR4kzyxcMQU+QnPeAKGqbvHdWZsU5S7t0U2TO3pSHZEP9/8H/e
 uWnkd+3gke6Qp0fYF4Xjcj6NGMPxgy/3gz4rmPIX5HncbdxSvfo2zEgLcGe6EarO
 yggA54uVZC07p3OhT3YpPZNYtGjJhr6vlwCoPG8eMU0g9V6Ycq69ELA8eF/fb+vC
 ZwQv3aNBihb3t0twOoZP3nSS/iV8PkeYRh+UC3U9EYmV+b6g==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8sfss-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 21:27:35 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9a129f08557so722423241.0
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 13:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797370055; x=1797974855; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pDGqEfRO7PwUTWaUzUbKkCdbrjT6g8/EGNk7tq3oaNU=;
 b=b6WuNpquXl4z1LGd49Rv6kzsoK9ZFP5PdEVc/hkhUC0HqcSv4oJre/XDwg0cOprdqC
 376QvQcl0owZLxuyRB8yl4G1AacFfCHKNXQFwHaaDD8V4LMeox8JrNAY3FxCNwrxZsmr
 KclnjGEf4Yj64rsu4DNYc4Yu2E5vGgYHC9mbrA0KDpcQWXEJZqtM1P3Rw3OzIsMCi88C
 8o9WXSUauG6wZKvTqVHwTO110wLGzRoVIagidoqMJgaRuI4U4n+Ju5AFrM7msBST793e
 f06RDmLI/oXaPvjxi0MwVLeENUka2XAM9+Fwabqw/RIL5i75Wnk1ACep4iofiP4d8w2K
 N9aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797370055; x=1797974855;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pDGqEfRO7PwUTWaUzUbKkCdbrjT6g8/EGNk7tq3oaNU=;
 b=rrSjCwPVMT4BR/gL2z5edD5ECd+fn72MDsyxyxsC1+gOexEOBiuCM+jPUnLArE6LhD
 TYp86w9Qm/jDOcumUXamCULqjUd20AxzcJ7+qjkatKhOkMGl76+qLQOa102hKPmlpMfL
 Iuld7rlY2lwk2yN1h9Yvy3E+zL9SwrqBfHNTg2Wg2bc5cYGNsl3Kb9j8123sBO1JPLXq
 qbVIPd+Owyyx2jJaPvGTFEnPJW1h3ZgjzOar1AwfO8jir7/WKSZO8fulvaaxUbY9jZFt
 brtLkaChmvVc6/YvXEq4WyQbVdMJc48j72Q3PjBcqCzw8bp1HwsNDhwFsSjy/fAzBzGA
 EMgw==
X-Forwarded-Encrypted: i=1;
 AL+hErHxXd01ocf3IHJit3rgt9IuZ6A7ZeWudC2AxMvOnjizTCWabtuHe2JUUuqQIs0H5I/JhBMCwYMaRbEe@nongnu.org
X-Gm-Message-State: AB4q+uFya/z49tYNmZBY0jb3I0X8aOiirMOvHNbtDlh+oQuJU53EOrko
 82SQ4j/B75ZKDKZUJCVTcy1I3nu7W+lQ2wCHlntSPUWRemA1dBgvUMx/KP7TBtTktYDzrzqbAlh
 gMEX8HKRXl5AcVv881AAM6x4qpVsJ2KHLm4GxlVoP6zHJqbMglatbUj0sMA==
X-Gm-Gg: AZFdTZfKlmgea7uvejnF4gcvam3PeCjGi5x3TbNEWrFS3HmogOZxM1/eAFlC9r67EvR
 DjGZArFuKF6e9hdvSPTJDaEu18ce0hWjRf6CTM8X6IxuDTlG+OsrdJmQsZKxGpS0NT6irnzY+vS
 MNn4pnolaoCPnsVAXnAnBwO35pB7Rnr6E+Nl2wzcA8VVOQnYP6GUiGRaT4n9SlnPVIy7rOAxpCb
 w/4jzg0VdWxzTBLU4C/8iTdJa++/sqJRcgMPgrcpbu7Y/O8KKzIjQlzgAcVGpgvbQLw4FhfUxKF
 lNN/sjbhcje3o19H8mXZDHoGkOK0aWC7sSLRB1ruwkBQauN18IN0YZDwGyXDpcVDBa1gnPNHMKF
 Ssgsje4VFdmjqovcAUHRIjY8WBqsnVc2WFJCCxrcatWy9VeQlg02dD5Tbr6tDJGgVfzBIk01VLP
 JQFwlnwhRqNWG/T7CmZGVs6kYM
X-Received: by 2002:a05:6102:5348:b0:7db:d7c:d5ec with SMTP id
 ada2fe7eead31-7dbd0330eb9mr535003137.19.1797370055263; 
 Tue, 15 Dec 2026 13:27:35 -0800 (PST)
X-Received: by 2002:a05:6102:5348:b0:7db:d7c:d5ec with SMTP id
 ada2fe7eead31-7dbd0330eb9mr534990137.19.1797370054753; 
 Tue, 15 Dec 2026 13:27:34 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3280b0sm1050966f8f.39.2026.12.15.13.27.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 13:27:34 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PATCH] hw/riscv/virt: Do not disable system IOMMU for sysbus devices
Date: Tue, 15 Dec 2026 22:27:32 +0100
Message-ID: <20261215212732.70369-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b21b0c7 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=yYgB0eJPEKeYqWU5zlkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: RhhiYsMCjNa2xH5WTaCL8mGfO4OuZtSD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX7+PCOABVkps5
 vvH4MguMzQ+jETEwtf2zugMJKTv8yLoUhxrAjPSu28nhfxOuQ27xG/+BqUZ4GLWV+fVd9YKwm2v
 cIfjn8MlqSqX7J4RatMqTYbtaJmJvZo=
X-Proofpoint-ORIG-GUID: RhhiYsMCjNa2xH5WTaCL8mGfO4OuZtSD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfXwOZH68Roavwp
 AEyPNm6OVldary6Q+Fn6XelC6w7w3Nox/nFUf+NkaKLZ64k2inPJ3FwMukofQkY8rQ2qdmHiint
 /7Za10HV9oYG3Tu+V+9DqaEa+0o78uhWCizO4GhNV517y3q2+N3+2m6KsDZToK+fb+p2m1zMwWW
 iqA8v4z2liIH6eYN8ULw7wwNBxWXfHhO4nWfJUp81NRnaUxxRjhDIB5hq4KobmrnBz5yza8YzOZ
 usTPQeH+Zlw2AY6AKwII+3koV6bftu7e1iSjLe8tBYoxhLilCgsQ7UvQoetjr29vCnzSd8DCPMR
 abE/7xKNAnEcoWcXsHGkL6HWkwVlskAwzogVj3QN7dVuYn7lSCQDs8dZ5nDXfCkDSj2iY0HWkhk
 h30blfZrZHrfow4hl0qlh4NHdlG6po831ilUDtDu+CB+nhvnwbThyHZEG0TChlczviSziS1+gqF
 JBnBYMctZ0LvJc+lv4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150085
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding any device from the dynamic sysbus allow list (ramfb,
tpm-tis-device, uefi-vars-sysbus) turns iommu-sys off. This is
a side effect of the list, not intended: none of them uses the
system IOMMU. Only virtio-iommu-pci and riscv-iommu-pci conflict
with it. The sysbus devices are still handled by the machine and
linked to the platform bus.

The IOMMU is created at machine init, but the property is
flipped when the device is plugged, before the FDT is finalized.
The guest is then left with an IOMMU absent from the devicetree.

Reproducer:

  $ qemu-system-riscv64 -display none \
        -M virt,iommu-sys=on,dumpdtb=a.dtb
  $ dtc -I dtb -O dts a.dtb > a.dts
  $ qemu-system-riscv64 -display none -device ramfb \
        -M virt,iommu-sys=on,dumpdtb=b.dtb
  $ dtc -I dtb -O dts b.dtb > b.dts
  $ diff -u a.dts b.dts

Relevant part of the output (context and the random rng-seed
line omitted):

  --- a.dts
  +++ b.dts
  -        iommu@3010000 {
  -            msi-parent = <0x01>;
  -            interrupts = <0x24 0x01 0x25 0x01 0x26 0x01 0x27 0x01>;
  -            interrupt-parent = <0x03>;
  -            reg = <0x00 0x3010000 0x00 0x1000>;
  -            phandle = <0x8000>;
  -            #iommu-cells = <0x01>;
  -            compatible = "riscv,iommu";
  -        };
  -            iommu-map = <0x00 0x8000 0x00 0x10000>;

The iommu node and the PCI host bridge iommu-map are gone :/

Cc: qemu-stable@nongnu.org
Fixes: 2c12de146071 ("hw/riscv/virt: Add IOMMU as platform device if the option is set")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/riscv/virt.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index dceb3ff55e17..c70671d8f967 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -1100,13 +1100,17 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
     MachineClass *mc = MACHINE_GET_CLASS(machine);
     RISCVVirtState *s = RISCV_VIRT_MACHINE(machine);
 
-    if (device_is_dynamic_sysbus(mc, dev) ||
-        object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI) ||
+    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI) ||
         object_dynamic_cast(OBJECT(dev), TYPE_RISCV_IOMMU_PCI)) {
         s->iommu_sys = ON_OFF_AUTO_OFF;
         return HOTPLUG_HANDLER(machine);
     }
 
+    /* The sysbus devices do not conflict with the system IOMMU. */
+    if (device_is_dynamic_sysbus(mc, dev)) {
+        return HOTPLUG_HANDLER(machine);
+    }
+
     return NULL;
 }
 
-- 
2.55.0


