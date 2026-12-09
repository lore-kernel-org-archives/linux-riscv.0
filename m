Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3510606A690
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 17:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oiVYbnlR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLZSp1kO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y0Jfhe38opVVsTkwWxbYnwRY2yX9liPMqPGUsC+kwFE=; b=oiVYbnlRn103yzIOo5e539/3cA
	O9Y4WYSua7KXzJLEkE8Sr8izYxvQZAZDfgdCaowTy4uiDpokqIBujys7VaMrwbesfpzVPnRHVrjFP
	EHtPvtJ1JfyWtSZmzUYGsp4QyU2T0WFlxrsKTHZoJ/rIRjlXjncaUEOc3COqUGf8WLDZ67F99wGxW
	6sNQ9pTOMqOmiZmZYpljYI6usmeXwkkRVnW8dW+M0bL+B0HBn2M/ENXk1Wg/5DZKzBDGI0LyKmrXt
	l1AxdBIZ6mV8+4tqyKG3jomsRIIzQsn1SkcR4j5iel/IierjtR7tOWiWWyugOv8kBEeuY8tReOaaR
	2Qoo3NMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLXg-0000000CrCt-3hgu;
	Wed, 09 Dec 2026 17:33:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLXg-0000000CrBy-1Alg
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 17:33:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A44EA412A3;
	Wed,  9 Dec 2026 17:33:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765531F0092B;
	Wed,  9 Dec 2026 17:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837603;
	bh=VB7ww/q4PoJJ31m2h1rpTt30pGraVaxkQM0jF+sW/pQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aLZSp1kOyP6rbJZyXE5EFTGttCm7EXel9GscthLjnUhpH5j8DW/uNOqHFNeBXit9M
	 yUhsM/qIOi9DGmi5a/STNouvOO8lRXqFgfCgKWlv2St6lsfZmgMQDV6DlHUxAewFCV
	 iRTPV4fVwcOL2T1yp9PA7Uxe5LPvtzN5dj7fT3nwJvHtCESSHnPE04N+l7yXUEENa+
	 u11zFtMNN3fRNfAiCMPVAGxeGa51mdF/IdexejvRu+UkEFJc46tvyRdm+Wk0cHQ+FI
	 J1BccurWqa+FAyWNoz52GKWgaYT+HO7i05Y07uJh5s4dopm9vvJW4vrpzA5Sk1fcj3
	 msjnjHr25vrTQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jayaraj Devaraj <jayarajdmit@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Greentime Hu <greentime.hu@sifive.com>, 
 Samuel Holland <samuel.holland@sifive.com>, Rob Herring <robh@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201191158.34811-1-jayarajdmit@gmail.com>
References: <20261201191158.34811-1-jayarajdmit@gmail.com>
Subject: Re: [PATCH v2] PCI: fu740: Disable pcie_aux clock if reset
 deassert fails
Message-Id: <179683759883.687836.17509054155234043473.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIFdlZCwgMDIgRGVjIDIwMjYgMDA6NDE6NTggKzA1MzAsIEpheWFyYWogRGV2YXJhaiB3cm90
ZToKPiBmdTc0MF9wY2llX2hvc3RfaW5pdCgpIGVuYWJsZXMgdGhlIHBjaWVfYXV4IGNsb2NrIGFu
ZCB0aGVuIHJldHVybnMKPiB3aXRob3V0IGRpc2FibGluZyBpdCBpZiByZXNldF9jb250cm9sX2Rl
YXNzZXJ0KCkgZmFpbHMsIGxlYXZpbmcgdGhlCj4gY2xvY2sgZW5hYmxlZCBvbiB0aGUgZXJyb3Ig
cGF0aC4KPiAKPiBEaXNhYmxlIHRoZSBjbG9jayBiZWZvcmUgcmV0dXJuaW5nIHRoZSBlcnJvci4K
PiAKPiAKPiBbLi4uXQoKQXBwbGllZCwgdGhhbmtzIQoKWzEvMV0gUENJOiBmdTc0MDogRGlzYWJs
ZSBwY2llX2F1eCBjbG9jayBpZiByZXNldCBkZWFzc2VydCBmYWlscwogICAgICBjb21taXQ6IDk3
NzlkZGRmNjdjYzY4ODZkNTU2NTA0YzcyNTBjZjBlOTVhMWE5NjMKCkJlc3QgcmVnYXJkcywKLS0g
CuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
