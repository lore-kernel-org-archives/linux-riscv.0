Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAC5606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 18:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QzS67mBV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYFRbN+X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=32Tmx1nSZ3sFDYcvUSteWFH0CwdRhFImf5j2UkcPuto=; b=QzS67mBVoAoPf48uxaotsxwXAi
	QnejaoMJY+v4wvHvCFJ96D8bVCswVAcws1KLRzpdteOQ2wQyMJYYwC4Niz9fPjPQ54yjzwpuLc6O2
	ysBsDBVsG+T/Jtlt8wXJg6ox2wLgol2dfpHvPYebyFl7xecAos+PmcKK227Ks2OHsS1MtmbE3HEE1
	CZydgJ3BWxrpcRxuBJVOtgBNLWQm8gBhOuMon2bL4wi6U0vAWcB2q1bJ6a8l0fWFB4m7DpB5+8NPY
	0sYi2zryNGuo2+Ff5PwRGqVMFX0gUMXKZAdhGccjXtAV6BumUgiV1bNAs6KKIHSdCerp08JG2MPFA
	3xv85Gow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFJA-00000002hTy-0x6m;
	Mon, 28 Dec 2026 18:18:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFJ8-00000002hTr-2ONc
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 18:18:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DFE584143A;
	Mon, 28 Dec 2026 18:18:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80AAD1F000D9;
	Mon, 28 Dec 2026 18:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481933;
	bh=3nmtuu9J5sGNmgmwghkypqcGLeRNxI2m0H47JJL9q90=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VYFRbN+X0ThefRqpNm4CK6wq4/h2AwMtf4w7b+FzM5fHxr2pFXeg8eeCGXjR3t3s0
	 SsCATi0rKgO0GFiWSi4IRFIWzjz3boPCLJQbt/dPf6RPxtk04Rr3s0Z+j3L1yf3BJM
	 Y/RZbfXLcpylaGGk+HqpQIYWEFAqohR+0i5Vt8txeLRNLyhwGflt2hapsz0LgMQc59
	 EEfDwlh12uKSJuLobZWBUZ9ht9Tx/1ROCA1/KHRogAQhuEOggJZ0zrhVeIBZIPKZAx
	 sE7TfxJ8bh/NMYc28K9dtY7u03r0VW6QSsjwmM1sBUmKYwvpvJPqeFvxdwRx0mdsg+
	 qhlkEgQ8er+dA==
Date: Mon, 28 Dec 2026 18:18:47 +0000
From: Conor Dooley <conor@kernel.org>
To: Jiayu Du <duge1256@gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature
 sensor
Message-ID: <20261228-reverence-mangle-fbfd9e5bd2de@spud>
References: <20261228145434.47765-1-duge1256@gmail.com>
 <20261228145434.47765-2-duge1256@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261228145434.47765-2-duge1256@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: ipedrosa@redhat.com, rafael@kernel.org, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, linux-pm@vger.kernel.org, daniel.lezcano@kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: multipart/mixed; boundary="===============5544825279208984166=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5544825279208984166==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="g1TaQ/vL3NEGbMWK"
Content-Disposition: inline

--g1TaQ/vL3NEGbMWK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--g1TaQ/vL3NEGbMWK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCazKoBwAKCRB4tDGHoIJi
0kDkAPwKzRRxEBfIGkNjY/KbgleeC2qxwrnuRO+21Ut58o4q1QEAsK7jxR15D5CI
4H4UdorwUUpRv3lFGn6GOd4uNld+5wk=
=Tcoe
-----END PGP SIGNATURE-----

--g1TaQ/vL3NEGbMWK--


--===============5544825279208984166==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============5544825279208984166==--

