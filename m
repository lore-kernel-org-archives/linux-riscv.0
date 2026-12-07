Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D439D606A333
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=41qsoFCG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcX89M1b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OpBgrIzdLTfknSTb9XDBcjsew2LvhrRc1c2rtxDscVw=; b=41qsoFCG/Xpu8wyS06roQtkYzH
	gcF50gH+TUu8sTSSUt+ntlYGOHyTmeOrLoI0V5WjhZf+huEiT8oEdrNo+68rPlddEfash6U4w53Nu
	Vf9D7pdSBoD9BGcjSg4ifaX6bGDW9UhP7XXSMXkpcLGhySCOXXle1zHdZZZnZ0XGHkIPkASO2v0sL
	iqO9NylxOq6XnNaT6xopLG8fsIpuIvpMAz4Tm4bVV6SyfIzqqKoYgIIsACXTSpw6oxpJmuymWycW1
	O51Vf+b8u+oUetBoxg3P0wCNQNMHSpgcnQ5R44N6xhT0j1Rh2Sv0FNAqxJ/O5Ixx0w1le706X1UiA
	KEYNIx7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaduc-00000006yC9-0KBD;
	Mon, 07 Dec 2026 18:58:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadua-00000006yBU-3jXB
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:58:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3585B623C2;
	Mon,  7 Dec 2026 18:58:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72AC41F0093B;
	Mon,  7 Dec 2026 18:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669887;
	bh=5Pl1iRTKvPmmB+a0/nZfOgyI/nhCuUHb2Z4ZkjkTdkE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PcX89M1bPBKOAM31BZ6y7ByAOm5a16kw9AVZHOymUDS4cpBScviMR26N+nEVeTc8n
	 RlBZDpshXNw7Ti0ux57RWp3tFIHsk9j1Eb+yoziIlvFgt3RVojjdYxTdd9GC5jSigD
	 IoxfiBTen9FBzug2XCcC3LGYEmcREfl2lOkwvB1xcUrCVGeoGco2apvuzBDzzZrIK2
	 +//o21ibNU0mbMbDQG8HXoV15BT33S+xhAho32zzYtjpCqDKHrjFxt4MM7HW+zClpc
	 un4cd10goKaJVmIW+Gaj288M+gYnjAAErbnh8hJQVssQU6bizBssY2VNTw4QWghYtd
	 g91/M0Eg+cJ/w==
Date: Mon, 7 Dec 2026 18:58:02 +0000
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
Subject: Re: [PATCH 1/4] dt-bindings: interrupt-controller:
 thead,c900-aclint-mswi: Add T-HEAD TH1520
Message-ID: <20261207-underfeed-raft-1e066d7cce32@spud>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
 <20261207-th1520-aclint-v1-1-44c738580a61@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261207-th1520-aclint-v1-1-44c738580a61@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============2540815510544465246=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	TVD_SPACE_RATIO autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2540815510544465246==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Ov6IakgiGAWO1RyF"
Content-Disposition: inline

--Ov6IakgiGAWO1RyF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Ov6IakgiGAWO1RyF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcBugAKCRB4tDGHoIJi
0hTxAQDYNnM0zO9A5h4mOloGPDiqPpC3LYifGElEsTSL04P5CQEA7HAfgipMhBEg
IlU/h8RxrLRk58Jy9kpYyUWptyUs6wY=
=aqWt
-----END PGP SIGNATURE-----

--Ov6IakgiGAWO1RyF--


--===============2540815510544465246==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============2540815510544465246==--

