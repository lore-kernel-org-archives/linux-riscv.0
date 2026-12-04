Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA35606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 01:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TL71osa1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcNQ91/Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gHLxWrm2FbTCc+XqLzdjlsaptFlPrBPCzIudUgTUPKw=; b=TL71osa1gNrNlteQequS7cmTkf
	viNeigrZoEROt8H8VQsSR6q8dVpgGf8vvhm/ByY999N2STNMkdaaGSqUegn74ICOsBqGp4lILOU9B
	0AQ8uaetD1Z3p4PXT9F9oEZ7IMGcKKDMioduQkS89qbJBm3wIRT7jD1QvbfiBCga8o0qFgjFWeZIL
	BVZ41ISmtwChQoBUCd9oqyqjjcQ0sCXId8q8lrEEvXtFhJjFo3UEtG1z9yIHmQhc86yxuSJbRYCC5
	To5TDxb/HwCinNpHjA19UBECO67nbXC7SAPOxx94P5WYPDVsoNpO+qZ0rf1yiSv126r7TbRuTCQaK
	3IRkLc/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHhH-0000000GJBT-3luz;
	Fri, 04 Dec 2026 01:02:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHhH-0000000GJBL-074u
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 01:02:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 17D9A60A7A
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 01:02:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00131F00931
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 01:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796346165;
	bh=XJ+j56wHiatYntxNozk7hdZm1Rrkie6CVqEGHuYOlps=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GcNQ91/YSudCmXOfSLBwQUbW0lCseUdqeLTm3WropcM0t2fIoWh4wCOngFXVQ1aHD
	 Xsca+d8LyFsra/9ese0P/n7VelwKlxtKTuLClSXGV3MEu81EyyAJsOhNNTcNA/SrZn
	 wnplww5KD7EP2bDgNF9HAzz+9MCzKt1fjc2Wpy4lNN2gjFCbmiN2u7HA18KLhen5St
	 7InChYJ98qpf5Dz0sXrH0UgP0hI5gkfyVWDf6I8oJJELd4CeTDJCE45ffR9Y74mSrQ
	 iEwgzg5zQ6pnse0Qp8UpcW6zGkk2JlQiqwSoYgL/vPd/HytY3u1oK0Up/XInr+04bQ
	 CjaBvomoo4RLQ==
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso291013f8f.3
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 17:02:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEw0NPqgE43EGjysBnxjB+xZHICb4q5QahLK/1nbFf8OMEvmH1NVvHvStuASfVfvBcFwMHus/PmZ7envA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/pnr2XRSG4Y0Orx3fBbAgW2vqqsNY1yJ+kWjFwjr8rduMRgbN+
	Gj5gVT1lURR/97K56IeWQneOqH37KFUWus94p9N3xcxO5vj6jUwNZPOZg7VgJIegkfKCfoLD5v6
	Pci4ghTAxExU15ELLbamXFjbtZAyCAC0=
X-Received: by 2002:adf:e185:0:b0:48c:4a62:9af7 with SMTP id
 ffacd0b85a97d-4d1e974dfa8mr902405f8f.28.1796346164435; Thu, 03 Dec 2026
 17:02:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119050049.174124-1-evers_chen@163.com> <390148175bd6ad32b78b63ecf0f93b1325bd3f3e.97e6a8d6.b10d.4af0.9cd4.cd65446467db@feishu.cn>
 <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
