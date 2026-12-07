Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C57606A322
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lXPiKtCU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQHbuuRq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=omWCD6suk7Xc91BItgY3KnsHXu815J9cC1gyeZVAggU=; b=lXPiKtCUURYDBHE2WWz8RUjjTm
	YG6pQBFuG87Yg0H0bit+Z/f5B33mTmhWjR87ZOg1JQci5IgrhnjqbB7YuWq0HNIFI6FL2hFBsOKz4
	HWuqY130x9KrVP2aERYqtjV0chTg0uIu89lXF9PsPA3X/tVq23Z++ext6Y1Ex89uAV9e5yF16fyuz
	bbaZwAmsiFiYn6WchIvqPPl4ukoLKICaG5/PwDje2Sn2fqCD4k7CunIFxj+folRaAaCgr46PSOJjZ
	IrDEi2SvtMr3mZ93jVf5nZE5taTrKdEWMsJOop+zU69xOvULM+o6MnfWd+777k8FRq33IVxguexEm
	vLys+RTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIr-00000006MdP-0DmL;
	Mon, 07 Dec 2026 16:11:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabIb-00000006MHg-0MhA;
	Mon, 07 Dec 2026 16:10:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CAB6245143;
	Mon,  7 Dec 2026 16:10:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659844;
	b=XQGV9nZsRD3r6FzxW4xoUiHvu771ViB60h5+GO19BEc4VnppaHrNMOBSezG7aYKOXjNP
	 wpVhW4XA5XLpNFjTxHjh3PPx2HSrA9Esrly5ol5PnMWV6tVp/TAfDQn8wCEfDhjQZo/Nz
	 XJNIxj4FG4a/PlqimpLaViSIQIaA64neG38z10+E0LEkB9SAV0iinshSqDjDQfWc1yYn9
	 jdRdLruxR6WVHPSpd7MgnqmvbXRIXrq0cBRZleQV2q8w4voSvVjaVVgm2Sadl1dqEH9/t
	 vET2JsZhN+E1N7EZlQHuAnPntVH3bAiRS77NTEgY9UfFJwGk78ZbPGBRunQVxzLJaYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659844;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5zjX6VgjeDMqSWGEBPPl1HfBf5BUsZ+bvVoETRRyRBI=;
	b=G8v35Ixkmim/3IMJWfvH1FkRE4/XKi6XXTDBkoNv3fcFQA8iRNVFjrmDhfpouuFRIe0B
	 XrvDruZbiItguwMC6FNer90X0Qhp3jCu2ztOVRdmFV4SrTd+hG106TdElE+7ljcTSw3d1
	 uxhz2yD1oq0NHXyJdRoj1bK8MvRd0HUcaWEFCmRiIFwzZkz1kv+Gk109PzZpLqoo3rU3j
	 WPTvxp6v207WUjOQpA8LgK91q7sItO1LsjwNuF88ZZLytFxFj1sr/sUnAUD+TEiHqBK/J
	 vjBL9M768XSQQjpuaMtSyzkO5oqoXVqLvrHuDYliEcyNMixW5UbQN6dmThV5hY6wTyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 352E01F00A18;
	Mon,  7 Dec 2026 16:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659844;
	bh=5zjX6VgjeDMqSWGEBPPl1HfBf5BUsZ+bvVoETRRyRBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kQHbuuRqUq0+wdvuIcZYJFZGV8ZuNjrvgNwJj3pPaBIneXBV9qf8Wgtx+rm17DJU+
	 q7ElzHU6WsRi2LQjadH4HZPvrDncFJW+b4cWlU29ibCxEpNTTHhQGQJjCVWi0wxRSY
	 gPABb1mKn4KKelg9djTQHNAZd54t+ueep4NBfnjHcz2TLxXjWaqjMjYtGOU2z9o6/J
	 0oV0anvkTy04jKplNMAvCsdw85pZ6qpYO07WuIztfYOUnBOF3yveo0MLkQr1BFrqvH
	 VGBos4Hm2VGdD0HYjlbK0xf/YmzAubWbsyq6AXdo48e+1PYWPcAzKJRKlQZOC8hnjf
	 TlO4AHdsKb02Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C727D50E01;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:44 +0800
Subject: [PATCH v2 05/17] dt-bindings: interrupt-controller: add the
 Allwinner V861 ACLINT SSWI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-v861-v2-5-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
In-Reply-To: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Han Gao <gaohan@iscas.ac.cn>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Maxime Ripard <mripard@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=981;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=MYjUQbRg8blvb4ennUqP4dT3OWKuw6iztOL2jRktYYM=;
 b=klOWbYtAn7D+R3CJsSzaCcJ9UoUj3nnWxpLB8QHLQIe6Q/uzYeDESeVMkbmjqmrXzwHqVqtvb
 rx8Zi5ucDsJCKCb6Ea3/VdXOeoqG457BOnoqYZkcCBwlickHI0iHWd9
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
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, Palmer Dabbelt <palmer@sifive.com>, linux-kernel@vger.kernel.org, Conor Dooley <conor@kernel.org>, linux-sunxi@lists.linux.dev, linux-csky@vger.kernel.org, Paul Walmsley <paul.walmsley@sifive.com>, linux-riscv@lists.infradead.org, Han Gao <rabenda.cn@gmail.com>, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

Add the allwinner,sun252i-v861-aclint-sswi compatible with
thead,c900-aclint-sswi as the fallback. Linux uses the SSWI for IPIs.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
index 0b34ed5b4639..403e2bd65493 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
@@ -29,6 +29,7 @@ properties:
           - spacemit,k3-aclint-sswi
       - items:
           - enum:
+              - allwinner,sun252i-v861-aclint-sswi
               - sophgo,sg2044-aclint-sswi
           - const: thead,c900-aclint-sswi
       - items:

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
