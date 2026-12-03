Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC1B606A32F
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 09:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m+yintCu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IRjGMd2+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:Cc:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mUi9Kmg7R0fWDVF/8xmuuqt6OMiE2p3alcFcuQ9/7JM=; b=m+yintCuhUzG+TSjJtUeRF9WY/
	v+cWjBEi0o84UF8bvgCGXQwjc9uA3mOEbPmEl2+bh2TQOKdXiaz5i3pUr+GFKE5byhx1ZHDwFBuIx
	Bx428tYXr5REjPsmm+ZRPE96jKnnCV+JhRqurGhQMuFFxLn1nQoKX6DIxcxjtXehqgaslvCVTp+mB
	52B0MtblhSXgd0wew2q9RWv4qTiqEobB8+kdPxUMs6N9pGtIZ8vhRRYPjcv+j8jhhcFqG0Trb7Ala
	pq+nSDyFRSKIbtNUvNWW0W90qkLtL8jGKXh4dY4mNiN9Hg840rcoEKDvwAV7B/gN1yX9QZNRMaoCn
	Ey8IAAhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Zc-0000000E5QA-3qX5;
	Thu, 03 Dec 2026 09:57:56 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3ZU-0000000E5H5-1wxH
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 09:57:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=SbH6CFCXPz2dfBq5VsK6nItdaI4UsgqxcuA4nUSA/eg=;
	b=IRjGMd2+ScBFFgIT6Mi0zwj0nV5PlmrmATg3h/Vlm/KE7ajQci8f+spJjo+cuj
	fFPuBgritivV+nvj7Jy8CizoKpPYREic3RQ6QCad+xBbnYQwIpUUTmYFoYkwnjVc
	ijPGP+dyrMnmqKA9HFZZsB5wJVy+09DkWdtjynERjOjl0=
Message-ID: <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
Date: Thu, 3 Dec 2026 17:56:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] riscv: mm: Disable GCOV instrumentation in
 set_satp_mode()
To: "Palmer Dabbelt\"" <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>
References: <20261119050049.174124-1-evers_chen@163.com>
 <390148175bd6ad32b78b63ecf0f93b1325bd3f3e.97e6a8d6.b10d.4af0.9cd4.cd65446467db@feishu.cn>
Content-Language: en-US
Cc: "Xionggui Chen\"" <chenxionggui@lanxincomputing.com>,
 Paul Walmsley <pjw@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Jisheng Zhang
 <jszhang@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>,
 Vivian Wang <wangruikang@iscas.ac.cn>, Muchun Song <muchun.song@linux.dev>,
 "Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.dev>, Nam Cao <namcao@linutronix.de>,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 evers_chen@163.com
