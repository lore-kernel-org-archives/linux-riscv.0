Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7B0606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 14:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FrOy+VuA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oeiclO6Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T4AgCNayySwBaMZH1BsSTr5zIqvUr2MEQcNEbJHNdYI=; b=FrOy+VuAbvMVRWQRejjaVZCWi1
	l6PY+vmpmcSmWovS0pXQ4OpDyP4qOecJEPjmEwhsyngsc8zo3JShXfnAT455lxFd/BdlunbLwCakU
	shNRapPri65f6KXPVzByFVQR9Z4o/QT6dGiJU314INxRrjK2w0tVs01qPnTymMPnTDsexAibdd0re
	s190vlvow+9WENHVlK0Cgi4yJhxC0TaK2bcYrSXL4l24LKJc4SzVI4Y9Cn5I2moJxVvDPNBzU01yp
	Sum3CWOf+KarDuRWvQSkrtFry+oQRQ77MyBGvSkjB1sxdohM5Klvhlst1qDUMm6Im6KID6fCLTmYs
	GzEtiPEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1ML-00000000vZE-37Fi;
	Fri, 11 Dec 2026 14:12:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1MJ-00000000vYY-0Jnd;
	Fri, 11 Dec 2026 14:12:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C26943B57;
	Fri, 11 Dec 2026 14:12:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711A11F0092B;
	Fri, 11 Dec 2026 14:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998346;
	bh=uwCrUALOW2gSHAoJ783Gdfvvo6GeWkTX/Fd2vCC/nyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oeiclO6QtwZ2SGH1jR0wtrST36RF2iqZ8xBal4y2P7bYD3AzdqHu6O47/umZAFRO/
	 2T5+xIHpQ0l6GjzpzM/HQuN01LwW2XGaVzoLSimpYp51G76ZDbIX45It7is2hU4vpt
	 oLGfTG0iwB3aKwzcButflZV+mtAJUq6lLnp9rrE3sobgTURN0luS66KIoWZ6ccHH05
	 OEjiv5nxgyD2TEAyL0v+Uifd1MSXGvFzJPuLaXY+PKeSxZqSN4wiYUPEzlQO0Bud/F
	 pAJ4VEyfdR+ankpi8DHBz+OuCyys31VHpukF/7Ce/gHkmEM+vJHQWek60Iz/zYRhB7
	 LwCtQoc4fDIjQ==
Date: Fri, 11 Dec 2026 14:12:12 +0000
From: Mark Brown <broonie@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Steven Rostedt <rostedt@goodmis.org>, Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <64fb6b77-54c3-4b2e-a662-8aae28996e31@sirena.org.uk>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
X-Cookie: Never trust an operating system.
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4346333239172683704=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============4346333239172683704==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4qABrX7afTOc4xD7"
Content-Disposition: inline


--4qABrX7afTOc4xD7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 08:16:59PM -0800, Borislav Petkov wrote:

> We have an internal Sashiko instance which lets people talk to it and do
> a back'n'forth with it until the patches are ready for human review. I'd =
like
> to have that for LKML too so that we don't need to pay attention to early
> submissions, where the silly stuff still needs cleaning up.

This probably varies with the typical contributor profile for each
subsystem but I do find we often need a design gate early on in the
process.  You see submitters wasting huge amounts of time polishing
something that's going in completely the wrong direction which is
frustrating for all concerned once there is actually human review. =20

I do also see issues with people spending time addressing bogus Sashiko
stuff, usually understandably so due to lack of familiarity with the
area in one way or another.  Sometimes it's issues in the "valid but
nobody cares" bucket (one case was polishing the UI on a debug tool like
it was and end user tool) and people get reasosnably frustrated.

--4qABrX7afTOc4xD7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscBLwACgkQJNaLcl1U
h9Bvmgf/dkfls9tthBHs1br4a6ElRo8mlI3F5X1lmycOgVTm0A+7wnhpLzMhdru3
c6sl9m+bU6cyRizxQOsExiJhqZun+vQos4vDkz6Orm+inBYJmPOsQt3RnxFV0P3W
sxLQ9a17NwFkdrQ67E5ZNx0cs91A03mXuRnEgeK5i2FaTt5C1/UhrcIJQr7EPcry
oUPoHf37H+UMOWCFBg+TLPcqWh+sL2VSwkM1sjfAWzakQl45IBgEUhg8P3nLQITn
2dFVof5Jss4CrjOVy9NCvn6YGwrtggvbrWN+fYTUJqTSEq9PaZ7S+wdKFPXgwnWG
1/pDHvR8MtjQLOGsBzEv0QVj4K3p2w==
=FMFO
-----END PGP SIGNATURE-----

--4qABrX7afTOc4xD7--


--===============4346333239172683704==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============4346333239172683704==--

