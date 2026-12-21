Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B17606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 06:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3WV6Rz70;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=pY8g9Zh+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qtERn7J5Wd4wUGj+yD6EuVORcW1Ze+8r7gcSL4li1qM=; b=3WV6Rz70N+oGqAT4qdK09QAZ0c
	km6tVeaQTn5T7/Or8uke66w9ZJPzyP0bQIeZTBeWRPhbuB1OWbCMfJ8aWlf6CuYeDO19iDTFEyuAl
	YTfeXbdRYoyFdfpX9IUdqg2yA6ahC3Gl3G2wO8kPlD4K/hMl26IUMs3QHYj/uqpIH3SgAzUmWcOac
	F+tFeeGq5G8fGK1q+alP8TqoAETtaouIk8u+G9Rhd/ELUNts0AHWEhCo0SgfKvQ8NbNZGgzx00So/
	jhLPHqmt0X5/cA11FQPE+Fk2w1+ST8aVRqYQAm05bc8xj32sbar83PeoEQjiXHaBtUu5WEb7mfBUH
	W/DjJl4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWVV-00000007EyC-454C;
	Mon, 21 Dec 2026 06:04:25 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWVT-00000007Exh-04U1
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 06:04:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797833063; x=1829369063;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DkhI/lMEyS9S4sJORVB7PT6ShAI+Az9SboP3Cmi1qVM=;
  b=pY8g9Zh+ifBWLcL7rMGkxoVnYiQ4X2pAlBqJFwePfofw8f7ORk+sgL+U
   3ofFCxb6pqSmDRh9cxJ3V6IuQ1M9TrliaxoWpT7lZbPw2CUj3Wj2A8w5l
   vPeG89ZqkOleDL3MYDBBf/8vc7/GFvG8AMgJjCQeB+KMV6pdGt7PjPw2Y
   xNakEl/KiKJRCYiyEakD/0mKQebjufoU4L013RylsH3g4RZL6GLXbspXG
   ZNjoXmVBTfInNu1L2fnU2L37KqcaR60k4uaWlzQ+RpzcBDP1zDOLpss2v
   OflJEy1qGS8UiPt2Ftd3asCylzNeWuz1+Os3MzAhLwFW9uSj8nrpE6FeS
   w==;
X-CSE-ConnectionGUID: vyxU+dvmTzGzADr2B7ieCQ==
X-CSE-MsgGUID: d6+Jhh44TJyjrkpnm7Y6iQ==
X-IronPort-AV: E=Sophos;i="6.29,117,1794898800"; 
   d="scan'208";a="68381596"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:04:22 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Sun, 20 Dec 2026 23:04:21 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Sun, 20 Dec 2026 23:04:17 -0700
From: Shravan Chippa <shravan.chippa@microchip.com>
To: Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>, "Daire
 McNamara" <daire.mcnamara@microchip.com>, Alexandre Ghiti <alex@ghiti.fr>,
	<linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>, "Shravan
 Chippa" <shravan.chippa@microchip.com>
Subject: [PATCH v2 1/2] dt-bindings: riscv: microchip: document Motor Control Kit
Date: Mon, 21 Dec 2026 11:34:08 +0530
Message-ID: <20261221060409.1448973-2-shravan.chippa@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221060409.1448973-1-shravan.chippa@microchip.com>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_220423_088912_37C6252F 
X-CRM114-Status: UNSURE (   6.51  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.8 (-----)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the PolarFire SoC Motor Control Kit base board (RTL v2601)
with the "microchip,mpfs-motor-control-kit-base-rtl-v2601" compatible,
built on the MPFS095 SoM ("microchip,mpfs095-som").

Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
---
 Documentation/devicetree/bindings/riscv/microchip.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/riscv/microchip.yaml b/Documentation/devicetree/bindings/riscv/microchip.yaml
index 137a6f413430..989d9950558d 100644
--- a/Documentation/devicetree/bindings/riscv/microchip.yaml
+++ b/Documentation/devicetree/bindings/riscv/microchip.yaml
@@ -38,6 +38,12 @@ properties:
           - const: microchip,mpfs-disco-kit
           - const: microchip,mpfs
 
+      - items:
+          - const: microchip,mpfs-motor-control-kit-base-rtl-v2601
+          - const: microchip,mpfs-motor-control-kit
+          - const: microchip,mpfs095-som
+          - const: microchip,mpfs
+
       - items:
           - enum:
               - aldec,tysom-m-mpfs250t-rev2
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
