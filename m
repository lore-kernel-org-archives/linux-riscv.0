Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFC7606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 16:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3km1ExRv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=2aOj9i+y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:CC:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y1SNotmZyvFiSSfFzn3ejg0LASMVCunxcFYYQw2LSAo=; b=3km1ExRvIHZgsySh5rpoasujII
	hmmRpB6CHAbEGlExUbAMIhfm3zJX6sYyn3PnmpGpnSiwNLK1DxmyMmNnNcW/piijf65eh+ogWX5qZ
	DwLt2oeY5WDFiZRd/huaLeon2AnEdLmQLSl0cPHgR4UkysiSdAmgmLd3FFPhAwuVg2TXUREioQFQO
	2lWgIdrqudaW1AxR5XPR7eZAuR5hBJwuoVg32LDggR3SjeCpd5AqgLSzlWkMapZBXTrfmpHEfS2CI
	RL55VNBOcP2tnA+MvZ3pzW5zp/eGAfrMqIZgqPRmyKbhP4xQ5qkgChPFEHyOIQVsxhDm7hn3kQKum
	T7XpZ0EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Pl-00000001IgK-3bHs;
	Fri, 11 Dec 2026 16:24:09 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Pj-00000001Ifi-1DxT
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 16:24:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797006256; x=1828542256;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GYztWXuqheRNiXuHDZNsC6EfcbT4zlg5g/cKsz0TRbo=;
  b=2aOj9i+yP+fH4mv53KJZtvqtzI/LsoP/tp2D1CG7z/xeA5llB8FyEIWb
   dFp6uBDwWhFJNnu3Ss42O01G3wxpMvEi5frleuv6w58bo1vl+GRYiWOhx
   CyFoZVp8giSshlRfYyVdImcVJy5Rh6KJ9FVg7otPaX5qwnjzv45WwTuez
   jDboha54SAcX01RtXlgdBXIE8G/9nLWjczD7e39CzI65x1N5U6EBiAtGX
   XQzroqX+YBzDao99I0bD5pnN+207mTSLbbBv3KnS524mw1s0s5qKbEatY
   pWB8BKWlPR/oo0SDOYz7pkuLb/tYpmmmh9NZyr9s3rGneFhWtP3xDItqc
   w==;
X-CSE-ConnectionGUID: Y8tjWFbdSb++gzjewOOZgA==
X-CSE-MsgGUID: or2gCJhwSxaBInMfeMcgDw==
X-IronPort-AV: E=Sophos;i="6.29,93,1794898800"; 
   d="asc'?scan'208";a="78771398"
X-Amp-Result: UNKNOWN
X-Amp-Original-Verdict: FILE UNKNOWN
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:24:15 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 09:24:06 -0700
Received: from wendy (10.10.85.11) by chn-vm-ex03.mchp-main.com (10.10.85.151)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 11 Dec 2026 09:24:04 -0700
Date: Fri, 11 Dec 2026 16:23:55 +0000
From: Conor Dooley <conor.dooley@microchip.com>
To: Linus Walleij <linusw@kernel.org>
CC: Conor Dooley <conor@kernel.org>, <Jamie.Gibbons@microchip.com>, "Valentina
 Fernandez" <valentina.fernandezalanis@microchip.com>, Daire McNamara
	<daire.mcnamara@microchip.com>, <linux-riscv@lists.infradead.org>,
	<linux-gpio@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
Message-ID: <20261211-showoff-whiny-eb1339f566f5@wendy>
References: <20261209165355.3775544-6-conor@kernel.org>
 <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082407_333713_FAB8778D 
X-CRM114-Status: GOOD (  11.20  )
X-Spam-Score: -5.2 (-----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4296919243625650359=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4296919243625650359==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="eOTg0YwxSKNl5yTP"
Content-Disposition: inline

--eOTg0YwxSKNl5yTP
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:02:14AM +0100, Linus Walleij wrote:
> Hi Conor,
>=20
> On Wed, Dec 9, 2026 at 5:54=E2=80=AFPM Conor Dooley <conor@kernel.org> wr=
ote:
>=20
> > From: Conor Dooley <conor.dooley@microchip.com>
> >
> > Hey Linus,
> >
> > Some more things that were spotted while reviewing the u-boot port of
> > the driver. Only one of them I think has any potential for impact on
> > any actual user (the array size, although it'd require a non-compliant
> > dt), but I don't think any of these have a significant priority.
>=20
> Patches applied!

Hmm, there's some plausible stuff from Sashiko, want to drop and I'll
clean them up or is it a follow-on job?

Cheers,
Conor.

--eOTg0YwxSKNl5yTP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxwjmwAKCRB4tDGHoIJi
0uvsAP93ACCfq03Whw1Qit9RVPUXff9fZdh+8T4blxzK/kFmTgD/VB80fztEoFdr
KIcLFLSqUbFe4rZGTxA151GvndPHuw4=
=82BD
-----END PGP SIGNATURE-----

--eOTg0YwxSKNl5yTP--


--===============4296919243625650359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============4296919243625650359==--

