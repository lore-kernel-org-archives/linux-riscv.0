Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA54A606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 07:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xAjCdEDj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbcaDoeo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xprsuIVVNstqramept9W/WsuSPtSQ617GAAt9I/SZA0=; b=xAjCdEDjCcQ7OeI13zBXvOYxT/
	mVMoSmBc/mnJ+oJT/EUnlMB8FD/7SZ9XAexJNSHPHsvBYyfAXuzygP1IFJfeoafpJgjyDwv79lv/Y
	0KbgGsM720OhfSOxfIvb9OySzc3xrmFEAmVAu1Pvq3kFI5ZtD9aqRHrVIJ7ZNAk5KKJecpvSVrukd
	Ov9zUp69BtgsNgdZlAzfb7W32ob0QAL4mOuD3N8xiKJsy6VeJcF9Uv71r0dR/ywlw9g4qqAbRsbwp
	ACT+oC1bFIQfHJDCm5zKFWDu1GXBs+WFaXR9Qgz2Lxa9g3UgzpAsBAk8HK19N1auAQQGfutfNEdc4
	eQ+giQ0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBw9-0000000B3Gu-1xIK;
	Wed, 09 Dec 2026 07:18:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBbc-0000000B13c-0eUV
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 06:57:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C37FB612C5
	for <linux-riscv@lists.infradead.org>; Wed,  9 Dec 2026 06:56:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CAD31F00A11
	for <linux-riscv@lists.infradead.org>; Wed,  9 Dec 2026 06:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799406;
	bh=zDQvw3JQ7WBDeBjsby4drci0xjZ0cqdfK11GFZfzX8U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bbcaDoeoLFbvr+QAuPh/+IZ8OVQJ9HLMxFx0ZnQUBZO4fEyiyEBQyy/QQTidtqHjd
	 U4CXRqCXgb7G597n/9+hxT/5/1avM/BIQiCFMRHsKXzJMOCcLTWo3VUoBIgIcotFGn
	 EK7G6WPjcUMvMJgXXcVDmujeC+ZnIejZ+dxCFhL5f0oA50JtjaWNShC27UCja9BZ0I
	 8rFMetKNLwMUTlhvTHldC20l/7YiMWk3Mk7To5KL6HhBY3RPTjxOyL/Nt9OBPGzLIh
	 XH1MlMWyhHLZ746RaISc/W4zFeP2r9W7KNvweLYFymab5Ba+8YWidgB47+ophzPadM
	 q9FjNMACNu/iA==
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so360867f8f.0
        for <linux-riscv@lists.infradead.org>; Tue, 08 Dec 2026 22:56:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhDXOgic0FG6nLtciQfF3KwFVd2ihgWQGduPsyMYZuyH0xZGbX/xPjL4RLVgwL8bKHYyFrIwYgiTWj5g==@lists.infradead.org
X-Gm-Message-State: AB4q+uG/B5bwuDDVirEj1QZlUvfZp7mg0PZor5JTempWRMX5fObD+u9Z
	f6CnpSENg+muCGBw0Y4LVEfQbI+Hjv730axZz77eFTse5rPSm0HyAzC4wgACjFghkPHneMjc0Ga
	vNhZKd3H3K+5mzZdhVnTWU0Q00f2Zvhc=
X-Received: by 2002:a5d:45c3:0:b0:4df:5f43:cdec with SMTP id
 ffacd0b85a97d-4e04888ddf9mr2356934f8f.55.1796799405112; Tue, 08 Dec 2026
 22:56:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org> <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <aw0W2Zi9XcDYZ4MP@thelio> <20261207201827.GA3027345-robh@kernel.org>
