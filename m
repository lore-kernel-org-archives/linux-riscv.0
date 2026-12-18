Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C853606A32D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 18:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ubwbpzij;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEY4XCVv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OcxjObgSgDT0S89Y9u8SrWBX9AzapP5Jy2LqQUsfz8U=; b=ubwbpzijPqFRoMQVEi+Dw9htAN
	djxIDd3/NVwuGqiq0ZJnjlhdVTQi8N0flmnYPRiUtXSV+K2GMQ+SlqjsM7hxobTkevN749yDqO+lM
	28gq/AwbM0hP0OOetFcRgCXZxrL30tCIwH790MxDeRp8zpquH0+pRvs//OJvVBXMxzXAJTGZlF5R9
	WksiILe9r52eYXJUL91yq34IDkbB2tVZTfZjX8M1WP61swO0DMg3YwQiq8vn20ARkxz31J6S3sZNY
	NyNy6T+iI/tY6/Ihz6tgZPJrQVbFPJzTRVcoxAjxTRLrw1EmwSS9SvUkPGn2cksVsyZmoHSK9yPNq
	+QWPpgcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecdJ-00000003N75-2dO7;
	Fri, 18 Dec 2026 18:24:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecdI-00000003N6p-28t5
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 18:24:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F3FB612F7;
	Fri, 18 Dec 2026 18:24:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A931F000D9;
	Fri, 18 Dec 2026 18:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618283;
	bh=V2ILTD1/0+Ppgqg/sL1qfWqijk4VRrOFNxQDLnwo6BE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NEY4XCVvlifzZqE2D8s9GJAfSB2GQFCQbtcW4CEnP7s6vbx8JEGjkOpEV5kzuB0C9
	 x/uT7nc/e2jN68oLyTiin6umY++SVKhFlWJEFVq8Wl3rT9qinbwxvaq5+x0/+n5NYZ
	 kvTBvkGOp/4o7adUZ2Wb9iW4Q2L4i2hc/CnopExTqoXVA3prLl1MqH/B05ki35SE7j
	 Yeyd19WWwlBWk2HvJSpRwKviGnYL9FSasvbmFA/We9vAwGfratP2A/1oO22clFqC7+
	 ZxEWODtQYO/ty0KZy76bRYEfRs6lJyK0xScDh+7ufpJhUc08vJETKBXcPSPQ9hBt/+
	 P3PCT/dkbExCA==
Date: Fri, 18 Dec 2026 18:24:38 +0000
From: Conor Dooley <conor@kernel.org>
To: Ze Huang <huang.ze@linux.dev>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Hoan Tran <hoan@os.amperecomputing.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Serge Semin <fancer.lancer@gmail.com>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: gpio: dw-apb: Add Canaan K230
 compatible
Message-ID: <20261218-unlocked-skier-2ff2bc5d2891@spud>
References: <20261217-zehuang-k230-b4-gpio-v2-0-e12d4ad43fe9@linux.dev>
 <20261217-zehuang-k230-b4-gpio-v2-1-e12d4ad43fe9@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261217-zehuang-k230-b4-gpio-v2-1-e12d4ad43fe9@linux.dev>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============5118235058109595832=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5118235058109595832==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="trRUXRZRHxCLH7C2"
Content-Disposition: inline

--trRUXRZRHxCLH7C2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--trRUXRZRHxCLH7C2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV6ZgAKCRB4tDGHoIJi
0ivgAP9Xb/sQ8S+T1ScYS+cnCLB7Jzz51AM86KOrT2vfLdEekQEA79cyDWqJ3RZ9
d6CvAP1QubNqbB/4C1l6FD8sQGaUqQk=
=SL6N
-----END PGP SIGNATURE-----

--trRUXRZRHxCLH7C2--


--===============5118235058109595832==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============5118235058109595832==--

