Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4969E606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 02:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RqEjWbAp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+u96osi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nnXGDnfCYBr67DX4Stt26wL084AKgg+nlla/srgzW8w=; b=RqEjWbApu196jntuKUAkongT/l
	dENqeTwPimvZWzAA2/JuFXRlHdNzCcIIR6e1UDgEY0Dg7TLvSA+WxWhUVtNSD1PgCQELT8ep4/7Bd
	0G+O9ler8c6IT6cIQ6xDmdlvq9UbOIYEDQx4urjuCT/XWFLNSsAF4fyJCYxigku0REcTrav5jDY1C
	6qHMYNAglYBIL99y6jr8R6x+GyTRN/lCVu5PM0c4twRd4ZkcOzTtfjxk4mO7EqDozUa0QSFJnV1IQ
	k8SgxZ3gNnkkdgO6zKXbtwGvrQbOHSgXy0JB19bEPEfKvsRA5ukolqE4WlvEOrbwBUAdugKj0awre
	VYZYXSvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwE2-0000000DBso-3ELM;
	Thu, 03 Dec 2026 02:07:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwE1-0000000DBsi-2lzI
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 02:07:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1F11661220;
	Thu,  3 Dec 2026 02:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A7011F00896;
	Thu,  3 Dec 2026 02:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263628;
	bh=DpUZIRCVb57f0CPrKccHz0Go7ycSgcHUqObm51WBnHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O+u96osiPLgb0tSrFcrPOFnswRQMide1sO8rLbxiQzo+QaWYMh8QUfvd3spmF9V/x
	 5vEicbrmdYvLmlpSoqaZktHEN9aziP9oj3xi3varKc7d6PkO+ekD1W8FpK+DPDvQhZ
	 9vb2clb113SuRwBM/L7IjyO7yWpX0H9WQXUqpC2KM4tIPq5R06UV4VL26gRTX+U9gj
	 ENpkNfwPI+3wYSerBL5WwDqqajGs8MMtRZA4jrg+svYzixMhYQ5HWU1nBK6BUges8n
	 fQzTLvci6flq+a0uB3ye/azwlV8nN2aFj7DN6LFeRjA0yFqmtbbs7tn+O8tcOvWfsG
	 EgjBY5guH04gw==
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Sandie Cao <sandie.cao@deepcomputing.io>
Cc: Yixun Lan <dlan@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/3] Enable USB and SD for Deepcomputing FML13V05 board
Date: Thu,  3 Dec 2026 02:07:02 +0000
Message-ID: <179626343260.1495621.4156333199166387085.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261117054324.1048767-1-sandie.cao@deepcomputing.io>
References: <20261117054324.1048767-1-sandie.cao@deepcomputing.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 13:43:24 +0800, Sandie Cao wrote:
> This series updates Deepcomputing FML13V05 Device Tree: Add P1 PMIC
> regulator tree, add USB controller and USB phy, Enable SD card.
> 
> This series is rebased on next-20261116.

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/3] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add P1 PMIC regulator tree
      commit eefefe2fbae8f84f023f77e69026894f08a5b6b9
[2/3] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add USB controller and USB phy support
      commit 019be69ebeb5e52f2a98522b7941ae281710721d
[3/3] riscv: dts: spacemit: k3-deepcomputing-fml13v05: Enable SD card support
      commit 7b981cdebdf658387f03632b343b78702b606167

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
