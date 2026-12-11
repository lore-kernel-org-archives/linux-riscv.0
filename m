Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B688606A680
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 14:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gBx7r/H6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t45hJ3HrQj2JjHso47ecd1iNJJfFG/qpl6FF+yLvoFA=; b=gBx7r/H6ieDLmSgxrI6KmsYQkB
	jwyvnLJ4gWawunVLieqshGggD3ks2mFQZZpBh42KsBSn/uiVIsebiGV+uZ4nYaBPGbQbDIywJdfY7
	/U8mzHBuhwWG6cHtTursOqsstCGpfx6K+4KAYlEa9wvc1mCfYTybSXaUWlNCJKPU9v/7s7oPGHsSR
	QBPhOtNiSCtwULB0ROHUoq6w7jKtJAljfVBfg2apByp9m6X3LRBZgAy0V4rwNfiHR8W9s/BXbQtKb
	nHzmlYTnrtCW7VJXWGyaNpn/vtJHIv6skBoS5rCMi0/RMqAie4RcjM1JbY80SNc6bY2PxG3CB2Rjl
	bAGz4crw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1cv-00000000yCh-0fOv;
	Fri, 11 Dec 2026 14:29:37 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1ct-00000000yC9-09za
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 14:29:36 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-01 (Coremail) with SMTP id qwCowAA3YPq_CBxrKW69Ag--.25693S2;
	Fri, 11 Dec 2026 22:29:20 +0800 (CST)
Message-ID: <3dd8fc80c3eec084a15ffe9240784fa132da0095.camel@iscas.ac.cn>
Subject: Re: [PATCH] perf symbols: skip local label names in RISC-V binaries
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo	 <acme@kernel.org>, Namhyung Kim
 <namhyung@kernel.org>, Mark Rutland	 <mark.rutland@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>,  Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>,  James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Date: Fri, 11 Dec 2026 22:29:19 +0800