In-Reply-To: <20261207201827.GA3027345-robh@kernel.org>
From: Guo Ren <guoren@kernel.org>
Date: Wed, 9 Dec 2026 14:56:32 +0800
X-Gmail-Original-Message-ID: <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
X-Gm-Features: Aa3M54oVoCUMlh1sIkr4BSgZ87LrJL8CvXsTWlsNd69NvoWq0j00-fhZqWOA2-c
Message-ID: <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
To: Rob Herring <robh@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUm9iIGFuZCBEcmV3LAoKVGhhbmtzIGZvciB0aGUgcmV2aWV3LCBhbmQgc29ycnkgZm9yIG5v
dCBleHBsYWluaW5nIHRoZSByYXRpb25hbGUgaW4KdGhlIGNvbW1pdCBtZXNzYWdlLgoKVGhlIHBy
b3Bvc2VkIGNza3ksYzkwMC1hY2xpbnQtc3N3aSBjb21wYXRpYmxlIGlzIGludGVuZGVkIHRvIHJl
ZmxlY3QKdGhlIHZlbmRvciBhdHRyaWJ1dGlvbiBmb3IgdGhlIFh1YW5UaWUgSVAuIFh1YW5UaWUg
aXMgdGhlIFJJU0MtVgpwcm9jZXNzb3IgYnJhbmQgb2YgQy1TS1kgTWljcm9zeXN0ZW1zIENvLiwg
THRkLiBDLVNLWSBhbmQgVC1IZWFkIGFyZQpub3cgc2VwYXJhdGUgY29tcGFuaWVzLCBhbmQgdGhl
IFh1YW5UaWUgYnJhbmQgYW5kIEM5eHggcHJvY2Vzc29yIElQCmFyZSB1bmRlciBDLVNLWS4gVGhl
IHJlbGV2YW50IGNvbXBhbnkgaW5mb3JtYXRpb24gaXMgYXZhaWxhYmxlIG9uIHRoZQpYdWFuVGll
IHdlYnNpdGUgWzFdIFsyXS4KCkpFREVDIEpFUDEwNkFCIGFsc28gbGlzdHMgQy1TS1kgTWljcm9z
eXN0ZW1zIENvLiwgTHRkLiBmb3IKbWFudWZhY3R1cmVyIElEIDB4NWI3LiBUaGlzIGlzIHRoZSBi
YXNpcyBmb3IgdXNpbmcgdGhlIGNza3kgcHJlZml4LgpTZWUgSkVERUMgSkVQMTA2QUIgWzNdLgoK
VGhlIG1vdGl2YXRpb24gaXMgdGhlcmVmb3JlIHZlbmRvciBhdHRyaWJ1dGlvbjsgdGhlIHBhdGNo
IGRvZXMgbm90CmRlc2NyaWJlIGEgaGFyZHdhcmUgY2hhbmdlLiBCeSBtYXJraW5nIHRoZWFkLGM5
MDAtYWNsaW50LXNzd2kgYXMKZGVwcmVjYXRlZCwgSSBpbnRlbmRlZCB0byBwcmVmZXIgdGhlIEMt
U0tZIG5hbWUgZm9yIG5ldyBkZXZpY2UgdHJlZXMKd2hpbGUgcmV0YWluaW5nIHN1cHBvcnQgZm9y
IGV4aXN0aW5nIERUQnMuCgpSZWZlcmVuY2VzOgpbMV0gaHR0cHM6Ly93d3cueHJ2bS5jb20vcHJv
ZHVjdC94dWFudGllL0M5MzAKWzJdIGh0dHBzOi8vd3d3Lnhydm0uY29tL2RlY2xhcmF0aW9uClsz
XSBodHRwczovL3d3dy5qZWRlYy5vcmcvc3RhbmRhcmRzLWRvY3VtZW50cy9kb2NzL2plcC0xMDZh
YgoKQmVzdCBSZWdhcmRzCiAgR1VPIFJlbgoKT24gVHVlLCBEZWMgOCwgMjAyNiBhdCA0OjE44oCv
QU0gUm9iIEhlcnJpbmcgPHJvYmhAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBPbiBTdW4sIE5vdiAy
OSwgMjAyNiBhdCAxMDoyNToyOVBNIC0wODAwLCBEcmV3IEZ1c3Rpbmkgd3JvdGU6Cj4gPiBPbiBT
dW4sIE5vdiAyOSwgMjAyNiBhdCAwMzoyNToyMUFNICswMDAwLCBHVU8gUmVuIChYdWFuVGllKSB3
cm90ZToKPiA+ID4gQWRkIHRoZSAiY3NreSxjOTAwLWFjbGludC1zc3dpIiBjb21wYXRpYmxlIGZv
ciB0aGUgWHVhblRpZSBDOVhYIFNTV0kKPiA+ID4gZGV2aWNlLiBUaGUgInRoZWFkLGM5MDAtYWNs
aW50LXNzd2kiIGNvbXBhdGlibGUgaXMgZGVwcmVjYXRlZC4KPiA+Cj4gPiBUaGUgY29tbWl0IG1l
c3NhZ2UgZG9lcyBub3Qgc2F5IHdoeSB0aGUgdGhlYWQgY29tcGF0aWJsZSBpcyBkZXByZWNhdGVk
Lgo+ID4gSXQgc2VlbXMgYSBiaXQgdW51c3VhbCB0byBjaGFuZ2UgdGhlIGNvbXBhdGlibGUgdGhh
dCB1cHN0cmVhbSBkdHMgaXMKPiA+IGFscmVhZHkgdXNpbmcuCj4KPiBJIGFtIHdhaXRpbmcgZm9y
IHRoYXQgYW5zd2VyLiBHZW5lcmFsbHkgY2hhbmdpbmcgY29tcGF0aWJsZXMgaXMgbm90Cj4gYWNj
ZXB0aWJsZS4KPgo+IFJvYgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1yaXNjdgo=
