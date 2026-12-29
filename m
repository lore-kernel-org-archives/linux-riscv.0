Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45DC606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 05:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VYqhs1qi;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IvLv9qem
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7pac6/+MWmULDOiA0DMO9l3UKisHJjCyBUI6AtdH6Sw=; b=VYqhs1qib9a7y+shm5SGgx2HMH
	SB4XQmDLLSkd+tilJLxww2E+FcmNZ9JSvcfc49NU3e8ri+IVDdMixSJbeY/Eg8fQAhW298vkzSFJG
	v2pb5pVT5cPru7B8UPs/Zf93q/qNy9+hhFfljiK1mZFrbbAz+PGyt5aOVsDYFTIorp8pVi3MI2w5K
	J1JvC8mUFTMv60ac8X4QA8irNkiqdveEtYA0p7iproBZZ4y1E60epN6naukW9PcJlVRUfoEbFJuIG
	JJe9jzRWD2Pw8ouEshrtJH4oToI6QkpKr/4udf46eYS2yvfR6MulMaqZlqCrW5OZPfu6ciV1qoyuB
	iYFNf/XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPsj-00000003RVk-12D2;
	Tue, 29 Dec 2026 05:36:21 +0000
Received: from out-51.mta1.migadu.com ([2001:41d0:203:375::33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPsg-00000003RV5-05VM
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 05:36:19 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=qN5H1+7oYSlGRinppP0sf32TgDaacyKAom9/IJZMheM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798522565; v=1; x=1799127365;
 b=IvLv9qemcjKBPb1bzfGTbnXHaA7Rc4YiUO4yuS3qKjN0HHBr4khSnnGodxBpJ4Qw+w0BRX7U
 R8XifKbUV31p41mrRfN+3MHTqGwHmpc/WMBKEZK/k9mmy2OdsC96p1daPO294Ls+F5BU/iiMOjM
 25gL72amrPiDZuD5PEvTRFlk=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 8dad0ecc09c42636;
	Tue, 29 Dec 2026 05:36:04 +0000
X-Mizu-Trace-ID: 8dad0ecc09c42636
X-Migadu-Flow: FLOW_OUT
Message-ID: <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev>
Date: Tue, 29 Dec 2026 13:35:57 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] riscv: errata: use the T-Head cache operations on the
 SF21H8898
To: =?UTF-8?Q?Mateusz_Trzesi=C5=84ski?= <matjss3346@gmail.com>,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu
Cc: conor@kernel.org, rabenda.cn@gmail.com, alex@ghiti.fr, guoren@kernel.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261229035237.69657-1-matjss3346@gmail.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261229035237.69657-1-matjss3346@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_213618_267683_A1E0B7A1 
X-CRM114-Status: GOOD (  19.44  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpPbiAyMDI2LzEyLzI5IDExOjUyLCBNYXRldXN6IFRyemVzacWEc2tpIHdyb3RlOgo+IFRo
ZSBULUhlYWQgQzkwOCBjb3JlcyBvZiB0aGUgU2lmbG93ZXIgU0YyMUg4ODk4IGltcGxlbWVudCBa
aWNib20sIHNvIHRoZQo+IGtlcm5lbCB1c2VzIGNiby5jbGVhbiBhbmQgZnJpZW5kcyBmb3IgZGV2
aWNlcyB0aGF0IGRvIG5vdCBzbm9vcCB0aGUKPiBjYWNoZXMuIEJ1dCB0aGVyZSB0aGUgZGF0YSBv
ZiBhIGNsZWFuIGNhbiBzdGlsbCBiZSBvbiBpdHMgd2F5IHRvIHRoZQo+IG1lbW9yeSBhZnRlciBh
IGZlbmNlLCBhbmQgZXZlbiBhZnRlciB0aGUgd3JpdGUgdG8gYSBkZXZpY2UgcmVnaXN0ZXIgdGhh
dAo+IGZvbGxvd3MgaXQuIFRoZSBkZXZpY2UgdGhlbiByZWFkcyB3aGF0IHdhcyBpbiB0aGUgbWVt
b3J5IGJlZm9yZS4KPgo+IEFib3V0IG9uZSBvZiAxMjAsMDAwIHBhY2tldHMgc2VudCBieSBhbGwg
Zm91ciBjb3JlcyBhdCBvbmNlIGxlZnQgdGhlCj4gRXRoZXJuZXQgcG9ydCB3aXRoIHBhcnRzIG9m
IG9sZGVyIHBhY2tldHMuIEluIGZsb29kcyBvZiAyMDAtYnl0ZSBVRFAKPiBwYWNrZXRzOgo+Cj4g
ICAgd2l0aG91dCB0aGUgcGF0Y2ggICAgICAgICAgICAgICAgICAgNTcgYmFkIHBhY2tldHMgb2Yg
Ni45IG1pbGxpb24KPiAgICB0aC5zeW5jLnMgYmVmb3JlIHRoZSBkZXNjcmlwdG9yICAgICAgMCBv
ZiA3LjAgbWlsbGlvbgo+ICAgIHdpdGggdGhlIHBhdGNoICAgICAgICAgICAgICAgICAgICAgICAw
IG9mIDkuMiBtaWxsaW9uCj4KPiBBbiBlYXJsaWVyIHRlc3Qgd2l0aCBJUHNlYyB0cmFmZmljIHNo
b3dlZCB0aGF0IGRtYV93bWIoKSBvciBtYigpIGluIHRoYXQKPiBwbGFjZSBkbyBub3QgaGVscC4K
Pgo+IFRoZSBjYWNoZSBvcGVyYXRpb25zIGZvciB0aGUgb2xkZXIgVC1IZWFkIGNvcmVzIGVuZCB3
aXRoIHRoLnN5bmMucy4gVGhlCj4gQzkwOCBoYXMgdGhlIHNhbWUgaW5zdHJ1Y3Rpb25zLCBzbyB1
c2UgdGhlc2Ugb3BlcmF0aW9ucyB0aGVyZSB0b28uIFRoZXkKPiB0YWtlIHByZWNlZGVuY2Ugb3Zl
ciB0aGUgWmljYm9tIG9uZXMgaW4gdGhlIGtlcm5lbC4gQWxzbyBoaWRlIFppY2JvbQo+IGZyb20g
dXNlciBzcGFjZSBhbmQgS1ZNIGd1ZXN0cyBvbiB0aGUgY29yZXMgdGhhdCBuZWVkIHRoZXNlIG9w
ZXJhdGlvbnMsCj4gc2luY2UgdGhleSB3b3VsZCB1c2UgdGhlIHNhbWUgaW5zdHJ1Y3Rpb25zIHdp
dGhvdXQgdGguc3luYy5zLiBUaGlzIGhhcwo+IHRvIGJlIGtub3duIGJlZm9yZSB0aGUgSVNBIGV4
dGVuc2lvbnMgYXJlIHJlYWQsIHNvIHRoZSBlcnJhdHVtIG5vdyBuZWVkcwo+IHRoZSBlYXJseSBi
b290IGFsdGVybmF0aXZlcy4KPgo+IEhhbiBHYW8gcmFuIHRoZSBzYW1lIHRlc3Qgb24gdGhlIEM5
MDggY29yZXMgb2YgYSBaaGloZSBBMjEwIChtaW1waWQKPiAweDEwMGQwMDApLCB3aXRob3V0IGEg
YmFkIHBhY2tldCBpbiAxNzkgbWlsbGlvbi4gVGhlIFNGMjFIODg5OCBoYXMgYW4KPiBlYXJseSBy
ZXZpc2lvbiBvZiB0aGUgQzkwOCAoQzkwOFIwUzIpLiBTbyBvbmx5IGRvIHRoaXMgZm9yIHRoZSBt
aW1waWQgb2YKPiB0aGUgU0YyMUg4ODk4Lgo+Cj4gU3VnZ2VzdGVkLWJ5OiBRaW5nZmFuZyBEZW5n
IDxxaW5nZmFuZy5kZW5nQGxpbnV4LmRldj4KPiBTaWduZWQtb2ZmLWJ5OiBNYXRldXN6IFRyemVz
acWEc2tpIDxtYXRqc3MzMzQ2QGdtYWlsLmNvbT4KPiAtLS0KPiBBbiBBSSBhc3Npc3RhbnQgKENs
YXVkZSkgaGVscGVkIHRvIGZpbmQgdGhlIGJ1Zywgd3JpdGUgdGhlIHBhdGNoIGFuZAo+IHRlc3Qg
aXQuCj4KPiB2NDoKPiAtIGhpZGUgWmljYm9tIGZyb20gdXNlciBzcGFjZSBhbmQgS1ZNIGd1ZXN0
cyBvbiB0aGUgY29yZXMgdGhhdCB1c2UgdGhlCj4gICAgVC1IZWFkIGNhY2hlIG9wZXJhdGlvbnMs
IGFzIGFza2VkIGJ5IENvbm9yIERvb2xleS4KCkM5MDggZG9lcyBub3QgaGF2ZSB0aGUgSCBleHRl
bnNpb24gcmVxdWlyZWQgYnkgS1ZNLCBzbyBpcyB0aGlzIG5lY2Vzc2FyeT8KCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5n
IGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
