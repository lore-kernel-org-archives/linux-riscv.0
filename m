Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD35606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 15:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dy4om4Z/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nyKDTL27
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=c/1+SYYPf96eMwosTz90sqhhodNnESBjLCLfK6HP0Rw=; b=dy4om4Z/rc/gpT8CLXAzO8lmKJ
	OatoqQQgr9H0eSsSjPhAIGRAoEru7+XVKwuEmKWWlkyisWerU1oKyqJ/Dq51NEzCNqExKHc6lWxNS
	YLhe3MQW97swAykOOLXVuDNIclZv6wrc463qRGSzUwTW5mPmkG741oodlDnGWPNFuMMCBxp36Crkp
	bdNWTg36rj4KMRWp3EWflDT78eh6qceglru4dn8zOa/s1BK4y8v1wei8TbNOJvZJehl1P7CXsj4V/
	irsHOHM7Xl4A4ABfmwRxbI1Rf/s2Ky8tUEQqdWZpgnV2bma+bdA2txKLhlwvQwDv+7kLHV0qMBKhS
	zzBf8SoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTJI-0000000HX8e-1Ure;
	Sat, 26 Dec 2026 15:03:52 +0000
Received: from out203-205-221-153.mail.qq.com ([203.205.221.153])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTJE-0000000HX8C-1L7S
	for linux-riscv@lists.infradead.org;
	Sat, 26 Dec 2026 15:03:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798297423; bh=HvtRjoDC7euU3s6+h5z1vATlL9oDBjYG91io0dZr0Nk=;
	h=From:To:Cc:Subject:Date;
	b=nyKDTL277EhqDgcy96p4zpHXhcodLtVei2Dim4HpH7XqTuUHxXBsmhpo/ES7nv5eg
	 rB4bT3gtqDzzvBUFZ1XH3U2YoUrWsNDlEFKnnY+JOgL1By26kE8+Ms0PUq7LPybNA6
	 4YCy7DgcfBGdARz0KnE07/ulWIYrxTkz+x2F5GOo=
Received: from [127.0.0.1] ([240e:604:792:356a:b81a:ac08:e16e:2244])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id E8B26AC; Sat, 26 Dec 2026 23:03:40 +0800
X-QQ-mid: xmsmtpt1798297420thiqau6y7
Message-ID: <tencent_F8D4A257BE73776DEA1C3F7DD05929E8060A@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb55YPWptQ3VRzhAuCc2l2/vXTRv7wZPvHxTJ/oiNSGz+zU1KwqaS
	 petXMZVv95L97IaFPIneFZHiVBz8nn/E44tJftOAXPxbgQ9LEc4aQZqL+SiGg+/OfQVCSqAIhC+X
	 4lNsfy+ld+IZwca7ws1ZenQMdQF74Q6SbZg0GyuR0A87wI8kNrOV2VUAF2DLPcda/RXukGGm/rPy
	 S8QjXo4wa/WbVkopYFlDsHs7ILmg77LLjROsFYjyQJfiOe11C4sru3kGzTaQb37WrBOGpsIdiaWI
	 13umFeZoGGKuvAENg1LhK7rnBYucULGeY0Dzufq6SzZjMBbGIsBULM1aloQVa9ZzigCxbztiQ7+o
	 TC4+hHmbBTyy9VbunnijsEO0jXtCio5kzlwOFMTIcwPbkYSubgUc/R6tvuFvSsOHG5g0++BUOI0f
	 vwhmlxRNdF59TdrMClN2vMWe7drVtE75eGBYbAVlqyur1njX/MyjlH4C5YxZAgxcu7eqNeqDBcLR
	 6HpwZbIiRLW+R0JGarXpfig4rR3GNpSWUfteD8rMazS4N97z3uBLuU0xgmrzmosL+PAKUrcd94Sb
	 ahhHLIdH80BDHfWwpWGMIj+yS28zICpLrR2/tzHsScaDIPgag7FInExvLpxOjPFOF0lXt3cTkR4i
	 APEc9i0oMI95mn+sEVFbcHgZxmoCKFwj3dzolQPFyeSe6iVmwJ6Pt2p5QwqAL5lCC1SJGDwIyphq
	 Ax9RUL1BdGFNElokgTXxFAzYHfMje7F5Jv1ka9oKjweyLFbf8Ig7BzkQe8M5beYV2Y+njl9Ceyfa
	 u8fZD0UFiyj2LVg3EPRmj9VKluoPziqQTKaySTvNrQd7pazqx7vew9a3k5C/NLiRgV8g8lRjOp5Z
	 5J8EF6o7tWpP652hW1J5gkPBHtf0Gt2QTP5FfTuPVRErG5JyppxNMk/VD5YboqAmVG/GSA6g7fj2
	 pSR63ymkDSQHLYXo/l3vBPoxRitLuBqPZAHfEVl6uI1mEFwxjKeYTS5DVIb4lVwQbe3SuV5MRzQd
	 4k1OhhvIiP4l6hEx0pwCrhOyw0tSy03ru+6KL2zoLMbLrmKRTXSNyTKKpX4qBmsSUhyzpo5g8Ljc
	 2tZHtHnGY5geHHuyPpQhxg8Sracu3LPGAaqdbZ
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Anlai Lu <agicy@qq.com>
To: Tomasz Jeznach <tomasz.jeznach@linux.dev>, Joerg Roedel
 <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, iommu@lists.linux.dev,
 linux-riscv@lists.infradead.org, agicy@qq.com
