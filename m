Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BCE606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 01:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ag38PWEW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPjGyXRM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EEs8d29CY7trsMvHGH0rRccjBkwD073Mbi0E5ktxmQc=; b=Ag38PWEWF0zkzlfSW6vBn3PGv7
	yJrAZ4dcjAsV5Sw9QJVkpPtZAw1QGg9cW+DeymwGUrVNUMcIZAFOrYrfdEU7qHq0ffSbngtbAwto8
	XogDosJUx6ioi1YP5xuB22i8h3lVWncCu1hKElbELEtw536zsdKbM1cfmrTsxjLEPhP4RXfamytza
	j/cWCOGqWoz4s6Dc9TAdi+gfLY9CayTlCz1p4qrxAIcG5QTSBIoE8SO/WO15myyh9RTsh3W0XQEjt
	CAIWWMvWdy52RMRGVc+06uwImWEEfL+nW6VWWKgdltcqM8NaR0DKWo2Tr/poWXK7X5OkL8byCkMb8
	BwQx0hXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqAQ-00000002ozm-13YW;
	Mon, 30 Nov 2026 01:26:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqAP-00000002ozX-0C40
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 01:26:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 30C9061942
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 01:26:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F451F00924
	for <linux-riscv@lists.infradead.org>; Mon, 30 Nov 2026 01:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796002011;
	bh=nu0JjaMUNddHT8QpzlNxBu7dAinaiWuk8AB2sKp6zLA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hPjGyXRMtmuXcDFzUqoUi2qnNEaeg5sHmK6xh5jNullob2LyxIqsDU8Mf5Lp1Lz5T
	 BBGTroGBfsOiaH+omYiCkAW56GXQULZ6z6tT4TR/8YvwZyjR4mdCcDyGmc14mfEkVH
	 jdxpGs43UtWwnZDkM2+m+kFAIP8c0Obm7Xy4rGOYJZbfc1M1QH8jiXhqGVTDwnJ2t5
	 /qX5Af8LnKrpFw26WeW3jBJBLT5/TLQQC0K9iYzLRBY7GpjVfEQ1pucNeea0C7B5Y1
	 lhGYZd5QonU9pFAAwqHWAnWkY+eqshR3LXG/5fyjRDF+RqiQ6mJ6YNoqioPc4WxJys
	 8O+7M66eyTiaA==
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6120847f8f.0
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 17:26:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEQ/K0tBlGNHqBxRjKYzU3VgJDGiiuQqGpUBKqJ8tFkYyS7dfZ4kG+xqUEC3Aqaq5crYa2D9pM8ZCkzcA==@lists.infradead.org
X-Gm-Message-State: APuU4Z81y1wTI9db2wees5GVPspBB1L388sluTAK41PtX8+I1pRHHagA
	0z9TV8DEDE/XjdAz0PGCz9+ctiRvOu9zlZdRx6CyPPNu0KXoqz3Sr9nf8ucSHQslImEfhNciwp6
	4TdhloczUACI6DO+1FQvKq/EyqWyYx2g=
X-Received: by 2002:a05:6000:1acc:b0:4a7:a8f:5297 with SMTP id
 ffacd0b85a97d-4aa57b91bbcmr69171071f8f.19.1796002009747; Sun, 29 Nov 2026
 17:26:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org> <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <awujpqBwzap2_nF4@inochi.infowork>
