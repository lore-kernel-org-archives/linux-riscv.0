Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4034606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 19:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hbRr4aKa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVU4fH5E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1qrseNFqTo0mGDjg0so5r/UjQDrP12vRaAiGdWZp/vg=; b=hbRr4aKah4/GlGW8GCU/4VzHw6
	d5ycJkW7hLLiWCMwHBLE4fExbsHnHyItmIJVBje2AGAKs7QV1k0Ika77zC++F5HsICej+4n74gs4m
	TnuLFB517VyKd/8Owv8yuUi/WyA/M3KEspZekKn7gNaxmKjZzQQIFelJzvd2RVPZ2pX4Rz/ltopUs
	3Z/lDD9tB54+msWngBflAIp3WdPK0ktXbUN69iRTG5tE7x8qSBFonAv/HhDDa26/Lhq8eNc7lXnkm
	1tAfxoi8V90nui21ovmBoXQ4LSJ+IwP/vcotCTl09UGrzfjgpB9gGtyDFBgMFCBhyou7FEpJTR9nl
	srHTcECg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYJO-0000000BUAa-25xD;
	Tue, 15 Dec 2026 19:35:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYJN-0000000BUA2-1w92
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 19:35:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A61EF6260A;
	Tue, 15 Dec 2026 19:35:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 179761F00936;
	Tue, 15 Dec 2026 19:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363344;
	bh=lQCO/P9JeAxCaLDpQHX7iUVh2MGsxoxoSEGen3espPI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aVU4fH5ERU1cWoE2ahK3WKa614Pb/lQJLa5XHg7yXtf30H/PFDVZnAnzbsq7L2UwZ
	 RqRTNhCpjjdJKu735QLoGv3+Cyt16IM021EdKxnJXEINqHPv7p5kfMM6IC7pdyYUX9
	 ZxQGhR5Rg0+w462BmE1yuEN9bz18zO74fV/EQH0C59jKPpj5KVyef1ptZi4KSsw8xZ
	 a81jLBxxp2GIVevlaOfEn88ra2wUUc5nqrtKFPw+eBSlI+SsQ00UQrQCiwEgKHIbZz
	 DpXWQfFObTAxM4IfPs3mDByPnNEL3Mf2993BISuieQ61lhCGAOBd4M7KDlIyoX5T8z
	 EhfQETWmO6Kig==
Date: Tue, 15 Dec 2026 19:35:40 +0000
From: Conor Dooley <conor@kernel.org>
To: shravan kumar <shravan.chippa@microchip.com>
Cc: conor.dooley@microchip.com, valentina.fernandezalanis@microchip.com,
	daire.mcnamara@microchip.com, robh@kernel.org, krzk+dt@kernel.org,
	pjw@kernel.org, aou@eecs.berkeley.edu, alex@ghiti.fr,
	praveen.kumar@microchip.com, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: riscv: microchip: document Motor
 Control Kit
Message-ID: <20261215-sulphate-imply-72d1ac95e179@spud>
References: <20261215103242.1039298-1-shravan.chippa@microchip.com>
 <20261215103242.1039298-2-shravan.chippa@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261215103242.1039298-2-shravan.chippa@microchip.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7117270564514900330=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7117270564514900330==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Ex+VC/wR1bPAg/bh"
Content-Disposition: inline

--Ex+VC/wR1bPAg/bh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Ex+VC/wR1bPAg/bh
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGWjAAKCRB4tDGHoIJi
0pD/AQDuGya0XWGZbFl8Y60SRBLwMfLu0sq8QwV8tBc0/1xH4QEAtZsEix5NzkDB
6voFuXDtPTkkQer5+P5xc+ic8n1iOQE=
=dxGk
-----END PGP SIGNATURE-----

--Ex+VC/wR1bPAg/bh--


--===============7117270564514900330==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7117270564514900330==--

