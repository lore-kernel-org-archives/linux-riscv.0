Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02316606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 10:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eef83QlF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bakEi0Sr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SfQTj9EbIAQ8n1H35zD7XVT1YJ+tYQLXBAbBC3nWdLk=; b=eef83QlFkV8AnWvaCPxgyXhjr/
	FTBSmWMCALQzgjKP5V4w7iOvS2YQBwvpsYlGfqJ9PUqarNALJyqXgyiTm3FB3n7N0AznqQ1W+wAg/
	iOn1nbil2sLVPgp8qLwW+rowo+fsmP8iYkkI09I9YttpRfDfcF2GDxIXmTRKikIOEIYQWKSVFdZru
	rslvnDrY2Woqd0zBEAav1EaeDRgEdgKipwJ7OmkFRr6lfZcfP6Esx8CezetDMupaFPJmt0DOb759a
	ODERa/kLxACtWyhUGmpTC8s9K8HMa3bY02BOrogr3SxuBME+DxJY8fCRp4MYBd21ri6bCbJ6/V7/T
	qkLftDtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfE2x-000000062zT-3YV0;
	Sun, 20 Dec 2026 10:21:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfE2w-000000062z3-2rbn;
	Sun, 20 Dec 2026 10:21:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CFB40611AB;
	Sun, 20 Dec 2026 10:21:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6433C1F000D9;
	Sun, 20 Dec 2026 10:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762101;
	bh=mp6m9LdBQGQqsqwXPKNHZF2Pfw6CxuuXCmdwIHQTIdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bakEi0SrylymUjDw55gTuGAelePERpmku6CBdADi3jRqINujcw3KnlVSSgNPo95Kb
	 Ih45lHy/4QzgrBf/fuIxSTvYm+6TRc9twviP1wNdOdBg4+pKjbIBtv2TnoYOUWkwdp
	 7yLQDImP9VKsZZYS5cRdPNHO1p61O2gTVjdC464/JXTashT3f8Rww9ykOUAoPhrW2n
	 MB4H9KvkqRPC9P4r26SHj17pr4l/2vZ2WfSiJzpvzt6S20d7bX0MsRvQPUzK8ycbG7
	 DqL7vxl463lde5hOKP6QllaZ7CpRZInfbMV3OycQ+TU3juE1TuHehtMIbu5ubjASbq
	 Ki6pnqyNwLDMg==
Date: Sun, 20 Dec 2026 12:21:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org,
	linux-mm@kvack.org, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property
 name
Message-ID: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com>
 <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
 <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpPbiBTYXQsIERlYyAxOSwgMjAyNiBhdCAxMjoyODo1N1BNICswMjAwLCBTZWtlIEthenVy