In-Reply-To: <awujpqBwzap2_nF4@inochi.infowork>
From: Guo Ren <guoren@kernel.org>
Date: Mon, 30 Nov 2026 09:26:37 +0800
X-Gmail-Original-Message-ID: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
X-Gm-Features: Aa3M54pw_DpPju80yBKh4i6c_Psld7S8kWqatkhCE7ZVNIpvlTUQeD_fRX1UT-g
Message-ID: <CAJF2gTQLnAkxB5nGn+69ZqqphCVgnRdofa99agonKWdkVs6nRw@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
To: Inochi Amaoto <inochiama@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Samuel Holland <samuel.holland@sifive.com>, 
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgMjksIDIwMjYgYXQgMTI6MDPigK9QTSBJbm9jaGkgQW1hb3RvIDxpbm9jaGlh
bWFAZ21haWwuY29tPiB3cm90ZToKPgo+IE9uIFN1biwgTm92IDI5LCAyMDI2IGF0IDAzOjI1OjIx
QU0gKzAwMDAsIEdVTyBSZW4gKFh1YW5UaWUpIHdyb3RlOgo+ID4gQWRkIHRoZSAiY3NreSxjOTAw
LWFjbGludC1zc3dpIiBjb21wYXRpYmxlIGZvciB0aGUgWHVhblRpZSBDOVhYIFNTV0kKPiA+IGRl
dmljZS4gVGhlICJ0aGVhZCxjOTAwLWFjbGludC1zc3dpIiBjb21wYXRpYmxlIGlzIGRlcHJlY2F0
ZWQuCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogR1VPIFJlbiAoWHVhblRpZSkgPGd1b3JlbkBrZXJu
ZWwub3JnPgo+ID4gLS0tCj4gPiAgLi4uL2JpbmRpbmdzL2ludGVycnVwdC1jb250cm9sbGVyL3Ro
ZWFkLGM5MDAtYWNsaW50LXNzd2kueWFtbCAgICAgICAgIHwgNCArKystCj4gPiAgMSBmaWxlIGNo
YW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+ID4KPiA+IGRpZmYgLS1naXQg
YS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaW50ZXJydXB0LWNvbnRyb2xsZXIv
dGhlYWQsYzkwMC1hY2xpbnQtc3N3aS55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL2ludGVycnVwdC1jb250cm9sbGVyL3RoZWFkLGM5MDAtYWNsaW50LXNzd2kueWFtbAo+
ID4gaW5kZXggMGIzNGVkNWI0NjM5Li5lZGFmM2FmNDk5MTIgMTAwNjQ0Cj4gPiAtLS0gYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaW50ZXJydXB0LWNvbnRyb2xsZXIvdGhlYWQs
YzkwMC1hY2xpbnQtc3N3aS55YW1sCj4gPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUv
YmluZGluZ3MvaW50ZXJydXB0LWNvbnRyb2xsZXIvdGhlYWQsYzkwMC1hY2xpbnQtc3N3aS55YW1s
Cj4gPiBAQCAtMTgsMTMgKzE4LDE1IEBAIGRlc2NyaXB0aW9uOgo+ID4KPiA+ICAgIEZvbGxvd2lu
ZyB2YXJpYW50cyBvZiB0aGUgU1NXSSBBQ0xJTlQgc3VwcG9ydGVkLCB1c2luZyBkZWRpY2F0ZWQK
PiA+ICAgIGNvbXBhdGlibGUgc3RyaW5nCj4gPiAtICAtIFRIRUFEIEM5MDAKPiA+ICsgIC0gVEhF
QUQgQzkwMCAoZGVwcmVjYXRlZCkKPiA+ICAgIC0gTUlQUyBQODcwMAo+ID4gKyAgLSBDLVNLWSBD
OTAwCj4gPgo+ID4gIHByb3BlcnRpZXM6Cj4gPiAgICBjb21wYXRpYmxlOgo+ID4gICAgICBvbmVP
ZjoKPiA+ICAgICAgICAtIGVudW06Cj4gPiArICAgICAgICAgIC0gY3NreSxjOTAwLWFjbGludC1z
c3dpCj4gPiAgICAgICAgICAgIC0gbWlwcyxwODcwMC1hY2xpbnQtc3N3aQo+ID4gICAgICAgICAg
ICAtIHNwYWNlbWl0LGszLWFjbGludC1zc3dpCj4gPiAgICAgICAgLSBpdGVtczoKPiA+Cj4gPiAt
LQo+ID4gMi40My4wCj4gPgo+Cj4gSGkgR3VvLAo+Cj4gU2luY2UgVC1IRUFEIEM5MDAgaXMgbWFy
a2VkIGFzIGRlcHJlY2F0ZWQsIGlzIGl0IGJldHRlciB0byBhbHNvIG1hcmsgdGhlCj4gY29tcGF0
aWJsZSB0aGVhZCxjOTAwLWFjbGludC1zc3dpIGFzIGRlcHJlY2F0ZWQuClllcywgSSB3b3VsZCBw
dXQgYmVsb3cgaW4gdGhlIG5leHQgdmVyc2lvbjoKCi0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy9pbnRlcnJ1cHQtY29udHJvbGxlci90aGVhZCxjOTAwLWFjbGludC1zc3dp
LnlhbWwKKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2ludGVycnVwdC1j
b250cm9sbGVyL3RoZWFkLGM5MDAtYWNsaW50LXNzd2kueWFtbApAQCAtMTgsOCArMTgsOSBAQCBk
ZXNjcmlwdGlvbjoKCiAgIEZvbGxvd2luZyB2YXJpYW50cyBvZiB0aGUgU1NXSSBBQ0xJTlQgc3Vw
cG9ydGVkLCB1c2luZyBkZWRpY2F0ZWQKICAgY29tcGF0aWJsZSBzdHJpbmcKLSAgLSBUSEVBRCBD
OTAwCisgIC0gVEhFQUQgQzkwMCAoZGVwcmVjYXRlZCkKICAgLSBNSVBTIFA4NzAwCisgIC0gQy1T
S1kgQzkwMAoKIHByb3BlcnRpZXM6CiAgIGNvbXBhdGlibGU6CkBAIC0yNywxMCArMjgsMTUgQEAg
cHJvcGVydGllczoKICAgICAgIC0gZW51bToKICAgICAgICAgICAtIG1pcHMscDg3MDAtYWNsaW50
LXNzd2kKICAgICAgICAgICAtIHNwYWNlbWl0LGszLWFjbGludC1zc3dpCisgICAgICAtIGl0ZW1z
OgorICAgICAgICAgIC0gZW51bToKKyAgICAgICAgICAgICAgLSBzb3BoZ28sc2cyMDQ0LWFjbGlu
dC1zc3dpCisgICAgICAgICAgLSBjb25zdDogY3NreSxjOTAwLWFjbGludC1zc3dpCiAgICAgICAt
IGl0ZW1zOgogICAgICAgICAgIC0gZW51bToKICAgICAgICAgICAgICAgLSBzb3BoZ28sc2cyMDQ0
LWFjbGludC1zc3dpCiAgICAgICAgICAgLSBjb25zdDogdGhlYWQsYzkwMC1hY2xpbnQtc3N3aQor
ICAgICAgICBkZXByZWNhdGVkOiB0cnVlCiAgICAgICAtIGl0ZW1zOgogICAgICAgICAgIC0gZW51
bToKICAgICAgICAgICAgICAgLSBhbmxvZ2ljLGRyMXY5MC1hY2xpbnQtc3N3aQpAQCAtODIsNyAr
ODgsNyBAQCBleGFtcGxlczoKICAgLSB8CiAgICAgLy9FeGFtcGxlIDEKICAgICBpbnRlcnJ1cHQt
Y29udHJvbGxlckA5NDAwMDAwMCB7Ci0gICAgICBjb21wYXRpYmxlID0gInNvcGhnbyxzZzIwNDQt
YWNsaW50LXNzd2kiLCAidGhlYWQsYzkwMC1hY2xpbnQtc3N3aSI7CisgICAgICBjb21wYXRpYmxl
ID0gInNvcGhnbyxzZzIwNDQtYWNsaW50LXNzd2kiLCAiY3NreSxjOTAwLWFjbGludC1zc3dpIjsK
ICAgICAgIHJlZyA9IDwweDk0MDAwMDAwIDB4MDAwMDQwMDA+OwogICAgICAgI2ludGVycnVwdC1j
ZWxscyA9IDwwPjsKICAgICAgIGludGVycnVwdC1jb250cm9sbGVyOwoKLS0gCkJlc3QgUmVnYXJk
cwogR3VvIFJlbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNj
dgo=
