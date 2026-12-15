Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC45606A31F
	for <qemu-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 21:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JJeAo8re;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NWG6PqCq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-riscv-bounces@nongnu.org>)
	id 1xdaXW-0007L0-Iy; Tue, 15 Dec 2026 16:58:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdaXQ-0007Jd-0f
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 16:58:24 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdaXN-0001X7-Ly
 for qemu-riscv@nongnu.org; Tue, 15 Dec 2026 16:58:23 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGgNo1982848
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 21:58:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=ut/1Xwb8Sv1bYF0xF4l/Mn
 GzaY4XuwCqtO0l4Es5TtE=; b=JJeAo8retcBJ4O4HyyBVFhDocS9tBxi5Tun/cB
 q0mPuD3ZZ2snx0u71pa9J4C/hulHQHF/OJ3PFMeqSjf4ct+vTCeDeulvyfTGCkoi
 vi3i92ccvAEq2ZfcBDyhO+WoVu4zH7BKJyejDF7BkolEV44Q0Kff1uZh9rittUbr
 hSoezjuhvOL7VUHoto46QHbzyPt2+zGu5LxyeFm1NjxhEypZ6ZhIs8+WqFTtEIe+
 Wc69IolY+U2BSpuTENTOlMJJF1coNACcjAiFS9ScqcY61NTPyEf5ddEuJJEIrSE2
 5r88n57N+iYCvAg4AFf8UDBJe88OWc7/CbXKAMTc1u/CO4zg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0c2ja-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 21:58:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f3969a2a7so204715585a.2
 for <qemu-riscv@nongnu.org>; Tue, 15 Dec 2026 13:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797371899; x=1797976699; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ut/1Xwb8Sv1bYF0xF4l/MnGzaY4XuwCqtO0l4Es5TtE=;
 b=NWG6PqCqdyBYmyKKuTRKdoukyDLt5i0WrxRAn6uGQ1h3RrHFfFlHeAWF6CCfna7PTU
 u0o4BpQvU+Wa/xR0ZvkDJ5IL7or+E3pXVGcWAYBcH9tNr7GXhVb1watfn9I2Wd2EddLv
 5Lynkim730IQNZM45ZMXVHt5sDXiyTuYSI6A2X07y2bVoZYKeQ55Txg9ImkbR+3O9Wd9
 dPjeexFfdfBziLv+lMeT7Nok+9ySNd+ZetjgCXEoTbag5+ESaEEcsA2AtYbb+uHN2p/a
 zzB6HUbuv46nI6ERiEfOrBAeNdi/gDW6r/mzlnSonyQlJLxAnrmi4dfjaIDBRsd7W2cj
 LNdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797371899; x=1797976699;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ut/1Xwb8Sv1bYF0xF4l/MnGzaY4XuwCqtO0l4Es5TtE=;
 b=NSvXyMlGgVfRDN3PKUxj+LNycvjDfJtpvWG4B+9I47qCnLHWWIAD5Yk/fEtGK2qsoG
 fKPMhUnfTASaVCbh8l5fJJ1GhDTspfynIsGe5UTpwPddjWdswq9HgAXwJ4HDXJ8ZrxcT
 1pWnh+46WKGOYqPKo1+RzqhW5U44JGpVl0W72QL4Hwgna+144h1Y6YK0ZLWSaI4czk2a
 NhckfP0RGMqx7w0h/BnvH0HmmNHCBz92v2afs3Fu3OcHeCUuW5ETB2Ng3BPU1ZH1mWJH
 t/OJt0Ctg4sx1Ten8D30Dg0dHiDFqNbAWDzy5Lf5nXw3/wbf24SM4GcO79WuzLj1Tb3q
 5wyA==
X-Forwarded-Encrypted: i=1;
 AL+hErGH5hXzY2yAogT2GxD3pvtzRsm88HzZaxs30aoJJfPw0/x2zQCkDOA4vcAu4y5ph/g7gU8/5n1CiB87@nongnu.org
X-Gm-Message-State: AB4q+uHbyA5wjNekg5jA4fKHGz+s4ImjmKbF5Bgruh+VFy6pRxsPSB8o
 I5514u41xz9Js9qe36aXVlTGBw2Vxys0SkCKfMtx2OR+tg2CnQEntQuSmRZyXgECup/YZedLPUS
 QHgj29CQfFS9+R5e8QP3LfI8Stg9JAO51xOZa9S+igtH3YKYwdWOIc+vAXg==
