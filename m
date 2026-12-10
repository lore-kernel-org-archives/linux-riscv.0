Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11150606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bFm7aYd6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+btPi9U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=ws0UHM95gENfTO5KL/luI7gP5ckiaq/dZ6sAV+uhKx0=; b=bFm7aYd6t+cq+XvfsqqRiBq4Ha
	tt6KiYcM2MUad0oOolBDy8sls9INTZA2a2/PBzWgflEU44gTRAowC9dBijRZffLdIo5hGWPDBVMQU
	JKwap2B8NGRzsgzdp88ugrHTl6CthknWmgxucfufs3lfBg0+CDZIF+Ip1rBJtVhwoVeueVuY29/Ik
	Nf8pE0FQ9s7NVWC0OTpQbUN1Q6tQZ5cuioLxb+vhLx7a7Ip4k0uvZURxwol4SFoZAtX/u8k7Pe1SC
	syZXxly1EW65Tp7ytRskhxppJ4kBq6xi4EdLDsCSZEe+ObWywPAuI1fb5lqzybam44NP79laZdod7
	KhrppyMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnGU-0000000GpF9-0tvn;
	Thu, 10 Dec 2026 23:09:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnGT-0000000GpF2-0mis
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 23:09:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CD0A143770
	for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91ADC1F00A04;
	Thu, 10 Dec 2026 23:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944168;
	bh=6ZNDlzOo5ONFIz/l1Wfu30CkqkqyY031AgEUctMJpRo=;
	h=Date:From:To:Cc:Subject;
	b=c+btPi9UM8WJ1E1kZw1pcsLXmKiSu7o+/JnrLf4DEPkBNQR3LxEieoE1JImpSX21T
	 q85qgx72oUJ0go0XESMjiu729dscpmUbopZddYBn5BCD4vlzZuvo14KiPD4NvI8pwg
	 h1inZjm0Xcy2wEMCSqywiHZily96hFkJ0V2nrzIgt+jCt/EUlsUGGlMpboVhu+3eZP
	 PDX2f3i1TfxMo2Qwczq4efh2Td7Eu/dHIRIOhhXmZs6V8Tcfi2rqhqgsncqhDUIJMq
	 9YJiOQMtLJXY6LOpKTu1Id9mVJLAKb2T244qX7KPXbt6IxLVt5p5GcTkhN98Xjuyat
	 WNSQfZrZJ5OCg==
Date: Thu, 10 Dec 2026 23:09:25 +0000
From: Conor Dooley <conor@kernel.org>
To: soc@kernel.org
Cc: conor@kernel.org, jic23@kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 1/5?] RISC-V soc fixes for v7.5
Message-ID: <20261210-skillful-opt-ab6b1eb1680b@spud>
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
Content-Type: multipart/mixed; boundary="===============2909785972906271301=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2909785972906271301==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="NKk1K59A1tZce7Px"
Content-Disposition: inline

--NKk1K59A1tZce7Px
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey folks,

This is basically a fixes PR that never got sent because I never got a fix
that I deemed required sending the PR post-haste, and can be merged as a
normal part of the merge window.

Cheers,
Conor.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/ riscv-soc-fixes-for-v7.5

for you to fetch changes up to 6fdd47bf37367d2b5fa4318a8ab5b7477e71c8f0:

  soc: microchip: mpfs-sys-controller: put the flash device reference (2026-11-05 18:38:35 +0000)

----------------------------------------------------------------
RISC-V soc fixes for v7.5

Couple of fixes for drivers that probably came people using LLMs or
other tools, hence I judged to be low priority. Two for SiFive's ccache,
one for the system controller bits on Microchip's PolarFire SoC.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

----------------------------------------------------------------
Avi Weiss (1):
      cache: sifive_ccache: propagate IRQ count errors

Wentao Liang (1):
      soc: microchip: mpfs-sys-controller: put the flash device reference

zhang jiao (1):
      cache: sifive: Add bounds check for interrupt count in probe

 drivers/cache/sifive_ccache.c               | 10 ++++++++--
 drivers/soc/microchip/mpfs-sys-controller.c |  4 ++++
 2 files changed, 12 insertions(+), 2 deletions(-)

--NKk1K59A1tZce7Px
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxsxJQAKCRB4tDGHoIJi
0mqKAQCGpWfGNzsESFVJ8wKQ4LR1Jc8DwqEqY2vvQ9EaJwCSvgD9GhHdf/eXi27u
MmYqz74phiQamSndZJx9oKYrEqcQiQc=
=FyBp
-----END PGP SIGNATURE-----

--NKk1K59A1tZce7Px--


--===============2909785972906271301==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============2909785972906271301==--

