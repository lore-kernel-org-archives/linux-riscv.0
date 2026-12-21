Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEA7606A335
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XW21irM3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxzDZbOA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hITh2FTgTr7+ydZN6qSZCymeFtkva25EbBzCqX75JmA=; b=XW21irM3ExPpmEZfV3iqEEU57j
	s2y1pL65sdi4/JAERp89uyFloBtQcnL0oS4w2C0oTPThU719MyWJq1UCYKkSFx7fu/WYt4hWc04VD
	j7PP6bo3rNrC21O0EInl4CKiTy9H5CIBvPmSfYdwnHPDy1ApjLapQE+rSdn2qCCj2ng3iVXn5jDUJ
	couQJcjRKBYkTCR3R4uuBbmiMCsjrV8npVElfMPM66l/onyGPBHp0FW86HDyTtVrUjWEXyYP5G/Xa
	h3EY0fTtDljEjN6RNLzXZJ9bFiSKD6KLjosf0rh0kCEeM4kJRnJUwVnTDDLMK8qbv281GmjrCUyfp
	tydgarXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrQ-00000007Tyy-3hsi;
	Mon, 21 Dec 2026 08:35:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrP-00000007TxR-2fK9
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 08:35:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3CD04478F;
	Mon, 21 Dec 2026 08:35:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842110;
	b=zML7TaIwa/SgbDSZgUWr3YrApDvxXe46NhLQnwTW26N3vmMDSBqg5xvJz7McT8kIwFAy
	 NI6lSU4rKpnkkxiRJ2yGwVEBWwnlzV/l4irc1kg07VM+6nK056cXkk5pRZPiIBKT75Chp
	 TPfmGRWdV4CrbQYt66XpkFg7WZiZ/O4ddcgmR5CG/zBhVwsIHu9Kw/o9QrB2leRH9uegc
	 qrvYahdkG8MOQd1zx+rIMiOaeuh5sJVt6qde2rCGCPW3xO3OxtaUpP5b/TZB6B+Y2Sk6u
	 ACqQzFayalyeHUPcdY6BKXkRQblHbL48SH3lCEhZqQO7oiKTdSvYH4BdBTk3UV8NRLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842110;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sWjOBiijZ+pgnl3oZ7S1/kHV2ZWOvCZimPJG9oLcx9M=;
	b=SQVljDbpb25n+QsRYE6DsvFTTK/vTeHhaW3axlTi2sKoAZXWFLQDboVBd3Ag0J3zRDbW
	 jV/ZG00IWY9oebmzz/i6cDuq7Ikhze2fBSG6JJcjsIarONpr3m4o3GGD00f3fKmSkzCd1
	 AXaoeefegwUrSPOObwGDVORl9MAwyNBUJc+qMP/2McReGGd7lMbD7G416xWSO+d4o4vKi
	 vttcHJyKbp4S2V4PFmuuK+txR74BU6P9nbseCQeNgEF2nM48d1aDGBrbNRmzHXfHDkbmR
	 A84qgNnkFFwsFDktJprOch/J3CcE1wI2n6Cag9m1sTaeLH1u+IDQYsUMatZH7wiuzqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A7751F000DC;
	Mon, 21 Dec 2026 08:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842110;
	bh=sWjOBiijZ+pgnl3oZ7S1/kHV2ZWOvCZimPJG9oLcx9M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UxzDZbOAZmTslSsqIDZ2BgjKpssgIb8wcxKjHiXWkkw0L35sBtGmR3kFXv2X99ava
	 CYQB7iWyIk1a4syf+tkbaIJGgO+4N1bbc67E+o5x9nUQokTMOFkL0Sd/uAW0Lxp/Md
	 Mffff1P46I2RDYPMEKQ4b9urdir8aoXlpiuwyasNi4VRPgcMaO1bgCz9Caifx/pbNF
	 cFOwx7JlwLDdiRVrNxhhohLaP4gxWJdQ+I7z2B2bMerKu618Avmo60EL6pwsTOu4Rb
	 YNST2i9m4SMLN339EXLbN0zKKlvYEtXBwgHFGMKLI0kNnyaVOsVemJSc33BG9d/EXR
	 qvJ2C3zAuOXsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 903E9560D8;
	Mon, 21 Dec 2026 08:35:09 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:00 +0800
Subject: [PATCH v2 1/3] dt-bindings: can: flexcan: Document the SpacemiT K3
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-k3-flexcan-v2-1-1fbf9acd43e6@gmail.com>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
In-Reply-To: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
 Peng Shun <pengshun2007@gmail.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797842107; l=1089;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=So3rqg8Mc//qPeKOfLsT7ihFpSFZbMIOBrYcaou6XTA=;
 b=wULX5Quw0hAKnZIDAz+jKmLXV04TGRQYjfcfHE6MOc+YuToUlZJpdd14bOGz4HfPqDRO7nNJN
 4YGca77l565CvHklLZ9gTS3vVaWKSbhEpzUsingW095VgHT8pvPZ9kT
X-Developer-Key: i=pengshun2007@gmail.com; a=ed25519;
 pk=PcxB1P611n3ND8UiPiuKGNas9VBq2nchxephyca3YYk=
X-Endpoint-Received: by B4 Relay for pengshun2007@gmail.com/default with
 auth_id=1927
X-Original-From: Peng Shun <pengshun2007@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: pengshun2007@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Shun <pengshun2007@gmail.com>

The application processor FlexCAN controllers on the SpacemiT K3
use the same register interface, two clocks and reset as the K1
controller. Add a K3 compatible with a K1 fallback so that the
existing K1 driver can bind to these controllers.

Signed-off-by: Peng Shun <pengshun2007@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
index eeb5272b4000..f28caa5c6267 100644
--- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
+++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
@@ -27,6 +27,9 @@ properties:
           - fsl,lx2160ar1-flexcan
           - nxp,s32g2-flexcan
           - spacemit,k1-flexcan
+      - items:
+          - const: spacemit,k3-flexcan
+          - const: spacemit,k1-flexcan
       - items:
           - enum:
               - fsl,imx53-flexcan

-- 
2.56.1



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
