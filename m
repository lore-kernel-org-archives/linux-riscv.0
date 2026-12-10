Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77E3606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 23:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ObVy/Gom;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAIGSvPj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=jwyI8p9ju5QRe6/uwAck8VZNOCkcfS507ioLyWYdcBY=; b=ObVy/GomorK8f3mjW6cui2W1Py
	n4temPK5K4c2vJMXYNLubOUSR77ZErMoKypRaEbVPhKVAIzEkKIljJnVTtQyH04YA1OgVbDJINuyA
	KB0I3GiB+k4DwmgAKYvyDEiPiHh2RkTTo6swR0wFErM3A/5JPO6cf+bYEbNXx7FSVB+UeDncV+5Iv
	rEnB6ptefPy3Dpc8l1H6/SXdZo6CeDJxAvrYV+379ttIT5vjNUNpSk8FEMW2+8F6kJlUg6ebXzpGt
	KPlvDSZAQDm8eY6vWkaSQG1so00zqQoCJHpKPx5HhYjMKy+/P+C20paIRlYpFRSowmjcJiWI36S7L
	zxF1KnLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnLg-0000000GpaD-3ReC;
	Thu, 10 Dec 2026 23:14:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnLe-0000000Gpa2-296o
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 23:14:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1135F43877
	for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 23:14:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7931F00936;
	Thu, 10 Dec 2026 23:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944489;
	bh=fPQZj+6fT7CbBs3zIziFqIS+HNqxj9ozf946fGfNuAs=;
	h=Date:From:To:Cc:Subject;
	b=QAIGSvPjphyeErRQrn7BFnP+rYY9v4xnysksVielQpukY/lQOVCDo7w+8bGTuF+K/
	 sBdVLfT8IXYs39dleCZ9us5UjJ0i1BjqZ9Q7u34c3wJPhd/Vr6+lF6iHhRX/DzolOY
	 nVWN0RFfsEjzLapbPQrXV4Tc50tODsnjGybAOjuasehM0BAb0IBcwv+mzk1O0vjjSq
	 /RutU5fWhIjIUVoewqzAIerIBs8M2YKM0A9A/InfJ0P4vXaDrn3V9Abu6xwywwZsoN
	 08c47g1cF5sxYOQT6Meal41GhFK6XLwfeJViY0NLE3HfeVTcj4wvqZpa5T14fzzNLo
	 9Q6X0pXrJZ9+A==
Date: Thu, 10 Dec 2026 23:14:46 +0000
From: Conor Dooley <conor@kernel.org>
To: soc@kernel.org
Cc: conor@kernel.org, jic23@kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 2/5?] standalone cache drivers for v7.5
Message-ID: <20261210-copy-dizzy-4b95b571e308@spud>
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
Content-Type: multipart/mixed; boundary="===============1471231083982164071=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1471231083982164071==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="m42tVaf30HFejGnM"
Content-Disposition: inline

--m42tVaf30HFejGnM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey folks,

I feel like I am constantly repeating myself every release, because I
seem to expect stuff to land that does not land and my PRs are tiny.
This time around, it's a "big" patchset for the ax45mp cache that I
thought would be ready but isn't, leaving us with just one patch..

Conor.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/ cache-for-v7.5

for you to fetch changes up to 4d61dc7a31fababc1cc19d147a6f0951ef5980be:

  cache: sifive_ccache: Enable all ways on EIC7700 (2026-11-05 18:44:26 +0000)

----------------------------------------------------------------
standalone cache drivers for v7.5

A solitary patch to enable all cache ways on the Eswin EIC7700,
because firmware does not do it.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

----------------------------------------------------------------
Pinkesh Vaghela (1):
      cache: sifive_ccache: Enable all ways on EIC7700

 drivers/cache/sifive_ccache.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

--m42tVaf30HFejGnM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxsyZgAKCRB4tDGHoIJi
0o1qAQC+aZMlFBDIzVqvr1/ULjKHL1rgLE3B/sUIEmHur7+mKwD/Qa5aGQ8KDZwV
n91qedE+b+R+vXCWU8waQbwB1dkfAg0=
=B7Ta
-----END PGP SIGNATURE-----

--m42tVaf30HFejGnM--


--===============1471231083982164071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============1471231083982164071==--

