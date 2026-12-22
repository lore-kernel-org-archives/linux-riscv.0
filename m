Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A592606A334
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 20:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n8bS0z3K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k23JOgvL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R0UW9b0qt97tjSw5bK95uSx9PyKJoCPTtEA5GrW0uxs=; b=n8bS0z3Kt63fhikJpkEGbmqHSU
	5Wa0qHeFKKk0zr3gc+XK5LE6bXeqIXV5xOupatGGGZ7Of7bQ7Iy4+cxafuiFfJ2YggR4VVlDs7n75
	dIQGW1+TDf7F++tVB2CpYo8YGmZaRK91gaeudPFvxmVaYvA5VfbDxT4Y9zIkJA618IUTYVqg1SJ7T
	ZaHMp4U8UFaV+Hyqa/sYbQRu0BKkkFxu6SO9XpIJECEiyuu1KAWird2EAzXkl7n3zJiOjqvc7i22I
	uv9jdVMXQpSpK04GHhp6OA78opeDEkNG8Dq0b6o8LSTSzIZYjdwEuUyrjECTwkDo6aA1GcvZouAio
	o4wDYHLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6cp-0000000BVim-2e1E;
	Tue, 22 Dec 2026 20:38:23 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6cn-0000000BViM-1py8
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 20:38:22 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38a456f1491so297130eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 12:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971900; x=1798576700; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeXPetyfwWU1U0bhdvX9jWqPCSyteARdK8op8WBftY8=;
        b=k23JOgvL8yp890AGxOaiv2xhSHrHVZ+HUufdDKvSaZiYLfhwtOFeLPiWjIkVb6MUdO
         J9JKgr6UKZmDrClpoKRwzpMWWUhoyVHjShRiwuvTKnpirf6rfRNusjl845Ny5lrAxwI0
         DwIRWwEQZF1kytIMbszbWn9UlwZF6ARcdlqCAMHoMduSIeVsJ7HDiXOlIGyKSdd6dQGx
         DbBa7PdPtUTfn4QZBefr7mkoZ2M7LpFIi4nYsdPotl1oxknoHMzkmYKWceqNhTk0b1H+
         L2Rmkv781+GV2cHwdKnH0RaVbwx5sTjdfbqquhBJACMKb76ZZC85UmorpNZ3RWTMiE+c
         6qxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971900; x=1798576700;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeXPetyfwWU1U0bhdvX9jWqPCSyteARdK8op8WBftY8=;
        b=c3lgvvJk/7YT/R1KiIC4Eg7w0tn5cqP+6XKeQOPEv5Bu3ziDV4DLvcq3IzxE2t/f/Z
         A+GY996MSOdpv8ZiOLfF+Gy296S1PZQTv1mbVTcYkhuw1edB8/C4jJIpiiTyIwYmuAG/
         cJNgZ2x/NaU8xxbB4v4tjeDdCWbl8BtPhZ6LtPcqYy7NwEN8SGcKZ8Knyz7EI4x5Wabg
         1KY9SR1dnkZxoUztB+l0PC+QgFTRBlLMHKdB07+nf6rcV27ILdvQ3rEqyGyCteE7aJN6
         RFX5lKoyBtvpxwKS8+zWN/X5/wqbqzPcAy7w0gHrEAionCwJPY7Ty2Z1LDjUHxn7cRza
         APAQ==
X-Forwarded-Encrypted: i=1; AL+hErEy8+423vM4MiIUu4z1Zx7WuwwX9c7GWcB2zvryvT5XGySHRn8e5k3L+cT7dNBtLrmjFABM8qdsURfzDw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGVXEwtHMzStTvsMAWqvNlyqHW949dJwC5xnRu8TTo/YzPNYTrj
	PuDI61NsySgfj14TMu8i7jbKMYSQNdOPeFlIUd/SFttGhUxdAi35rXSX
