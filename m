Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D729606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JMNXdPIq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJD45Rq/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZEgKrYaoUgh9QTBBu99V8cVEmh9gmhjg1RHfSyaxK1k=; b=JMNXdPIql5a/s3tcjlNZdEdeGa
	0QcvFKWTpSX+pKXkl0bWtSM4TAhnH8Hp+mgaJEz2cdWaHOnWailaokka++drxbrjCROAl3HfK26Dw
	Unww4kzV2u+SSKg7L7NzHeoQZdDTeMn7pMk9m31RLDj3k0zjLAChNGhtkYKE+HqIcdNdzzQv2k2Hm
	7MvH2dPPw0FMicItknL750pM+3hEVaExJk4WxCmRfs5CzP/In1zAlysqpsXHJGa4aDiCcXB3KbxWe
	c3S97nAlkkhGEsnKYLAV5L7p2bGmaDoIoHC6sLSJvxcga1QezR2B8Ri9c+zJ2xt/4NvEgWdidMGCN
	s/XBIlYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaduB-00000006y3w-42Vp;
	Mon, 07 Dec 2026 18:57:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaduA-00000006y3R-1xo0
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:57:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6F5640C2D;
	Mon,  7 Dec 2026 18:57:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E37E1F00936;
	Mon,  7 Dec 2026 18:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669861;
	bh=ZKq41wH4hyF9X12FXpMilhKW6Q4d4qrwQYyOd9BPoZk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gJD45Rq/8zuDOorDg+8FQZHxfEKIXx8uEUe9jCWHQhI+Kl98Op2f8HsoXh7FmmgR/
	 J35VRZQ4+UT5EUAxQ7RWBGt3e9+0FnuhRymG//HJK5KiuVnU5iw1fvKDt+X6p6KaJb
	 NagP6LoPPI6+xu3gsCGwrIHRiSLM2MVYqdnFUWPU3iY5Z0jnLUBujxI+GkCODlyfZ9
	 LB5HplPj+mkHBZ5ZastdXJnsWegWIimp+qvmQtAUrzU2kHqCV8952/VyYPTj3Jd+dr
	 Kr/vvx8K6aioXXdNuJslTuuQuUVvrdQpNRTsY3Al57fDZrPieS7YuitkAXLI0Qz53/
	 UE7pUuA1M0Vzg==
Date: Mon, 7 Dec 2026 18:57:36 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH 3/4] dt-bindings: timer: thead,c900-aclint-mtimer: Add
 T-HEAD TH1520
Message-ID: <20261207-countdown-unpaired-84124f701096@spud>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
 <20261207-th1520-aclint-v1-3-44c738580a61@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261207-th1520-aclint-v1-3-44c738580a61@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4463607768843109478=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4463607768843109478==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="/OQoc/0Kb/kUdQHP"
Content-Disposition: inline

--/OQoc/0Kb/kUdQHP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--/OQoc/0Kb/kUdQHP
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcBoAAKCRB4tDGHoIJi
0vmuAP0dApo2xm6AYlMxEDP575OKonaqbXZai4tGrovXjSu7hwD/U+IGzh8IYOEB
v43TlxcyDNWLuMNWUPooWN7wu0XR6wY=
=UXIx
-----END PGP SIGNATURE-----

--/OQoc/0Kb/kUdQHP--


--===============4463607768843109478==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============4463607768843109478==--

