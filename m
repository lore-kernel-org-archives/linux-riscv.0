Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C68606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 10:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=imKqJnPk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odqY1UDi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AycWblQBnQWdMPEZSmS174d6ezm877ST+TSlb58HjbE=; b=imKqJnPk6fj8ereh5Q95QDNPkf
	bki1ICUYRoKZJfmwdb6wOdBQ4rZW1JFs2RoiJICF7A5FdxP+obJaB4/r0gE+izlhpiX1SVn65kvmO
	oqkXwtljnJlA9ceKs8QcfsrCJX3Efn0YfljGcbkkaPxzZXTNBmqE4OnR7HYP5Ebs+Bu96O/TMpnlh
	4G6aa4ZwP43xkG8qcq29DECpt7ehKB94x3adVvv0QBIUxr9e0y3hnBrR7dAC9tCy+5epv3I3jBiVY
	i5mgvuvD+5J85sNz4HXx9ogb5PNdkd1SnUbaovo6F5j/M3ZE9vJEeJ8KgGBEvXNXkEaL/R6zMiRLj
	c8vmxwjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPen-0000000A8Ov-1FYl;
	Tue, 15 Dec 2026 10:21:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPel-0000000A8Om-3ad5
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 10:21:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E37F36225B
	for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 10:21:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999FA1F0156B
	for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 10:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330074;
	bh=Rtwy2i4VDB8KzrwxE1ebpGTLarUrlI22h9ETnroCfBw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=odqY1UDiDJtF8T0CkzpFI3PzDk5xK61T4QV6yLOlJmmaTiDEW+5DnvmXS/BnFN8QY
	 V5OapDZ8Q98Ym1C8GMZ8SRtFmeU5OltDtsC/uacZ9b7IJ0k/Nngp7SkHjC3G8+6G5P
	 6ROwxi6R96y9JvVd2C0qdDrZHV218BDM1b1IBHPkYQbIUi17KB4GjFmQvn6+Cfekmp
	 2nrqryeBI8mXSztg5+5/lec6nXmsczhEkNobkPh0LFVXU1pJyU9BgQvOZieYPMuLND
	 VTTLL2/1ey8cqXtJsOqy3GPBISlvr+Karx6o3hR9zeCqmh7EQw64epwkJoDLECjXt6
	 OkCog7mL/QPvw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so328748e87.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 02:21:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEElffCiB+nBRW//1Oy2i8/AyqIjNFGoB7Lv4qyAzTfcTBkocIoN07hE9bsxKmKgkHWbzLcTNpYg5+VHg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFclelPBtT/i0R5bDWxsyym/qNgFRU0PoONAGNpwI1mRRoHo87U
	5/gqt4BrOAEri0dZiKdFK3k2FRI+lTwhJ0hbFC4hEzp4G10UXG3M4nu6DuaLdflIXMJ6EZNSE14
	tKuq+2Ztq/Cl48FTNxWpDEqWbXxIWgAM=
X-Received: by 2002:a05:6512:10c4:b0:5c1:5a36:b041 with SMTP id
 2adb3069b0e04-5c53f50f0b7mr621456e87.52.1797330073379; Tue, 15 Dec 2026
 02:21:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209165355.3775544-6-conor@kernel.org> <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
 <20261211-showoff-whiny-eb1339f566f5@wendy>
In-Reply-To: <20261211-showoff-whiny-eb1339f566f5@wendy>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 15 Dec 2026 11:21:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>
X-Gm-Features: Aa3M54oTH_LNzUmiaOz7V5ldwnv6hOtCEC5rpjFx-armNgDp8Z-KVNseW8iGIIo
Message-ID: <CAD++jLmeFKcM8DcZEyoK8xzcAv7nm80-Vc0h3A1RW5AGTj=5yg@mail.gmail.com>
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
To: Conor Dooley <conor.dooley@microchip.com>
Cc: Conor Dooley <conor@kernel.org>, Jamie.Gibbons@microchip.com, 
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTEsIDIwMjYgYXQgNToyNOKAr1BNIENvbm9yIERvb2xleSA8Y29ub3IuZG9v
bGV5QG1pY3JvY2hpcC5jb20+IHdyb3RlOgoKPiBIbW0sIHRoZXJlJ3Mgc29tZSBwbGF1c2libGUg
c3R1ZmYgZnJvbSBTYXNoaWtvLCB3YW50IHRvIGRyb3AgYW5kIEknbGwKPiBjbGVhbiB0aGVtIHVw
IG9yIGlzIGl0IGEgZm9sbG93LW9uIGpvYj8KCkp1c3QgZG8gZm9sbG93LXVwcyBpZiB5b3UgdGhp
bmsgaXQncyB3b3J0aCBpdC4KCk15IHN0YW5jZSBvbiBTYXNoaWtvIG1vYW5pbmdzIGlzIHRoYXQg
d2hlbiBkZXZlbG9wZXJzIHNlZSB0aGVtCnBlcmZlY3QgYmVjb21lcyB0aGUgZW5lbXkgb2YgZ29v
ZCwgcGF0Y2ggc2VyaWVzIGFyZSBpdGVyYXRlZCBmb3JldmVyCmFuZCBqdXN0IHN3ZWxsIG91dCB0
byBkb3plbnMgb2YgcGF0Y2hlcy4gSXQncyBiZXR0ZXIgdG8gbWVyZ2UgZmlyc3QKYW5kIGZpeCB1
cCBsYXRlci4KCllvdXJzLApMaW51cyBXYWxsZWlqCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlz
Y3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
