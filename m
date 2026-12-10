Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625B9606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 23:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=URkqRxH3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W545RCc0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=ekdMfOKPNr5MP+hYmCjhT8GD5ewT9/ye8nEBy+lVTW4=; b=URkqRxH32WeBbMcsiPdh5Zq9co
	GvRKhotDIaJIOpi9JF63cpkG85JRxdiY7MKumqIYOUDQ7XQfd8NWsWJSYTX3GM65Q9YKKXjJZch0+
	vYnhuzrAfVdD5rPJzxr1D72YoDxqashy3XCewVX/HgBOfTXqLIsOmzDbFo3Nb8qxftWv1rzJ0mw0L
	r5EC4fYI+JFYBbFYFmoL4NBvUoMuW/PBNmNLzTMe0ES53HDyWAXUMVZc8hMMXpCGRrQjrHGITuiIv
	/3xgBqrkbuMHdBSG99ZAP8qq5YrignPkAnVjMpXu9SzOCkJ7RjfiCKRkvrfP34JyZys+jsxKMkt/a
	sMWCOWjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnNs-0000000Gpml-0OVG;
	Thu, 10 Dec 2026 23:17:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnNq-0000000Gpme-2mTV
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 23:17:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C9E3611C9
	for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 23:17:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3161F0092B;
	Thu, 10 Dec 2026 23:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944625;
	bh=x/ozkckvKik202Z27mnRQ0QaK8YJ8ILZQsX0+j9A75o=;
	h=Date:From:To:Cc:Subject;
	b=W545RCc0fHrCVFS/BvbQmG2cZ0+KX6HnbEEN8obokQFIu4YB0xTVfAQlQihxuq1Za
	 ydF9w83ykM2kNt6FgYDSpwhu6GnUiM6zg6AWEn+ekarDXnPl1s2fZ7wlrlIx4Ch87p
	 cDz7urd7n8insIygDkwUpAujK6xSJcI10/W2WWktnrNxUgLkoG6BAwA0bk4qOL2wxF
	 UttSxs7OY8Z7j9fZ4rIAT0gjUFTzLOBbGSNYBsBEjZNnCUOlqiKgqfghUOoHdtvHEZ
	 ELHQ0/Miygg5HbV0anDNKg0CWI7ZbuhTso4K5o7Q6hB7fzmw8YW99PQYOmGnWBXMtV
	 NVw+1nFoMosQg==
Date: Thu, 10 Dec 2026 23:17:02 +0000
From: Conor Dooley <conor@kernel.org>
To: soc@kernel.org
Cc: conor@kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 3/4] RISC-V config for v7.5
Message-ID: <20261210-tusk-lifter-a0e659c563bf@spud>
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
Content-Type: multipart/mixed; boundary="===============7538174067690293970=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7538174067690293970==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="WYf74E39/qoMorh4"
Content-Disposition: inline

--WYf74E39/qoMorh4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey folks,

Another trivial one...

Cheers,
Conor.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/ riscv-config-for-v7.5

for you to fetch changes up to 58baba6fc2ec6235f79c1e6ef4c1ce1a8173f51a:

  riscv: defconfig: enable OpenHW Group CVA6 APU support (2026-11-27 18:34:34 +0000)

----------------------------------------------------------------
RISC-V config for v7.5

Enable the to-be-added OpenHW Group platform in the riscv defconfig.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

----------------------------------------------------------------
Marouene Boubakri (1):
      riscv: defconfig: enable OpenHW Group CVA6 APU support

 arch/riscv/configs/defconfig | 3 +++
 1 file changed, 3 insertions(+)

--WYf74E39/qoMorh4
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxsy7gAKCRB4tDGHoIJi
0k8jAPwI5YMXRrOkHLcB/YaYP6WbqzLieTTNOx4xmQ4It8ATtgEAkWwACbYZkVJX
UZpJ14efD6e9P5upGBwyAubd0ADKkwc=
=V+9n
-----END PGP SIGNATURE-----

--WYf74E39/qoMorh4--


--===============7538174067690293970==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7538174067690293970==--