dSB3cm90ZToKPiBIaSBSb2IsCj4gCj4gVGhhbmtzIGZvciB0aGUgcmVwbHkuCiAKUGxlYXNlIGRv
bid0IHRvcC1wb3N0IG9uIHRoZSBMaW51eCBrZXJuZWwgbWFpbGluZyBsaXN0cy4KCj4gTm8uIEkg
ZG8gbm90IGtub3cgb2YgcHJvZHVjdGlvbiB1c2VycywgYW5kIEkgbWlzc2VkIHRoYXQgcGFydCBv
ZiB0aGUKPiByZXZpZXcuIENvdWxkIHlvdSBwb2ludCBtZSB0byBpdD8KCmh0dHBzOi8vbG9yZS5r
ZXJuZWwub3JnL2tleGVjLzIwMjYwODExMTYyNjQyLjM1MDQ1NjUtMS1wcmF0eXVzaEBrZXJuZWwu
b3JnLyAKCj4gV2hhdCBJIHdvdWxkIHN0aWxsIHJhaXNlIGlzIHRoYXQgdGhlIGZhaWx1cmUgaXMg
c2lsZW50LiBUaGUgbmV3IGtlcm5lbAo+IGZpbmRzIGxpbnV4LGtoby1mZHQsIGRvZXMgbm90IGZp
bmQgdGhlIHJhbmdlLCBhbmQgcmV0dXJucyBmcm9tCj4gZWFybHlfaW5pdF9kdF9jaGVja19raG8o
KSB3aXRoIG5vIG1lc3NhZ2UsIHNvIHRoZSBwcmVzZXJ2ZWQgc3RhdGUgaXMKPiBnb25lIGFuZCBu
b3RoaW5nIGluIHRoZSBsb2cgc2F5cyB3aHkuIFdoZW4gdGhlIEtITyBjb21wYXRpYmxlIHN0cmlu
Z3MKPiBkaWZmZXIsIEtITyBkb2VzIHNheSBzbyAoImhhbmRvdmVyIEZEVCAuLi4gaXMgaW5jb21w
YXRpYmxlIikgYW5kCj4gZGlzYWJsZXMgcmV2aXZhbC4KPiAKPiBJZiBjb21wYXRpYmlsaXR5IGlz
IG5vdCB3YW50ZWQsIHdvdWxkIGEgdjIgdGhhdCBrZWVwcyB0aGUgbmV3IG5hbWUgYW5kCj4gb25s
eSBhZGRzIGEgcHJfd2FybigpIGZvciBsaW51eCxraG8tZmR0IHdpdGhvdXQgbGludXgsa2hvLWJv
b3RtZW0gYmUKPiBhY2NlcHRhYmxlPwoKVGhlIHJlbmFtaW5nIHNlcmllcyBzaG91bGQgaGF2ZSBi
dW1wZWQgY29tcGF0aWJpbGl0eSBzdHJpbmcsIHRoYXQncyB0aGUKb25seSBmaXggcmVxdWlyZWQu
CiAKPiBUaGFua3MsCj4gU2VrZQo+IAo+IE9uIFRodSwgRGVjIDE3LCAyMDI2IGF0IDU6MDLigK9Q
TSBSb2IgSGVycmluZyA8cm9iaEBrZXJuZWwub3JnPiB3cm90ZToKPiA+Cj4gPiBPbiBXZWQsIERl
YyAxNiwgMjAyNiBhdCA0OjIy4oCvQU0gU2VrZSBLYXp1cnUgPGthenVydXVuaUBnbWFpbC5jb20+
IHdyb3RlOgo+ID4gPgo+ID4gPiBDb21taXQgOGViZDJlYjg3ZjUwICgia2hvOiByZW5hbWUgS0hP
IHNjcmF0Y2ggdG8gS0hPIGJvb3RtZW0iKSBhbHNvCj4gPiA+IHJlbmFtZWQgdGhlIC9jaG9zZW4g
cHJvcGVydHkgdGhhdCBjYXJyaWVzIHRoZSBLSE8gYm9vdCBtZW1vcnkgcmFuZ2UsCj4gPiA+IGZy
b20gImxpbnV4LGtoby1zY3JhdGNoIiB0byAibGludXgsa2hvLWJvb3RtZW0iLiBUaGUgd3JpdGVy
Cj4gPiA+IChkcml2ZXJzL29mL2tleGVjLmMpIGFuZCB0aGUgcmVhZGVyIChkcml2ZXJzL29mL2Zk
dC5jKSB3ZXJlIGNoYW5nZWQKPiA+ID4gdG9nZXRoZXIsIHNvIGEga2VybmVsIG9ubHkgZmluZHMg
dGhlIHJhbmdlIHdoZW4gdGhlIHByZXZpb3VzIGtlcm5lbAo+ID4gPiB1c2VzIHRoZSBzYW1lIG5h
bWUuCj4gPiA+Cj4gPiA+IFRoZSBwcm9wZXJ0eSBpcyBwYXJ0IG9mIHRoZSBoYW5kb3ZlciBiZXR3
ZWVuIHR3byBkaWZmZXJlbnQga2VybmVscy4KPiA+ID4gQSB2Ny4zIGtlcm5lbCB3cml0ZXMgImxp
bnV4LGtoby1zY3JhdGNoIi4gdjcuNC1yYzcgbG9va3Mgb25seSBmb3IKPiA+ID4gImxpbnV4LGto
by1ib290bWVtIiwgZG9lcyBub3QgZmluZCBpdCwgYW5kIGVhcmx5X2luaXRfZHRfY2hlY2tfa2hv
KCkKPiA+ID4gcmV0dXJucyB3aXRob3V0IGNhbGxpbmcga2hvX3BvcHVsYXRlKCkuIFRoZSBuZXcg
a2VybmVsIHRoZW4gYm9vdHMgYXMKPiA+ID4gaWYgZnJvbSBhIGNvbGQgYm9vdCwgYW5kIHRoZSBw
cmVzZXJ2ZWQgc3RhdGUgaXMgbG9zdCB3aXRob3V0IGEKPiA+ID4gbWVzc2FnZS4gQSBrZXhlYyBm
cm9tIHY3LjQtcmM3IGJhY2sgdG8gdjcuMyBmYWlscyBpbiB0aGUgc2FtZSB3YXkuCj4gPiA+IFRo
ZSBLSE8gYW5kIExVTyBjb21wYXRpYmxlIHN0cmluZ3MgYXJlIGVxdWFsIGluIGJvdGgga2VybmVs
cywgc28KPiA+ID4gbm90aGluZyByZWZ1c2VzIHRoZSBwYWlyLiB4ODYgaXMgbm90IGFmZmVjdGVk
LCBzaW5jZSBpdCBwYXNzZXMgdGhlCj4gPiA+IHJhbmdlIGluIHNldHVwX2RhdGEuCj4gPiA+Cj4g
PiA+IFRoZSAvY2hvc2VuIGJpbmRpbmcgaW4gZHQtc2NoZW1hIGRvY3VtZW50cyAibGludXgsa2hv
LXNjcmF0Y2giLCBhbmQKPiA+ID4gbm8gcmVsZWFzZWQga2VybmVsIHdyaXRlcyAibGludXgsa2hv
LWJvb3RtZW0iLiBSZXN0b3JlIHRoZSBvbGQgbmFtZSBpbgo+ID4gPiBib3RoIHBsYWNlcywgd2l0
aCBhIGNvbW1lbnQgc28gdGhhdCB0aGUgbmFtZSBpcyBub3QgY2hhbmdlZCBhZ2Fpbi4gVGhlCj4g
PiA+IHJlc3Qgb2YgdGhlIHJlbmFtZSBzdGF5cy4KPiA+ID4KPiA+ID4gVGVzdGVkIG9uIFFFTVUg
YXJtNjQgKHZpcnQpIHdpdGggdGhlIGxpdmV1cGRhdGUgc2VsZnRlc3QKPiA+ID4gbHVvX2tleGVj
X3NpbXBsZTogd2l0aCB0aGlzIHBhdGNoIHRoZSBwcmVzZXJ2ZWQgc2Vzc2lvbiBpcyByZXRyaWV2
ZWQKPiA+ID4gYWZ0ZXIgYSBrZXhlYyBmcm9tIHY3LjMuOCBpbnRvIHY3LjQtcmM3IGFuZCBiYWNr
OyB3aXRob3V0IGl0LCBuZWl0aGVyCj4gPiA+IGRpcmVjdGlvbiByZXRyaWV2ZXMgaXQuCj4gPiA+
Cj4gPiA+IFRoZSBmYXVsdCB3YXMgZm91bmQgd2l0aCBhIGNyb3NzLXZlcnNpb24gbGl2ZSB1cGRh
dGUgdGVzdCBoYXJuZXNzCj4gPiA+IHdyaXR0ZW4gZm9yIGFuIG9uZ29pbmcgc3R1ZHkuIFRoZSBo
YXJuZXNzLCB0aGlzIHBhdGNoIGFuZCBpdHMKPiA+ID4gY2hhbmdlbG9nIHdlcmUgcHJlcGFyZWQg
d2l0aCBhbiBBSSBjb2RpbmcgYXNzaXN0YW50IChDbGF1ZGUgQ29kZSwKPiA+ID4gQW50aHJvcGlj
KSBhbmQgcmV2aWV3ZWQgYnkgdGhlIHN1Ym1pdHRlci4KPiA+Cj4gPiBUaGUgaW5jb21wYXRpYmls
aXR5IHdhcyBkaXNjdXNzZWQgZHVyaW5nIHJldmlldyBvZiB0aGUgcmVuYW1lIGFuZCBpdAo+ID4g
d2FzIGEgY29uc2Npb3VzIGRlY2lzaW9uIHRoYXQgY29tcGF0aWJpbGl0eSB3YXMgbm90IG5lZWRl
ZC4gQXJlIHlvdQo+ID4gc2F5aW5nIHRoYXQgd2FzIHdyb25nIGFuZCB0aGVyZSdzIHJlYWwgdXNl
cnMgaW4gcHJvZHVjdGlvbj8KPiA+Cj4gPiBSb2IKCi0tIApTaW5jZXJlbHkgeW91cnMsCk1pa2Uu
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1y
aXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