From: cxg <evers_chen@163.com>
In-Reply-To: <390148175bd6ad32b78b63ecf0f93b1325bd3f3e.97e6a8d6.b10d.4af0.9cd4.cd65446467db@feishu.cn>
X-CM-TRANSID: _____wD3n7TJPBFrVl4+Lw--.10518S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrWfurW3Kr18Gw45Zw1rCrg_yoW8Zw4xpF
	W0kan5KayDXrykKFn7CryUWrW7A3Z5Kry3GrWUta4kCw4qkFyfKaya9w1Yva4DZrW8Wa48
	WayYgry3uFWDAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRiiSkUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC6wpgamsRPMrOywAA3i
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_015750_519225_FE6102CE 
X-CRM114-Status: GOOD (  19.16  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpHZW50bGUgcGluZyBvbiB0aGlzIHBhdGNoLgoKQW55IGZlZWRiYWNrIHdvdWxkIGJlIGFw
cHJlY2lhdGVkLgoKVGhhbmtzLApYaW9uZ2d1aQoKCj4gRnJvbTogWGlvbmdndWkgQ2hlbiA8Y2hl
bnhpb25nZ3VpQGxhbnhpbmNvbXB1dGluZy5jb20+Cj4KPiBXaGVuIENPTkZJR19HQ09WX1BST0ZJ
TEVfQUxMIGlzIGVuYWJsZWQsIEdDQyBpbnN0cnVtZW50cwo+IHNldF9zYXRwX21vZGUoKSB3aXRo
IEdDT1YgY291bnRlciB1cGRhdGVzLgo+Cj4gVGhlIGZ1bmN0aW9uIHRlbXBvcmFyaWx5IGVuYWJs
ZXMgYW4gaWRlbnRpdHkgbWFwcGluZyB0byBwcm9iZQo+IHN1cHBvcnRlZCBTQVRQIG1vZGVzLiBH
Q09WIGluc3RydW1lbnRhdGlvbiBtYXkgYWNjZXNzIGNvdW50ZXJzCj4gb3V0c2lkZSB0aGlzIHRl
bXBvcmFyeSBtYXBwaW5nIHdoaWxlIFNBVFAgaXMgZW5hYmxlZCwgY2F1c2luZwo+IGEgU3RvcmUv
QU1PIHBhZ2UgZmF1bHQgZHVyaW5nIGVhcmx5IGJvb3QuCj4KPiBPbiBRRU1VIHZpcnQgd2l0aCBM
aW51eCA3LjQuMC1yYzEsIHRoZSBmYXVsdCBvY2N1cnMgaW1tZWRpYXRlbHkKPiBhZnRlciB3cml0
aW5nIHNhdHAuIFRoZSBmYXVsdGluZyBpbnN0cnVjdGlvbiBpcyBhbiBhbW9hZGQuZAo+IHVwZGF0
aW5nIGEgR0NPViBjb3VudGVyIGluIHNldF9zYXRwX21vZGUoKS4KPgo+IE1hcmsgc2V0X3NhdHBf
bW9kZSgpIHdpdGggX19ub19wcm9maWxlIHRvIHByZXZlbnQgR0NPViBjb3VudGVyCj4gYWNjZXNz
ZXMgZHVyaW5nIFNBVFAgcHJvYmluZywgd2hpbGUgcHJlc2VydmluZyBHQ09WIGNvdmVyYWdlCj4g
Zm9yIHRoZSBvdGhlciBmdW5jdGlvbnMgaW4gaW5pdC5jLgo+Cj4gV2l0aG91dCB0aGlzIGNoYW5n
ZSwgUUVNVSBmYWlscyBkdXJpbmcgZWFybHkgYm9vdC4gV2l0aCB0aGlzCj4gY2hhbmdlLCB0aGUg
a2VybmVsIHJlYWNoZXMgcm9vdCBmaWxlc3lzdGVtIG1vdW50aW5nLgo+Cj4gVGhlIGZpeCB3YXMg
YWxzbyB2ZXJpZmllZCBvbiBSSVNDLVYgaGFyZHdhcmUgd2l0aCBMaW51eCA3LjIuMC4KPgo+IFNp
Z25lZC1vZmYtYnk6IFhpb25nZ3VpIENoZW4gPGNoZW54aW9uZ2d1aUBsYW54aW5jb21wdXRpbmcu
Y29tPgo+IC0tLQo+IMKgYXJjaC9yaXNjdi9tbS9pbml0LmMgfCA1ICsrKystCj4gwqAxIGZpbGUg
Y2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEv
YXJjaC9yaXNjdi9tbS9pbml0LmMgYi9hcmNoL3Jpc2N2L21tL2luaXQuYwo+IGluZGV4IDA3MGVl
NjllYWJiMy4uZjFjNzc4YTgyMTU3IDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlzY3YvbW0vaW5pdC5j
Cj4gKysrIGIvYXJjaC9yaXNjdi9tbS9pbml0LmMKPiBAQCAtODMzLDggKzgzMywxMSBAQCBzdGF0
aWMgYm9vbCBfX2luaXQgaXNfdmFkZHJfdmFsaWQodW5zaWduZWQgbG9uZyB2YSkKPiDCoCAqIFRo
ZSBtYXhpbXVtIFNBVFAgbW9kZSBpcyBsaW1pdGVkIGJ5IGJvdGggdGhlIGNvbW1hbmQgbGluZSBh
bmQgdGhlIAo+ICJtbXUtdHlwZSIKPiDCoCAqIHByb3BlcnR5IGluIHRoZSBkZXZpY2UgdHJlZSwg
c2luY2Ugc29tZSBwbGF0Zm9ybXMgbWF5IGhhbmcgaWYgYW4gCj4gdW5zdXBwb3J0ZWQKPiDCoCAq
IFNBVFAgbW9kZSBpcyBhdHRlbXB0ZWQuCj4gKyAqCj4gKyAqIEdDT1YgaW5zdHJ1bWVudGF0aW9u
IG11c3QgYmUgZGlzYWJsZWQgYmVjYXVzZSB0aGUgdGVtcG9yYXJ5IGlkZW50aXR5Cj4gKyAqIG1h
cHBpbmcgZG9lcyBub3QgY292ZXIgR0NPViBjb3VudGVycyB3aGlsZSBwcm9iaW5nIFNBVFAgbW9k
ZXMuCj4gwqAgKi8KPiAtc3RhdGljIF9faW5pdCB2b2lkIHNldF9zYXRwX21vZGUodWludHB0cl90
IGR0Yl9wYSkKPiArc3RhdGljIF9faW5pdCBfX25vX3Byb2ZpbGUgdm9pZCBzZXRfc2F0cF9tb2Rl
KHVpbnRwdHJfdCBkdGJfcGEpCj4gwqB7Cj4gwqAgwqAgwqAgwqAgwqB1NjQgaWRlbnRpdHlfc2F0
cCwgaHdfc2F0cDsKPiDCoCDCoCDCoCDCoCDCoHVpbnRwdHJfdCBzZXRfc2F0cF9tb2RlX3BtZCA9
ICgodW5zaWduZWQgbG9uZylzZXRfc2F0cF9tb2RlKSAKPiAmIFBNRF9NQVNLOwo+IC0tIAo+IDIu
NTMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
