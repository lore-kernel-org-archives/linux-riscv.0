Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA48606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 14:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RHwZJVfM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ym5Ca4kt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xDozQ7pWbPlhSdbqUD4CGmLqbizYKYZ6FRkp5axjxYM=; b=RHwZJVfMSnRXPyiMUcsNFN5+8t
	i9vYyQifsYa4MvAXWJYXRrp92jp7WmqnsCelkRDcnYF4ikyWO9eRRUw8/QjA0iWiY6zJXUHY6h4bO
	8gXola4awoJyES5hNqEczFlHqyPzSQpwasxZXP2aLvfVX25cAuZuIiV/Bs/v/Ju6oiJImBh9Pk9PQ
	3hFH2mg+J/aIEgSc9uOquPkrTDr1qWXOwehha3RTUSM83KNL6zcXL/LkMwjaer20AqX8decNm5OyM
	J6BE5erB/Hfx/e4FBg/buHt7EpC23e/O2dLTmJgsCcEqqVjXPyUjfNAfnDvNxALqi8xBEClYBcajv
	yaGklOLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiuWM-00000005qry-3nb0;
	Wed, 30 Dec 2026 14:19:18 +0000
Received: from out-160.mta1.migadu.com ([2001:41d0:203:375::a0])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiuWJ-00000005qqa-12L5
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 14:19:16 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=qevbkrujmuYM33c8zNVReH/+rf69GFS4PfCsKP77IP8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798640352; v=1; x=1799245152;
 b=Ym5Ca4ktOYsZ5GPJonKcQRodKJpKP+PXoGiHVEz1QWmk9V2ELwbeNkLBAsA0QluMKn51DFaV
 u9pQIuYUb+OMpt2YCObNdhuLPeN1oFJJGaLfX28b81plnyRX3UZGH43VDzXpCGKmH5X/9yjZ/Er
 trGKtjvb6zEzSm5BAoTmNP5c=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id c7bd9333615fdc46;
	Wed, 30 Dec 2026 14:19:12 +0000
X-Mizu-Trace-ID: c7bd9333615fdc46
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf
 kernel PTEs
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
Date: Wed, 30 Dec 2026 22:18:54 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 alex@ghiti.fr,
 anup@brainfault.org,
 aou@eecs.berkeley.edu,
 cuiyunhui@bytedance.com,
 David Hildenbrand <david@kernel.org>,
 guoren@kernel.org,
 jszhang@kernel.org,
 kvm-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org,
 linux-riscv@lists.infradead.org,
 palmer@dabbelt.com,
 pjw@kernel.org,
 Mike Rapoport <rppt@kernel.org>
Message-Id: <39FDC55D-E63C-4FF0-B212-591C283C835A@linux.dev>
References: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
 <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