Subject: [PATCH] iommu/riscv: Propagate IRQ lookup errors in platform probe
X-OQ-MSGID: <1456e03b-f6ad-1e97-357e-ac51e0dbb684@qq.com>
Date: Sat, 26 Dec 2026 15:03:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_070350_031667_9F74B9F4 
X-CRM114-Status: GOOD (  10.39  )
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

In riscv_iommu_platform_probe(), platform_irq_count() can return a
negative error code such as -EPROBE_DEFER when the interrupt controller
has not probed yet.  Checking "ret <= 0" and unconditionally returning
-ENODEV swallows -EPROBE_DEFER and causes probe to fail permanently.

Similarly, platform_get_irq() returns a negative error code on failure
(and already logs the error via dev_err_probe()), which was stored
directly into the unsigned int array iommu->irqs[] without checking for
errors.

Propagate negative error codes from both platform_irq_count() and
platform_get_irq().

Fixes: 5c0ebbd3c6c6 ("iommu/riscv: Add RISC-V IOMMU platform device driver")
Fixes: 553a127cb665 ("iommu/riscv: Fix signedness bug")
Signed-off-by: Anlai Lu <agicy@qq.com>
---
 drivers/iommu/riscv/iommu-platform.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/iommu/riscv/iommu-platform.c b/drivers/iommu/riscv/iommu-platform.c
index 952a24858a13..40f7fb1a98b0 100644
--- a/drivers/iommu/riscv/iommu-platform.c
+++ b/drivers/iommu/riscv/iommu-platform.c
@@ -116,17 +116,21 @@ static int riscv_iommu_platform_probe(struct platform_device *pdev)
 
 	case RISCV_IOMMU_CAPABILITIES_IGS_WSI:
 		ret = platform_irq_count(pdev);
-		if (ret <= 0)
+		if (ret < 0)
+			return dev_err_probe(dev, ret,
+					     "failed to count IRQ resources\n");
+		if (!ret)
 			return dev_err_probe(dev, -ENODEV,
 					     "no IRQ resources provided\n");
 
-		iommu->irqs_count = ret;
+		iommu->irqs_count = min(ret, RISCV_IOMMU_INTR_COUNT);
 
-		if (iommu->irqs_count > RISCV_IOMMU_INTR_COUNT)
-			iommu->irqs_count = RISCV_IOMMU_INTR_COUNT;
-
-		for (vec = 0; vec < iommu->irqs_count; vec++)
-			iommu->irqs[vec] = platform_get_irq(pdev, vec);
+		for (vec = 0; vec < iommu->irqs_count; vec++) {
+			ret = platform_get_irq(pdev, vec);
+			if (ret < 0)
+				return ret;
+			iommu->irqs[vec] = ret;
+		}
 
 		/* Enable wire-signaled interrupts, fctl.WSI */
 		if (!(iommu->fctl & RISCV_IOMMU_FCTL_WSI)) {
-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
