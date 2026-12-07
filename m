Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C119A606A6B9
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 15:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cG9TvsNO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aIyrbjTM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ggxy/Sh8wexZdFHesbYZ9ZOGOnoQKlX4TQ+DSBBkbBE=; b=cG9TvsNOQfdreuxCXg1ZBw6kNp
	LHDAV73NzCZxJ+cuh8ImUyhAT7vVXaAelHDSGc5vk+SMROa+MtL+FvkpCTagvsH9AM9YgxmSuf0rW
	tuG9qjwc2FT61MvR5Se7xQtLMC3f9ACsJnVjICq3opG4OSCE1m4q0JmDmArlXvsDGsbJvtnPzYdek
	Ai9TTkI7Rth11zPha+XvWQW+bY92lpuzyr6QxRpGOnp8KUriXQfYZwlg2KuVxEg92WiIs5oPRKog8
	Td+UuGLfD0FxApXbvwtW3w4CjqqgQco6c6V2Sx83sDWW8duZA4bWLy1naRRqAMzLVbGONil48nYIi
	vxrsT2Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaEW-000000067L9-18ap;
	Mon, 07 Dec 2026 15:02:28 +0000
Received: from out-230.mta1.migadu.com ([2001:41d0:203:375::e6] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaET-000000067KM-23eU
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 15:02:27 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=F67fS6YcfbOns+19kIKp6SRL24iYkLgIPDD6g8/iSFI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796655743; v=1; x=1797260543;
 b=aIyrbjTM77eSmMLzv2yiUyi0Dt2nI8grK8SuhnseZA8ZiL8lul9hM25zW8TqDEq7utoDEmd6
 2IHZc3qBKKXJJHYQhFG26shusSriRcUb4WEByN13jex3H8FDvA3HgBfFuDSs3C5ms9rBf6bvEt8
 H+UO8ENAvK24cK3ezLcv9Qf0=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id cd029574f0113954;
	Mon, 07 Dec 2026 15:02:22 +0000
X-Mizu-Trace-ID: cd029574f0113954
X-Migadu-Flow: FLOW_OUT
Message-ID: <d33b4764-b91e-4d7b-bbf2-8d3e2db408a9@linux.dev>
Date: Mon, 7 Dec 2026 16:02:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] riscv: misaligned: Do not decode cm.push as
 c.fsdsp without Zcd
To: Zihui Guo <youzih27@gmail.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <69e7d0d7-d0c3-433d-bebb-c82eefdbfe38@linux.dev>
 <20261207102401.3998595-1-youzih27@gmail.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261207102401.3998595-1-youzih27@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_070225_822954_DE3750E9 
X-CRM114-Status: GOOD (  15.18  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi83LzI2IDExOjI0LCBaaWh1aSBHdW8gd3JvdGU6Cj4gSGkgQ2zDqW1lbnQsCj4gCj4g
VGhhbmtzIGZvciBsb29raW5nIGF0IGl0IGFnYWluLgo+IAo+IFJpZ2h0LCBaY21wIGFuZCBaY210
IGFyZSBub3QgZXhwb3NlZCB0b2RheSwgYW5kIEkgZG8gbm90IGtub3cgb2YgYQo+IExpbnV4LWNh
cGFibGUgY29yZSB3aXRoIFpjbXAuIFRoaXMgcGF0Y2ggZG9lcyBub3QgZGVwZW5kIG9uIHRoYXQs
Cj4gdGhvdWdoLiBjLmZzZHNwIGlzIGEgWmNkIGluc3RydWN0aW9uLCBhbmQgdGhlIGVtdWxhdG9y
IHNob3VsZCBub3QKPiBlbXVsYXRlIGl0IG9uIGEgaGFydCB3aXRob3V0IFpjZCwgd2hhdGV2ZXIg
ZWxzZSB0aGUgZW5jb2RpbmcgbWVhbnMKPiB0aGVyZS4gT24gc3VjaCBhIGhhcnQgdGhlIGVuY29k
aW5nIGNhbiBvbmx5IHJlYWNoIHRoZSBlbXVsYXRvciBhcyBhCj4gbWlzYWxpZ25lZCBzdG9yZSBp
ZiBpdCBpcyBhIFpjbXAgY20ucHVzaCwgYW5kIHRvZGF5IHRoYXQgc2lsZW50bHkKPiBjb3JydXB0
cyB0aGUgc3RhY2sgaW5zdGVhZCBvZiBzZW5kaW5nIFNJR0JVUy4gUklTQ1ZfSVNBX0VYVF9aQ0Qg
aXMKPiBhbHJlYWR5IGRldGVjdGVkLCBzbyB0aGUgY2hlY2sgbmVlZHMgbm90aGluZyBuZXcuCgpI
aSBaaWh1aSwKCllvdSBhcmUgcmlnaHQsIHRoYXQncyBub3QgZGlyZWN0bHkgdGllZCB0byBaY21w
IGJ1dCByYXRoZXIgdG8gdGhlIApwcmVzZW5jZSBvZiBaY2QuIExHVE0gdGhlbiA6KQoKPiAKPiBJ
ZiB5b3Ugd291bGQgbGlrZSBaY21wIGFuZCBaY210IGRlc2NyaWJlZCBwcm9wZXJseSwgSSBjYW4g
c2VuZCBhCj4gc2VwYXJhdGUgc2VyaWVzIHRoYXQgYWRkcyB0aGVtIHRvIGNwdWZlYXR1cmUuYyB3
aXRoIHZhbGlkYXRlIGNhbGxiYWNrcwo+IChib3RoIG5lZWQgWmNhIGFuZCBhcmUgaW5jb21wYXRp
YmxlIHdpdGggWmNkKSwgZXhwb3NlcyB0aGVtIHRocm91Z2gKPiBod3Byb2JlLCBhbmQgbGV0cyB0
aGUgc2VsZnRlc3QgdXNlIHRoYXQgaW5zdGVhZCBvZiBwcm9iaW5nIHRoZQo+IGluc3RydWN0aW9u
LiBXb3VsZCB0aGF0IGJlIHVzZWZ1bCwgb3Igd291bGQgeW91IHJhdGhlciBrZWVwIFpjbXAgb3V0
Cj4gb2YgTGludXg/CgpJIGRvbid0IHRoaW5rIGl0IG1ha2VzIHNlbnNlIHdpdGhvdXQgYW55IHN1
cHBvcnRlZCBwbGF0Zm9ybSBhbmQgCmVtbmJlZGRlZCBwcm9maWxlIGlzIG5vdCB0aGUgb25lIGN1
cnJlbnRseSB0YXJnZXRlZC4KClJldmlld2VkLWJ5OiBDbMOpbWVudCBMw6lnZXIgPGNsZW1lbnQu
bGVnZXJAbGludXguZGV2PgoKVGhhbmtzICEKCkNsw6ltZW50Cgo+IAo+IFRoYW5rcywKPiBaaWh1
aQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
