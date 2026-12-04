Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69208606A32D
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 00:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lmsgQlSO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=in0UfI5p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ozl9k3Pcmd1EUPFVGfjnT/8O3/4dL/MXbeNbTRgqieI=; b=lmsgQlSO4bWEtieYjK4TfV78hh
	kS3L+atwjzypZfZAgMRChDygaTyNmwVJXIb1Yc8zZ5hCEsw5aILBjZXoz4bKBLHGmMA8pFf/C/d8d
	8WqTCdAm/wlqanrQNhxKHOALZJcJa4xrsmCUINHBUHsC1d9z6l5DeQt8xVZ0V7kjdyRUakG88CvuB
	fLIDppCJ9AIKRvaPIAp+CHTHrcffjK5in65K3KPzraBhkMaAMlwAsvkIFzoOMYP7bnZcNjE41a8xy
	vFJdpgaOPVeOojQ+oFFqz+M277PTkV7h3RciUbd7exx1Bpwxwp6Yq0xHXX2qqexB1D0rMzA1Oyr/V
	yf+jDZ2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH1M-0000000GFRH-41GE;
	Fri, 04 Dec 2026 00:19:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZH13-0000000GFFI-3TRx
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 00:19:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2DB1C61DC1;
	Fri,  4 Dec 2026 00:19:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E6EC1F000C2;
	Fri,  4 Dec 2026 00:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343548;
	bh=6zTcgF6wCSiSWQ+mNENdjQ+rU75SN7uC8kYs1fbXa2U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=in0UfI5pCQSgSIG4UyObsf7OpMggmIVyOLZ4XfuVDWg0fgYloW8XA6Fu2Kv9zR276
	 PHoKPASFehvzhsHJKCnU1sBkEuTaSP5l070B0+I5wJ0cV4MlS6t1ibwyzThgm3yCMJ
	 mzLGVpZSorze1c8HNXg5CnnJI29oyIHDRwdMEBCrcLhmHsB56AI2TFQYS/oIEpBRpK
	 TFkvYTsM7Tm4v9oDevF+mjxsZJl5WwicO1MkwLCFHjQvs2RQV6dr2DUpM6ONVK7BTC
	 IRs1CpjKA22XhqlwP93A1CnfsqG+7ppoBGepeJX6Aurqr2YYa95c9QWm1LoyIcITfm
	 dDhcaVXOfvg+w==
Date: Thu, 3 Dec 2026 18:19:02 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jiayu Du <duge1256@gmail.com>
Cc: krzk+dt@kernel.org, spacemit@lists.linux.dev, dlan@kernel.org,
	linux-riscv@lists.infradead.org, pjw@kernel.org,
	devicetree@vger.kernel.org, aurelien@aurel32.net, srini@kernel.org,
	palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, alex@ghiti.fr,
	p.zabel@pengutronix.de, linux-kernel@vger.kernel.org,
	conor+dt@kernel.org, aou@eecs.berkeley.edu, me@ziyao.cc
Subject: Re: [PATCH v4 1/3] dt-bindings: nvmem: Add SpacemiT K3 eFuse
 controller
Message-ID: <179634354242.1912410.2978491904051732087.robh@kernel.org>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-2-duge1256@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261129144250.3212056-2-duge1256@gmail.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 22:42:48 +0800, Jiayu Du wrote:
> Describe the SpacemiT K3 eFuse controller, its clock and reset, and the
> bank-based NVMEM layout. Banks 0 and 7 provide configuration and
> temperature calibration data.
> 
> Signed-off-by: Jiayu Du <duge1256@gmail.com>
> ---
> Conor's Acked-by from v1 is not carried over because this version changes
> the NVMEM address layout described by the binding.
> 
>  .../bindings/nvmem/spacemit,k3-efuse.yaml     | 63 +++++++++++++++++++
>  MAINTAINERS                                   |  5 ++
>  2 files changed, 68 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
