Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF70D606A330
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 04:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lDQuB4ym;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=m4qRbn7X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:References:Mime-Version:
	Message-Id:Subject:In-Reply-To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iaLFDKHoB9keBnu5m2f/DgchyxRLnYUGYROpTvrEqdI=; b=lDQuB4ymdPI2ZCzIhZmWthqoJn
	ffS0506wgMOXW9uWqthaJ4VC0J+m6DlNdYDONEBzeL3wpMa51KaZicOZ7FdTiG4DHJ4WhPg/feykK
	W22DxAVxZLaUt8JInCuJa61+94ISV3M9HIkl0yoobqzJX/j+SNT44Xe9HS2H+MgpPIUvvmBM+xOp5
	SuT70A4HWpw+JwIzw+C4ISYKAKB9jYSK+bs0HCO/fQDCsHfXBhrEhzjmXesQHWI5QKJr8Yev1QpWQ
	omlyVsN1STmpTj4kJqi5EKSv3QVCq6ffBKKrWH04MdJ/K87WyraydwuwMani3l/EKeH4ptrANPotU
	toHwEDMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKoL-0000000Gbps-3fHX;
	Fri, 04 Dec 2026 04:22:17 +0000
Received: from va-2-36.ptr.blmpb.com ([209.127.231.36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKnq-0000000Gbex-0fF4
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 04:22:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358101;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=IX6MHTAc/+vOFyQBEn4vf/UcY8Ku65Wj2bER/KlQTXo=;
 b=m4qRbn7XSKSFCd1n+FQVcG4FvwOiEf/jUxHs951pUBbDi8POaUKg2lIonx7Ao0lMZ7pH84
 YWXuPatEu2UzPSil2hfqSE6/UEiBmeTcziry0f6nIK+Es+ikfJLDt2EE33kqd5XOO0hLjQ
 mxeG1nn6Jd0rkWWeIaO7xeEpVBn7KA8XiFfUBdx4mDNmdYHjMp/JnpD+a7ZZ0VJk89hUFb
 aeuEYOdY2GsU74f3kfeCnLTRdHS5XhvVzn4lyjCOxW2xDd1EsU20z45WWSsI+NYvIt9UJa
 zBwNujfTRmXZo5nxQMF4jzZwINn/tMJtdYFhUT+mYnOjA2Yzt6b1mv1DcUZAVA==
From: "Wang Yang" <yang.wang@deepcomputing.io>
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Subject: [PATCH v2 11/13] riscv: dts: spacemit: Describe the K3 eSPI controller
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:38 +0800
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>
X-Mailer: git-send-email 2.43.0
Message-Id: <20261204042112.2985112-12-yang.wang@deepcomputing.io>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
X-Lms-Return-Path: <lba+26b123fd3+bdb8aa+lists.infradead.org+yang.wang@deepcomputing.io>
To: <linux-kernel@vger.kernel.org>
Cc: "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan" <dlan@kernel.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	<devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>
Date: Fri,  4 Dec 2026 12:21:09 +0800
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_202159_609253_505D599B 
X-CRM114-Status: UNSURE (   5.36  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the controller resources and corrected link properties.
Require explicit MEM1 configuration; retain the BSP value until vendor
register documentation establishes a different interpretation.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..88a265973d13 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -648,6 +648,36 @@ gmac1_axi_setup: stmmac-axi-config {
 			};
 		};
 
+		espi0: espi@cac8c000 {
+			compatible = "spacemit,k3-espi";
+			reg = <0x0 0xcac8c000 0x0 0x1000>;
+			ranges = <0x0 0x0 0x84000000 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			clocks = <&syscon_apmu CLK_APMU_ESPI_SCLK_SRC>,
+				 <&syscon_apmu CLK_APMU_ESPI_SCLK>,
+				 <&syscon_apmu CLK_APMU_ESPI_MCLK>;
+			clock-names = "sclk_src", "sclk", "mclk";
+			resets = <&syscon_apmu RESET_APMU_ESPI_MCLK>,
+				 <&syscon_apmu RESET_APMU_ESPI_SCLK>;
+			assigned-clocks = <&syscon_apmu CLK_APMU_ESPI_SCLK>;
+			assigned-clock-parents = <&syscon_apmu CLK_APMU_ESPI_SCLK_SRC>;
+			max-frequency = <20000000>;
+			spacemit,pr-mem-base1 = <0xcac8c000>;
+			spacemit,io-mode = "single";
+			spacemit,alert-mode = "io1";
+			spacemit,alert-type = "open-drain";
+			spacemit,watchdog-timeout = <0xffff>;
+			spacemit,crc-enable;
+			spacemit,auto-gating-enable;
+			spacemit,peripheral-channel-enable;
+			spacemit,vwire-channel-enable;
+			spacemit,oob-channel-enable;
+			spacemit,flash-channel-enable;
+
+			status = "disabled";
+		};
+
 		eth2: ethernet@cac8e000 {
 			compatible = "spacemit,k3-dwmac", "snps,dwmac-5.40a";
 			reg = <0x0 0xcac8e000 0x0 0x2000>;
-- 
2.43.0

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
