Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCB0606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 02:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eyas2wv/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnAQOalI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:To:From:Subject:Cc:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YnJuzWmQtJi3o2dmu10C8e1JcRfLHVJ05Fc3YbLIpcE=; b=Eyas2wv/4MpeN/EStVGjKVb2wx
	PaXmKnGcHceCGV5AhFwJC1//YVg6mrj28wDL+gzeAX94SJUfOaI+0Gub0OwGrI/I0fRoPS1PpsLUx
	8NXG2TLLTXdCgpyYDHYSDf14DEINuFp/lGSy0QelDJN5WW+TNKHHE2Fw/5sF/b0/BSalHdAWmv9Of
	lfDQxfgpiWt71EzqjE2v9nGXzEnDtLk8MxEdFn8w+/CNS5dIVfic/YRtZC8aG2ydJGPUChmpd61+D
	dmdVhw/jMwNjFntlPvIWME2PfFILWE++daJe7ex41OchfhR56BS9cpke07j6hl2S2e5OKy9vuMKyv
	o6/JS9Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ6C-0000000GQuV-3Zmu;
	Fri, 04 Dec 2026 02:32:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ5d-0000000GQrj-1Z8A
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 02:32:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1E354542A;
	Fri,  4 Dec 2026 02:32:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B38E1F000C2;
	Fri,  4 Dec 2026 02:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351520;
	bh=iKdOKKOKPx7d1UmTjuIuCvJIQoESHj5QRlRNPwfNu2M=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=MnAQOalIBe2aQzC4WFYHvzTCwZfPsuqOtXqZ7Z1glgqWk9sE1hC4grd2VxOu+DUzA
	 fnL81zfHvqHxgYwX3DjQqwL1UdU2lCviZp2St9dn6+OYPwnum7vG6uLA1we5QDUeIn
	 f6d/sdeRFx2WMXk/KLuuZoEHVBqeAceqU/olbkEC5RmMpgma7EejAzQJeweaMXqbi9
	 5Ra0Mn1nBbaadItDFsIRBjp0+2xYeq2fG5jSNPcWJD+XQ5tYBRJQ7ugg2ExMJ9MXoG
	 R4tC1hYY9pDDlFPS1rEMD9SAT5Bxz0RNSjLNvuoHLB2H4JOG7kE228zemhhTCtNm4c
	 /8yZFC+buu6Gw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Fri, 04 Dec 2026 02:31:56 +0000
Message-Id: <DNBLGUDSBXWY.3V6UK9J98CUVV@kernel.org>
Cc: "Xionggui Chen" <chenxionggui@lanxincomputing.com>, "Paul Walmsley"
 <pjw@kernel.org>, "Albert Ou" <aou@eecs.berkeley.edu>, "Mike Rapoport
 (Microsoft)" <rppt@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Jisheng Zhang" <jszhang@kernel.org>, "David
 Hildenbrand (Arm)" <david@kernel.org>, "Vivian Wang"
 <wangruikang@iscas.ac.cn>, "Muchun Song" <muchun.song@linux.dev>, "Guo Ren
 (Alibaba DAMO Academy)" <guoren@kernel.org>, "Troy Mitchell"
 <troy.mitchell@linux.dev>, "Nam Cao" <namcao@linutronix.de>,
 <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] riscv: mm: Disable GCOV instrumentation in
 set_satp_mode()
From: "Troy Mitchell" <troy@kernel.org>
To: "Xionggui Chen" <evers_chen@163.com>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Alexandre Ghiti" <alex@ghiti.fr>
X-Mailer: aerc 0.21.0-reader-ipc6
References: <20261119050049.174124-1-evers_chen@163.com>
In-Reply-To: <20261119050049.174124-1-evers_chen@163.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8338418572264902023=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8338418572264902023==
Content-Type: multipart/signed;
 boundary=5210272c13666a90e07dc102c08fe3eede2bceefd9dcbed96e107f5d8bb4;
 micalg=pgp-sha512; protocol="application/pgp-signature"

--5210272c13666a90e07dc102c08fe3eede2bceefd9dcbed96e107f5d8bb4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu, 19 Nov 2026 05:00:41 +0000, Xionggui Chen wrote:
[...]
> Without this change, QEMU fails during early boot. With this
> change, the kernel reaches root filesystem mounting.

The temporary identity mapping dates back to e8a62cc26ddf, so please add:

Fixes: e8a62cc26ddf ("riscv: Implement sv48 support")

With this change:

Reviewed-by: Troy Mitchell <troy@kernel.org>

--=20
Troy Mitchell

--5210272c13666a90e07dc102c08fe3eede2bceefd9dcbed96e107f5d8bb4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iIYEABYKAC4WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaxImHBAcdHJveUBrZXJu
ZWwub3JnAAoJEJgJ74D5MzQvZM8BAJs0/mRkU3Mani7W6s9lGHGeXT6iD9aVO/TX
B6nUx9NfAP9O82wUE7nhuVLpqkhJgTmT+VrMFrIC+VfpvNMapZR8DQ==
=yBm9
-----END PGP SIGNATURE-----

--5210272c13666a90e07dc102c08fe3eede2bceefd9dcbed96e107f5d8bb4--


--===============8338418572264902023==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8338418572264902023==--

