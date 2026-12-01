Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C9D606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 18:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0vl+e4Kv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0g3GS1m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y27fQiHtlTrSimBSW84t2qt+UlUXcGZcKAbxvr0+JdU=; b=0vl+e4KvK1BDgXKGFfVvrmjeeq
	CGH6jqZR1Eg4c9gBMFUw/9YFeGa5cB14I9TJplLN0KXDBHm4qoXSd/AmlPt4hEq/vkl/DffgLFh9U
	JVUAfPwB7kaQvebnNDAiyUgcZ7/EIrqkHkVDXhx7ajCUXOiZgPRaBNfdZsKbYBEmgEXP7FWD3lhD6
	HCuSuyl+8EdADM/7Foj1IgAmcK8i1eoxYTfjwHQlBS8ISkNUza76w+Gq+fBZ9YudE4GPmG9xXHRvX
	XTKK8j0YkJ/sKSw/vWn/7BSsxQRdlb6mwxYvyoC9673is9/WGXMZf7GoBMOXIfHE2osl5zXiN8EpV
	Dxhc04RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSyI-000000097Wl-0IUJ;
	Tue, 01 Dec 2026 18:52:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSyG-000000097W2-2zgL
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 18:52:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D4FA601FF;
	Tue,  1 Dec 2026 18:52:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D02E1F008A0;
	Tue,  1 Dec 2026 18:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151175;
	bh=q35jCoCap1XpfcI3qssVXeprpdVsP0YtfpGLqIPbbdA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z0g3GS1mCzwowE0yUZaeiPTh/MVhnC3ZowxcyLxu0YuwkQhTdsIOUzXNarNvv6FtD
	 3bknSv41X7bbKghJtMQtRm79lsDnmIAJqfjLAmnT4TDchFNAEd4Wtayer27ryzT0JJ
	 dSsWWXPf94Z89dQoTze3LuwvMg1tQa+SB/z0MH/dFHMQUCllQqRyrYgzpnXSKTS9Hk
	 78ALCnftGfFBKTLBkoFWtJxGm4TJk8NhlZq+0bHJyEl2XX2FOS8gatbVSVnxNIutnq
	 /pKqHGBH/veQIpJG7tmdMTiSHhYCSPc9rIfrkF9dxSJoKsPr9hHnl+NODUjIphfSm6
	 4dFkwdjJqr2+Q==
Date: Tue, 1 Dec 2026 18:52:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Jiawen Liu <1298662399@qq.com>
Cc: Conor Dooley <conor.dooley@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	linux-riscv@lists.infradead.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: microchip: handle clock cleanup registration
 failures
Message-ID: <20261201-visa-gradation-c5bca8c4784e@spud>
References: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <tencent_06BA22104833DD66A70640855FE04AFC7A07@qq.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4463785200731491351=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4463785200731491351==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="R7rFTcSDFMZHRd3K"
Content-Disposition: inline

--R7rFTcSDFMZHRd3K
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>

--R7rFTcSDFMZHRd3K
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaw8XgwAKCRB4tDGHoIJi
0p1qAP9QGQQh+8SPNmiRqbmribkxBNM64ivKObzhuc252BRv/gEAu6Kj30l95FVf
pu7mKZ2+F7TCTRYZNpKEibHWhjuRegY=
=ZTht
-----END PGP SIGNATURE-----

--R7rFTcSDFMZHRd3K--


--===============4463785200731491351==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============4463785200731491351==--

