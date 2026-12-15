Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC36606A321
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 10:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XjzJCIsz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=BruE8wS+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x6ximNXBCtWjWdpHn1ArQPhBLlVVG8VcVWlXWJZ4glM=; b=XjzJCIszKohgNhm4THzWFx4q70
	LnNXOf5s55Ap7aGImranoDJLnJ+xtCU/QDVyD7bCQmiZjrg+qhBo1g2IFfA2ONe8F9aZjsSpqULL7
	sYFvcObQWzGcgLOEo4mrJDD2HzA6bY2K25z/A5A/0tObgzBysXklRVM2YNonidwYqqjENE9mvONCC
	eoPhcCGdTP1UDKR3SlRloj4/SPLTVdaUcKHo2Fdwefh9YEIi82TZ19VukG+G75mVU474iOYHA+ROL
	psWo/E76LmV+qpjNh/v8F+y//ruhwW5axkdQVlT6ck9vDS7okfDZ05tETigkqlXsKij+MCQ17ldX7
	nNyvP8aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPq5-0000000AA6f-41zn;
	Tue, 15 Dec 2026 10:32:57 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPq3-0000000AA5m-2y4o
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 10:32:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797330775; x=1828866775;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/V8KHW69W0OVafomryhbyervED41q6OAM1gKjDc7KTA=;
  b=BruE8wS+SrBDgWAq8mpVMbAxCnLrhyRPfD+cqny+loQbIlieSnEctb3W
   LhEXXwH8oGMnXWOvF44e4OqGb/NR7D0qXNh/Ab4aQqM8tVyk0oi0R6T21
   S85dRAMmb3IyeEiw/wAaqfkpsyrdGnhhhE8Q/2QeXr9AA4XnOs3qr3LPP
   luIErBGkJCYwM1z+YXTT2sG78Uq31R+wZG8V42D/aN3SQZRm7sTLFeZSS
   K7taJOjchocYNKEPHw/DdEf+g0WNJjMC5/ZJli2IDtPiXz0S/oEfjXQlg
   vMQqeP95hHF+UpQ5Y6QajWypup/Y8CcbV2aV5pv0JgDbqhOelloYwwnnu
   g==;
X-CSE-ConnectionGUID: bNqZhQ+hToyqk/4s4GUtwA==
X-CSE-MsgGUID: 0KUj4omuSiu4903J/yx5RA==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="299342911"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 03:32:55 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 03:32:54 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Tue, 15 Dec 2026 03:32:51 -0700
From: shravan kumar <shravan.chippa@microchip.com>
To: <conor.dooley@microchip.com>, <valentina.fernandezalanis@microchip.com>,
	<daire.mcnamara@microchip.com>
CC: <robh@kernel.org>, <krzk+dt@kernel.org>, <pjw@kernel.org>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <praveen.kumar@microchip.com>,
	<shravan.chippa@microchip.com>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH 1/2] dt-bindings: riscv: microchip: document Motor Control Kit
Date: Tue, 15 Dec 2026 16:02:41 +0530
Message-ID: <20261215103242.1039298-2-shravan.chippa@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215103242.1039298-1-shravan.chippa@microchip.com>
References: <20261215103242.1039298-1-shravan.chippa@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023255_753604_0A94CA13 
X-CRM114-Status: UNSURE (   6.28  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.9 (-----)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shravan Chippa <shravan.chippa@microchip.com>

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
