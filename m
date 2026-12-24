Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9E9606A33C
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 10:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i2zj8gx+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3Hd21qI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Kf2OYrAdFkjW9txGixt4uYmhxpVXzwhyHO6xD+nTowU=; b=i2zj8gx+FivXH9L2W0PpKIWEtT
	XnsQBdfVMABOLwz/cIaTV5YsZbUdxDhlCnKrDIoiIRX4EWI35X+oHQ3SF4m5jNV5Mj6tYuUgShI3x
	z3nQDL9hZgmPTY586+8uKkVZDPkborXkjvdnSawTheBLYjDhcDnCncFKqqBxdIKEg6+Wr8WqI7dmR
	VdXRvIPzq6nyy7/AqHfyeAqDY7bLBKgKjG7CWP0J0rLuGTRhsDyeVzyCmuVU3Y2Vkh5rAJvCJYMVM
	1O9zTPqQZFwckyYdmI16O1g3oVm+9WrQxtWUr4qHcwYQlDLBTlik9R4wpPaPz2BLIhyoFfAC5UOo6
	Xpwb7Utg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfmR-0000000ErPE-24Of;
	Thu, 24 Dec 2026 10:10:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfmP-0000000ErOJ-1tjI
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 10:10:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93FBE612A7;
	Thu, 24 Dec 2026 10:10:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF9F1F000DA;
	Thu, 24 Dec 2026 10:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107036;
	bh=ALUJPSU58HzYhcmJJq866ZFb6rmZ3we+02h3WOxPBcg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f3Hd21qIXTo+RZzHkGym/WVEVUCdyUBibqMNpyxcnvipUj92SkOFw3Vc9aSa0ZKDU
	 X8AOCCG1GOB1hur2ae3Pmrg+Z7deX8D5BjiCWCabMc2UuOhjPjIjV/DeVrU7mVQY8h
	 TK0hKCX1jRMup8PK0iQ121rFIH6YPnZLdm9LMkIw2EawF5BPKqxkRTLzjwvEtDPk2p
	 PJa7Ev7aiL96ATf2ruaTqtLGGQGfikAGQvXj3mAh9eMxBdg0mBE7+ce7q3ku4aXfeb
	 UKh891+HIV7KK6kkfcD9UnuvUeB5Xs5NxzOhchEtN7iB/Ef5eFEzcCGXxB6nCv8TTx
	 oy7CcxZvfokHA==
Date: Thu, 24 Dec 2026 11:10:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Han Gao <gaohan@iscas.ac.cn>
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
Message-ID: <20261224-sloppy-stoat-of-joy-8d669b@quoll>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-9-f0466c2bda53@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261216-sg2042-pisces-v1-9-f0466c2bda53@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: linux-pci@vger.kernel.org, Lorenzo Pieralisi <lpieralisi@kernel.org>, netdev@vger.kernel.org, linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <unicorn_wang@outlook.com>, Yao Zi <me@ziyao.cc>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Manivannan Sadhasivam <mani@kernel.org>, Richard Cochran <richardcochran@gmail.com>, sophgo@lists.linux.dev, Daniel Lezcano <daniel.lezcano@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Brian Masney <bmasney+clk@redhat.com>, Paul Walmsley <pjw@kernel.org>, Stephen Boyd <sboyd@kernel.org>, Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, linux-kernel@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>, Chen Wang <chen.wang@linux.dev>, Han Gao <rabenda.cn@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:45:42PM +0800, Han Gao wrote:
> Allow each SG2042 PCIe host controller to specify its local NUMA node.
> 
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
> --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> @@ -34,6 +34,10 @@ properties:
>  
>    msi-parent: true
>  
> +  numa-node-id:

: true

You do not need to redefine standard properties.

Best regards,
Krzysztof


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
