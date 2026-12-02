Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A6B606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 06:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o7gkjsy1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=tkMbfz8B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	References:In-Reply-To:To:From:Subject:Cc:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SH2ex8xLztn/v0/niUUud5gMbBzYc7sDqD/suap3SFY=; b=o7gkjsy1yPH6hfx0+L52r/5NGl
	QOIwIJT1Ux2fqhwZ190x574vLmMxXlLdKQ6QD2oBURp14KbPWn+dwxtA59i45KL7iHEpEEeJM+/Uh
	CFHD7FAU6Q3G5TG344DqONuJYedfgEFvNzLa8bsSuY46msu4k0sGDxwF5jBAYPBJUVv3O/MJN1fO5
	bMEEh325DahKrjNAwCkP3Fra3mtOUPfG+C7lnTj1uooQJYEICZilboMYjBCj8DHs1vGevK4Kb3YhZ
	OCp7O8LLkj1zU4lFHjlesOJXJv8D9usMMPoFVeg0wYxaZYCOGwxade8wQehbv+KvgrcbXDYl6U+Yg
	dOu+g+9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdXZ-0000000AMcS-1XLy;
	Wed, 02 Dec 2026 06:10:05 +0000
Received: from smtpbgbr1.qq.com ([54.207.19.206])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdXQ-0000000AM0R-1RBR
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 06:10:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796191763;
	bh=G8fu8mxhRvK5dqmavKkCQpJBIgIZ9LB0wIWu68vQo1o=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=tkMbfz8BMK1LQbs3BadscXwKYQv3qs00VAZJj2mfn/hxi+NmZK0jiygQqWL0t352Q
	 pZwnPKG9PsW+Zbsj86x0JISuU1vLaq510Dw2yxSluvQBfAWiyuUpXpI2M/MzoWyUEm
	 ISllpZ57GyJgm9xwkJaI+Nl8KlkOz5j/bQafsQqk=
X-QQ-mid: esmtpsz19t1796191758t654d0b10
X-QQ-Originating-IP: 0k92JWbGxnnYt8HbGsIfeMv16pS1FnPrAD/eKPZOKg4=
Received: from = ( [183.48.246.22])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 14:09:15 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6977545265845611448
EX-QQ-RecipientCnt: 19
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 02 Dec 2026 06:09:14 +0000
Message-Id: <DNA0U4DLEMRX.26XHY3E3Z0Q3I@linux.spacemit.com>
Cc: "Yixun Lan" <dlan@kernel.org>, "Benson Leung" <bleung@chromium.org>,
 "Troy Mitchell" <troy.mitchell@linux.spacemit.com>, "Tzung-Bi Shih"
 <tzungbi@kernel.org>, "Guenter Roeck" <groeck@chromium.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>, "Sandie Cao"
 <sandie.cao@deepcomputing.io>, <devicetree@vger.kernel.org>,
 <chrome-platform@lists.linux.dev>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 9/9] riscv: defconfig: Enable the FML13V05 EC keyboard
 modules
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Wang Yang" <yang.wang@deepcomputing.io>
In-Reply-To: <20261118085742.1817536-10-yang.wang@deepcomputing.io>
References: <20261118085742.1817536-1-yang.wang@deepcomputing.io>
	<20261118085742.1817536-10-yang.wang@deepcomputing.io>
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MShfLn39PbN28YYtqQKdnUCI4Xx19jxqdMfGwE7EjZyWrE4J/lNrZGU9
	+/hqd9DYGNV05cgSDU2YhOTufbpcD/f1jzzu0TWaFuNzC36Hyt1WgjM+HIpRcBoVhJutc4a
	RW64mpPNgp8xcvqFxdhHqdZQxT5u0w85yM4+nCTk1XEuUjhvYYZGqc1tGBJyLL+JtoWMPzl
	H2LDAYXfSZgvfUCbyjNWdAhU95blL0swzky4/W0D9/T+XOyJsuGAxIlXoCXq1foATPN2GeJ
	F6300w1CaoH/9ba+pCf2V6dd3Q5U435saKIGUeGlJB9P7VqrxPm7qsxpFFDZh/lW5mFjHBo
	kMBWKfznA2zKiV79aGoRWbrvKDMWvUdPX1TUQC7+eO+jbxrFZ3FAEu3YRXnVc/mqBTMosMd
	UroGLjv14ADiUq8uwsAA9a2bKvsUhMC9N8qQmQnkwzL+bxZUnATlvV8/R7uMLYQdUfs/0Fb
	cIprqVx+WmM1twuVIA0y50ztZDfkX8uvANoSWDVsABttZfR+miZgPE52e/Va7C5GPp7X9tt
	2XcSjdcv4zebvPS71wkysulcfYPAgbm3fAgocN7pU7OeBSiQcUSZ88HLM6rDK++MknBtO5R
	wM/RYCYiHYGAdIOb8LB6nO18Ek7o1jGv0JHke2bN9jqlplwOSwU8pXGdAHh5WH1VTmoBC8b
	knxgKfOvyP9+hjQ51rMsZNC8kDO7J9G0SARSzS3oQl/JvC5XLiMv8g0whfyOn4sFJee00lA
	3oplSxuTuji6UlW3KqPr7X4uz2/rEtsxiPESSVfniQ8UjkHAT+BsRt41e4jztEQlNsGQ0Dh
	BsOaISgb19541dn9jV8aY774TqkAfMAalaHWQPAqjwbPXnBgIhtdAc4rTycL9hEwJ/owUCi
	uZCPshOjnIMUCQvriMWGIS1JBCQkYJjSzRz1uGp+xbZe6U/hyBkSe8YSasv0NPytZupUCMq
	M3R76+ZthV8tOKFX2VUSUi0vaAt7BtOeD4OoSBlDh3yagidJyHizorOqldTJ2+1P4nViZGp
	19dqXP36rw9sAmF2Y2ZTVYn/AYgrKMdET4aP8fsXAu8K5GXjrYIKIU7qEgsYA=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220957_388751_3E5B575A 
X-CRM114-Status: UNSURE (   4.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7072532332156391360=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7072532332156391360==
Content-Type: multipart/signed;
 boundary=31b18ae6a04501e4db0df57873ed3e2cc21fbd0205a36a0a6408b977840c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Content-Transfer-Encoding: quoted-printable

--31b18ae6a04501e4db0df57873ed3e2cc21fbd0205a36a0a6408b977840c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Wed, 18 Nov 2026 16:57:42 +0800, Wang Yang wrote:
> @@ -145,7 +145,9 @@ CONFIG_MICREL_PHY=3Dy
>  CONFIG_MICROSEMI_PHY=3Dy
>  CONFIG_MOTORCOMM_PHY=3Dy
>  CONFIG_INPUT_MOUSEDEV=3Dy
> +CONFIG_SPACEMIT_ESPI_BUS=3Dy
>  CONFIG_INPUT_EVDEV=3Dy

Did you use savedefconfig?

--=20
Troy Mitchell

--31b18ae6a04501e4db0df57873ed3e2cc21fbd0205a36a0a6408b977840c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaw+2CiEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC+7zwD+L1usKt+P18wN
WoDPlXJLDFbXpRnHQKWFao4gjV1AK0YBAJPwRBzx4J3ww0f/Vn3Y7Aul87SxoXjo
sGBDbq1+JocF
=yVtN
-----END PGP SIGNATURE-----

--31b18ae6a04501e4db0df57873ed3e2cc21fbd0205a36a0a6408b977840c--


--===============7072532332156391360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7072532332156391360==--

