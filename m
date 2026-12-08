Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E06606A686
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 14:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QgxoWksm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GxAT3l1q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oeCrdojGL3EJNsPYgRKH91Zxkp4p/vUSOmck+D2P8e4=; b=QgxoWksmQ+TqMbODLw+tIptAWZ
	V0qtuFgzzUf5q7DEz8vk8jwt1Gnok7njF2rD8TOIaAzx26HgpCQhpK9MB1ZnEY9dOmGGE2XyX00nl
	TaN18DMnPWXY57kfJ7TyTWNhLpfxOb+oyjjFGAlW8/UrRVT8tDPlfNtvPVbSJ6i35h75LJj91iLQI
	uQv33w0Uj0fhFRPWEB1Mg4bfNjT8UcSNjZKBxhjOPVPkI5+yeefr5l0BcZ1NUXGCQZFEOgDLuRhqW
	G3kT1CHTxQ0YsW41vWCOBNJH6zuoCQLgs3miAtweHp9kDskJjRc57a8U0AdMvj1FiJkXh1yJkM2qb
	+5cS1qWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawDj-00000009ElO-1LLE;
	Tue, 08 Dec 2026 14:31:07 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawD4-00000009Eg7-43PT
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 14:30:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796740225;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
	b=GxAT3l1qiY582hRWuoRTObubfpXic/aSzkdoy1ob0SQCC6z/vMD2pDXm83iKM8lNWyKen7
	9/WWcc+YmaTo5Sz2zRqE5KeUjJX9LD0pjHqrnoUIkvE0Glwa9K23T8fSbUBpKsoec0EJ3m
	XQh1lc+T7KPJ1RPyACfhRmqniwoF9Go=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-594-3PrgyP5hOwWiuFTZtcYh8g-1; Tue, 8 Dec 2026 14:30:24 +0000
X-MC-Unique: 3PrgyP5hOwWiuFTZtcYh8g-1
X-Mimecast-MFC-AGG-ID: 3PrgyP5hOwWiuFTZtcYh8g_1796740223
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso38274685e9.2
        for <linux-riscv@lists.infradead.org>; Tue, 08 Dec 2026 06:30:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740223; x=1797345023;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
        b=rUSPjLc/f808haWV4luIbtYobhwE+8zsNrZ4UdlkESFRbz0G/y2vncqRR7lcIKV25a
         zlQQqsHdQ9Gx09XuZJQ7ud8sfC59MAGH++tjvLOd0QTNbJXUNLe/PytfQGc+mRKZlYcl
         Pzz/IZYrlkILwG3xB/33sdIfmc/yPeQn3AtGqxVCsxt7od5+6XCifalU/mvcR/Ir1eH3
         SmvOeBq68ezCrIdKJZswWrui0TxJ4P1Q2dkiyF38gHZc2ZSIWbArzQq+93+AKGEI7U3i
         ox/RALTATxc1gGx2KsoiN81PBrOKkDWzJtHTknz1r2QZ+1QBS3RBTy3e7eDdyzXv/rSu
         ilFw==
X-Forwarded-Encrypted: i=1; AL+hErGFZnj1cDnbV0/PgZUK5L6vQg1r6z1rSyYou8ZftaXq2xiaXcS8id69aX/ricqj0/Ok0BQBzk7tnDORrQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/dhdM1LS1kS1Hcagm++x+9nVGsg/xX3c5l3NXhZP6v8HTwA4gd
	dWr3YHm60W1f1Qth5gj3Ti2GFQhfXiQjVC4zhRoGdaUUEEKqEZcbieTxHPwJxi2FJXjQNp1PeML
	cRwxf6rAr+Puh1Qy8iMp7LhoZmxM3X9KiOP/uKLYTQ+GE8fKNbcWPjt53lE0/A78cDIjJyiDzMD
	gKdaH8N6wq4X/TV5Wbsmkh6zyAgjVQV3PFN6J1YkqG4MfW
X-Gm-Gg: AZFdTZeelnHhmjz5C1h+FLYpxy5XUeIGo4Jx1P8A0A6xmuUpA8zHBzBdIIGVKbEfmmW
	nECLl2lfStUJPav35rxYBDwrsAVk8BUuE4QcUbj2IaKo2g37//Lr1Q9l6tHDr2OLk6F02fdsSqk
	zVn527yBGNAl1JwiIUbeUaRONGgebJ6zDFQsZVTpjI3KbH152/gD/2GjziscIPXennM8lTRy8cn
	yYe6ijRhxuIj0W8Og==
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr279811845e9.5.1796740222762;
        Tue, 08 Dec 2026 06:30:22 -0800 (PST)
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id
 5b1f17b1804b1-4bbeb879de4mr279811205e9.5.1796740222384; Tue, 08 Dec 2026
 06:30:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125233020.1380594-1-vitorhg20080@gmail.com>
 <20261125233020.1380594-5-vitorhg20080@gmail.com> <874icojjtu.ffs@fw13>
