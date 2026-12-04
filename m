Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8577A606A32F
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 12:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZNKOeajd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=G7w2OoBk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JsbuFC/yvW9pXzx0cUll4NBxZCA4v3TyMX18Resg898=; b=ZNKOeajd39NY/uvAely01/8syF
	1qmx1AjQhghP09RY0nZQcJSRzWF36GCbp54G+L04q2nz+UXw49S1nqDjIvifyyyaHUFTd6frmDDvL
	GA/JI7N9Nka/UDiI4HuOj1FlfikVIMZSqHlJV70BMuzpUGnlQFxnkPxTUPfwRnA89j8kGPUOqAhsJ
	huGIRzEc9jCrP1L6j9wZiTnPS40t0MOKDyxjg/EOFrjsd5O7fDKWw6FH4naE7MUjY1ePvYnGzNPAX
	FGFRD16TI4SQCKZHo/LtzcSxU880q40ZDwAlTzaLObeMeU5kVgSQfrap2l03X3+qVugnrRHwK1E2A
	3OMnttAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSGw-00000000G46-3SsN;
	Fri, 04 Dec 2026 12:20:18 +0000
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSGr-00000000G2i-13Y7
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 12:20:14 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796386808; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UEVF5HGcrmCfjtyWgjtL3dt12IrX9FURoEkNK6fE5ISTqlLf90aEu1aCxMPBb7upiUbu3GNhGGta0iFW2lf4kxhVI6pCoqHYOO6EFh5+aJoGjyYqq0VfUfHw1YWykS3zIghT7GmXbIQztIL0vXlOyrpBgmQ4tXoRGZv3hFGcuT8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796386808; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WYZOLoMs5qM+8BMnriahxHkf6yWc4L15otlRcAaOpLE=; 
	b=n5rR+qNlOjoH1vMaQZQ9Qahx2DJWCC9fm90zXyMm0duf60RGmcWnY7+pq7cuyt+O6jAbtqV2iHZtjVuw43KGGDpBm+bCJ5YCI0C4z2wRO3bVn+FJgt5wWCWI3KqegOvKezHBDsQD1+pk4L4aPp7KM+Rt7wcWpkzmiQPXpkQLyVQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=G7w2OoBkCG6iOzYQ13YEzFWjb4ddv57hjpdIIkKDaQyJPgr29Sht44Gmyhz65B3BeWd6KOF4ItgIHJNQha2MR65sP9ZPuJn9UQe+SGASZgLJp2CPFjgGptgNSUrvrnHDmgSkFS3hGvZSQfHo8Fjr3VDpH74mcIECuGNUWAkLWQ0+WQF0ljVHjS22JDPTTcGv214rSys/FaIFBwq8zlzGZ0pjNLOYaU/Syj72LN1bAvgl72bHfIo4bqqBaIS/gmR9PTlXe3dIBW7QwlF+SkLtO6C7/1gX0Q6V1xek5ijZPcv3hOreWPCEpHx83ZArRFFonHc9cnajG69p/M2tUQQNxg==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=WYZOLoMs5qM+8BMnriahxHkf6yWc4L15otlRcAaOpLE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796386805259996.112613074846;
	Fri, 4 Dec 2026 04:20:05 -0800 (PST)
Message-ID: <d9c0291e65d4d058314b638e3fbfac26115ee909.camel@icenowy.me>
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
From: Icenowy Zheng <uwu@icenowy.me>
To: Kanak Shilledar <kanak.shilledar@axis.com>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei
	 <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
Date: Fri, 04 Dec 2026 20:19:57 +0800
In-Reply-To: <179638554165.2008714.5002067533963413739.b4-review@b4>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179638554165.2008714.5002067533963413739.b4-review@b4>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_042013_355943_88166564 
X-CRM114-Status: GOOD (  13.34  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMDTkupTnmoQgMTI6NTkgKzAxMDDvvIxLYW5hayBTaGlsbGVkYXLlhpnpgZPv
vJoKPiBIaSwKPiBUaGFua3MgZm9yIHRoZSBwYXRjaCEKPiAKPiA+IFRoZSBUSDE1MjAgbWFpbGJv
eCBoYXMgYSB3ZWlyZCBkZXNpZ246IGZvciB0aGUgTnRoIG1haWxib3gsIHRoZSBvdmVyYWxsCj4g
PiBpbnRlcnJ1cHQgY29udHJvbCByZWdpc3RlcnMgaXMgaW4gdGhlIE50aCA0SyBwYWdlLCBhbmQg
dGhlIG90aGVyIDRLCj4gPiBwYWdlcyBhcmUgMyBpbmRpdmlkdWFsIGNoYW5uZWxzLCBzbyBtYWls
Ym94ZXMgd2l0aCBkaWZmZXJlbnQgSUQgYmVoYXZlCj4gPiBkaWZmZXJlbnRseS4KPiA+IAo+ID4g
QXMgdGhlIHVzZXIgbWFudWFsIGFzc2lnbmVkIG5hbWVzIGZvciBhbGwgaW5kaXZpZHVhbCBtYWls
Ym94ZXMsIGFkZAo+ID4gY29tcGF0aWJsZSBzdHJpbmdzIGZvciB0aGUgcHJldmlvdXNseSB1bnN1
cHBvcnRlZCBtYWlsYm94IHdpdGggdGhlaXIKPiA+IG5hbWUgYXQgdGhlIGVuZCBvZiB0aGUgY29t
cGF0aWJsZSBzdHJpbmcuIFRoZSBjdXJyZW50bHkgc3VwcG9ydGVkIGZpcnN0Cj4gPiBtYWlsYm94
LCBjYWxsZWQgQzkxMFQsIGhhcyBpdHMgY29tcGF0aWJsZSBzdHJpbmcga2VwdCB1bmNoYW5nZWQg
Zm9yCj4gPiBjb21wYXRpYmlsaXR5Lgo+IAo+IEkgdGhpbmsgaXQgd2lsbCBiZSBhIGdvb2QgaWRl
YSB0byBwcm92aWRlIGEgbGluayB0byB0aGUgdXNlciBtYW51YWwgaWYKPiBpdCBpcyBwdWJsaWNs
eSBhY2Nlc3NpYmxlLgoKV2VsbCBpdCdzIGF2YWlsYWJsZSBhdCBbMV0uCgpTaG91bGQgSSBhZGQg
dGhpcyB0byB0aGUgY29tbWl0IG1lc3NhZ2UgaW4gdGhlIG5leHQgcmV2aXNpb24/CgpUaGFua3Ms
CkljZW5vd3kKClsxXQpodHRwczovL2dpdC5iZWFnbGVib2FyZC5vcmcvYmVhZ2xldi1haGVhZC9i
ZWFnbGV2LWFoZWFkLy0vcmF3L21haW4vZG9jcy9USDE1MjAlMjBTeXN0ZW0lMjBVc2VyJTIwTWFu
dWFsLnBkZgoKPiAKPiBUaGFua3MgYW5kIFJlZ2FyZHMsCj4gS2FuYWsgU2hpbGxlZGFyCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBt
YWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
