Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68911606A32E
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 18:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ppLm/dAs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNo+sbjy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eN6jiGxdj9NX2vfcWDutcqd1Jd/8W6A8qXhY3Tw6sTc=; b=ppLm/dAssNGtOe2NuJoghgZl/A
	azlJ3RY2lc22scE6i+d7XanQ8cU3hyD5HutDnjsJI49xRjCBUDcJcO1pZhmoJ0hLiywUyAbv8OszO
	96p7JGMWQCHm8JSmaX4HH+cOgTkdEuIlrLkNaLtO1HIQM6A9BgBHdr1/v58m3W8eBIzAMtNzJyF4m
	hgSXK3yALTEO4vOT/xOOSeR/nkw9jjrCVOCO/qXm32BzCwKE7MbDyq7QZ3QINjcNCte4cEB3i7GvQ
	iYJv8Qsm4pQiBpkeIKGpfgQub67cgqp7JWacbBQL00ITUQWCLLaJWGOPyIKNh3rENup5B2D+Bj18x
	RPktSNig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecRN-00000003LxY-0OuS;
	Fri, 18 Dec 2026 18:12:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecRL-00000003LxE-193y
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 18:12:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1E87434C6;
	Fri, 18 Dec 2026 18:12:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C7781F000DA;
	Fri, 18 Dec 2026 18:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617542;
	bh=enThGXEzLczGeknuzq7uH1vYM321Sy3G8FIG8Ec+Lac=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LNo+sbjyK3Gv42esA/pnDm8Y7H9fgmIBXAHmdLLw989G3p986TxQMPERfdttc/46C
	 xumkCyZQ+nQpPcwfj2ddbQEJOo31TF4Eo/FuTkhoHnfF9F7ryTdkqRQJB+iu5M4Kyc
	 qp91syaPjlKCU1rtqDYmVvcfR2ncSKuidbHd5J7ZiLL9NyzqPnpsL4fdN3mGOhZ2/b
	 7uDTSeMsjjU1ygcblc46nAyf1i0EONiUPXXrwyPk/RNKTV7KbHKGz9t1eMwvCi2unu
	 Gs+3sIX5trsVmRlPwIDJspR+fQo8Hpr6nijLBKl7oV7tMuVgZnRqnLuy9BGUuOXBo6
	 QJ4RTqkuu+OVA==
Date: Fri, 18 Dec 2026 18:12:17 +0000
From: Conor Dooley <conor@kernel.org>
To: pengshun2007@gmail.com
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>,
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-can@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Subject: Re: [PATCH 1/2] dt-bindings: can: flexcan: Document the SpacemiT K3
 controller
Message-ID: <20261218-thrift-crazily-540c2c85d330@spud>
References: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
 <20261219-k3-flexcan-v1-1-420f5025a676@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261219-k3-flexcan-v1-1-420f5025a676@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7789665929302276759=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7789665929302276759==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="nwWO7qKpzTvQkEAh"
Content-Disposition: inline

--nwWO7qKpzTvQkEAh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--nwWO7qKpzTvQkEAh
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV3gAAKCRB4tDGHoIJi
0p1kAQDabmehfK8cYtWdgk/hGL2w9xpNmlB7lT1xlQ6okjDm6wEAueny9QVKmZB3
GbZx3rWYJySBOBtKtzA6Ak+7m4DcMAA=
=j6Y5
-----END PGP SIGNATURE-----

--nwWO7qKpzTvQkEAh--


--===============7789665929302276759==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7789665929302276759==--

