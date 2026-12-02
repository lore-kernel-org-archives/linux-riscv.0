Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC462606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 17:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kbVIEGa9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Y3aJhY4m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gA+p3OChGCT5UNv7Rc0jt8FBxFrUCHZTmbL2rJQlvro=; b=kbVIEGa9AbGOIC66sk0bRIJjbi
	IWFkn8SvBjQlqpNWNUTIxBNIuyRR1wjSbdkCOZ+x5HRncpByBnG4fLCP3ZKFBMijKjxYhiOP+q6I9
	q1K3pcJAc9x5U2olQ9NJSYCJMQot8F2fVCvvOt2bKD9dZHfKVV7PAeHHbEDVMwbbwUdNDnvAAomU/
	OeykM0SUMniOb5PkZHryMC7iXI42wf/8gzd6y1kvkrZsYfACRyZaBkPlKQi4V93O5hu0TvtYlgV7k
	cl1rcbEU29TIW/YIVqQeDqCxksag+Brmig01z5wGAfPKaaV5hI3bTalWzKIigCmw7WO1JNJhJU3je
	aaXO0Ebg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoD6-0000000CNmq-1oKo;
	Wed, 02 Dec 2026 17:33:40 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoD2-0000000CNkh-2OWD
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 17:33:39 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C0E49200EBD;
	Wed, 02 Dec 2026 18:33:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796232809;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=21sgcIe34uabMJsrs3buhY9IFT2BlRgsdznSkcYC4JI=;
	b=Y3aJhY4mCsMtDXB1guRsalZtZZR8cwCBb+KJnxLEO5hjgQCYESdg77K8ounVIb1zCjDrln
	0R8MIVgJK3aXTwVhI5MSlDwe4Q4IlZNtMAgCZ1ShGMt6ylBPrroM49H1xehbzaU1VBqF31
	gjM7m3SYKubz3P8mldIXWO9+7ySi3uYXFazGtp+DyDV3+WxDw7e3O5vDLP04EtGigsc45s
	Yi7qLDwg0k+N7BVvyCYNhpTRtiUo4JOrcyC+VdBYGmV+nuB1Dlhl+iOzNPQQ3esdjfClR3
	UCvjTM3c7N2p0RByBPN6cTQxynK+B32eLk6cXBX72uZ73euR34MKAA2hdVq35g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796232809;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=21sgcIe34uabMJsrs3buhY9IFT2BlRgsdznSkcYC4JI=;
	b=c4D6/e/ln0UV8tfLToMqXXUxGyshbWnL7b/CpnCi+dIy0z1HBc7jmZxoCQ8HHMEFXQHuUT
	7Q3fQrFZhGBOOps6NvuARl9d003dohvGeBDGUZT4zLyMEjz1TWAGsXrzSnu6Cn6jgWVwHO
	K4cLHqlB07WjoXhZ+XSgYwNqQt8gRfu9jhCDR3lbbvhd8J36xwoHkOJx5igsdPElHTtYVa
	NLecYj2F6Ujtn9U4NHA7Vexzxmz715BTiEJ0nN8pIIKSyTb/7semTH279i3bEXAeEo1mUb
	1JCewkGm1sz3vkP3FrvI22ZFU8nMUsSQIREYdPYDVuZ9aPUMgORIjUyO0BKbEg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796232809; a=rsa-sha256;
	cv=none;
	b=dwglRVS31uCEkj25fvmY7C0JFghEfj7B9s57yfFTAfBbGZEHfZvJdaeX2/G4AH0XSeKlpC
	WFxLr3TI9shTsQvu+RTVDjXJ204LHyDQ7qU2/6iHCq+rALC9V6SFYBm30lYQiNK6DWLn1a
	qVWwcptHdj1JkSVuz7A7TfoqPkQnpB8zqMT9SsDQrHPETZkgbVDAhhVebzK59SaGGhnBQG
	K9pCNtmGk6Hpy7ngEZerM0A9WoKcVPwpyjMBUR6Pn9bkAXenl2b6n7pbqTF77OSQnMuZox
	/rLbhg0yLeH1njm4GuAFeRt+Xvu8aQPKXasgZWStaSX0kParsTQVD64mzGIiww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Wed, 2 Dec 2026 18:33:27 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liucj1228@outlook.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, spacemit@lists.linux.dev, 
	linux-riscv@lists.infradead.org, Yixun Lan <dlan@kernel.org>, 
	=?utf-8?B?RnLDqWTDqXJpYyBNYWjDqQ==?= <frederic.mahe@cirad.fr>
Subject: Re: [PATCH can-next v2 4/4] can: flexcan: document SpacemiT K1
 hardware features
Message-ID: <20261202-hopping-alligator-of-destiny-6d8b38-mkl@pengutronix.de>
References: <CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
 <CH5PR19MB997156B61660E31688E1F05772AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CH5PR19MB997156B61660E31688E1F05772AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_093336_788761_4A88ACDF 
X-CRM114-Status: GOOD (  15.67  )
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
Content-Type: multipart/mixed; boundary="===============7239808856111937503=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============7239808856111937503==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jyjpypy6zkwp7eg5"
Content-Disposition: inline


--jyjpypy6zkwp7eg5
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v2 4/4] can: flexcan: document SpacemiT K1
 hardware features
MIME-Version: 1.0

On 02.12.2026 22:57:34, Liu Changjie wrote:
> Add K1 to the FlexCAN feature table. The K1 data sheet lists 128
> message buffer slots with an 8-byte payload. The current driver uses
> 64 mailboxes in Classical CAN mode. Leave the IP revision and glitch
> filter fields unknown.
>
> Link: https://github.com/spacemit-com/docs-chip/blob/06f141f49e02003f18c6=
07056233822a7b1665fc/en/key_stone/k1/k1_docs/k1_ds.md#can-fd-interface
> Signed-off-by: Liu Changjie <liucj1228@outlook.com>
> ---
>  drivers/net/can/flexcan/flexcan.h | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/can/flexcan/flexcan.h b/drivers/net/can/flexcan/=
flexcan.h
> index 16692a250..8e0edccb6 100644
> --- a/drivers/net/can/flexcan/flexcan.h
> +++ b/drivers/net/can/flexcan/flexcan.h
> @@ -32,6 +32,7 @@
>   *    VF610 FlexCAN3  ?               no       yes        no      yes   =
    yes?          no     64
>   *  LS1021A FlexCAN2  03.00.04.00     no       yes        no       no   =
    yes           no     64
>   *  LX2160A FlexCAN3  03.00.23.00     no       yes        no      yes   =
    yes          yes     64
> + *     K1  ?         ?                ?       yes        no      yes    =
   yes          yes    128

Please align the columns, if you re-spin the series.

Thanks for using b4 for patch submission. However don't use outlook to
send your mail, it breaks tooling. There is a web endpoint to send the
mail:

https://b4.docs.kernel.org/en/latest/contributor/send.html#configuring-the-=
web-endpoint

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--jyjpypy6zkwp7eg5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxBWZAAKCRDMOmT6rpmt
0q9eAP99loukQrbXDXvarqbDL0rXEEwYriAQqcptCw4xHZzNJgD9FnDlSUuG+KDn
bvt6vOFRFlEGiVckYLONv3rGMeVd4QQ=
=djLo
-----END PGP SIGNATURE-----

--jyjpypy6zkwp7eg5--


--===============7239808856111937503==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7239808856111937503==--