X-Gm-Gg: AZFdTZezYw8efvVcvPNtfpRDeniEwrOCuL/DXrr/W2IGMNe03P6ZK/0+HkFJuRShc4I
 giC6sqY2tKym1zAXLxnhxg/xyiun9jfYwGISxIQuVa1r2mNDdF3CC41k8dMhAcUKaZm1zRfGutX
 1oGpk2DVWg9ojppq2w5Pkf6cz71WyAkGKuJo1HTkVdu49sVdyHQFkiGqQ++r7BJxWdAor2Y5967
 GFAq5ZP78OuC3sbcCgHNEhXNF+CXhQdLf/GHNbk0jMNSVUEhxcGKouahOoKnGh5PWpSp6MaubWr
 TLBoV+mQDBwoLI5SvgY3i5/tEhjQFZl62t/y7kP6jY/VmntY+H+Zbx9QbrX7BM27neK56aXfjlX
 NnaSMahE/u2lmExYGS8Yb1vT3Iqjs1e+GSaXiYpVpdROXdUEfJYlOIbeg9a1J2FR/+/3VOQ5yNV
 vfwZyv6uPnugZDgGFCHJbntB3/
X-Received: by 2002:a05:620a:9489:b0:94a:cd76:a468 with SMTP id
 af79cd13be357-94d4563f08fmr76551185a.4.1797371898505; 
 Tue, 15 Dec 2026 13:58:18 -0800 (PST)
X-Received: by 2002:a05:620a:9489:b0:94a:cd76:a468 with SMTP id
 af79cd13be357-94d4563f08fmr76547185a.4.1797371897758; 
 Tue, 15 Dec 2026 13:58:17 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8970ee8bsm105134205e9.1.2026.12.15.13.58.16
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 13:58:17 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, qemu-arm@nongnu.org,
 Markus Armbruster <armbru@redhat.com>, qemu-riscv@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH] hw/display/ramfb: Convert standalone SysBusDevice to plain
 QDev
Date: Tue, 15 Dec 2026 22:58:15 +0100
Message-ID: <20261215215815.74301-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NyBTYWx0ZWRfX9+ntLFwjEPFs
 Pi3H6lcULOcGK1GKKcIpTFy95fhq1vwCb/pHM0h9ns1SWFlJTqZlWDQigTtGRh4brWQ/KFqDXiA
 E63Q/9bHwjpSfRxoKs6L8uA6C+X/s9REXsLgZtbXlh4zGY8UPbZ7r8vCslS7wjdWxdCnMjmGwui
 oHtcxGZnhFzQwVgvLl7LH5mR3OSi+bNlMZu/NHjYPYHzOd2oVsJloEr/Ln/oLLCHh79bLVS3yta
 pY8m+LHZ5jl72ZkdRoCIRAaSFHCTLZkrrIJyqKLG6C87jpRhUtLUX7iR3qYc9CdsxeofRJGk7QF
 jpgQ7Hc0c5TmUArw5gGMozgMLc4DYLKzW5202Mq5jPc7jlmkUV3b1ucqNEkiaGX7u8UULK4W+dV
 e1tk4DXp8vTSP8EsGk4raoyKBqGFlOd6mj5POWJep51ufzEHoQNFbCZVf+ETXUUdS7/Y9oxeAAS
 PNhBSOvWnVVwEyj/XpA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21b7fb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Fmc3s7bnN9SC3RaZt5kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NyBTYWx0ZWRfX3wRsPx5dPpAs
 X915ypIaSZ/jkBXNuQiQA3/LIIo5joXAiaRjizA2QxYWHxvAYs1oXgJF1o6De6HBQCD8M09ISUE
 P1CXupSqMWjIewI74wl2MeiKK5S81n0=
X-Proofpoint-ORIG-GUID: 1-WxNerBgKkf4abdFAlAZXRSWO9emii7
X-Proofpoint-GUID: 1-WxNerBgKkf4abdFAlAZXRSWO9emii7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150087
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ramfb-standalone device has no MMIO region and no IRQ, it
only needs to exist to hold the console. ramfb_setup() does not
use anything from SysBusDevice: it only needs fw_cfg_find() to
return a device with DMA. Derive from plain QDev. The device has
no reset handler, so the reset behaviour is unchanged. Migration
IDs are unchanged.

