Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51493606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 06:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jH41TFKH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=CICMuuNW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	References:In-Reply-To:To:From:Subject:Message-Id:Date:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JQzyKh7sJx3jNFzbunALvfd8aEqXX2+PsbZB6JFRQHQ=; b=jH41TFKHwM87LYseyF5mXjHX2I
	P0xacVROxYG4L+43zgv2JHQPqF6Bgc2UgOdbEkRtDMkF6l7KzlvED0WcqzhH/8+PSXtgt4VDHajNo
	32ylTVLN45eqzliHu74J+eWuSfR/DSSyY8gxww7Hf4EYDZ1fIyKSWnewwPSPaSgpNGlxrvBw4Qlnt
	eHNJWORV7auPEwEXdHtseWPrdOD6nJ0qdnQN3k1yxQCaiCFqb/X5kvYVhSwsxJw40uJb58/dxMTnW
	XLgWGt2hcFvW0qJa7vNqoxgs1PzOMCjZn3tkvz4o5XZAtjoTbr9lTCOxc2tfwdEwzaMRV16h4mlJv
	4CfSHH+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdVu-0000000ALUh-3fC5;
	Wed, 02 Dec 2026 06:08:22 +0000
Received: from smtpbgau1.qq.com ([54.206.16.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdVp-0000000ALT1-3tGU
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 06:08:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796191663;
	bh=dx+Kjzl3QP+zYJmMEJlOK50wJLINeDSgFYLxR2o5jC0=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=CICMuuNWtwLB02ttqpinZUzbjdSXhH+iVLR/uZNFoZFcmgRc76J+4JsPUYibSglF1
	 bQxaRJ15RQKG8v5iljGWo2nFWk65BIyvTsH3OEqxqQdSdaUWxJhRAw29TcSvFBi4Iw
	 t4qBoHeftKpRMdkjLuhZGLDnWCY3WaLdHZs8nIks=
X-QQ-mid: zesmtpgz8t1796191656t0eb13863
X-QQ-Originating-IP: HtAwoOWvnzjv1OAr+8Oc1pl7AO2pMceaBoe9qkCLSzA=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 14:07:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18404907456986530157
EX-QQ-RecipientCnt: 20
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 02 Dec 2026 06:07:31 +0000
Message-Id: <DNA0STECN4Y5.333G3CELZSPL2@linux.spacemit.com>
Subject: Re: [PATCH v4 1/5] dt-bindings: timer: Add SpacemiT K1 timer
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Krzysztof Kozlowski" <krzk@kernel.org>
In-Reply-To: <54842438-6569-4144-a63a-ba6ee04d3dfd@kernel.org>
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
 <20261201-spacemit-soc-timer-v4-1-738bd5a1f8ec@linux.spacemit.com>
 <54842438-6569-4144-a63a-ba6ee04d3dfd@kernel.org>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: N4ZILu3POr3OQZKky/sjN/sYbqHOL3PwpfmdzYAKeIqOMhI5lWf/0U79
	3ma1OBziMOkMvFjmnWDPVhNYYTk0DKHrbKoapXMhZF81XPxJ0cZPOJFpOTkzvNwu5VerHXS
	8sYTo1YtVhVF0GqaKQ8hdBR3g0FyC5dyKwrApx0C5DpfIL4NW2Ng9U60FLTRia5T3dwPWMq
	cObPBvJ/WGBwEflpC/0fUpitSQ7DUHf66oc2UZzX++gHC34t8iniXaP7wFXj//ROoUEp7F6
	vywmROY4wDMgHKwkoBmXVsfJoxsKVss+jTqjjeTK+cXwLdKBUT7xaB4rKR5C9Hbe3vODoxR
	a7TzKHwgcoIwyPwHphYPKiT8ncTs9/leyti+WDz8MMMQnmWmVmtFHxcx/GqXLPcjcMElZkc
	aq3hkMHBi5UpdyMdIP9XpsSZ9awWAHw1fCEvcVXSQSgrsPUn4WV7Lar9pDx1F4sA4s4onIW
	Ez38++3fYbyFPxc+C8bwnmzKX0d4xDG9R+BGHd+oXA/UYSHlU2LD3vuhyGyqA2pDZ6Du1rz
	AmQiuoxQEbMYKC3kuooSKJl4LbiKQL5bFq6ElrnE0QH/7v9KwNoDB5rc9YmBbBjhbNGBCnx
	oKxjZGQBJXizQenXENYAta9+ussQNaezy5YEuAWDRTBFPOWEbwWQE8o/OnoscCJYVKSWk1x
	CXIasCP/Itpnb7RLLGJp9iBkxqRmiQWqlR7YNixQKLHbBJ8GThSEdpZzbKPfH9X93gwKoZu
	ksg9GihXcxnLMpuFGek5M8Y+K0j1r9b78xHb7Bd+24+xtM0cLKUMOgStH2M16PJNVRtdA0s
	r6UYzqmm1PkMl02iftahj4eDzYTflhAayIKRWpPCEX64Om6xb6kYiFGOR7LbduLAZBvIw+R
	IBS4nhaGCXfiZplLMiXSmbT1ZunHSaTw4NXLyXRbnN2O6rGF2jiqX/BooU+iwVpnA3aCCx1
	4Tqb1KOQmspBSL+hdh2N87zwFSollmp+hw9aI+Zkb+qysgCGPWu+c3jQaRVBdsRKZEHY731
	QfmYI3DGFm/bBQEcKUo/16lYEAeTxf4pmCfkrrw2cbTxutCqC3
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220818_866875_12EB52E3 
X-CRM114-Status: UNSURE (   8.73  )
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
Cc: Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org, Yixun Lan <dlan@kernel.org>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>, Thomas Gleixner <tglx@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Daniel Lezcano <daniel.lezcano@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Iker Pedrosa <ikerpedrosam@gmail.com>, spacemit@lists.linux.dev, Paul Walmsley <pjw@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>
Content-Type: multipart/mixed; boundary="===============6834072364983411685=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6834072364983411685==
Content-Type: multipart/signed;
 boundary=50d1af355813c56ffbed8e30f0e6e63e2735f43ec5f826afc0acec778dde;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Content-Transfer-Encoding: 8bit

--50d1af355813c56ffbed8e30f0e6e63e2735f43ec5f826afc0acec778dde
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Tue, 1 Dec 2026 10:50:16 +0100, Krzysztof Kozlowski wrote:
> On 01/12/2026 07:01, Troy Mitchell wrote:
> > Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-=
F3
> > Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
> > Reviewed-by: Anand Moon <linux.amoon@gmail.com>
> > Tested-by: Anand Moon <linux.amoon@gmail.com>
>
> Drop Tested-by tags, not applicable.
>
> Please do not add them blindly, when they make no sense.

Sorry, will do. I'll drop them from the binding, the K3 DTS and the
MAINTAINERS patches, and keep them only on the driver and the K1 DTS,
which is what was tested on the BPI-F3.

--=20
Troy Mitchell

--50d1af355813c56ffbed8e30f0e6e63e2735f43ec5f826afc0acec778dde
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaw+1oyEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC8arAD9FyxZoBB5yuTO
JTZcDpNpxWs018/MXTmvinY419gbotQBAJpqN6svxtDqZUoCuuSBubSz6MDuNNuT
uBoc8/nNDDcO
=qmQf
-----END PGP SIGNATURE-----

--50d1af355813c56ffbed8e30f0e6e63e2735f43ec5f826afc0acec778dde--


--===============6834072364983411685==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============6834072364983411685==--

