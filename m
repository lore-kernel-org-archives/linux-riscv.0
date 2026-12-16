Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BBE606A33D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 12:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SPBwDUGL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giM2aYqv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HZGjpr3w3l/pRVNpPYoT+nxERusvUhoDGH3ouikMbUg=; b=SPBwDUGLuNV3ayE+x/QNm3iTU8
	Yi2Ls4RNJ1mAFsDlE6a8ZGKJh24wVlG9uRUPU/IEmvYxyNToogPogMPVBioa1I1fzfhs29dh46fpP
	txWoFTQQDaAPR0MyhdP4Uba7+oFCitneiULJo0J+Tp2JLWnFnvwNhDPFP5n6REvvD13frYZ9ImC7c
	ZPWzhab0HKsc4hNgf0PpF7CuCaGRfqkVgbMHnNbFGPRIm57MIgq5A7buUF60ZsTsiJzfrpnpVw5ts
	vRvwWz3YEG6D8H1H9Yh4yWVpGTl8TOkMARPdi5kWU6fPnwWP7HWA+Au9riuOdXezB50zuuIE28QTW
	tu8T951g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRX-0000000Dl6O-3N61;
	Wed, 16 Dec 2026 12:49:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoRW-0000000Dl60-40dx
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 12:49:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FD3C4599D;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425354;
	b=hp1luJpbdCisiO49FJp4xCmnGuMP6/b2Ri4V/kmiZZyh5QDFBj9Vpo4vEG1a5C41eZfs
	 ZRYOkqW7fBPBgmKUlVkjzH73xxFAiy4RB6PGTXwx/whsKi38T+x7Nx1O+CMrAwysvGf+1
	 z5rnHK2NZm7xqaKMS4BYUOsojcyUlbrkJQevcdrfzJmiZuw0ZmQPK5nWl0TN5SCKfx1Vz
	 1huhlnqz5QVodu3BsoHby3ECJNIZo67DleyhiNEWfuBvNuVb5b8HPltRcQk7kXM4w34wd
	 tAjJmasbRh7TDb1EExdpUeXC0+ovTfZdMHN1agcMf7XLU1hLvOs15rUc/wY1/vwchTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425354;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hmUS0/oXtwz9fEpIGvqUmN0uvQ0VCSo0t3APWNiZ55c=;
	b=IA1baofhN5MT3iPwzOD9A4uK/UuRRcfePhkVfiXj0taV4STtk93WDAMMJiNQPii+LUgc
	 +p7WGQ3r8MMtUHIk233F491eHr0ZQ1S5+Xp6Lzt2GKQcjS9EzXRMS+mftyHPBXD/yrydt
	 3I/TUeR6ZkZIbl6SY48J//EmJBz9LVr0o5g71j9N0kn74UgB1JcS805JMcGWfEiirJlOH
	 MFu2lgZf4ulGmpsuu2hidrpr1OtZosmU00m37m6+Xu0ipgCLNyEQgcFmbS+rd6aQUJMrS
	 9WgwkKRwwIrWkLopox4GKw0A1bWvApogPmRM2YrZ4rcbvPYZHMAPEzimLqo0Pvulaiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4E521F01562;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425354;
	bh=hmUS0/oXtwz9fEpIGvqUmN0uvQ0VCSo0t3APWNiZ55c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=giM2aYqv67tvHXLNhcjvvzg1fOsFiNj5sU8xO3qDZr8Bf4MIrA1Lya2hBaZqIrKrs
	 JjWj9kuBYET6Bur3pbtgaktiWkmQN1v5/UbRfprO/QvMf30SBuIj58bEPzcF4fb373
	 m/SDvjbdd+e0nGsoSrF0U+MW8OBz1oXRyo4esvWYVpxn4zhUm/+tg/+Zef5P/WTrGL
	 afBqIyi86mk6HUY8GIMHIqgR5PVXcke22V3rRQffSpuy3CTh0fwP3Nbx8jjfpfoZtG
	 ZBtznTTGXs7ozXZD+ZC6o3TSBEjEz2p0IR+uQelUwh3amVthZ97GYJNAxmkxXpzXeF
	 ZvzGuc2cjsMGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DBD5546A1;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:34 +0800
Subject: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket SG2042
 and the Pisces board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-sg2042-pisces-v1-1-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=1060;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=EuGOC0Icmd+EP6HrHvzxGiMSIFrL86V57k2XgKmFIMg=;
 b=0uWYVs7L+zzK1FNxUP1jA4RUt8aLQL7yjVKI/AHbKb5gtLiS8yuojMZkQuneCBOMvMfPJX0+M
 SUPQzcF6nj3A2fHHc9Ey9g//6Go/GL7R2axwuV6xeYSlA0LcUiH4y62
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Cc: devicetree@vger.kernel.org, linux-pci@vger.kernel.org, Chen Wang <unicorn_wang@outlook.com>, Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, sophgo@lists.linux.dev, Yao Zi <me@ziyao.cc>, Han Gao <gaohan@iscas.ac.cn>, linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
a dual-socket SG2042 board from Sophgo.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4fcc367fa1e017d8 100644
--- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
+++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
@@ -50,6 +50,12 @@ properties:
               - sophgo,sg2042-evb-v1
               - sophgo,sg2042-evb-v2
           - const: sophgo,sg2042
+      - description: Boards with two SG2042 sockets
+        items:
+          - enum:
+              - sophgo,sg2042-pisces
+          - const: sophgo,sg2042-dual
+          - const: sophgo,sg2042
       - items:
           - enum:
               - sophgo,srd3-10

-- 
2.47.3



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