By no longer sitting on the main system bus, it is not listed in
monitor 'info qtree' but it is still under /machine/peripheral.

Being a sysbus device made it subject to the per-machine dynamic
sysbus allow list. The allow list entries and the placeholder FDT
binding are now dead: remove them, along with the includes they
left unused.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/arm/virt.c                 | 2 --
 hw/core/sysbus-fdt.c          | 2 --
 hw/display/ramfb-standalone.c | 7 +++++--
 hw/i386/microvm.c             | 1 -
 hw/i386/pc_piix.c             | 1 -
 hw/i386/pc_q35.c              | 1 -
 hw/loongarch/virt.c           | 2 --
 hw/riscv/virt.c               | 2 --
 8 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328cd..16bcb8add0f3 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -38,7 +38,6 @@
 #include "hw/arm/boot.h"
 #include "hw/arm/virt.h"
 #include "hw/block/flash.h"
-#include "hw/display/ramfb.h"
 #include "net/net.h"
 #include "system/device_tree.h"
 #include "system/numa.h"
@@ -4176,7 +4175,6 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
      * configuration of the particular instance.
      */
     mc->max_cpus = 512;
-    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_RAMFB_DEVICE);
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_UEFI_VARS_SYSBUS);
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_ARM_SMMUV3);
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_WDT_SBSA);
diff --git a/hw/core/sysbus-fdt.c b/hw/core/sysbus-fdt.c
index 12238570b5e1..ddc02fb5385d 100644
--- a/hw/core/sysbus-fdt.c
+++ b/hw/core/sysbus-fdt.c
@@ -33,7 +33,6 @@
 #include "system/tpm.h"
 #include "hw/arm/smmuv3.h"
 #include "hw/core/platform-bus.h"
-#include "hw/display/ramfb.h"
 #include "hw/uefi/var-service-api.h"
 #include "hw/arm/fdt.h"
 #include "hw/watchdog/sbsa_gwdt.h"
@@ -139,7 +138,6 @@ static const BindingEntry bindings[] = {
 #endif
     /* No generic DT support for smmuv3 dev. Support added for arm virt only */
     TYPE_BINDING(TYPE_ARM_SMMUV3, no_fdt_node),
-    TYPE_BINDING(TYPE_RAMFB_DEVICE, no_fdt_node),
     TYPE_BINDING(TYPE_UEFI_VARS_SYSBUS, add_uefi_vars_node),
     TYPE_BINDING(TYPE_WDT_SBSA, no_fdt_node),
     TYPE_BINDING("", NULL), /* last element */
diff --git a/hw/display/ramfb-standalone.c b/hw/display/ramfb-standalone.c
index 9427009acc8b..c4301f1676bf 100644
--- a/hw/display/ramfb-standalone.c
+++ b/hw/display/ramfb-standalone.c
@@ -3,6 +3,7 @@
 #include "qapi/error.h"
 #include "qemu/module.h"
 #include "hw/core/loader.h"
+#include "hw/core/qdev.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/display/ramfb.h"
 #include "ui/console.h"
@@ -13,7 +14,8 @@ DECLARE_INSTANCE_CHECKER(RAMFBStandaloneState, RAMFB,
                          TYPE_RAMFB_DEVICE)
 
 struct RAMFBStandaloneState {
-    SysBusDevice parent_obj;
+    DeviceState parent_obj;
+
     QemuConsole *con;
     RAMFBState *state;
     bool migrate;
@@ -78,11 +80,12 @@ static void ramfb_class_initfn(ObjectClass *klass, const void *data)
     dc->realize = ramfb_realizefn;
     dc->desc = "ram framebuffer standalone device";
     device_class_set_props(dc, ramfb_properties);
+    dc->hotpluggable = false;
 }
 
 static const TypeInfo ramfb_info = {
     .name          = TYPE_RAMFB_DEVICE,
-    .parent        = TYPE_DYNAMIC_SYS_BUS_DEVICE,
+    .parent        = TYPE_DEVICE,
     .instance_size = sizeof(RAMFBStandaloneState),
     .class_init    = ramfb_class_initfn,
     .secure        = true,
diff --git a/hw/i386/microvm.c b/hw/i386/microvm.c
index 18983a363bdf..6e0accec75aa 100644
--- a/hw/i386/microvm.c
+++ b/hw/i386/microvm.c
@@ -698,7 +698,6 @@ static void microvm_class_init(ObjectClass *oc, const void *data)
         MICROVM_MACHINE_AUTO_KERNEL_CMDLINE,
         "Set off to disable adding virtio-mmio devices to the kernel cmdline");
 
-    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_RAMFB_DEVICE);
 
     compat_props_add(mc->compat_props, microvm_properties,
                      G_N_ELEMENTS(microvm_properties));