In-Reply-To: <874icojjtu.ffs@fw13>
From: Jesse Taube <jtaubepe@redhat.com>
Date: Tue, 8 Dec 2026 09:30:09 -0500
X-Gm-Features: Aa3M54qS__LqYpuQ080vflZemKkevoHtemAOiHTTRdSZTyBOHD6FuQyVMxNl5xU
Message-ID: <CADRr4bfg4gx8RvhAzXwKf1bnO7cz=2Rh2gRsghFSc5-V+SvUHw@mail.gmail.com>
Subject: Re: [PATCH RFC 04/19] irqchip: Add Espressif ESP32-P4 CLIC support
To: Thomas Gleixner <tglx@kernel.org>
Cc: =?UTF-8?Q?V=C3=ADtor_Hugo_Silva?= <vitorhg20080@gmail.com>, 
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: znbf8p_KUL4H7brXqCkAX-QmalDZ0XNx8T7yJRuJ_TI_1796740223
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_063040_547804_7162046B 
X-CRM114-Status: GOOD (  30.27  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCAzOjMx4oCvQU0gVGhvbWFzIEdsZWl4bmVyIDx0Z2x4QGtl
cm5lbC5vcmc+IHdyb3RlOgo+Cj4gT24gV2VkLCBOb3YgMjUgMjAyNiBhdCAyMzozMCwgVsOtdG9y
IEh1Z28gU2lsdmEgd3JvdGU6Cj4gPiBSZWdpc3RlciBhIGhpZXJhcmNoaWNhbCBJUlEgZG9tYWlu
IGZvciB0aGUgRVNQMzItUDQgQ0xJQy4gSGFuZGxlCj4gPiBwZXItQ1BVIHNvZnR3YXJlIGFuZCB0
aW1lciBpbnRlcnJ1cHRzIGFuZCBzdXBwb3J0IGFjdGl2ZS1oaWdoIGxldmVsCj4gPiB0cmlnZ2Vy
aW5nIG9uIHRoZSAzMiBleHRlcm5hbCBpbnRlcnJ1cHQgaW5wdXRzLgo+Cj4gVGhpcyB0ZWxscyBf
d2hhdF8gdGhlIHBhdGNoIGlzIGRvaW5nLCB3aGljaCBjYW4gYmUgc2VlbiBmcm9tIHRoZQo+IGNv
ZGUuIEl0IHNob3VsZCB0ZWxsIHNvbWV0aGluZyBhYm91dCB0aGUgY2hpcCBhbmQgcG90ZW50aWFs
IG9kZGl0aWVzIHRvCj4gbG9vayBmb3IuCj4KPiA+IFRlc3RlZCBvbiB0aGUgV2F2ZXNoYXJlIEVT
UDMyLVA0LU1vZHVsZS1ERVYtS0lUIGhhcmR3YXJlLgo+ID4gVmVyaWZpZWQgdGhhdCB0aGUgQ0xJ
QyBoYW5kbGVkIGxvY2FsIHRpbWVyIGludGVycnVwdHMgZnJvbSB0aGUKPiA+IENMSU5UIGFuZCBl
eHRlcm5hbCBpbnRlcnJ1cHRzIHJvdXRlZCB0aHJvdWdoIHRoZSBpbnRlcnJ1cHQgbWF0cml4Lgo+
Cj4gV2UgYXNzdW1lIHRoYXQgdGhpcyB0ZXN0ZWQgd2hlbiB5b3Ugc3VibWl0IG5ldyBjb2RlLiBO
b2JvZHkgY2FyZXMgd2hpY2gKPiBib2FyZCB5b3UgdXNlZCBhbmQgd2hhdCB5b3UgdmVyaWZpZWQu
Cj4KPiBBbHNvIHRoaXMgaXMgbXVtYmxpbmcgYWJvdXQgYW4gaW50ZXJydXB0IG1hdHJpeCwgYnV0
IEkgY2FuJ3QgZmluZCBldmVuCj4gdGhlIHdvcmQgbWF0cml4IGFueXdoZXJlIGluIHRoZSBjb2Rl
Lgo+Cj4gPiBBSSBhc3Npc3RlZCB3aXRoIGRyaXZlciBkZXZlbG9wbWVudCwgdmFsaWRhdGlvbiBh
bmQgdGVzdGluZy4KPgo+IFB1dCB0aGF0IGJlbG93IHRoZSAnLS0tJyBzZXBlcmF0b3IKPgo+ID4g
LS0tIC9kZXYvbnVsbAo+ID4gKysrIGIvZHJpdmVycy9pcnFjaGlwL2lycS1lc3AzMnA0LWNsaWMu
Ywo+ID4gQEAgLTAsMCArMSwxNzggQEAKPiA+ICsvLyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjog
R1BMLTIuMC1vbmx5Cj4gPiArLyoKPiA+ICsgKiBFc3ByZXNzaWYgRVNQMzItUDQgQ29yZS1Mb2Nh
bCBJbnRlcnJ1cHQgQ29udHJvbGxlcgo+ID4gKyAqCj4gPiArICogQXV0aG9yOiBWw610b3IgSHVn
byBTaWx2YSA8dml0b3JoZzIwMDgwQGdtYWlsLmNvbT4KPiA+ICsgKiBFU1AzMi1QNCBUZWNobmlj
YWwgUmVmZXJlbmNlIE1hbnVhbCwgc2VjdGlvbiAyLjkuMiAoQ0xJQykKPiA+ICsgKiBodHRwczov
L2RvY3VtZW50YXRpb24uZXNwcmVzc2lmLmNvbS9lc3AzMi1wNF90ZWNobmljYWxfcmVmZXJlbmNl
X21hbnVhbF9lbi5wZGYKCkFzIGZhciBhcyBJIGNhbiB0ZWxsIHRoZSBFU1AzMi1QNCBDTElDIGlz
IHRoZSBzYW1lIGFzIHRoZSBSSVNDLVYgQ0xJQwppdCB3b3VsZCBiZSBiZXR0ZXIgdG8gYWRkIHRo
aXMgYXMgYSBwbGF0Zm9ybSBhZ25vc3RpYyBkcml2ZXIuClRoZSBSSVNDLVYgQ0xJQyBpcyBoZXJl
IGh0dHBzOi8vZ2l0aHViLmNvbS9yaXNjdi9yaXNjdi1mYXN0LWludGVycnVwdApCeSB1c2luZyB0
aGUgQ1NScyBpbnN0ZWFkIG9mIHRoZSBDTElOVCBhbmQgYWRkaW5nIGEgZ2VuZXJpYyBSSVNDLVYg
Q0xJQwp0aGUgb25seSBwbGF0Zm9ybS1zcGVjaWZpYyBkcml2ZXIgbmVlZGVkIHdvdWxkIGJlIHRo
ZSBVQVJULgpUaGUgcmVzdCBjb3VsZCBlYXNpbHkgYmUgdGVzdGVkIGluZGl2aWR1YWxseSB3aXRo
IFFFTVUuCgpUaGFua3MsCkplc3NlIFRhdWJlCgo+Cj4gVGhpcyBsaW5rIGlzIHN0YWxlIGJ5IHRo
ZSB0aW1lIHRoZSBwYXRjaGVzIGhpdCBtYWlubGluZS4KPgo+ID4gK3N0YXRpYyBzdHJ1Y3QgaXJx
X2RvbWFpbiAqZXNwMzJwNF9jbGljX2RvbWFpbiBfX3JvX2FmdGVyX2luaXQ7Cj4KPiBXaGF0J3Mg
dGhpcyBwb2ludGVyIGZvcj8gSXQncyBhc3NpZ25lZCBpbiBwcm9iZSgpIGFuZCBub3RoaW5nIHVz
ZXMgaXQuCj4KPiA+ICtzdGF0aWMgaW50IGVzcDMycDRfY2xpY19kb21haW5fYWxsb2Moc3RydWN0
IGlycV9kb21haW4gKmRvbWFpbiwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgdW5zaWduZWQgaW50IHZpcnEsIHVuc2lnbmVkIGludCBucl9pcnFzLAo+ID4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICB2b2lkICphcmcpCj4KPiBZb3UgaGF2ZSAxMDAgY2hh
cmFjdGVycy4gR2V0IHJpZCBvZiB0aGUgbGluZSBicmVha3MgYXMgZmFyIGFzIHBvc3NpYmxlLgo+
Cj4gPiArc3RhdGljIHZvaWQgZXNwMzJwNF9jbGljX2hhbmRsZV9pcnEoc3RydWN0IHB0X3JlZ3Mg
KnJlZ3MpCj4gPiArewo+ID4gKyAgICAgdW5zaWduZWQgbG9uZyBod2lycSA9IHJlZ3MtPmNhdXNl
ICYgfkNBVVNFX0lSUV9GTEFHOwo+ID4gKwo+ID4gKyAgICAgaWYgKGdlbmVyaWNfaGFuZGxlX2Rv
bWFpbl9pcnEoZXNwMzJwNF9jbGljX2RvbWFpbiwgaHdpcnEpKQo+ID4gKyAgICAgICAgICAgICBw
cl93YXJuX3JhdGVsaW1pdGVkKCJFU1AzMi1QNCBDTElDOiB1bmhhbmRsZWQgSVJRICVsdVxuIiwg
aHdpcnEpOwo+Cj4gVGhlIGludGVycnVwdCBpcyBub3QgaGFuZGxlZCBiZWNhdXNlIGl0IGlzIG5v
dCBtYXBwZWQuIFNvIHRoZSBwcl93YXJuKCkKPiBpcyBmaW5lLCBidXQgc2hvdWxkbid0IHlvdSBt
YXNrIGl0IGFzIGl0IG1pZ2h0IGNvbWUgYmFjayBmb3JldmVyIGlmIHVubWFza2VkLgo+Cj4gPiAr
c3RhdGljIGludCBfX2luaXQgZXNwMzJwNF9jbGljX2luaXQoc3RydWN0IGRldmljZV9ub2RlICpu
b2RlLAo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkZXZpY2Vf
bm9kZSAqcGFyZW50KQo+ID4gK3sKPiA+ICsgICAgIHN0cnVjdCBpcnFfZG9tYWluICpkb21haW47
Cj4gPiArICAgICB2b2lkIF9faW9tZW0gKmJhc2U7Cj4gPiArICAgICB1bnNpZ25lZCBpbnQgaHdp
cnE7Cj4gPiArICAgICBpbnQgcmV0Owo+ID4gKwo+ID4gKyAgICAgYmFzZSA9IG9mX2lvbWFwKG5v
ZGUsIDApOwo+ID4gKyAgICAgaWYgKCFiYXNlKQo+ID4gKyAgICAgICAgICAgICByZXR1cm4gLUVO
T01FTTsKPiA+ICsKPiA+ICsgICAgIGRvbWFpbiA9IGlycV9kb21haW5fY3JlYXRlX2hpZXJhcmNo
eShOVUxMLCAwLCBDTElDX05SX0lSUVMsCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgb2ZfZndub2RlX2hhbmRsZShub2RlKSwKPiA+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAmZXNwMzJwNF9jbGljX2RvbWFpbl9vcHMsIGJh
c2UpOwo+ID4gKyAgICAgaWYgKCFkb21haW4pIHsKPiA+ICsgICAgICAgICAgICAgcmV0ID0gLUVO
T01FTTsKPiA+ICsgICAgICAgICAgICAgZ290byBlcnJfdW5tYXA7Cj4gPiArICAgICB9Cj4gPiAr
Cj4gPiArICAgICByZXQgPSBzZXRfaGFuZGxlX2lycShlc3AzMnA0X2NsaWNfaGFuZGxlX2lycSk7
Cj4gPiArICAgICBpZiAocmV0KQo+ID4gKyAgICAgICAgICAgICBnb3RvIGVycl9yZW1vdmVfZG9t
YWluOwo+ID4gKwo+ID4gKyAgICAgZXNwMzJwNF9jbGljX2luaXRfaXJxKGJhc2UsIElSUV9NX1NP
RlQpOwo+ID4gKyAgICAgZXNwMzJwNF9jbGljX2luaXRfaXJxKGJhc2UsIElSUV9NX1RJTUVSKTsK
PiA+ICsgICAgIGZvciAoaHdpcnEgPSBDTElDX0ZJUlNUX0VYVF9JUlE7IGh3aXJxIDwgQ0xJQ19O
Ul9JUlFTOyBod2lycSsrKQo+Cj4gICBmb3IgKHVuc2lnbmVkIGludCBod2lycSAuLi4uKQo+Cj4g
PiArICAgICAgICAgICAgIGVzcDMycDRfY2xpY19pbml0X2lycShiYXNlLCBod2lycSk7Cj4gPiAr
Cj4KPiBUaGFua3MsCj4KPiAgICAgICAgIHRnbHgKPgo+IF9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCj4gbGludXgtcmlzY3YgbWFpbGluZyBsaXN0Cj4gbGlu
dXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YKPgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJp
c2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yaXNjdgo=
