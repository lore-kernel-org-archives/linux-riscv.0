Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C31606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 19:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EF+mQAty;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqU1du/4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=blzVMgfsPE5rA1ZgwxvMyIoC+DEGvHp1PIRo0mlFuCE=; b=EF+mQAtyesfGFj+PjlbsvkMCfz
	Q6cHc2EPrDIs492Un5rMhRqsEI8Uiy4E5+Mw2xh6vCoo0a5LYn3UqP8JFwYB/kKiFwXeBty27drYS
	Ca966KKG4YIHvARcG+jWPngVt+2cGzgpx9fA/SqsARPxeNswdNgmd15MIq1TdfQ65w+xWeeewzGoQ
	XAhH0aL6BE8oi5yNJ8Ibmo1f67xZS9tPcX7ghwGgGsZvFlkr2o9JqATrRXmLi45OP/9PJQ71uDKJz
	UkOvrEsTt0DTm8fvCSfSmxfgBIt0qL8ycbYyReZnk6d3354NPb1sO6B224ajJc1Tgn+urcL/l87aN
	jUy750RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae6t-0000000713t-0vgb;
	Mon, 07 Dec 2026 19:10:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae6p-0000000712L-10XL;
	Mon, 07 Dec 2026 19:10:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 701BE623DB;
	Mon,  7 Dec 2026 19:10:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082711F00936;
	Mon,  7 Dec 2026 19:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670646;
	bh=vULPrEX8Pbr/6ch4NxD4gIcg2O5ANTPQ6hZv2iqPXQY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EqU1du/4HE8kePQ/pJeywMSih5F09WJTqbYQn5A1L4J6x7PQMQJQlSlN76W2JU8ZV
	 Q704I3Yy/LPDfiuOhc2Uo9hrSY9lQ5iD2ununKSJ50iJaqXt0PSjPULacXLQaWscuU
	 +yER8F/t8454hrFh6tpKl4aeOyQ0n9bYKGAX5oKANYY7CnVOd24eq634wYnVa8Cc9M
	 So3OvWCLlRc0HPqCUZ9ghsnZhmkP8sEPkid3/pZinD/jgU9eV63NuEdAgoOY+1jJ/d
	 wDRajZw2XpJKRV98/DjficFUEcZyc4EZFlbMEICeLN4PWLiF+8EOA0k/+MQXa8v9p1
	 K6S33nakzM61Q==
Date: Mon, 7 Dec 2026 19:10:38 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Subject: Re: [PATCH v2 05/17] dt-bindings: interrupt-controller: add the
 Allwinner V861 ACLINT SSWI
Message-ID: <20261207-perm-pantyhose-d894bbaed144@spud>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-5-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261208-v861-v2-5-5f227d05c20a@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, Paul Walmsley <paul.walmsley@sifive.com>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, linux-riscv@lists.infradead.org, linux-clk@vger.kernel.org, linux-rtc@vger.kernel.org, Rob Herring <robh@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>, Samuel Holland <samuel@sholland.org>, Radu Rendec <radu@rendec.net>, Jernej Skrabec <jernej.skrabec@gmail.com>, Palmer Dabbelt <palmer@sifive.com>, Palmer Dabbelt <palmer@dabbelt.com>, linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Maxime Ripard <mripard@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, Samuel Holland <samuel.holland@sifive.com>, Inochi Amaoto <inochiama@outlook.com>, Thomas Gleixner <tglx@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Han Gao <rabenda.cn@gmail.com>, Paul Walmsley <pjw@kernel.org>
Content-Type: multipart/mixed; boundary="===============4007740902170266451=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4007740902170266451==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="nUeGa3Im11Ntem3B"
Content-Disposition: inline

--nUeGa3Im11Ntem3B
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--nUeGa3Im11Ntem3B
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcErQAKCRB4tDGHoIJi
0lXvAQD+S0Mc5iuXCiIsdWb/3hsxPsBFjNqpQNdPd1xurZe2qgD+MVapTU1TPw95
n0Q00Fafi+dRr6QxGhBWgc0lCUM2wwY=
=jD4V
-----END PGP SIGNATURE-----

--nUeGa3Im11Ntem3B--


--===============4007740902170266451==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============4007740902170266451==--