In-Reply-To: <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 4 Dec 2026 09:02:31 +0800
X-Gmail-Original-Message-ID: <CAJF2gTTj-wTnF1Rp3mw+1SSwy1AeEO9H-aKJ5jUBwfKf+jX9tQ@mail.gmail.com>
X-Gm-Features: Aa3M54qFhHyMCL8t7l6llKJUJ212sEdVnwVyxyALXXiiZrOVqeD8n_1WgtQ-qTA
Message-ID: <CAJF2gTTj-wTnF1Rp3mw+1SSwy1AeEO9H-aKJ5jUBwfKf+jX9tQ@mail.gmail.com>
Subject: Re: [PATCH] riscv: mm: Disable GCOV instrumentation in set_satp_mode()
To: cxg <evers_chen@163.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>, Paul Walmsley <pjw@kernel.org>, 
	Albert Ou <aou@eecs.berkeley.edu>, "Mike Rapoport (Microsoft)" <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Jisheng Zhang <jszhang@kernel.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Vivian Wang <wangruikang@iscas.ac.cn>, 
	Muchun Song <muchun.song@linux.dev>, Troy Mitchell <troy.mitchell@linux.dev>, 
	Nam Cao <namcao@linutronix.de>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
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

T24gVGh1LCBEZWMgMywgMjAyNiBhdCA1OjU24oCvUE0gY3hnIDxldmVyc19jaGVuQDE2My5jb20+
IHdyb3RlOgo+Cj4gSGksCj4KPiBHZW50bGUgcGluZyBvbiB0aGlzIHBhdGNoLgo+Cj4gQW55IGZl
ZWRiYWNrIHdvdWxkIGJlIGFwcHJlY2lhdGVkLgo+Cj4gVGhhbmtzLAo+IFhpb25nZ3VpCj4KPgo+
ID4gRnJvbTogWGlvbmdndWkgQ2hlbiA8Y2hlbnhpb25nZ3VpQGxhbnhpbmNvbXB1dGluZy5jb20+
Cj4gPgo+ID4gV2hlbiBDT05GSUdfR0NPVl9QUk9GSUxFX0FMTCBpcyBlbmFibGVkLCBHQ0MgaW5z
dHJ1bWVudHMKPiA+IHNldF9zYXRwX21vZGUoKSB3aXRoIEdDT1YgY291bnRlciB1cGRhdGVzLgo+
ID4KPiA+IFRoZSBmdW5jdGlvbiB0ZW1wb3JhcmlseSBlbmFibGVzIGFuIGlkZW50aXR5IG1hcHBp
bmcgdG8gcHJvYmUKPiA+IHN1cHBvcnRlZCBTQVRQIG1vZGVzLiBHQ09WIGluc3RydW1lbnRhdGlv
biBtYXkgYWNjZXNzIGNvdW50ZXJzCj4gPiBvdXRzaWRlIHRoaXMgdGVtcG9yYXJ5IG1hcHBpbmcg
d2hpbGUgU0FUUCBpcyBlbmFibGVkLCBjYXVzaW5nCj4gPiBhIFN0b3JlL0FNTyBwYWdlIGZhdWx0
IGR1cmluZyBlYXJseSBib290Lgo+ID4KPiA+IE9uIFFFTVUgdmlydCB3aXRoIExpbnV4IDcuNC4w
LXJjMSwgdGhlIGZhdWx0IG9jY3VycyBpbW1lZGlhdGVseQo+ID4gYWZ0ZXIgd3JpdGluZyBzYXRw
LiBUaGUgZmF1bHRpbmcgaW5zdHJ1Y3Rpb24gaXMgYW4gYW1vYWRkLmQKPiA+IHVwZGF0aW5nIGEg
R0NPViBjb3VudGVyIGluIHNldF9zYXRwX21vZGUoKS4KPiA+Cj4gPiBNYXJrIHNldF9zYXRwX21v
ZGUoKSB3aXRoIF9fbm9fcHJvZmlsZSB0byBwcmV2ZW50IEdDT1YgY291bnRlcgo+ID4gYWNjZXNz
ZXMgZHVyaW5nIFNBVFAgcHJvYmluZywgd2hpbGUgcHJlc2VydmluZyBHQ09WIGNvdmVyYWdlCj4g
PiBmb3IgdGhlIG90aGVyIGZ1bmN0aW9ucyBpbiBpbml0LmMuCj4gPgo+ID4gV2l0aG91dCB0aGlz
IGNoYW5nZSwgUUVNVSBmYWlscyBkdXJpbmcgZWFybHkgYm9vdC4gV2l0aCB0aGlzCj4gPiBjaGFu
Z2UsIHRoZSBrZXJuZWwgcmVhY2hlcyByb290IGZpbGVzeXN0ZW0gbW91bnRpbmcuCj4gPgo+ID4g
VGhlIGZpeCB3YXMgYWxzbyB2ZXJpZmllZCBvbiBSSVNDLVYgaGFyZHdhcmUgd2l0aCBMaW51eCA3
LjIuMC4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBYaW9uZ2d1aSBDaGVuIDxjaGVueGlvbmdndWlA
bGFueGluY29tcHV0aW5nLmNvbT4KPiA+IC0tLQo+ID4gIGFyY2gvcmlzY3YvbW0vaW5pdC5jIHwg
NSArKysrLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9tbS9pbml0LmMgYi9hcmNoL3Jpc2N2
L21tL2luaXQuYwo+ID4gaW5kZXggMDcwZWU2OWVhYmIzLi5mMWM3NzhhODIxNTcgMTAwNjQ0Cj4g
PiAtLS0gYS9hcmNoL3Jpc2N2L21tL2luaXQuYwo+ID4gKysrIGIvYXJjaC9yaXNjdi9tbS9pbml0
LmMKPiA+IEBAIC04MzMsOCArODMzLDExIEBAIHN0YXRpYyBib29sIF9faW5pdCBpc192YWRkcl92
YWxpZCh1bnNpZ25lZCBsb25nIHZhKQo+ID4gICAqIFRoZSBtYXhpbXVtIFNBVFAgbW9kZSBpcyBs
aW1pdGVkIGJ5IGJvdGggdGhlIGNvbW1hbmQgbGluZSBhbmQgdGhlCj4gPiAibW11LXR5cGUiCj4g
PiAgICogcHJvcGVydHkgaW4gdGhlIGRldmljZSB0cmVlLCBzaW5jZSBzb21lIHBsYXRmb3JtcyBt
YXkgaGFuZyBpZiBhbgo+ID4gdW5zdXBwb3J0ZWQKPiA+ICAgKiBTQVRQIG1vZGUgaXMgYXR0ZW1w
dGVkLgo+ID4gKyAqCj4gPiArICogR0NPViBpbnN0cnVtZW50YXRpb24gbXVzdCBiZSBkaXNhYmxl
ZCBiZWNhdXNlIHRoZSB0ZW1wb3JhcnkgaWRlbnRpdHkKPiA+ICsgKiBtYXBwaW5nIGRvZXMgbm90
IGNvdmVyIEdDT1YgY291bnRlcnMgd2hpbGUgcHJvYmluZyBTQVRQIG1vZGVzLgo+ID4gICAqLwo+
ID4gLXN0YXRpYyBfX2luaXQgdm9pZCBzZXRfc2F0cF9tb2RlKHVpbnRwdHJfdCBkdGJfcGEpCj4g
PiArc3RhdGljIF9faW5pdCBfX25vX3Byb2ZpbGUgdm9pZCBzZXRfc2F0cF9tb2RlKHVpbnRwdHJf
dCBkdGJfcGEpCkdvb2QgY2F0Y2gsIExHVE0hCgpSZXZpZXdlZC1ieTogR1VPIFJlbiAoWHVhblRp
ZSkgPGd1b3JlbkBrZXJuZWwub3JnPgoKCj4gPiAgewo+ID4gICAgICAgICAgdTY0IGlkZW50aXR5
X3NhdHAsIGh3X3NhdHA7Cj4gPiAgICAgICAgICB1aW50cHRyX3Qgc2V0X3NhdHBfbW9kZV9wbWQg
PSAoKHVuc2lnbmVkIGxvbmcpc2V0X3NhdHBfbW9kZSkKPiA+ICYgUE1EX01BU0s7Cj4gPiAtLQo+
ID4gMi41My4wCj4KCgotLSAKQmVzdCBSZWdhcmRzCiBHVU8gUmVuCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QK
bGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
