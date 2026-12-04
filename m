Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E2E606A335
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 06:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qAg1YUnq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oV/FDrI0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YZl9eh11/rw+LR23ShSVZNrJEC1dLqu0UwIw7OaY2os=; b=qAg1YUnqzjaE/eMs+6v26S0ORt
	C4bVkPmlcFMLTLv6KuigVK//gF2WImQGIjMORTOsf2DjsBSI8GGbyGir4ezj40u1fDNHxf+xOsRaY
	LZx7PzyJPLllTejjZwALMPNXK48Y+oNesGVdcxbbLaTLo/z8NTfqGpQwstwd+qKKok4UT0hi6tTQm
	+OZ72lu2tjHRz+eEwkOcnzbBjhiCbntPjdGZmmTU7e8A2bf0V6ihjqr4hiKNbuc6rIL0cFB5bcbVi
	+ynF799m93VSHZs7KagqeLo4gqi9J/WxSIhSGGrIVn6ZvGCl6cnBK8KNlOi8Jpbmo3S+qWO0I8wW3
	uhU4xgug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN2M-0000000GpsF-37yZ;
	Fri, 04 Dec 2026 06:44:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZN1y-0000000Gppd-1ssS
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 06:44:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D166145900
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 06:44:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7D691F00897
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 06:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366669;
	bh=fQHShunakhpSuRWnsxGHgdKDQNOHDHx59QQ67KCXaEE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oV/FDrI0M5NrOeUZrdl4jKvh1z7WBGUAMX4CM6sYzw54s24joTDX9RVeQxXDs4vfH
	 esFo0Iik3o2TNnAmfyYBwA618uNTV4amhqnY3Kb5L6HzI9XYPnxbgIz71XJkbzDmbe
	 pgoH9PmSGeT0m3rGxUn4IaFo1jIBz5LW1DMROXiw8xf0nYF2y37uMn9quoY7XNA9MO
	 aYdQEfUkl4cbaBSckJZiezlOkK7MTIhLTWbmHMFWfhYSfEc0fML78mKhSy+dNgB5Au
	 8iiHEMn4XgRziMkXzh5AWrGOixG65IQbl7Ee4woDmQxBaq8MPotiDq+q30/h+Us8Qe
	 GUd82HCeZ/BMQ==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso856394a12.0
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 22:44:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHOnGpjlTA3Ts4RTLiU8arQRTrfF7VSQcHp2rYOfZkl0tGXBTsgWRCcvbgxoSbvXLPqLBb93VyLdsxV9A==@lists.infradead.org
X-Gm-Message-State: APuU4Z/9F8YBiYCeUpBsZbu2Xikl8GLyICRb+UMQTalMrhbnq3SLfHyo
	Axt8lYnJjZ3j2YACnN/EQxPlBh0lYLzXtu0PE6LshjWI4gJsvBZRkp5Lik/AwljYjl3TSJqFl42
	8YFJrOMH4qyQw0xRNs9V8wInZ4N5oMXU=
X-Received: by 2002:a05:6402:ea9:b0:6ba:b1fd:6e6e with SMTP id
 4fb4d7f45d1cf-6bcc125d7e5mr678132a12.31.1796366668130; Thu, 03 Dec 2026
 22:44:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org> <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 4 Dec 2026 14:44:16 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
