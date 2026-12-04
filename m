Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465E7606A6A5
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 13:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ytE+FcOU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HTi9oZ1H;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hVCYbynl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B3hORkJkbi5HA5WLlC6MWwhr5IgiuNMyX7cWc1bmk7w=; b=ytE+FcOUFbf3VvwYuC9jYF7W57
	1FcdxICYRo6Un0Oxs7S90tZH3I6uFicAcnYKNniRPoD5+mM4z7WO8HKyACsnKxYESp5fjaxumgcDG
	TUqEJetPaYU6+DXi4AWdhtr29kIedT3M85d2nU6/0EL4h9uRbEOsLIIUdakvC5PpXvBQgKCDGjnum
	utxxxc/C5Mo0usP+y6evUh/mVFBIOwUIP4Wv7JcVoXN7dEZLAgMDQPYJK6wqs/up6lTnEYMClc1BB
	8njpSIcc7sflJlrB5Kq9Gu4SXdvLcsU52a6VNJ6iBMRV4AQjVWCiD86r2Ik/Y9rwfV+n/M1k3A4EN
	22zSZpMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTaI-00000000Rwa-3z7Z;
	Fri, 04 Dec 2026 13:44:22 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTa8-00000000RkO-1NlR;
	Fri, 04 Dec 2026 13:44:17 +0000
Date: Fri, 4 Dec 2026 14:44:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796391848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PtsLvGsdkzOOAcIn0f67e++ma6rw8YK2zMlZTVZdYlg=;
	b=HTi9oZ1HsGvWtMd+8OgezOGOaUdGfaCTQBb2oYIwQx4TR2jkxKdO7f7GUrTTxtwKdbmCz4
	fn1CeovbT6v1nm5mjPXcUmOh6A9qRTw597QJsPMeMpVfZEOs3AjMVRw2LPwdSCOpmICYNX
	g/1KDG57mgkZydb7qGLWyVEW+Dv73e0/056YQ2RYERWwe3kONeWSGkRlvHc4dXMnDnnWLD
	qhsX9n22885eynD4a8KApkgzHdZ14HqM9/izXJ2GaMyZa/xEaGRw2o2Gj1hsuDZTWQW/aR
	QRE+XZCOJ7B6nwS/faLPTd3aCf3MqDMTcfIqyaoByPScyfZ+LslcWJeT+6puAw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796391848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PtsLvGsdkzOOAcIn0f67e++ma6rw8YK2zMlZTVZdYlg=;
	b=hVCYbynlY0kPX/oaWYt8RKgfXuLShOe6S4LylUHt9aMdTEJ5ln/4tbhtmnSqz68US2lBfb
	wXTTr5XNU5ZEa9CQ==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-mips@vger.kernel.org, linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH 5/9] powerpc/vdso: Directly include the generic vDSO
 implementations
Message-ID: <20261204143910-6ee50294-fa7c-48aa-9255-efd93d548322@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
 <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
 <c8d58f15-a47d-4774-a519-b4399d806f0e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <c8d58f15-a47d-4774-a519-b4399d806f0e@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054412_931868_AE93B590 
X-CRM114-Status: GOOD (  15.41  )
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:28:19AM +0100, Christophe Leroy (CS GROUP) wrote:
> Le 04/12/2026 =E0 08:30, Thomas Wei=DFschuh a =E9crit=A0:
> > The inclusion of the generic vDSO implementation through compiler
> > arguments is complicated and non-obvious.
> > =

> > Directly include the .c files instead.
> > =

> > Signed-off-by: Thomas Wei=DFschuh <thomas.weissschuh@linutronix.de>
> > ---
> >   arch/powerpc/kernel/vdso/Makefile        | 10 +---------
> >   arch/powerpc/kernel/vdso/vgetrandom.c    |  2 ++
> >   arch/powerpc/kernel/vdso/vgettimeofday.c |  2 ++
> >   3 files changed, 5 insertions(+), 9 deletions(-)
> > =

> > diff --git a/arch/powerpc/kernel/vdso/Makefile b/arch/powerpc/kernel/vd=
so/Makefile
> > index 0d1a49529885..386eb3778934 100644
> > --- a/arch/powerpc/kernel/vdso/Makefile
> > +++ b/arch/powerpc/kernel/vdso/Makefile
> > @@ -11,19 +11,11 @@ obj-vdso64 =3D sigtramp64-64.o gettimeofday-64.o da=
tapage-64.o cacheflush-64.o not
> >   obj-vdso32 +=3D getrandom-32.o vgetrandom-chacha-32.o
> >   obj-vdso64 +=3D getrandom-64.o vgetrandom-chacha-64.o
> > -ifneq ($(c-gettimeofday-y),)
> > -  CFLAGS_vgettimeofday-32.o +=3D -include $(c-gettimeofday-y)
> >   # Go prior to 1.16.x assumes r30 is not clobbered by any VDSO code. T=
hat used to be true
> >   # by accident when the VDSO was hand-written asm code, but may not be=
 now that the VDSO is
> >   # compiler generated. To avoid breaking Go tell GCC not to use r30. I=
mpact on code
> >   # generation is minimal, it will just use r29 instead.
> > -  CFLAGS_vgettimeofday-64.o +=3D -include $(c-gettimeofday-y) $(call c=
c-option, -ffixed-r30)
> > -endif
> > -
> > -ifneq ($(c-getrandom-y),)
> > -  CFLAGS_vgetrandom-32.o +=3D -include $(c-getrandom-y)
> > -  CFLAGS_vgetrandom-64.o +=3D -include $(c-getrandom-y)
> > -endif
> > +CFLAGS_vgettimeofday-64.o +=3D $(call cc-option, -ffixed-r30)
> =

> Maybe it is time to get rid of this fixed r30 workaround ?

Sounds like something for you PowerPC folks to decide.
To me it looks reasonable.
LLVM does not support -ffixed-r30 anyways.

(...)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
