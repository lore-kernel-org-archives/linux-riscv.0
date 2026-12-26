Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700FA606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 15:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CUQewmAy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=L5TcWefX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zLdKEWCTayVK++yFkHvPCKfv1KvJKJrXsesa/S1PL54=; b=CUQewmAytWdFz0wvGq5LCU5tUb
	HoweeRpXwDIwhPnqMDU2G/bvm16YalMUlVVbB6jL91u5pujeM9iBOh1O4Be3N0NuFNanTdEhqHljl
	N72kUeIDmUkvDy85E2v0LQ6bRsyf2k1fVyoRuKwfI8RFN5kdOD5R1wPS8kX7LZFd2p8S37xkOwStn
	hgGoDwmT79eqcLtb0cC6KxoCRHoiFHMOJpkPNZAWe7HYD7qQV0X9yR2lvig0Q7JC+LtYHrS6hA06k
	rt7dKsA5w53dKwsaCjsfXYGdleRCwupcQQCwOau18pa/mXdPZ89qsPavzVIoVxELry1nUrUJMPoUY
	/nK/qzpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTKZ-0000000HXHD-2Rx9;
	Sat, 26 Dec 2026 15:05:11 +0000
Received: from out203-205-221-231.mail.qq.com ([203.205.221.231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTKW-0000000HXG3-1muS
	for linux-riscv@lists.infradead.org;
	Sat, 26 Dec 2026 15:05:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798297506; bh=2pFOIZxDxCoDcKjsAd8dyeuXvDh0dDmjrfbs2rtGZEg=;
	h=From:To:Cc:Subject:Date;
	b=L5TcWefXrH5ucrqDmR2FiKkHKbZu/ltYXQ8YJ+ACv1BZlFy081pXAiMhQ184PKJT3
	 gKmIp6SwS7DrdwJXiUeEyjyE/J+/TKuol1In94/ymnkNLFxW0DEzFtKYyRnDvfDmOF
	 r5GkYez7C7f/iqKK0kiSfSZKYN1rTvHXdiPDMm3k=
Received: from [127.0.0.1] ([240e:604:792:356a:b81a:ac08:e16e:2244])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 144000B5; Sat, 26 Dec 2026 23:05:04 +0800
X-QQ-mid: xmsmtpt1798297504tmp9gmfju
Message-ID: <tencent_6DDC749BBDC76F1FF2560EBA86B5CF955008@qq.com>
X-QQ-XMAILINFO: Mxnp4kV1nOv1YdTJAhSL0q9454jsEvUuhwmk5/tsOyNbiCG/sz+8OC0f/B4S4E
	 3rD6lhLhgZcxAuTzHAmKnjJGAN6yrSNIoL0MUhkMBxvnN1U5HvtepS+celjmqmlHfKtHTYH3u69b
	 urQcXhOMaU5QDNpix4JeDzPCAbQP+L+zjGi0UHs44WVyfQzFrm8n0CouDD9LZxCaLW/HvyasPYW+
	 3UMiEQzKq7jgaGvSt8VE+oTbKtyeBUpP6f2cJcS/6+SItsK7iptk5vJZpHid7kR1uQ8vJ8dbw6OI
	 WpDhDyp0pblVP3pmsmiuJ/tr1TvBJ+KzPAZCtu9VdyNqApljfh4j+gCVNNGFiAqtTKTYOaWDEi2S
	 q8Cz7a3eb2WeQJJysPu0thAD83FZa8JL+dsBXhcim7gkZdzAscFeNNaBG8xPCsfgfK03ipG5/On6
	 A///tKHjLwA+1nmwb5Nyf+OPzNvqvfUMJaNM/zvr03l8eyy5W/Es/kionwao13jxCfoeoundjYyB
	 /Waz2vKlX6up/+1xdHv1dkuWChwKl9qze1Zt9qwwqFhOunb2ghs63FIjaNITdWu0VuuzKfhsyxNm
	 XghRh3VfqULrbV+MxxjXRYGFfsZPL19A6hiaZ0uHqAkQiNc9Nz/2Bd50tWnLH/eQah8g+Pw1vuRl
	 J8e2Hfuv8avUZaYDXziJfHfAraQVldTSx/aVxDCxjIWrEyB2rOI/LPRkkiEA7yNIz4YJ7nwX2J04
	 VD21HojuxfhogD0O6JDF4MGglKJk3Fsy/bxRh0sl1C1f/aKe3/RqZ/5EMKMDQSf74EOWWW1nt4sZ
	 ne+DKsq8xFExtlwNWxJWIpcMT3QW4kz5lN48mpXKgInGVZzKc9I6ByIZInq5ywc5aBgkmNckXIEx
	 wrL0arfJZmjJh0QWHiRb5vpyzFzs3VkGUsQrB3IveqSUcE+1wFeVGmRx3s2OttYwgA46YVzXg57Y
	 xlAs7HcBxDd1lG6vzjm4KE0XxW3iHyvMZRq1FadTGxNQRxAkOIFVMykc7/r1jhO1K1mW68ntgDTg
	 Sgyd/44Eo9fRISvbpgFbzc2a/L0f5ET0u8GnAGb81TqJ2uZDRHz6ugsiaT+tYVfMGbDW1vKz9558
	 dk5YB7ybIjlhOrArjGCTyJTs1wSjoiIGE/09zWvsPb9JQNZZC94JqGKok1q2kA8sYTvfowWTW7Ol
	 0a7Ic=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Anlai Lu <agicy@qq.com>
To: Tomasz Jeznach <tomasz.jeznach@linux.dev>, Joerg Roedel
 <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, iommu@lists.linux.dev,
 linux-riscv@lists.infradead.org, agicy@qq.com
Subject: [PATCH] iommu/riscv: Free platform MSI IRQs via devm on teardown
X-OQ-MSGID: <139d2a94-e7ee-42d3-fdd8-78a2ad92645f@qq.com>
Date: Sat, 26 Dec 2026 15:05:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_070508_836340_EFBF58D3 
X-CRM114-Status: GOOD (  11.36  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While the platform MSI device domain created by
platform_device_msi_init_and_alloc_irqs() is devres-managed, the
allocated MSI IRQs and descriptors are not freed automatically and
require platform_device_msi_free_irqs_all().  Currently that cleanup is
only done in riscv_iommu_platform_remove(), so if riscv_iommu_init()
fails during probe, the allocated MSI IRQs are leaked.

Register a devm cleanup action with devm_add_action_or_reset() right
after platform_device_msi_init_and_alloc_irqs() succeeds, matching
arm-smmu-v3, and drop the manual cleanup from
riscv_iommu_platform_remove().  Since the action is registered after
devm_kzalloc_obj() and devm_platform_get_and_ioremap_resource(), devres
teardown runs it after riscv_iommu_remove() disables queues and frees
IRQs, and before the IOMMU struct and MMIO mapping are released.

Fixes: d5f88acdd6ff ("iommu/riscv: Add support for platform msi")
Signed-off-by: Anlai Lu <agicy@qq.com>
---
 drivers/iommu/riscv/iommu-platform.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/iommu/riscv/iommu-platform.c b/drivers/iommu/riscv/iommu-platform.c
index 952a24858a13..461b39619064 100644
--- a/drivers/iommu/riscv/iommu-platform.c
+++ b/drivers/iommu/riscv/iommu-platform.c
@@ -21,6 +21,13 @@
 #include "iommu-bits.h"
 #include "iommu.h"
 
+static void riscv_iommu_free_msis(void *data)
+{
+	struct device *dev = data;
+
+	platform_device_msi_free_irqs_all(dev);
+}
+
 static void riscv_iommu_write_msi_msg(struct msi_desc *desc, struct msi_msg *msg)
 {
 	struct device *dev = msi_desc_to_dev(desc);
@@ -94,6 +101,11 @@ static int riscv_iommu_platform_probe(struct platform_device *pdev)
 			goto msi_fail;
 		}
 
+		ret = devm_add_action_or_reset(dev, riscv_iommu_free_msis, dev);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to register MSI cleanup\n");
+
 		for (vec = 0; vec < iommu->irqs_count; vec++)
 			iommu->irqs[vec] = msi_get_virq(dev, vec);
 
@@ -144,13 +156,7 @@ static int riscv_iommu_platform_probe(struct platform_device *pdev)
 
 static void riscv_iommu_platform_remove(struct platform_device *pdev)
 {
-	struct riscv_iommu_device *iommu = dev_get_drvdata(&pdev->dev);
-	bool msi = !(iommu->fctl & RISCV_IOMMU_FCTL_WSI);
-
-	riscv_iommu_remove(iommu);
-
-	if (msi)
-		platform_device_msi_free_irqs_all(&pdev->dev);
+	riscv_iommu_remove(dev_get_drvdata(&pdev->dev));
 };
 
 static void riscv_iommu_platform_shutdown(struct platform_device *pdev)
-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