To: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_061915_498024_7ADDFC91 
X-CRM114-Status: GOOD (  18.03  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cgo+IE9uIERlYyAzMCwgMjAyNiwgYXQgMjE6MzQsIEZhbmd5dSBZdSAoWHVhblRpZSkgPGZhbmd5
dS55dUBsaW51eC5hbGliYWJhLmNvbT4gd3JvdGU6Cj4gCj4gVGhhbmtzIGZvciB5b3VyIGZlZWRi
YWNrLgo+IAo+PiBEbyB5b3UgaGF2ZSBhbnkgcGVyZm9ybWFuY2UgZGF0YSB0byBzdXBwb3J0IHRo
aXM/IEFzIGEgZGlzdHJpYnV0aW9uCj4+IHZlbmRvciwgaXQncyBoYXJkIHRvIGRlY2lkZSB3aGV0
aGVyIHRvIGVuYWJsZSBhIGJ1aWxkLXRpbWUgY29uZmlnCj4+IHRpZWQgdG8gc3BlY2lmaWMgaGFy
ZHdhcmUgYmVoYXZpb3IsIHNpbmNlIGl0IGJyZWFrcyB0aGUgZ2VuZXJpYyBuYXR1cmUKPj4gb2Yg
YSBkaXN0cm8ga2VybmVsLgo+PiAKPiAKPiBJIGRvbid0IGhhdmUgcGVyZm9ybWFuY2UgZGF0YSBm
cm9tIHJlYWwgaGFyZHdhcmUgeWV0LiBJIGhvcGUgdG8gZ2V0Cj4gYWNjZXNzIHRvIHN1aXRhYmxl
IGhhcmR3YXJlIGluIHRoZSBmdXR1cmUgdG8gZXZhbHVhdGUgdGhlIHBvdGVudGlhbAo+IHBlcmZv
cm1hbmNlIGdhaW5zIGZyb20gdGhpcyBvcHRpbWl6YXRpb24uCgpBcyBhIHBlcmZvcm1hbmNlIG9w
dGltaXphdGlvbiB0aGF0IGFwcGxpZXMgYnkgZGVmYXVsdCwgd2UgcmVhbGx5IG5lZWQKYWN0dWFs
IGJlbmNobWFyayBkYXRhIHRvIGp1c3RpZnkgbW92aW5nIHRoaXMgZm9yd2FyZOKAlGJvdGggdG8g
cHJvdmUKdGhlIGV4cGVjdGVkIGdhaW5zIG9uIHBhZ2UgdGFibGUgd2Fsa3MgYW5kIHRvIGVuc3Vy
ZSB0aGVyZSBhcmUgbm8KcmVncmVzc2lvbnMuIEhhcHB5IHRvIHJldmlzaXQgdGhpcyBvbmNlIHlv
dSdyZSBhYmxlIHRvIHRlc3QgaXQgb24gcmVhbApoYXJkd2FyZS4KCj4gCj4+IElmIHRoZSB3b3Jz
dCBjYXNlIG9uIHVuc3VwcG9ydGVkIGhhcmR3YXJlIGlzIHNpbXBseSBubyBiZW5lZml0IChubwo+
PiByZWdyZXNzaW9uIG9yIGZ1bmN0aW9uYWwgaXNzdWVzKSwgd2h5IG5vdCBqdXN0IGVuYWJsZSBp
dCBieSBkZWZhdWx0Pwo+PiBPdGhlcndpc2UsIGlmIGl0IGNhbiBodXJ0IGNlcnRhaW4gaW1wbGVt
ZW50YXRpb25zLCBoYW5kbGluZyBpdCBkeW5hbWljYWxseQo+PiBhdCBydW50aW1lIChlLmcuLCB2
aWEgYW4gZXh0ZW5zaW9uIG9yIGVycmF0YSkgd291bGQgYmUgbXVjaCBiZXR0ZXIKPj4gdGhhbiBh
ZGRpbmcgYSBkZWZhdWx0LW9mZiBLY29uZmlnLgo+PiAKPiAKPiBSZWdhcmRpbmcgdGhlIEtjb25m
aWcgb3B0aW9uLCB0aGUgUklTQy1WIFByaXZpbGVnZWQgQXJjaGl0ZWN0dXJlLAo+IFNlY3Rpb24g
MTEuMS4zLjEsIEFkZHJlc3NpbmcgYW5kIE1lbW9yeSBQcm90ZWN0aW9uIFsxXSwgc3RhdGVzIHRo
YXQ6Cj4gCj4gICJGb3Igbm9uLWxlYWYgUFRFcywgdGhlIGdsb2JhbCBzZXR0aW5nIGltcGxpZXMg
dGhhdCBhbGwgbWFwcGluZ3MKPiAgaW4gdGhlIHN1YnNlcXVlbnQgbGV2ZWxzIG9mIHRoZSBwYWdl
IHRhYmxlIGFyZSBnbG9iYWwuIE5vdGUgdGhhdAo+ICBmYWlsaW5nIHRvIG1hcmsgYSBnbG9iYWwg
bWFwcGluZyBhcyBnbG9iYWwgbWVyZWx5IHJlZHVjZXMgcGVyZm9ybWFuY2UiCj4gCj4gU2V0dGlu
ZyB0aGUgRyBiaXQgaW4gYSBub24tbGVhZiBQVEUgaXMgYWxyZWFkeSBkZWZpbmVkIGJ5IHRoZQo+
IGFyY2hpdGVjdHVyZSBhbmQgZG9lcyBub3QgcmVxdWlyZSBhbiBhZGRpdGlvbmFsIElTQSBleHRl
bnNpb24uCj4gCj4gRm9yIGltcGxlbWVudGF0aW9ucyB0aGF0IGRvIG5vdCB0YWtlIGFkdmFudGFn
ZSBvZiB0aGUgRyBiaXQgaW4KPiBub24tbGVhZiBQVEVzIHRvIHJldXNlIGNhY2hlZCBwYWdlIHRh
YmxlIGVudHJpZXMgYWNyb3NzIEFTSURzLCBJCj4gd291bGQgZXhwZWN0IHRoaXMgY2hhbmdlIHRv
IGhhdmUgbm8gZnVuY3Rpb25hbCBpbXBhY3Qgb3IgcGVyZm9ybWFuY2UKPiBwZW5hbHR5LgoKVGhl
b3JldGljYWxseSwgdGhlcmUgc2hvdWxkIGJlIGEgcGVyZm9ybWFuY2UgaW1wcm92ZW1lbnQuIFdl
J2QgYmV0dGVyCmhhdmUgZGF0YSBzdXBwb3J0LgoKVGhhbmtzLgoKPiAKPiBHaXZlbiB0aGF0LCBJ
J20gaW5jbGluZWQgdG8gZHJvcCBDT05GSUdfUklTQ1ZfTk9OTEVBRl9HIGFuZCBlbmFibGUKPiB0
aGlzIG9wdGltaXphdGlvbiB1bmNvbmRpdGlvbmFsbHkgZm9yIHRoZSBzZWxlY3RlZCBzaGFyZWQg
a2VybmVsCj4gbWFwcGluZ3Mgb24gUlY2NCB3aXRoIGFuIE1NVS4KPiAKPiBJJ2QgYWxzbyBsaWtl
IHRvIGhlYXIgd2hhdCBvdGhlcnMgdGhpbmsgYWJvdXQgdGhpcyBhcHByb2FjaC4KPiAKPiBbMV0g
aHR0cHM6Ly9kb2NzLnJpc2N2Lm9yZy9yZWZlcmVuY2UvaXNhL3YyMDI2MDEyMC9wcml2L3N1cGVy
dmlzb3IuaHRtbCN0cmFuc2xhdGlvbgo+IAo+IFRoYW5rcywKPiBGYW5neXUKPiAKPj4gVGhhbmtz
LAo+PiBNdWNodW4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJp
c2N2Cg==
