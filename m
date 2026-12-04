Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D42D606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 05:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gcgm8hWr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=GfvayfR0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	References:In-Reply-To:To:From:Subject:Message-Id:Date:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O5OaROa+WdBR0ujw4qP6J6rsCKeyhvRpXTowESJKBQM=; b=Gcgm8hWrzVlWK7ZQqM2lnqFq6z
	7z++de1tKF2T401nPwdFXTaPFIVV4v7FeyAdvlCuk/7zlclVULqx8Frwn8V6VJZiWSU1LzzCQnAlu
	geiM6BGt5Ac1///YpnuYsQ0hGT/HBGG1MVyzBaX3+HfV/qXWLGnmz7rHdMHoXEFRcpmnM//pkohAu
	9VPOw0+yjxljAa+hD8tJIVhxBsNd/xceTzjYehvkfrKz5DE73Ophbw62U6cNCG0KGOjcY6momHsvG
	AhAaUnI+cVESBHYwa7M0EWenP3hu573JrpVt3sVwq0ge/VcbqVsIk6Slm7vU7u8UMFhkhTdYh+RyX
	kcD9CsRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZME3-0000000GjLf-49fe;
	Fri, 04 Dec 2026 05:52:56 +0000
Received: from smtpbgau2.qq.com ([54.206.34.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMDx-0000000GjK3-05Fp
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 05:52:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796363518;
	bh=3ZCiF3aeo/VtnUY4++QXd8bch07d+zFmp1xtu10LGEQ=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=GfvayfR0Oh2Uki54CTkmv8ACVpO+DOl3DSj3SDesZxwzZINHw3tPl2sNqAvI5m98w
	 XlRMbMDjJMC1S1BKw2796wpZ/ZY0Of9AnA8rZItNj4VKiZwvQxkTO3ExavyOBlxwma
	 3jql6wtObVzRW7mM359IC99iGxEOqJjQ5LtVncnA=
X-QQ-mid: zesmtpgz4t1796363516t6952531c
X-QQ-Originating-IP: /c27nn0+7eIH3FC0LwZiUjuuA22jjSy38VG4la8FalU=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 13:51:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14384927089775533966
EX-QQ-RecipientCnt: 13
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Fri, 04 Dec 2026 05:51:53 +0000
Message-Id: <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via
 device link
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Ulf Hansson" <ulf.hansson@oss.qualcomm.com>
In-Reply-To: <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org> <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NyPaQtJYQgeoCXeIAm6U7UINnbF/W7kAjpJZsdBFeGCnMdG4p4eki+2v
	QfzZIIPhAL8t4+ichNz1PsCAe9UHXA5P3T62Hq6H9vh9TUPTt1utgmr4gYnKBKZBv7wvAeD
	cvNstuLNJv8yOqjWtmzkDCcw9+RDAGAPimfV/u55o18Y0N4YGnOeui/S1OC10gmY95UOGmD
	E1RYrzdGfmG3J6iCLE1odf4YDsUmkFBqVAmyoFMg2rhoC27ytx0dMlM6J/fJYdlV3bZblgA
	bk+7I4yPR/we2/jse+ynRBQLperN+sd8Pf+Ue03gw/tmrXYOcRIPtF1L63JbgJnwUXjEZcX
	thI6H3kqQuQm4E1xAKwGbmh8bvh22KCxheHAfFY3pZ1Q1WkhrHYZuC2omB4lJvw7CdNlbDk
	mCxALVSWoOSDsHlROS4V5QdJrAQZUv/4CFHnAOPcpFGrQhIye4XLuaN9vaVwnAfq92aRd6s
	OCqyedizxdU3reLYrIUUG2cwgI/wQ2d+vELAvK1qOlk+4fv+xh4ZbFg7U0v1vXyolNYOugJ
	WlW4CyMrZ+QVXe16ElG8l8jzmSUyuNcHOpdJ+Zvd0zVyNFHuxY/+zL6u47o56Pt6YZjxJ6k
	UJFreC9VTIzIRCMfhpw/WomZItVCXP2XNMnqKG/zGFpiaK8IhYP1C4JPMSkjLdHxt1ZkCmn
	4tLGVi+tjvXIh57t+mCo/nq2tDAgwVNc0LUxiPqjRkpvOy6p3Tv4SKmD8BNiE+GZuiw/DET
	HlPWxnEN61fQndKKnXjZOvzR3ZITYEnkhSH/IjqhaNCYHBEmlofWFocOqQFpz2V8oP4hMNl
	3sxZOt3o9PzOShow0uuWhznmTS/B6DdGzaBKeAwEKuEXGCbqYYoDJu7D8lrOTQ5EzkV1u4K
	nmdT5Os/WY396jK2wnYF3eORrSEpDDotsz4nyyhmFGsQ2P2x0wgqUtSmFuo3RN79q56AkVs
	qMGjnEgHHTCGYzmeZsYrIPsRLRUAuaEBmhOrXmofnMjfdOiM1bRB3U7VI7Ixbeuzsh4Cr4N
	8fZHN74swsN1Y441GeF6HnSvpBJ5BS74fr5qjRsVXiQJiKtrb4jvf0PSQtLLTl2sa+7/Lum
	w==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_215251_340515_4703160C 
X-CRM114-Status: UNSURE (   7.06  )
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
Cc: Albert
 Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Troy
 Mitchell <troy.mitchell@linux.spacemit.com>, Yixun Lan <dlan@kernel.org>, Paul
 Walmsley <pjw@kernel.org>, spacemit@lists.linux.dev, linux-riscv@lists.infradead.org
Content-Type: multipart/mixed; boundary="===============8102299227550525003=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8102299227550525003==
Content-Type: multipart/signed;
 boundary=5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Content-Transfer-Encoding: 8bit

--5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Ulf,

On Wed, 2 Dec 2026 17:09:44 +0100, Ulf Hansson wrote:
> > +       device_link_add(dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
>
> To properly track the consumer, we need to use base_dev instead of
> dev, as dev may be the virtual device that is created when attaching
> by genpd_dev_pm_attach_by_id().

base_dev makes sense, but the consumer is then unbound from
device_del(&pd->dev) in of_genpd_del_provider(), under gpd_list_lock.
A consumer that is itself a genpd provider takes that lock again in its
remove, e.g. imx8m_blk_ctrl_remove() (disp_blk_ctrl consumes
pgc_dispmix on imx8mm), so unbinding imx-pgc deadlocks.

The return value of device_link_add() is also ignored.

--=20
Troy Mitchell

--5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaxJU+SEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC9lcAD/ddN7La8vYHMI
5qNY1KQt5+6zJIBXqeW7/Jnyth0B+d4BAMMlfvVgoi24jS5jJmXIMXlPwGUpoXLN
i/DszRYJMkgM
=Z/x9
-----END PGP SIGNATURE-----

--5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f--


--===============8102299227550525003==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8102299227550525003==--

