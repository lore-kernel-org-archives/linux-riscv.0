Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C81606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 16:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lc5otAf9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nN08LL4L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qwT1YtqJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:CC:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RcsV8sBPSeNyxcXWDUMEWT67qVr/Zm1Wq2I7eH3s/Ok=; b=lc5otAf9xf19ZvukoMEDODJVcy
	Z/PmvNSM0D6eOzrh8mxgpdJM59G2tYg0w3YjJ9n8q4s6/CdJw9hUpkyuUYGh2pJBlWWajYv5siwFG
	oypNU33k0+Hv/18WDL0pJIIIqJrRZS9fqY9pkhpHM8dbfrRDOp/BqwZ0n4rVj/eO1M1EgjI4grLk7
	0iOkdQtiTn/ZuRaVRVUn9s6++qIThIOGtJbxzIr0MLka0TjUGKL/vC+jE3k0b0UuqwHqrQl59goZA
	0d9HvlsmOAoZHpS/+XNukECk5iDadv8VnDDcwhXlVjZDzNbuJTG8Fn3/Y5DLp+vHGpIGUzmpztymz
	d2wUWbUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Mq-00000001IAk-0tL3;
	Fri, 11 Dec 2026 16:21:08 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Mo-00000001IAO-3G5k
	for linux-riscv@bombadil.infradead.org;
	Fri, 11 Dec 2026 16:21:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:CC:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=AQg91k6MOiQxPYR1oUxiFsJFP9n7sZi7tkorvrHJm8I=; b=nN08LL4LLfYN6r3Sre+rSuMRMj
	41g96dJ3KGx0YbI3UK4VDxQrnHxNmEzs1XXEWk1Atx521gRNHsx6Ki2itQWanDJ+VVmJeXh7iDUiB
	ALdbiviWFhdlPTVxIfkzhnE4+Ll4Bym2CVYKOkBWQ2ZMyTgdX2aYcSv+TfeEdwXfNsGmuJWFHbONC
	PWgJq1FSYBPJEdNqXJe1cDV0Q0lkiA60DRojQnMTZ7j9oM+5M/FK1/6/pMeXQaG7fSKCCkL35wkl6
	yG0BnC9QnGymBxEdFpBNPs2+rkzT4K/RHlsyCpWg4tGLOZOJBF+TWaWg2gqiWYgdzlQwlrwZwZ3Km
	WkcEKZnw==;
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Mk-00000002pJD-3Q3S
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 16:21:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797006071; x=1828542071;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AQg91k6MOiQxPYR1oUxiFsJFP9n7sZi7tkorvrHJm8I=;
  b=qwT1YtqJ5CkkChUdICyU4OFzorQDFLUzyKHnem+Ltgw0R8lwRkHuqQHl
   7urQCvsQ7/XgUzCm8OPLRQC91kIZsiYxdxS0LdYy/GvCASPa6Uh+0Hg5v
   Pb7Ska5Ef2gg6uGgzrAvN69qlYWchcjg3Si6jcHqA6sdgPnMH5vZFoaf0
   y4P8KVNiXo78cQo5rmDmRZiUnBIROU+pqeBGKzV41Ok3cXyXRo18sevOj
   Jpg542XimGbEihGgOtodmpkSVIWeiRZYO36Sy8e4Io3Y52MnoDkeJsqr+
   96CHg6rDyEFpoIUF8FTrOm7bnU3UxaRZKXq4+g3PUrHcBEpgcdJtLJa9C
   w==;
X-CSE-ConnectionGUID: NaWAaAbiQQWcKO7nsXNHiA==
X-CSE-MsgGUID: 6/kci0bERTqetyY+8ksciQ==
X-IronPort-AV: E=Sophos;i="6.29,93,1794898800"; 
   d="asc'?scan'208";a="78771234"
X-Amp-Result: UNKNOWN
X-Amp-Original-Verdict: FILE UNKNOWN
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 11 Dec 2026 09:21:05 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 11 Dec 2026 09:20:55 -0700
Received: from wendy (10.10.85.11) by chn-vm-ex04.mchp-main.com (10.10.85.152)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 11 Dec 2026 09:20:54 -0700
Date: Fri, 11 Dec 2026 16:20:45 +0000
From: Conor Dooley <conor.dooley@microchip.com>
To: Paul Walmsley <pjw@kernel.org>
CC: Pengpeng Hou <pengpeng@iscas.ac.cn>, Conor Dooley <conor@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Samuel
 Holland <samuel.holland@sifive.com>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4] cache: sifive_ccache: create debugfs after driver
 registration
Message-ID: <20261211-uptake-drearily-8b8a51b368e0@wendy>
References: <20261203034051.61193-1-pengpeng@iscas.ac.cn>
 <a7bf96f9-5314-e73f-df0f-290a8e5badc8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <a7bf96f9-5314-e73f-df0f-290a8e5badc8@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_162103_582599_4A5EBD2A 
X-CRM114-Status: GOOD (  13.09  )
X-Spam-Score: -3.3 (---)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============1542797710672814824=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1542797710672814824==
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="tOBkF11ODO0IO7q2"
Content-Disposition: inline

--tOBkF11ODO0IO7q2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 05:56:47PM -0700, Paul Walmsley wrote:
> On Thu, 3 Dec 2026, Pengpeng Hou wrote:
>=20
> > sifive_ccache_init() creates the debugfs injection file before
> > registering the driver. If registration fails, the error path unmaps the
> > controller but leaves the file behind. Create the file only after
> > registration succeeds. This avoids adding a conditional remove path;
> > the existing guard on setup is unchanged.
> >=20
> > Fixes: c90847bcbfb6 ("cache: sifive_ccache: Partially convert to a plat=
form driver")
> > Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
>=20
> Thanks, queued for v7.5.

Cool, suits me. I realised after I sent my PR to Arnd that I had missed
this.

Thanks,
Conor.

--tOBkF11ODO0IO7q2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxwi3QAKCRB4tDGHoIJi
0ojlAP90HYVKl8dOsSGS6vYI4ICVoSVoHZq9EOdhjZ+6+flFQwEAgn/DD/h/iRNQ
p8hSwwXb9RwiKnFSyl5muXM+L2qVIAk=
=Pl3h
-----END PGP SIGNATURE-----

--tOBkF11ODO0IO7q2--


--===============1542797710672814824==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============1542797710672814824==--