diff --git a/hw/i386/pc_piix.c b/hw/i386/pc_piix.c
index 6d04d1c75be7..9e186c5bb602 100644
--- a/hw/i386/pc_piix.c
+++ b/hw/i386/pc_piix.c
@@ -383,7 +383,6 @@ static void pc_i440fx_machine_options(MachineClass *m)
     m->default_nic = "e1000";
     m->no_floppy = !module_object_class_by_name(TYPE_ISA_FDC);
     m->no_parallel = !module_object_class_by_name(TYPE_ISA_PARALLEL);
-    machine_class_allow_dynamic_sysbus_dev(m, TYPE_RAMFB_DEVICE);
     machine_class_allow_dynamic_sysbus_dev(m, TYPE_VMBUS_BRIDGE);
     machine_class_allow_dynamic_sysbus_dev(m, TYPE_UEFI_VARS_X64);
 
diff --git a/hw/i386/pc_q35.c b/hw/i386/pc_q35.c
index e6a6c711f473..f6cb3f7cb80b 100644
--- a/hw/i386/pc_q35.c
+++ b/hw/i386/pc_q35.c
@@ -366,7 +366,6 @@ static void pc_q35_machine_options(MachineClass *m)
     m->no_parallel = !module_object_class_by_name(TYPE_ISA_PARALLEL);
     machine_class_allow_dynamic_sysbus_dev(m, TYPE_AMD_IOMMU_DEVICE);
     machine_class_allow_dynamic_sysbus_dev(m, TYPE_INTEL_IOMMU_DEVICE);
-    machine_class_allow_dynamic_sysbus_dev(m, TYPE_RAMFB_DEVICE);
     machine_class_allow_dynamic_sysbus_dev(m, TYPE_VMBUS_BRIDGE);
     machine_class_allow_dynamic_sysbus_dev(m, TYPE_UEFI_VARS_X64);
     object_class_property_add_bool(oc, "wdat",
diff --git a/hw/loongarch/virt.c b/hw/loongarch/virt.c
index c67dad095ab5..1ae6574383f8 100644
--- a/hw/loongarch/virt.c
+++ b/hw/loongarch/virt.c
@@ -41,7 +41,6 @@
 #include "hw/acpi/generic_event_device.h"
 #include "hw/mem/nvdimm.h"
 #include "hw/core/platform-bus.h"
-#include "hw/display/ramfb.h"
 #include "hw/uefi/var-service-api.h"
 #include "hw/mem/pc-dimm.h"
 #include "system/tpm.h"
@@ -1484,7 +1483,6 @@ static void virt_class_init(ObjectClass *oc, const void *data)
                                    virt_set_dmsi);
     object_class_property_set_description(oc, "dmsi",
                             "Enable direct Message-interrupts Controller.");
-    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_RAMFB_DEVICE);
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_UEFI_VARS_SYSBUS);
 #ifdef CONFIG_TPM
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_TPM_TIS_SYSBUS);
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index c70671d8f967..649b31c1c3ec 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -56,7 +56,6 @@
 #include "system/qtest.h"
 #include "hw/pci/pci.h"
 #include "hw/pci-host/gpex.h"
-#include "hw/display/ramfb.h"
 #include "hw/acpi/aml-build.h"
 #include "qapi/qapi-type-infos-common.h"
 #include "hw/virtio/virtio-iommu.h"
@@ -1162,7 +1161,6 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
 
     hc->plug = virt_machine_device_plug_cb;
 
-    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_RAMFB_DEVICE);
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_UEFI_VARS_SYSBUS);
 #ifdef CONFIG_TPM
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_TPM_TIS_SYSBUS);
-- 
2.55.0


