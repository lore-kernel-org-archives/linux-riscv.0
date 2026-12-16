Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF57606A336
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 18:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ak91Sq6y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV5UawPh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CcFtZajNx1uOaApUGT1rpVuwOWqqfmoBkWrUpql6qVE=; b=Ak91Sq6yeKj+41WfVmX7rXPS9r
	tkgGYbvTRsR+2uAkN9Nh7guS3GtCfs01e7GbS2Q4OQi9H06jHEMSAuzcvQSE2ifGJrc2sQ8dczkZT
	4W//XG+Fz7U2tGJGjllgwmY/8C/UToWARJOJx/+aUA52LQFtV+tjnBCI45z9cLuv89Hq2m4iXeZJB
	yH8FnzNjtCTNAFv1HdOJeLMod/WjJBx5++NZyy5G0lt4RiWQJhvu0SDQT5RLWRhUeHshYpwGLmcLk
	jYui9U/X06O/Wgjz9T3TwclOsC003vjcyH3bwHPdRolzxI5srxuPqbXPfJI7+MZDwbm8js5ubPQbc
	EiNkjteQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtXX-0000000EiuB-3jDh;
	Wed, 16 Dec 2026 18:15:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtXW-0000000Eitt-1KfR
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 18:15:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4AECA45D3C;
	Wed, 16 Dec 2026 18:15:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72BF51F01562;
	Wed, 16 Dec 2026 18:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444945;
	bh=oupT8XOTt8orP9b1rOQciCVCZ4iBTDlwmZIWGy4Ngs4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EV5UawPhj4buPcJWQucHLgAGYEwLvC8yoJ6CcI7ixuWrDbNZ6mUv7f1JQhv6ABUr6
	 fdfLaIeU18NMNu8M7wR0+wiMhTPfJvHyXIm7u6o1X4ZUAWn8DK83KcMQ3aqoDVFDt6
	 P2BiLIjI4tuzI5TAticqXY+io2reqUckvqrmmuMpJ1qikCrBgIQ2tIl9RfQoWCIVW2
	 HXxW3x7OxGweC6ZHtNQzJSlxHJUU0mHiOLg96PflDMiYhzBkD2pkQaxqiCdLqIbkls
	 BqOlooh/pNobYyke7lRTuG02Jq9zXa6Da2e43Okgqibcph588dbfitZhSxx1YNUAtj
	 jI9fFLk5NccRg==
Date: Wed, 16 Dec 2026 18:15:37 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Subject: Re: [PATCH 02/12] dt-bindings: timer: snps,dw-apb-timer: Add the
 Sophgo SG2042 timer
Message-ID: <20261216-thong-gentleman-7dc887c3b4d8@spud>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-2-f0466c2bda53@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261216-sg2042-pisces-v1-2-f0466c2bda53@iscas.ac.cn>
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
Content-Type: multipart/mixed; boundary="===============6959231116555255843=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6959231116555255843==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="lKrdwkU17EpWU+re"
Content-Disposition: inline

--lKrdwkU17EpWU+re
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--lKrdwkU17EpWU+re
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLVRgAKCRB4tDGHoIJi
0uK6AQDwiG0arRxVmmg/cUW9nFwoyCjPj9ACp3qT/nAoMSPjlQEAvdjFgvb7fsVB
dIa9HZCLJV/clnAnFd2a3FaJ2oxpgw0=
=DppY
-----END PGP SIGNATURE-----

--lKrdwkU17EpWU+re--


--===============6959231116555255843==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============6959231116555255843==--

