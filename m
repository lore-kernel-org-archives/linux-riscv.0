Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D20D606A321
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 10:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qcPHSyDX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hTR4Slt9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IKBUM1IFG8b/h3KlOQlI0WGiaWV9oVe6HBtBtiCPXaI=; b=qcPHSyDXLnlQHPXrk6Bk6/StlK
	XWSnygn85tl6S2RkbK3gBIzHayYhPQQIbMZBLV46qNkwWy3QubBkkb4cLZbnziHIrB78ueaLInlk2
	qj+NNwtr9Mwc+YzZMMOuGWNxqBn94OrGrHsU0O2Vc7UeNgU2dfYbO/L3FSaHUuO6tdOaAND+lXUvc
	Y2NucNqHjrURyxErV3jojcm+k5tfh3PYNZRfznRSfqjEOl2HYdcwxL4k9YcLRm9uIJWw3u5DosXET
	LBwpojDs+6+gdYV1xa6T++JFuohDwh7CmmgEgCgKUhgfGy9mWePbZGpUSdJcxbJd5IVO/QfsZNo0h
	1uQczb6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVVf-00000005AnI-19Mj;
	Mon, 07 Dec 2026 09:59:51 +0000
Received: from out-90.mta1.migadu.com ([2001:41d0:203:375::5a] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVVc-00000005AmO-2TNW
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 09:59:50 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=MAsz4gaz5RMz27heqa3hM/D8qzB8/QdISh+52XikVC8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796637586; v=1; x=1797242386;
 b=hTR4Slt97LPezIfr1EEEPrishAOw/gWf8BWiRaqA/Fie4SOcn1hsF6lh/8ZpmHH/QJyVanNZ
 maQCLhW9POPmMBrY8PGmwnjRgrhMq1iYRufqjxN9tE8OrxzuYU0DnC4EbWsF/6kiDnr0wQQfwyo
 1kcfTqvyQIDp8hR7tYgYk2/c=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 24132dad6a8dc1f4;
	Mon, 07 Dec 2026 09:59:46 +0000
X-Mizu-Trace-ID: 24132dad6a8dc1f4
X-Migadu-Flow: FLOW_OUT
Message-ID: <69e7d0d7-d0c3-433d-bebb-c82eefdbfe38@linux.dev>
Date: Mon, 7 Dec 2026 10:59:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] riscv: misaligned: Do not decode cm.push as
 c.fsdsp without Zcd
To: Zihui Guo <youzih27@gmail.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261207055655.3554582-1-youzih27@gmail.com>
 <20261207055655.3554582-2-youzih27@gmail.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261207055655.3554582-2-youzih27@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_015948_940624_29BD1182 