X-Gm-Gg: AZFdTZcSOc7qPTV3v2lFiUF6xOw82y4HhMfBhpe7OFscD6RB0jnmphJpWCw6ItHboiI
	4/8D4RDSvbnKYsl3VuhXKBgBnrMUc9Fg/hhDdhJzw0VqZzPb4j2703AG8nz+sG4Yz8vWH2uL2Pu
	Qrg/Git8foTh1sXUvf3+q8pg7OmCyKQAdbJawNSUC94IsY+5Ml6NIOQ6R+qt64eFK77Sw4Ty7sy
	A4mVxu2IDJ05/rOoBqQBXYdxGp0WHkOfGkvBOcDmr+LnYEE+3RVnlig47lI6TODPRrJm8bXbCej
	MBAtKzfzw01sAo1sO/DjH8CIvmXOHcE3up6CGmlUZuiU1Bx91V9gFuNlXx81ToLRiMwjFst2BMP
	y7RLDwDRhvJ7qbukGKd7JBr2flFHEDVGB2H0PCpuMqpRFxfbEC5sNl1ecPXpsMhnE9Oc6F1nAuN
	boyC7+uibX6M6X/P5+VkffOzPziqr8YhHPHPHedla3dLxIcqaBq8axwUNQvdWMDOcniy3gOsvvS
	SDryvEf4CeJoprXQfkUhmnJP7/HyKfwYjUZFY6Soweome5yHH/KGBETt+6YA34QEYHnUKZgCXU5
	yPAMnmWYBV5yfar3KrTaZeQmPK4oYFniJ7BOGHNg8uhz1LUR246b+PNm4UNk
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr4837207eec.5.1797971900262;
        Tue, 22 Dec 2026 12:38:20 -0800 (PST)
Received: from strix.localnet ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm4025860eec.29.2026.12.22.12.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:38:19 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Yixun Lan <dlan@kernel.org>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
Date: Tue, 22 Dec 2026 23:37:17 +0300
Message-ID: <KgtHsmsyQfqP7RAnBwXyoQ@gmail.com>
In-Reply-To: <20261209065644-GKB92780@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
 <GeX11p9TRk6WFUNHgqnoWg@gmail.com> <20261209065644-GKB92780@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_123821_510332_3A2BBC3C 
X-CRM114-Status: GOOD (  17.82  )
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
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, spacemit@lists.linux.dev, linux-riscv@lists.infradead.org
Content-Type: multipart/mixed; boundary="===============5055215302044868034=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5055215302044868034==
Content-Type: multipart/signed; boundary="nextPartWn3SnbMFQDC1_4AzPs3wKQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartWn3SnbMFQDC1_4AzPs3wKQ
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Yixun Lan <dlan@kernel.org>
Date: Tue, 22 Dec 2026 23:37:17 +0300
Message-ID: <KgtHsmsyQfqP7RAnBwXyoQ@gmail.com>
In-Reply-To: <20261209065644-GKB92780@kernel.org>
MIME-Version: 1.0

Hi Yixun,

My apologies for the late reply. I didn't notice the Email even though I wa=
s=20
CC'ed :-( .

Am Mittwoch, 9. Dezember 2026, 09:56:44 Ostafrikanische Zeit schrieb Yixun=
=20
Lan:
> Hi Stefan,
>=20
> On 22:33 Tue 01 Dec     , Stefan D=C3=B6singer wrote:
> > Hi,
> >=20
> > Am Donnerstag, 12. November 2026, 10:45:43 Ostafrikanische Zeit schrieb
> > Yixun>=20
> > Lan:
> > > Connect downstream Power Domain consumer with the supplier through
> > > the device link API, So when the pmdomain driver is unloaded or
> > > unbinded,
> > > the consumer can be automatically notified and purged gracefully.
> >=20
> > I ran into the same issue with the zx297520v3 pmdomain driver I submitt=
ed
> > [0].
> No, it's not the same issue..
>=20
> The problem I'm facing is the pmdomain act as a provider and the other
> devices, like GPU, Display as consumer. While your case here is
> parent/child relationship, the pmdomain act as a consumer..

