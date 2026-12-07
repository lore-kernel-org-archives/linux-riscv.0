Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784B7606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 15:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TTDfXXK5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=V56gyk4b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1YYMAQFiLcGKHi4k0cZYPIS/s5ZLvDisF6XXpfFccpc=; b=TTDfXXK5uGIU/LTUs+7YYeRYvo
	LsRi71lEEKEmF0xqHhM9+UZbBMBCnzM/EXmMefpGAJ262nk/zoIk7WBpHXLUUOvC5HW1wjZ1+oR3U
	1PYix8oTWnEoZU6ZB4wY+CaQKEOVwYP3wFZBWinSZRZa7TTifF3uG3VgRn+L2zOitBAP6PCZl4uIw
	Jnk3NYg5JoYsn4xYJZagQbJn3wv+RWDiSv4ZKDD1+lHalZVhNhu9F2zre3+VRYjkd+16EqUWSG4dI
	zaqZcaDykItJDbJUe8mlM06584VbHD9u5vgASZ4NJA89wR9FsQz1fERZAR61kkCT02bG80IoV51NK
	TBJqpx3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab1h-00000006Jbr-2Tlr;
	Mon, 07 Dec 2026 15:53:17 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab1e-00000006JbT-3Dof
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 15:53:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796658794; x=1828194794;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xbrZipwmbGW1pMbmQjciXw0d6XF0BuNJdBBP9TBdf5M=;
  b=V56gyk4bBxrBQzc8BVi7fpvat7K/UGD7ceEPpx9/YsYVkPTP1WvXzIhs
   b9tePHzVxGk8nog/0Fhf3xDT/JSpZzCLMU48xEVKvGipPzwMmgtebTqwe
   TTmIT9gEQa+PbLJFxSVg0xmMEypHOhrdZIssMi1KG0EBOEWRrtIzGFKiv
   H2311cjpkjmeM7et9ztcUN7of5LM1kqWqcOMG0U5JtxCz8uDBJhG3fG3C
   zFA5hyo11IW+Rlcqf2Mj4JE5Bdlq16fWHEMV8IGtVuDoyu6J5BSqgZKoC
   HzBn2KuONemzZ+AuQ4lVQ2rcxSK94BkEnC+NjdKXAoG74KVeR3h4oi9jG
   Q==;
X-CSE-ConnectionGUID: MuNuxQB+Q5SgA9NwPd5csQ==
X-CSE-MsgGUID: GUD1NMN5SwOINStzkPMaaA==
X-IronPort-AV: E=Sophos;i="6.29,84,1794898800"; 
   d="scan'208";a="234587613"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 08:53:12 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 08:53:12 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 08:53:10 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: Conor Dooley <conor.dooley@microchip.com>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>, "Daire
 McNamara" <daire.mcnamara@microchip.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>
Subject: [linux][PATCH] riscv: dts: microchip: update SEV kit memory map
Date: Mon, 7 Dec 2026 16:00:40 +0000
Message-ID: <20261207160040.115319-1-jamie.gibbons@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_075315_053626_0398CC48 
X-CRM114-Status: UNSURE (   8.06  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.7 (----)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DTS carries an outdated memory layout including a single memory node
(ddrc_cache at 0x1000000000). Replace this with the current layout as
described below.
Describe the SEV kit's cached DDR as separate low and high memory
regions, replacing the previous high-memory range.
Remove the obsolete fabric buffer shared-DMA-pool reservations and
reserve the 4 MiB HSS payload area at 0xbfc00000 with no-map so Linux
does not use it as normal memory.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
---
 .../riscv/boot/dts/microchip/mpfs-sev-kit.dts | 31 ++++++++-----------
 1 file changed, 13 insertions(+), 18 deletions(-)

diff --git a/arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts b/arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts
index 46ded8a4fc363..f637b9e416d07 100644
--- a/arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts
+++ b/arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts
@@ -25,30 +25,25 @@ chosen {
 		stdout-path = "serial1:115200n8";
 	};
 
+	ddrc_cache_lo: memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x0 0x40000000>;
+	};
+
+	ddrc_cache_hi: memory@1040000000 {
+		device_type = "memory";
+		reg = <0x10 0x40000000 0x0 0x40000000>;
+	};
+
 	reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
 		ranges;
 
-		fabricbuf0ddrc: buffer@80000000 {
-			compatible = "shared-dma-pool";
-			reg = <0x0 0x80000000 0x0 0x2000000>;
+		hss_payload: region@bfc00000 {
+			reg = <0x0 0xbfc00000 0x0 0x400000>;
+			no-map;
 		};
-
-		fabricbuf1ddrnc: buffer@c4000000 {
-			compatible = "shared-dma-pool";
-			reg = <0x0 0xc4000000 0x0 0x4000000>;
-		};
-
-		fabricbuf2ddrncwcb: buffer@d4000000 {
-			compatible = "shared-dma-pool";
-			reg = <0x0 0xd4000000 0x0 0x4000000>;
-		};
-	};
-
-	ddrc_cache: memory@1000000000 {
-		device_type = "memory";
-		reg = <0x10 0x0 0x0 0x76000000>;
 	};
 };
 
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
