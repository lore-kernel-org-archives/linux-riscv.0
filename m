Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFCA606A32D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 17:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v1HvcA4A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbqvc19Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9BBIKIi3Im50MvkPDkVqqxhCRsl6IsHgIM89yqtadc8=; b=v1HvcA4AxlFmQNT4W1XPiwf/do
	vueomAuNgrNR4TN7yUYS8ajcU4VnY9H31N8MHWe4Nan9kYrppTG5jIuZZY7OXxf2FfLZbQrORfjii
	b+HaMZ3T316E+x5tixVhqZ3wjY1M+NZkFkuRRK06hqt7nc/18g9Dlck9zYVAdtrRBfwNu8WdVmGra
	FuDyQQNqu8lnwEBUFA3IKbwgUgJU138ZzPXcTkQ5SCfgeIWUmrfRm1U8iyV2G+oXp2lvK9s2jE/vA
	t1O12Qwr0HU+oe3mVI14E/aD7nuznQVWGPKSo5pgS9tW3PURqRAVll12ufkJZi8szqn+s4sj9d7nx
	CaV9jYPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebuw-00000003Hr2-3f74;
	Fri, 18 Dec 2026 17:38:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebuv-00000003Hqg-1EqF
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 17:38:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D32F9447FC;
	Fri, 18 Dec 2026 17:38:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797615532;
	b=sd4de7cxY/goU2pmvPmWk5fHfQlch/8qJcyQEuJQqvHfJabr5iXufH/rOw1AkkGIQLbu
	 GBGwjhmZV8fGABQvYqfo8DHcu2AvY9bmCDdseD98g27NEJzUrN42/SXmA78GamJAHI+zP
	 y9etUsGl1unV6J1A4aIh0K0BJxFRL6iE5cUub5t6OFPCF2IhHfHquAUsppWFCO522GDuY
	 /ZKGfrpANrZdDIpBc6FTcO984sNMI7lVxiDviFNeTgpaVMCJB2mrlGggWVEp6/twH9f9r
	 KW5DfNAd31JnCL+gsLUW0C8ZlQ7K1gvAx0RdCLNyN61uAbr65TLR73iXxtmsDtfelgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797615532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cwujviXBLN+cpB9j9TCcExlySECFSYUFlf4ggs6DfXk=;
	b=ycShzHxLW0dvG5zL7usOXITDuR4K8ku7ovqJhxuybHz8iqTrN1UUZMUOtADSYqIBHvCR
	 F+2guZYoFcnYYGIi/bZm08o/oKMRdg1jvTYXcPC+mZJ/L/pIWeF5xT+EWQQrSREmdoedj
	 pa3jHVv7akKVlZYJkoUi8QF5ocg0Fk8Z+C8chbKvoQSBR2nGZYZOzaq3W5hL0ZzQQw9sk
	 9AFwELPRP9MCPYU/6gMFkcGGOhRhZzA2D052Phrkpz16xdCuO+CY66iSGNoXxAsa1yvE8
	 aN0agcoMd7gT0YbUMuM9mIGpJaDxlKkbJMjE36bHKvsXdXm1Dsc05LPNPE8MBDY5Yjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3308F1F000DA;
	Fri, 18 Dec 2026 17:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615532;
	bh=cwujviXBLN+cpB9j9TCcExlySECFSYUFlf4ggs6DfXk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gbqvc19Zu0Filb41HcZs78N/G1tV03xBBitIxV5d87M0boxaasUYxx9XokLS3Dm6q
	 iwaY6RMKcRGezd6Z9Ms0VacaSeOXgGzXR1HLnj7bauQub/aVAZZO+F2lltCOucIFN2
	 7znZpiT0PlowYFoNCA7MM7naLkDozT4YZpramprj+F/za5uPEdMxUzXtpq8hmgttru
	 r2jimg0BGmNDqphUZE/Jt5PKV11/151ql1OXNIIVepbJejCjfSRKp56jhLHZNJ02Eg
	 IZgtqP8EKW4iqwOEaE6oppU+/N7p/Ae3HkoFSC8NsZbZyG8Nli8cRlb0ttUR5TTv5j
	 qiNYX4rfiXPiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AFBD955416;
	Fri, 18 Dec 2026 17:38:51 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 01:38:47 +0800
Subject: [PATCH 1/2] dt-bindings: can: flexcan: Document the SpacemiT K3
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-k3-flexcan-v1-1-420f5025a676@gmail.com>
References: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
In-Reply-To: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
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
 Peng Shun <pengshun2007@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615530; l=1026;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=6CpGTU0FbAMBJSH4HTeAHW3sCyfhql469UVmCJKfqFQ=;
 b=6Tr6h3SnX5xqbRIRTrENKdEneTdJzq6L9ULYHD9rhQjnYv+v+V43QfuqSdqkPJYe8PVb8xbe3
 6nwck45LSf4BJCWTAYTgS0u0mUMCBVYctN6UoBzM11ZDFwDYYwPcS2p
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
---
 Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
index eeb5272..f28caa5 100644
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