In-Reply-To: <20261211-perf-rv-ignore-local-label-name-v1-1-f41cabe3c33b@iscas.ac.cn>
References: <20261211-perf-rv-ignore-local-label-name-v1-1-f41cabe3c33b@iscas.ac.cn>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowAA3YPq_CBxrKW69Ag--.25693S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tFy7try7ZFy8Xr45Jr43ZFb_yoW8Ar45pr
	Z7Ca1fKr15AF1F9anFqr4UXrW7WrsxZrW8Cr1ay3yfCFnavF1qqrZFgFnxWr12qr18Z3WF
	yF1jgFyYgw1kAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07j8KsUUUUUU=
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_062935_460989_D177B389 
X-CRM114-Status: GOOD (  19.26  )
X-Spam-Score: -4.2 (----)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMTHkupTnmoQgMjE6NDQgKzA4MDDvvIxJY2Vub3d5IFpoZW5n5YaZ6YGT77ya
Cj4gS2VybmVsIG1vZHVsZXMgYXJlIHBhcnRpYWwgbGlua2VkIG9iamVjdCBmaWxlcywgc28gbWFu
eSBsb2NhbCBsYWJlbAo+IG5hbWVzIHN0YXJ0aW5nIHdpdGggIi5MIiBhcmUgcHJlc2VudCBpbiB0
aGVtLCBwb2ludGluZyB0byBhZGRyZXNzZXMKPiBjb3ZlcmVkIGJ5IG90aGVyIHN5bWJvbHMgKGUu
Zy4gcmVhbCBmdW5jdGlvbiBuYW1lcykuCj4gCj4gVGhpcyBmaXhlcyBrZXJuZWwtc3BhY2UgY2Fs
bGdyYXBocyB3aXRoIGEgR05VIGFkZHIybGluZSAod2hpY2ggd291bGQKPiBpZ25vcmUgbG9jYWwg
bGFiZWxzIGFuZCByZXBvcnQgdGhlIGNvcnJlY3QgZnVuY3Rpb24gbmFtZSkgd2hlbiBjb2RlIGlu
Cj4gbW9kdWxlcyBhcmUgaW52b2x2ZWQuCgpBaCBJIGludmVzdGlnYXRlZCB0aGlzIG9uIGEgb2xk
IGtlcm5lbCBicmFuY2gsIGFuZCBzb21ldGhpbmcgaW4gbWFzdGVyCnNlZW1zIHRvIGFscmVhZHkg
Zml4ZWQgdGhpcy4KClNvcnJ5IGZvciB0aGUgbm9pc2UsIGFsdGhvdWdoIGl0IG1pZ2h0IGJlIHdv
cnRoZnVsIHRvIG1lbnRpb24gdGhhdCBsb2NhbApsYWJlbHMgYXJlIGFsc28gYSBwcm9ibGVtIG9u
IFJJU0MtVi4KClRoYW5rcywKSWNlbm93eQoKPiAKPiBTaWduZWQtb2ZmLWJ5OiBJY2Vub3d5IFpo
ZW5nIDx6aGVuZ3hpbmdkYUBpc2Nhcy5hYy5jbj4KPiAtLS0KPiAgdG9vbHMvcGVyZi91dGlsL3N5
bWJvbC1lbGYuYyB8IDQgKysrLQo+ICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAx
IGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL3Rvb2xzL3BlcmYvdXRpbC9zeW1ib2wtZWxm
LmMgYi90b29scy9wZXJmL3V0aWwvc3ltYm9sLWVsZi5jCj4gaW5kZXggMWUyNzE2YzZhZjQ1Ny4u
ZTM0MDVkNTRlNjA4MSAxMDA2NDQKPiAtLS0gYS90b29scy9wZXJmL3V0aWwvc3ltYm9sLWVsZi5j
Cj4gKysrIGIvdG9vbHMvcGVyZi91dGlsL3N5bWJvbC1lbGYuYwo+IEBAIC0xNjUwLDEwICsxNjUw
LDEyIEBAIGRzb19fbG9hZF9zeW1faW50ZXJuYWwoc3RydWN0IGRzbyAqZHNvLCBzdHJ1Y3QgbWFw
ICptYXAsIHN0cnVjdCBzeW1zcmMgKnN5bXNfc3MsCj4gIAkJCQljb250aW51ZTsKPiAgCQl9Cj4g
IAo+IC0JCS8qIFJlamVjdCBSSVNDViBFTEYgIm1hcHBpbmcgc3ltYm9scyIgKi8KPiArCQkvKiBS
ZWplY3QgUklTQ1YgRUxGICJtYXBwaW5nIHN5bWJvbHMiIGFuZCBsb2NhbCBsYWJlbHMgKi8KPiAg
CQlpZiAoZWhkci5lX21hY2hpbmUgPT0gRU1fUklTQ1YpIHsKPiAgCQkJaWYgKGVsZl9uYW1lWzBd
ID09ICckJyAmJiBzdHJjaHIoImR4IiwgZWxmX25hbWVbMV0pKQo+ICAJCQkJY29udGludWU7Cj4g
KwkJCWlmIChlbGZfbmFtZVswXSA9PSAnLicgJiYgZWxmX25hbWVbMV0gPT0gJ0wnKQo+ICsJCQkJ
Y29udGludWU7Cj4gIAkJfQo+ICAKPiAgCQkvKiBSZWplY3Qga2VybmVsIG1hcHBpbmcgc3ltYm9s
cyBmb3Iga2VybmVsIERTT3Mgb25seSAqLwo+IAo+IC0tLQo+IGJhc2UtY29tbWl0OiAyOTJhYzli
NjkzZmEwY2NiNTQxYWJiNTRjNjBhODUwNzUwN2NlMzY0Cj4gY2hhbmdlLWlkOiAyMDI2MTIxMS1w
ZXJmLXJ2LWlnbm9yZS1sb2NhbC1sYWJlbC1uYW1lLThjOWQyYjI1NWYwMQo+IAo+IEJlc3QgcmVn
YXJkcywKPiAtLSAgCj4gSWNlbm93eSBaaGVuZyA8emhlbmd4aW5nZGFAaXNjYXMuYWMuY24+CgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