X-Gm-Features: Aa3M54pf2O-3uzoF9Wjy-wDBfdA0cNtFZtyGUb1z5Q0z6-5Ym2GHGbaQyAe5d1Q
Message-ID: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 34/54] LoongArch: stop pretending LoongArch
 supports set_direct_map APIs
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Ingo Molnar <mingo@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksIE1pa2UsCgpPbiBUaHUsIE5vdiAyNiwgMjAyNiBhdCA3OjE54oCvUE0gTWlrZSBSYXBvcG9y
dCAoTWljcm9zb2Z0KQo8cnBwdEBrZXJuZWwub3JnPiB3cm90ZToKPgo+IExvb25nQXJjaCBzZWxl
Y3RzIEFSQ0hfSEFTX1NFVF9ESVJFQ1RfTUFQIGFuZCBpbXBsZW1lbnRzIHNldF9kaXJlY3RfbWFw
KigpCj4gQVBJcyB0byBhbGxvdyBjb2V4aXN0ZW5jZSBvZiBoaWJlcm5hdGlvbiB3aXRoIEtGRU5D
RSwgc2VlCj4gY29tbWl0IGYwNGRlNmQ4ZjI1MiAoIkxvb25nQXJjaDogQWRkIEFSQ0hfSEFTX1NF
VF9ESVJFQ1RfTUFQIHN1cHBvcnQiKS4KPgo+IEhvd2V2ZXIsIExvb25nQXJjaCBkb2VzIG5vdCBo
YXZlIHBhZ2UgdGFibGVzIGZvciBpdHMgZGlyZWN0IG1hcCB0byBiZWdpbgo+IHdpdGguIEl0IG1h
cHMgdGhlIHBoeXNpY2FsIG1lbW9yeSB3aXRoIGEgaGFyZHdhcmUgd2luZG93LCBzbyB0aGVyZSBp
cyBubwo+IHdheSB0byBjaGFuZ2UgdGhlIHBlcm1pc3Npb25zIG9mIGFuIGluZGl2aWR1YWwgcGFn
ZSB0aGVyZS4KPgo+IFByb3RlY3Rpb24gb2YgS0ZFTkNFIHBhZ2VzIGlzIGhhbmRsZWQgb3V0c2lk
ZSB0aGUgZGlyZWN0IG1hcDogdGhleSBhcmUKPiBtYXBwZWQgaW4gdGhlIGRlZGljYXRlZCBhZGRy
ZXNzIHNwYWNlIGFyZWEgYW5kIHRoZWlyIHZpcnR1YWwgYWRkcmVzcyBpcwo+IGV4cGxpY2l0bHkg
c2V0IHdpdGggc2V0X3BhZ2VfYWRkcmVzcygpIHRvIGtlZXAgcGFnZV9hZGRyZXNzKCkgd29ya2lu
ZyBmb3IKPiB0aG9zZSBwYWdlcy4KPgo+IFNlbGVjdGluZyBBUkNIX0hBU19TRVRfRElSRUNUX01B
UCBlbmFibGVzIHNlY3JldG1lbSBvbiBMb29uZ0FyY2gsIGFsdGhvdWdoCj4gd2l0aG91dCB0aGUg
YWN0dWFsIGFiaWxpdHkgdG8gbW9kaWZ5IHRoZSBkaXJlY3QgbWFwLCBzZWNyZXRtZW0gYmVjb21l
cyBhCj4gbGltaXRlZCBtZW1mZCBhbmQgZG9lcyBub3QgcHJvdmlkZSB0aGUgc2VjdXJpdHkgaXQg
cHJvbWlzZXMuCj4KPiBBZnRlciB0aGUgcmV3b3JrIG9mIHRoZSB0ZW1wb3JhcnkgbWFwcGluZ3Mg
aW4gdGhlIGhpYmVybmF0aW9uIGNvZGUgWzFdLAo+IHRoZXJlIGlzIG5vIG5lZWQgZm9yIExvb25n
QXJjaCB0byBwcmV0ZW5kIGl0IHN1cHBvcnRzIGRpcmVjdCBtYXAKPiBvcGVyYXRpb25zLgo+Cj4g
UmVtb3ZlIHRoZSBzZXRfZGlyZWN0X21hcCooKSBpbXBsZW1lbnRhdGlvbiBhbmQgc3RvcCBlbmFi
bGluZwo+IEFSQ0hfSEFTX1NFVF9ESVJFQ1RfTUFQLgpJIHdhbnQgdG8ga2VlcCBpdC4KClllcywg
Zm9yIG5vdyBMb29uZ0FyY2ggZG9lcyBub3QgaGF2ZSBwYWdlIHRhYmxlcyBmb3IgaXRzIGRpcmVj
dCBtYXAuClRoZSBtYWpvciByZWFzb24gaXMgUEFMRU4gYW5kIFZBTEVOIGFyZSBib3RoIDQ4LCB3
aGljaCBtZWFucyB0aGUKdmlydHVhbCBhZGRyZXNzIHNwYWNlIGNhbm5vdCBjb3ZlciBhbGwgcGh5
c2ljYWwgbWVtb3J5IGluIGl0cyBkaXJlY3QKbWFwIGFuZCBoYXZlIGEgdm1hbGxvYyBzcGFjZSBh
dCB0aGUgc2FtZSB0aW1lICh1bmxlc3MgZW5hYmxlIEhJR0hNRU0KZm9yIDY0Yml0LCBidXQgdGhh
dCBpcyBhIGRpc2FzdGVyKS4KClRoaW5ncyB3aWxsIGNoYW5nZSwgbmV3IGdlbmVyYXRpb25zIG9m
IG91ciBwcm9jZXNzb3Igd2lsbCBzdXBwb3J0IFZBNTIKb3IgVkE1NiwgdGhlbiB3ZSBjYW4gbW92
ZSB0aGUgZGlyZWN0IG1hcCB0byB0aGUgcGFnZSB0YWJsZSBtYXBwZWQKYXJlYS4KCkN1cnJlbnQg
c2V0X2RpcmVjdF9tYXBfKiBBUEkgbmVlZG4ndCBjaGFuZ2UsIGluIGZ1dHVyZSB0aGUgZGlyZWN0
IG1hcAp3aWxsIGJlIGFib3ZlIHZtX21hcF9iYXNlLgoKCkh1YWNhaQoKPgo+IFJlbW92aW5nIHN1
cHBvcnQgZm9yIEFSQ0hfSEFTX1NFVF9ESVJFQ1RfTUFQIGVmZmVjdGl2ZWx5IGRpc2FibGVzCj4g
c2VjcmV0bWVtLCBhbmQgbWVtZmRfc2VjcmV0KCkgcmV0dXJucyAtRU5PU1lTIG9uIExvb25nQXJj
aC4KPgo+IFsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjA5MTctaGliZXJuYXRp
b24tdjEtNC03ZjdkZmFlM2RiZTBAa2VybmVsLm9yZwo+Cj4gU2lnbmVkLW9mZi1ieTogTWlrZSBS
YXBvcG9ydCAoTWljcm9zb2Z0KSA8cnBwdEBrZXJuZWwub3JnPgo+IC0tLQo+ICBhcmNoL2xvb25n
YXJjaC9LY29uZmlnICAgICAgICAgICAgICAgICAgfCAgMSAtCj4gIGFyY2gvbG9vbmdhcmNoL2lu
Y2x1ZGUvYXNtL3NldF9tZW1vcnkuaCB8ICA0IC0tLQo+ICBhcmNoL2xvb25nYXJjaC9tbS9wYWdl
YXR0ci5jICAgICAgICAgICAgfCA2MCAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0K
PiAgMyBmaWxlcyBjaGFuZ2VkLCA2NSBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9hcmNo
L2xvb25nYXJjaC9LY29uZmlnIGIvYXJjaC9sb29uZ2FyY2gvS2NvbmZpZwo+IGluZGV4IGI1ZWQ0
ODgxZDNjMC4uYmFkNjk5ZTI4NDdmIDEwMDY0NAo+IC0tLSBhL2FyY2gvbG9vbmdhcmNoL0tjb25m
aWcKPiArKysgYi9hcmNoL2xvb25nYXJjaC9LY29uZmlnCj4gQEAgLTI3LDcgKzI3LDYgQEAgY29u
ZmlnIExPT05HQVJDSAo+ICAgICAgICAgc2VsZWN0IEFSQ0hfSEFTX1BSRUVNUFRfTEFaWQo+ICAg
ICAgICAgc2VsZWN0IEFSQ0hfSEFTX1BURV9TUEVDSUFMIGlmIDY0QklUCj4gICAgICAgICBzZWxl
Y3QgQVJDSF9IQVNfU0VUX01FTU9SWQo+IC0gICAgICAgc2VsZWN0IEFSQ0hfSEFTX1NFVF9ESVJF
Q1RfTUFQCj4gICAgICAgICBzZWxlY3QgQVJDSF9IQVNfVElDS19CUk9BRENBU1QgaWYgR0VORVJJ
Q19DTE9DS0VWRU5UU19CUk9BRENBU1QKPiAgICAgICAgIHNlbGVjdCBBUkNIX0hBU19VQlNBTgo+
ICAgICAgICAgc2VsZWN0IEFSQ0hfSEFTX1ZEU09fQVJDSF9EQVRBCj4gZGlmZiAtLWdpdCBhL2Fy
Y2gvbG9vbmdhcmNoL2luY2x1ZGUvYXNtL3NldF9tZW1vcnkuaCBiL2FyY2gvbG9vbmdhcmNoL2lu
Y2x1ZGUvYXNtL3NldF9tZW1vcnkuaAo+IGluZGV4IDRiYjAxMTcyZmJjMi4uNjRjN2Y5NDJlOGVj
IDEwMDY0NAo+IC0tLSBhL2FyY2gvbG9vbmdhcmNoL2luY2x1ZGUvYXNtL3NldF9tZW1vcnkuaAo+
ICsrKyBiL2FyY2gvbG9vbmdhcmNoL2luY2x1ZGUvYXNtL3NldF9tZW1vcnkuaAo+IEBAIC0xNCw4
ICsxNCw0IEBAIGludCBzZXRfbWVtb3J5X254KHVuc2lnbmVkIGxvbmcgYWRkciwgaW50IG51bXBh
Z2VzKTsKPiAgaW50IHNldF9tZW1vcnlfcm8odW5zaWduZWQgbG9uZyBhZGRyLCBpbnQgbnVtcGFn
ZXMpOwo+ICBpbnQgc2V0X21lbW9yeV9ydyh1bnNpZ25lZCBsb25nIGFkZHIsIGludCBudW1wYWdl
cyk7Cj4KPiAtYm9vbCBrZXJuZWxfcGFnZV9wcmVzZW50KHN0cnVjdCBwYWdlICpwYWdlKTsKPiAt
aW50IHNldF9kaXJlY3RfbWFwX2RlZmF1bHRfbm9mbHVzaChzdHJ1Y3QgcGFnZSAqcGFnZSwgdW5z
aWduZWQgaW50IG5yKTsKPiAtaW50IHNldF9kaXJlY3RfbWFwX2ludmFsaWRfbm9mbHVzaChzdHJ1
Y3QgcGFnZSAqcGFnZSwgdW5zaWduZWQgaW50IG5yKTsKPiAtCj4gICNlbmRpZiAvKiBfQVNNX0xP
T05HQVJDSF9TRVRfTUVNT1JZX0ggKi8KPiBkaWZmIC0tZ2l0IGEvYXJjaC9sb29uZ2FyY2gvbW0v
cGFnZWF0dHIuYyBiL2FyY2gvbG9vbmdhcmNoL21tL3BhZ2VhdHRyLmMKPiBpbmRleCBhNzI4ZGI0
MGY5ZTAuLjcyODMwNTlkNmUxZiAxMDA2NDQKPiAtLS0gYS9hcmNoL2xvb25nYXJjaC9tbS9wYWdl
YXR0ci5jCj4gKysrIGIvYXJjaC9sb29uZ2FyY2gvbW0vcGFnZWF0dHIuYwo+IEBAIC0xNTYsNjMg
KzE1NiwzIEBAIGludCBzZXRfbWVtb3J5X3J3KHVuc2lnbmVkIGxvbmcgYWRkciwgaW50IG51bXBh
Z2VzKQo+Cj4gICAgICAgICByZXR1cm4gX19zZXRfbWVtb3J5KGFkZHIsIG51bXBhZ2VzLCBfX3Bn
cHJvdChfUEFHRV9XUklURSB8IF9QQUdFX0RJUlRZKSwgX19wZ3Byb3QoMCkpOwo+ICB9Cj4gLQo+
IC1ib29sIGtlcm5lbF9wYWdlX3ByZXNlbnQoc3RydWN0IHBhZ2UgKnBhZ2UpCj4gLXsKPiAtICAg
ICAgIHBnZF90ICpwZ2Q7Cj4gLSAgICAgICBwNGRfdCAqcDRkOwo+IC0gICAgICAgcHVkX3QgKnB1
ZDsKPiAtICAgICAgIHBtZF90ICpwbWQ7Cj4gLSAgICAgICBwdGVfdCAqcHRlOwo+IC0gICAgICAg
dW5zaWduZWQgbG9uZyBhZGRyID0gKHVuc2lnbmVkIGxvbmcpcGFnZV9hZGRyZXNzKHBhZ2UpOwo+
IC0KPiAtICAgICAgIGlmIChhZGRyIDwgdm1fbWFwX2Jhc2UpCj4gLSAgICAgICAgICAgICAgIHJl
dHVybiB0cnVlOwo+IC0KPiAtICAgICAgIHBnZCA9IHBnZF9vZmZzZXRfayhhZGRyKTsKPiAtICAg
ICAgIGlmIChwZ2Rfbm9uZShwZ2RwX2dldChwZ2QpKSkKPiAtICAgICAgICAgICAgICAgcmV0dXJu
IGZhbHNlOwo+IC0gICAgICAgaWYgKHBnZF9sZWFmKHBnZHBfZ2V0KHBnZCkpKQo+IC0gICAgICAg
ICAgICAgICByZXR1cm4gdHJ1ZTsKPiAtCj4gLSAgICAgICBwNGQgPSBwNGRfb2Zmc2V0KHBnZCwg
YWRkcik7Cj4gLSAgICAgICBpZiAocDRkX25vbmUocDRkcF9nZXQocDRkKSkpCj4gLSAgICAgICAg
ICAgICAgIHJldHVybiBmYWxzZTsKPiAtICAgICAgIGlmIChwNGRfbGVhZihwNGRwX2dldChwNGQp
KSkKPiAtICAgICAgICAgICAgICAgcmV0dXJuIHRydWU7Cj4gLQo+IC0gICAgICAgcHVkID0gcHVk
X29mZnNldChwNGQsIGFkZHIpOwo+IC0gICAgICAgaWYgKHB1ZF9ub25lKHB1ZHBfZ2V0KHB1ZCkp
KQo+IC0gICAgICAgICAgICAgICByZXR1cm4gZmFsc2U7Cj4gLSAgICAgICBpZiAocHVkX2xlYWYo
cHVkcF9nZXQocHVkKSkpCj4gLSAgICAgICAgICAgICAgIHJldHVybiB0cnVlOwo+IC0KPiAtICAg
ICAgIHBtZCA9IHBtZF9vZmZzZXQocHVkLCBhZGRyKTsKPiAtICAgICAgIGlmIChwbWRfbm9uZShw
bWRwX2dldChwbWQpKSkKPiAtICAgICAgICAgICAgICAgcmV0dXJuIGZhbHNlOwo+IC0gICAgICAg
aWYgKHBtZF9sZWFmKHBtZHBfZ2V0KHBtZCkpKQo+IC0gICAgICAgICAgICAgICByZXR1cm4gdHJ1
ZTsKPiAtCj4gLSAgICAgICBwdGUgPSBwdGVfb2Zmc2V0X2tlcm5lbChwbWQsIGFkZHIpOwo+IC0g
ICAgICAgcmV0dXJuIHB0ZV9wcmVzZW50KHB0ZXBfZ2V0KHB0ZSkpOwo+IC19Cj4gLQo+IC1pbnQg
c2V0X2RpcmVjdF9tYXBfZGVmYXVsdF9ub2ZsdXNoKHN0cnVjdCBwYWdlICpwYWdlLCB1bnNpZ25l
ZCBpbnQgbnIpCj4gLXsKPiAtICAgICAgIHVuc2lnbmVkIGxvbmcgYWRkciA9ICh1bnNpZ25lZCBs
b25nKXBhZ2VfYWRkcmVzcyhwYWdlKTsKPiAtCj4gLSAgICAgICBpZiAoYWRkciA8IHZtX21hcF9i
YXNlKQo+IC0gICAgICAgICAgICAgICByZXR1cm4gMDsKPiAtCj4gLSAgICAgICByZXR1cm4gX19z
ZXRfbWVtb3J5KGFkZHIsIG5yLCBQQUdFX0tFUk5FTCwgX19wZ3Byb3QoMCkpOwo+IC19Cj4gLQo+
IC1pbnQgc2V0X2RpcmVjdF9tYXBfaW52YWxpZF9ub2ZsdXNoKHN0cnVjdCBwYWdlICpwYWdlLCB1
bnNpZ25lZCBpbnQgbnIpCj4gLXsKPiAtICAgICAgIHVuc2lnbmVkIGxvbmcgYWRkciA9ICh1bnNp
Z25lZCBsb25nKXBhZ2VfYWRkcmVzcyhwYWdlKTsKPiAtCj4gLSAgICAgICBpZiAoYWRkciA8IHZt
X21hcF9iYXNlKQo+IC0gICAgICAgICAgICAgICByZXR1cm4gMDsKPiAtCj4gLSAgICAgICByZXR1
cm4gX19zZXRfbWVtb3J5KGFkZHIsIG5yLCBfX3BncHJvdCgwKSwgX19wZ3Byb3QoX1BBR0VfUFJF
U0VOVCB8IF9QQUdFX1ZBTElEKSk7Cj4gLX0KPgo+IC0tCj4gMi41My4wCj4KCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcg
bGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
