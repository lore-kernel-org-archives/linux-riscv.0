Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4334C606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 10:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kJzfQ43p;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvqqRRyD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YZTanPzGKvgiXgEE9kt6Dzme91A1fg3eJZGvzjGmPTw=; b=kJzfQ43poy6XkJDu/B1DfVkCcF
	lHpz8RWYHcdi/KOF+9jmFJjSJ/ExINlLJ7m+Kb8jYYdc7sfiHQhnBB5kKTIPRsik0zVWZ4CeLQVmN
	JXDpoWzJMe8wmgA5DpPMhnfpYsh5dmHJAZtXUzgJzFQbYSmErX6GkIEoHWzUsTRnOHu8PZYKH5bD0
	UnXHiNJQhFa26AUTsJe+3ySs1Od5wbE8XqvUsjiedd0EyMLqgip9PDi3z53YnGSAXhIOjyZlsFh4O
	vBxs/63U9cNjBZIIbGu+mLbxu+dIVgj5CBJ589fqV0n0zcDYjRdI3FxSOHrTskQz5SkzJlspfIGzw
	lOo78E+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEt3-0000000BYRr-1tyg;
	Wed, 09 Dec 2026 10:27:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbErU-0000000BYN4-47wp
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 10:27:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 55B8E611DD;
	Wed,  9 Dec 2026 10:25:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7E2981F00936;
	Wed,  9 Dec 2026 10:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811924;
	bh=Fxq+XChAFrmWAAOYIePPHlFGeQJVR2aIM4sbp/Kfp0s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NvqqRRyDzsN4t0TX0tTxKJ4suMSVwgdWUIGub7GH9tGZwmMPov7p/aEGDLwhgSUst
	 IU1kCJGpSaTOwgp8HGsLls3TDSZq3+43XGfvPIch01rhgvvvhfzhuSyXbHFREMtz+J
	 vouYHZYmUAW6qpd+jXXZQDbOdutqUCoAAqhdnd/7v9elZDHqP23cDvV6dK2ClrmyjT
	 1ipeCSA/pS2Ij7xDTmxAr20pggFuaDKlkaLdv+NcJKP5/3QChriDB5nswsDtA/T+o1
	 o5R1dRhss55HBlZXBlIIkDzz0RXpLV0ofRIvvKCTm8VG2SFRtUesQPzFIP3UOlX1aa
	 JRPVTvAuu4MNQ==
Date: Wed, 9 Dec 2026 11:25:21 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Priya Bala Govindasamy <pgovind2@uci.edu>
Cc: m.wilczynski@samsung.com, fustini@kernel.org, guoren@kernel.org, 
	wefu@redhat.com, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	acourbot@nvidia.com, work@onurozkan.dev, elle@weathered-steel.dev, 
	linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Subject: Re: [PATCH 1/1] rust: pwm: track the owner module when registering
 `Chip`
Message-ID: <axksG7KySasz9PFB@monoceros>
References: <cover.1793150685.git.pgovind2@uci.edu>
 <f9cf8f0d897f22888134b2b17f1b0f86bcda311a.1793150685.git.pgovind2@uci.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <f9cf8f0d897f22888134b2b17f1b0f86bcda311a.1793150685.git.pgovind2@uci.edu>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7216870006417430891=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============7216870006417430891==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="uywe5a5omj2r56kg"
Content-Disposition: inline


--uywe5a5omj2r56kg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/1] rust: pwm: track the owner module when registering
 `Chip`
MIME-Version: 1.0

Hello,

On Wed, Oct 28, 2026 at 10:28:40PM +0000, Priya Bala Govindasamy wrote:
> `UnregisteredChip::register` calls the C function `__pwmchip_add`
> to register a PWM chip with the PWM core.
> `__pwmchip_add` documents that its `owner` argument is supposed to
> be `THIS_MODULE`, but `UnregisteredChip::register` passes
> `core::ptr::null_mut()`. This is acceptable for built-in drivers.
>=20
> However, for loadable drivers, registering the chip with a null owner
> prevents the PWM core from taking a reference to the owner module when
> a PWM is requested or its character device is opened.
> This means that the owner module can be unloaded while references to the
> chip remain. This can lead to use-after-free and
> kernel panic.
>=20
> Fix this by marking PwmOps as a `#[vtable]` trait so each implementation
> exposes its actual OwnerModule, then pass that to `__pwmchip_add()`.
>=20
> Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
> Reported-by: Dylan Zueck <dzueck@uci.edu>
> Assisted-by: LLM
> Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>

I dropped the Assisted-by tag, added the review tags by Michal and Gary
and applied this patch to

https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for-=
next

Thanks
Uwe

--uywe5a5omj2r56kg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZLI0ACgkQj4D7WH0S
/k4nKgf/R58gckG8ealOamjFqLeuZYyQbMbKoee03qi9U+Tj8ZAxrFSluPlqQ8gG
NC9HmQ3Xqs/iJLXsKd4l8RpBEHxdHmJmdPeyWsfbkSiwpeHvLHs/vlCbaRP4DGek
FL0hmd/TfVVX4u4BLemXlAsniocpSonukl8b5tyAWHSkj/mYVzt8Q8vvGUQVyT+7
QLOOkjHhQ9dRvYdJUwd5fzU16jcDGgmCBgg/xJtO2YfU2n089EFxNnuE6B3LHKHM
NXoeyOjBN4Fq2NHlthrKKSLh2sYSr6azdVfXLWCQLwfnZtwJUDDimIEbKN+lKSuO
+7HMXUSYj/NNGzqa05jraYUmLKXplQ==
=+Bq/
-----END PGP SIGNATURE-----

--uywe5a5omj2r56kg--


--===============7216870006417430891==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7216870006417430891==--

