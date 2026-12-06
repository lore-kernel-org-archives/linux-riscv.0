Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A699606A336
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LdjsUI0n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ9YVTak
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L0cPP1bOj5o/8h7oD+2sqesKiV0M/aIiLbthpZibv/4=; b=LdjsUI0nZQbSfG3cH4tJlMZ76A
	Ily9KognFWXBMYQiGlAXc6wfqYeBob5za4NCNTUeLurApm4wbPqXgZrDVkof/nhiOn75VMWNJchtO
	GvHiQ9zm181CxPhcx4lC8Fjqq/3GDk98Zaj7UKXA1WU+/8p7ugj9+TCV/nRMRXuEEqBljDbqFw+Uw
	l7kDb4z8fSoNydBp5DVunjGnTVgBinwe2eDt89RXH6otaCZchklyrPbrU3tCIzHHDi0g/mPh8UYiL
	kH0SsD4h8SAz9k3jPgdzBFHvk357tS2wnYMMs6XLZC5qiHDR27RjGlKlfXbzQDBGeYbPj24FM0Cbi
	IL2zSdDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLv-00000003mD8-23pe;
	Sun, 06 Dec 2026 16:44:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLp-00000003lvJ-1QJD
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 934C2450D9;
	Sun,  6 Dec 2026 16:44:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575476;
	b=oJPrT5+7POsEGCy1BcYD2uj7MxSmq8bo8U4ZI5XVRHj3O8Q3M1Rn4eT1irl7fGGYIykc
	 ILIG7dGzLDw00daSyjhCAL+6iJYOnHgASRZ9IvxXKPyORjJaTAsTitBEQWD30eirCvslf
	 QuxTPFWMgFiBKK0F4DhcDqiHZoXWjqvqELi8RiJSXtWmnR0QslDMJf/m15VosY2TFgux6
	 JrlIMJ+jbBuhhwV6jP0VI7dtusKtYS2KVDQYXU6l2b+Wq4DEcs/R21eEmoqcxsf+2efwd
	 tXjhKhOb30q35II8Y6Va6IlkCvWLrtKR448jRH0ydbdrqp1RtwTe67TtnvocgVKUYJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575476;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R3R51vj3PnvR9x3DZNbg0wPIFoM4tkhNmWTgSiL8GTE=;
	b=11RGi4QmoV/LzRnVr0i+QVktnyMnv9ThzAMNOTLjDbrf3X5nj1zx6+S58rDh7hN8vqLA
	 1kt0eosPu50h5PDQtBH37v86lMc/3XOrzpuh5wa1Uyx7lXxpvdFwh2WXkZiiqtFEM8CQV
	 2EOo3zsPxQ2rQQ32OlJRitG2ODAEwh2E9OGD33cfpeojRq9DYuyo89XSmMtKtHKFSn5ZL
	 RdlO1LbMDZ3c0GCIRz8bN3QrC+AOIhDnVz8E2CRYuyIbzIOrZyRjKSDA3hZDuT/oddKaZ
	 Wtxdp53595pjBMvUMPD6JmkKE0zByNVOprLESg8UEMCy8uf8tm9p20lJuEVNEzR69iA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76A581F00A10;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575476;
	bh=R3R51vj3PnvR9x3DZNbg0wPIFoM4tkhNmWTgSiL8GTE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FZ9YVTakrPD/NPjkU5bVsmZXsX81+WG7hubN+uIShryGFXZVtkVryGdldLjTao/1y
	 mFoeySej9U8vQWQeR6T7xTCbfUCHd9FynXoDGy2DuuGrUium3MrVDPD2B3WHbtC2en
	 gAum961DlZsmxhjv+WPvQX4BFtN5jcJmTkyR1cq1kPohX8Br3H6hoUIEKOFLdT3q97
	 XSg4qhlr6BXw6po1f3HPsF1G/M8rJLwMbm7wOjqAmXFeEKusTL2RyMwDINVTFQx5UI
	 o8X7Y7shOg6mWDtfdLBML/9wcHoHw5nJu/XU0QubcVCBiGpkmS2x1Yo3gAZDza73CX
	 vBwZzUuszVoyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F310050803;
	Sun,  6 Dec 2026 16:44:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 07 Dec 2026 00:44:20 +0800
Subject: [PATCH 1/4] dt-bindings: interrupt-controller:
 thead,c900-aclint-mswi: Add T-HEAD TH1520
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-th1520-aclint-v1-1-44c738580a61@iscas.ac.cn>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
In-Reply-To: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796575473; l=954;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=F0Y3UJZ1mMw9LBbdheICvpK+2iWnCbDyHH9QFnBNW5g=;
 b=l5SVHi1a/LcJSwB90YbADwIDGUt1IZfMHY+6CaVA4F4cZzGhI1I9gFdeRKxYNirVmBPe76cZz
 sFhB7pAXNfBBcncLd7p2eGdzF26huWmcJCeCnRoMb8XzSkloahKa62K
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The T-HEAD TH1520 CLINT uses the C900 ACLINT layout. Its MSWI is at
offset 0. Add a TH1520 compatible.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
index d17f5613612c..c4c9f26b69b5 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
@@ -17,6 +17,7 @@ properties:
           - enum:
               - sophgo,sg2042-aclint-mswi
               - sophgo,sg2044-aclint-mswi
+              - thead,th1520-aclint-mswi
           - const: thead,c900-aclint-mswi
       - items:
           - enum:

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