X-CRM114-Status: GOOD (  20.52  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi83LzI2IDA2OjU2LCBaaWh1aSBHdW8gd3JvdGU6Cj4gVGhlIG1pc2FsaWduZWQgc3Rv
cmUgZW11bGF0aW9uIGRlY29kZXMgdGhlIGMuZnNkc3AgZW5jb2Rpbmcgd2l0aG91dAo+IGNoZWNr
aW5nIGZvciBaY2QuIFpjbXAgYW5kIFpjbXQgcmV1c2UgdGhhdCBlbmNvZGluZyBmb3IgY20ucHVz
aCwKPiBjbS5wb3AsIGNtLnBvcHJldCwgY20ucG9wcmV0eiwgY20ubXZzYTAxLCBjbS5tdmEwMXMs
IGNtLmp0IGFuZAo+IGNtLmphbHQsIGFuZCBib3RoIGV4dGVuc2lvbnMgYXJlIGluY29tcGF0aWJs
ZSB3aXRoIFpjZC4gT24gYSBoYXJ0Cj4gd2l0aCBaY21wLCBhIGNtLnB1c2ggd2l0aCBhIG1pc2Fs
aWduZWQgc3AgdHJhcHMgYW5kIGlzIGVtdWxhdGVkIGFzCj4gYy5mc2RzcDogZWlnaHQgYnl0ZXMg
b2YgYSBmbG9hdGluZy1wb2ludCByZWdpc3RlciBhcmUgc3RvcmVkIGluc3RlYWQKPiBvZiB0aGUg
cmVnaXN0ZXIgbGlzdCwgc3AgaXMgbm90IGFkanVzdGVkLCBhbmQgdGhlIHRhc2sgY29udGludWVz
IHdpdGgKPiB0aGUgd3Jvbmcgc3RhY2sgY29udGVudHMuCgpIaSBaaWh1aSwKCkFmdGVyIGxvb2tp
bmcgYSBiaXQgbW9yZSBpbi1kZXB0aCBhdCB0aGlzLCBJIHdvbmRlciB3aGF0J3MgdGhlIGN1cnJl
bnQgCnN0YXR1cyBvZiBaY21wIHN1cHBvcnQuIEFGQUlDVCwgWmNtcC9aY210IGlzbid0IGV4cG9z
ZWQgYnkgdGhlIGtlcm5lbCAKSFdQUk9CRSBpbnRlcmZhY2UuIEFkZGl0aW9ubmFseSwgIlpjbXAg
aXMgcHJpbWFyaWx5IHRhcmdldGVkIGF0IGVtYmVkZGVkIApjbGFzcyBDUFVzIGR1ZSB0byBpbXBs
ZW1lbnRhdGlvbiBjb21wbGV4aXR5LiBBZGRpdGlvbmFsbHksIGl0IGlzIG5vdCAKY29tcGF0aWJs
ZSB3aXRoIGFwcGxpY2F0aW9uIGNsYXNzIHByb2ZpbGVzLiIsIGRvIHdlIHN0aWxsIHdhbnQgdG8g
CnN1cHBvcnQgc3VjaCBlbWJlZGRlZCBjbGFzcyBDUFVzID8KCklmIHNvLCBJIHdvdWxkIHNheSB0
aGF0IHRoZSBwcm9wZXIgcGF0aCB0b3dhcmQgdGhpcyBpcyB0byBleHBvc2UgWkNNUCBieSAKY2hl
Y2tpbmcgdGhlIGNvbXBhdGliaWxpdHkgd2l0aCBhIHZhbGlkYXRlIGNhbGxiYWNrIGluIGNwdWZl
YXR1cmUuYyAKKHNhbWUgZm9yIFpDRCksIGV4cG9zZSBpdCB2aWEgaHdwcm9iZSBhbmQgdXNlIGl0
IGluIHRoZSB1c2Vyc3BhY2UuCgpUaGFua3MsCgpDbMOpbWVudAoKPiAKPiBPbmx5IGFjY2VwdCB0
aGUgYy5mc2RzcCBlbmNvZGluZyB3aGVuIFpjZCBpcyBwcmVzZW50LiBPdGhlcndpc2UgdGhlCj4g
c3RvcmUgaXMgbm90IGVtdWxhdGVkIGFuZCB0aGUgdGFzayBnZXRzIFNJR0JVUywgYXMgZm9yIGFu
eSBvdGhlciBzdG9yZQo+IHRoZSBlbXVsYXRvciBkb2VzIG5vdCBoYW5kbGUuCj4gCj4gRml4ZXM6
IDdjNTg2YTU1NWE0OCAoInJpc2N2OiBhZGQgZmxvYXRpbmcgcG9pbnQgaW5zbiBzdXBwb3J0IHRv
IG1pc2FsaWduZWQgYWNjZXNzIGVtdWxhdGlvbiIpCj4gU2lnbmVkLW9mZi1ieTogWmlodWkgR3Vv
IDx5b3V6aWgyN0BnbWFpbC5jb20+Cj4gLS0tCj4gICBhcmNoL3Jpc2N2L2tlcm5lbC90cmFwc19t
aXNhbGlnbmVkLmMgfCA0ICsrKy0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyks
IDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rZXJuZWwvdHJhcHNf
bWlzYWxpZ25lZC5jIGIvYXJjaC9yaXNjdi9rZXJuZWwvdHJhcHNfbWlzYWxpZ25lZC5jCj4gaW5k
ZXggNmU4YWU2YzY2MzIyLi40ZTVkMWQwOWE3MWUgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9r
ZXJuZWwvdHJhcHNfbWlzYWxpZ25lZC5jCj4gKysrIGIvYXJjaC9yaXNjdi9rZXJuZWwvdHJhcHNf
bWlzYWxpZ25lZC5jCj4gQEAgLTM4Nyw3ICszODcsOSBAQCBzdGF0aWMgaW50IGhhbmRsZV9zY2Fs
YXJfbWlzYWxpZ25lZF9zdG9yZShzdHJ1Y3QgcHRfcmVncyAqcmVncykKPiAgIAkJZnAgPSAxOwo+
ICAgCQlsZW4gPSA4Owo+ICAgCQl2YWwuZGF0YV91NjQgPSBHRVRfRjY0X1JTMlMoaW5zbiwgcmVn
cyk7Cj4gLQl9IGVsc2UgaWYgKChpbnNuICYgSU5TTl9NQVNLX0NfRlNEU1ApID09IElOU05fTUFU
Q0hfQ19GU0RTUCkgewo+ICsJfSBlbHNlIGlmICgoaW5zbiAmIElOU05fTUFTS19DX0ZTRFNQKSA9
PSBJTlNOX01BVENIX0NfRlNEU1AgJiYKPiArCQkgICByaXNjdl9oYXNfZXh0ZW5zaW9uX3VubGlr
ZWx5KFJJU0NWX0lTQV9FWFRfWkNEKSkgewo+ICsJCS8qIFdpdGhvdXQgWmNkLCB0aGlzIGVuY29k
aW5nIGlzIGNtLnB1c2gsIGNtLmp0IGFuZCB0aGUgbGlrZSAqLwo+ICAgCQlmcCA9IDE7Cj4gICAJ
CWxlbiA9IDg7Cj4gICAJCXZhbC5kYXRhX3U2NCA9IEdFVF9GNjRfUlMyQyhpbnNuLCByZWdzKTsK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1y
aXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
