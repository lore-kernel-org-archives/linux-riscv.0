Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABEB606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 20:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dUmdKgj4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxErvlLE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fyq8fL9S2vbt1e74TY7g80RHdp3zZKEy///sJUy/89E=; b=dUmdKgj4dnbeoQ/u51LLiwtE8o
	8p/cY/3mgWIl6QUw44VHo0lwH8u9qJS7To/djXDhUxXrx9lCXzC9izrDmlolD/XH4pzpqAWrf4+Mb
	MpjJaf/IiODmuinUBFSvylQN95GYCgNR8xxC6Tli964Z1JQGgMTFA799z4a5+nBhLUVLR2XHyywPK
	nhDqN7XsvlNadqkVhQ2Fgtm6vP2Vom1/I9o52UUG6p7JOT0wBxQ4AwS5TI2N16F1q6WljQbUBNXnE
	NDXES0w1gduUOwe8PNjIlJ2gqfYqLYcqH4h1XV+vAbWJ9olxye37u67+7GduM8XTB604JrWeYfj13
	nn1jxsew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHp2-00000000KuI-3xm4;
	Thu, 17 Dec 2026 20:11:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHp2-00000000KuC-0Ich
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 20:11:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 27B0160120;
	Thu, 17 Dec 2026 20:11:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AF11F000D9;
	Thu, 17 Dec 2026 20:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538286;
	bh=df5rhVnFwLxLA9NKUd2F704rkQcmIxKsN9RKYD/H3Jc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IxErvlLEbt5/8pG//U8DtzjqwKCDVZcfwynPIvelTv+l9fFDsBDpw3A4Y0DtPATH/
	 yjJi11J4jnGb9lUV5lvIF3Nx4bnYXWkYQyN3LGu975xYOki6gPPUAv6KIKvPig52UM
	 S/PUZ4HuA1zkXpIHFyVAv9K3E7O2kjordgjUu0Su8EwWBNVwYyzsSM8d3jHwoDuqBF
	 ysydHspZ7pF99cqDmal0KloevOfH1W6AfvumD79xTu69xo3JM1APOd0x+aXHt+G4eV
	 E5BKvoqC1pmIWCgom3QS7dJRWoZcgKDPt6HEWjvu5tkwwj8eE0HFFFfx3vZTqHzIiq
	 F+AJ2+v71c94Q==
Date: Thu, 17 Dec 2026 20:11:22 +0000
From: Conor Dooley <conor@kernel.org>
To: CL Wang <cl634@andestech.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	Ben Zong-You Xie <ben717@andestech.com>,
	Tim Shih-Ting Ouyang <tim609@andestech.com>
Subject: Re: [PATCH v6 1/4] dt-bindings: i2c: Add support for Andes ATCIIC100
Message-ID: <20261217-unbeaten-enlarging-f6806434592a@spud>
References: <20261217134125.370158-1-cl634@andestech.com>
 <20261217134125.370158-2-cl634@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261217134125.370158-2-cl634@andestech.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============0250505681760100752=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0250505681760100752==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="I5Lx88T2i3WJHAjU"
Content-Disposition: inline

--I5Lx88T2i3WJHAjU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--I5Lx88T2i3WJHAjU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRB6QAKCRB4tDGHoIJi
0km9APoCJiGsg+u0ygsxX6uA1HrhHeQPSnwIXd3aLNukm+C1bAEA1Uus1fTaBRSH
TMNLAC3sLznlDfa+nJElvKDnkMGvygE=
=aKFb
-----END PGP SIGNATURE-----

--I5Lx88T2i3WJHAjU--


--===============0250505681760100752==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============0250505681760100752==--