That's the same issue here: pmdomain is an MFD child and acts as a provider=
=20
for USB. My pmdomain is not a consumer of another pmdomain

> Stefan, can you confirm that the patch I submitted here will _NOT_
> solve your problem, I think it's two different issues.

Your patch fixes the issue: With your patch, when I unbind the MFD child fr=
om=20
the pm domain driver, the USB consumer gets unbound too. Without your patch=
,=20
everything seem normal, but the USB controller has a dangling pointer,=20
resulting in a kernel panic:

root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# echo=20
zx297520v3-
socsys-power.4.auto > unbind=20
root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# [  287.4849=
64]=20
PM: genpd_remove: unable to remove usb

root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# cd ..
root@OpenWrt:/sys/bus/platform/drivers# cd dwc2/
root@OpenWrt:/sys/bus/platform/drivers/dwc2# ls
1500000.usb  bind         module       uevent       unbind
root@OpenWrt:/sys/bus/platform/drivers/dwc2# echo 1500000.usb > unbind=20
[  306.997591] 8<--- cut here ---
[  306.997614] Unable to handle kernel NULL pointer dereference at virtual=
=20
address 00000001 when read
[  306.997626] [00000001] *pgd=3D21ca4835, *pte=3D00000000, *ppte=3D00000000
[  306.997656] Internal error: Oops: 17 [#1] ARM

With your patch:
root@OpenWrt:/sys/bus/platform/drivers/zx297520v3-power-domain# echo=20
zx297520v3-
socsys-power.4.auto > unbind=20
[  561.127383] nfs: server 192.168.5.4 not responding, still trying
[  561.127607] nfs: server 192.168.5.4 not responding, still trying
[  579.367333] nfs: server 192.168.5.4 not responding, still trying

The device chain gets unwound correctly: USB gets unbound, then the pm doma=
in=20
driver, and genpd_remove doesn't complain.

The device de facto crashes because I booted it via nfsroot through the USB=
=20
network connection. But the pmdomain provider/consumer relation worked=20
correctly.

Cheers,
Stefan

--nextPartWn3SnbMFQDC1_4AzPs3wKQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsq330bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiMQ0P/A5OwWXl3u8GZg57WQc1
paiQAzNd9mb7LGSTEIda4IEsAAzw6CoQxMPoaP/3aYOB7aetwQFkh3CNIkja+4k9
Y+rY0AUq7/onoYYg3ODAeR8j7dqiuYFmnt0O+qc4qfyaztekARPkN66ExMsz+04h
vbr3Qq2ty/MOWFrGbv/Uu16mudLxD2cWLAzsvqiX03Jh8XLHRJnQq73dTJ/kZakq
dyyIgWnx58wgA+PBeZOJpa7kR2N7IrumHgYYhbxcM0uiW6JIuG8zu/7yH4lzWxKJ
rUzctb55Ucbugy8p5bXrmTTlrXmr+yeEuH+Pv491hqS0jWkIPBMGhTOGnaQ2AtuT
8YRLSozPTPSVOBAk00LSP2z4QRD1OEibgapAmc2R8wEVCYtbVtD7VUq2LERgXWBI
Qv/vY7cBvnpJTguz3Vv0HUJpmNWAXQYSjJlBNr8Wndir0mMDMLgbq7e3VThG2y/m
7cCSjM8Tx6/l/5G3LF8omPWuK0UuSDk2mnukWzhZKVeJYq8l4KqqNoE7BedOMo7/
9YcGr36+zVZ9wshvhchtLXKjGHSZ7b1h48WX61o+CaptmaNjUP+TR2zcG9G1E8Vt
/gt/VosjxqjsUqH3dxbl5rpeNjrHYZRqDXrP3gKGM5U3zE2jg9PXQLPzsL4ZEIHs
bTNCb8g+cSywaXhapiwDPwe4
=61/R
-----END PGP SIGNATURE-----

--nextPartWn3SnbMFQDC1_4AzPs3wKQ--





--===============5055215302044868034==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============5055215302044868034==--




