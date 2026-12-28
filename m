Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFC7606A683
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 14:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B7vnr/Uc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DBoFhOT3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QHinrRQ20FXpFs9pKM1lvjgxRYJ8gm+sFyFUQqXvdhQ=; b=B7vnr/UcFIznCIV6o6jiRlHK8w
	MRDzQu0HaFh+HkgoUeAIfHTRZbd8cYihN6sI6IYnsidXd+Mq/RNvM3ooodipKVkFhAhuYvHTLc7ok
	AHjVVQRwh5n6CccwDixfbCp2CG0Q2nRqDIYd2qB66XROtBYCwUVf8OgDz+QgG+0sL1fzB2hkeJami
	c1YegTyIi+CRoRAlnptF/xWCkPF4RR6YyZM+fdMpvdVfFtRF1f0uqNBaxwHndZMCVhHbPfiSiA5YV
	3Y8mxyYzYvUyLLeg/n1afp5kF6MMOI/0y41lFzZRTX3i9AKgsUTbazozVMUS2bj735CaJVdf465mZ
	8YpJRomA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBdg-00000002Qlk-1cXj;
	Mon, 28 Dec 2026 14:23:52 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBdd-00000002Qj7-25ip
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 14:23:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467828;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=md7hNrohXx9HyZQNCy2ZMDipw6hWz/xmuDoo1mH5/0o=;
	b=DBoFhOT3fZ3gUWV2lTGQ279LYhNlLppPfql61RU/NGr+GgGA7heJc/mv1kfyQAIKsAKbXB
	y8vIbZngk8lgjvfqnFTUeyjlueo3Fm3wOmTaweeV17Tekbr9laagm3QkYoufoRWfpVJ1Y9
	iMWLK5DmZR7l0YQMGrpwBZCDXskE6jo=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-592-MlaeJ7gLOhKXCjxIXcZQpA-1; Mon,
 28 Dec 2026 14:23:43 +0000
X-MC-Unique: MlaeJ7gLOhKXCjxIXcZQpA-1
X-Mimecast-MFC-AGG-ID: MlaeJ7gLOhKXCjxIXcZQpA_1798467821
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 903FD19560AA;
	Mon, 28 Dec 2026 14:23:40 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CCE4B1956088;
	Mon, 28 Dec 2026 14:23:35 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Mon, 28 Dec 2026 15:23:13 +0100
Subject: [PATCH 2/5] phy: spacemit: export USB3 port init helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-usb3-phy-driver-v1-2-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
In-Reply-To: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
 Junzhong Pan <junzhong.pan@spacemit.com>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: zTN20-m-m3llCzogP0opm8lWgAH-snL8x0L2pjroojY_1798467821
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_062349_676465_79AE874C 
X-CRM114-Status: GOOD (  13.12  )
X-Spam-Score: 0.5 (/)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rename the static k3_usb3phy_init_single() to
k3_usb3phy_init_port(), make it take a struct device for logging instead
of deriving it from the lane group and export it.

The dedicated USB Port A PHY driver has two separate register regions
instead of one lane group, so it cannot reuse k3_usb3_phy_ops directly
and needs to run the same register sequence per region.

Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 drivers/phy/spacemit/phy-k3-common.c | 9 +++++----
 drivers/phy/spacemit/phy-k3-common.h | 1 +
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/spacemit/phy-k3-common.c b/drivers/phy/spacemit/phy-k3-common.c
index 0b289e63db99..0dbb55982aa5 100644
--- a/drivers/phy/spacemit/phy-k3-common.c
+++ b/drivers/phy/spacemit/phy-k3-common.c
@@ -135,9 +135,8 @@
 #define PCIE_PLL_TIMEOUT		500000
 #define PCIE_POLL_DELAY			500
 
-static int k3_usb3phy_init_single(struct k3_lane_group *lg, void __iomem *base)
+int k3_usb3phy_init_port(struct device *dev, void __iomem *base)
 {
-	struct phy *phy = lg->phy;
 	u32 val, tmp;
 	int ret;
 
@@ -215,12 +214,13 @@ static int k3_usb3phy_init_single(struct k3_lane_group *lg, void __iomem *base)
 				 (val & PHY_CLK_PLL_READY),
 				 PCIE_POLL_DELAY, PCIE_PLL_TIMEOUT);
 	if (ret) {
-		dev_err(&phy->dev, "PHY PLL polling timeout\n");
+		dev_err(dev, "PHY PLL polling timeout\n");
 		return ret;
 	}
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(k3_usb3phy_init_port);
 
 static int k3_usb3phy_init(struct phy *phy)
 {
@@ -228,7 +228,8 @@ static int k3_usb3phy_init(struct phy *phy)
 	int ret, i;
 
 	for (i = 0; i < lg->data->lanes; i++) {
-		ret = k3_usb3phy_init_single(lg, lg->base + lg->data->offsets[i]);
+		ret = k3_usb3phy_init_port(&lg->phy->dev,
+					   lg->base + lg->data->offsets[i]);
 		if (ret < 0)
 			return ret;
 	}
diff --git a/drivers/phy/spacemit/phy-k3-common.h b/drivers/phy/spacemit/phy-k3-common.h
index 49009c3c313a..ae0de39e8134 100644
--- a/drivers/phy/spacemit/phy-k3-common.h
+++ b/drivers/phy/spacemit/phy-k3-common.h
@@ -23,5 +23,6 @@ extern const struct phy_ops k3_pcie_phy_ops;
 extern const struct phy_ops k3_usb3_phy_ops;
 
 int k3_phy_calibrate(struct regmap *apb_spare);
+int k3_usb3phy_init_port(struct device *dev, void __iomem *base);
 
 #endif

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
