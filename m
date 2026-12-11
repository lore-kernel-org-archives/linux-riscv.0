Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D959606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xffGK+3H;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VoZEdO3F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PsRo+mabOfo6+MS3gAbZfJRy6RGFl1jx1C39mGtATYQ=; b=xffGK+3HepSxET+1D+GcNLv4sg
	cEUpGKfVrc6DoZBnHmK0PRIF1N3BgPeUSe7wOabY87sUqWXOYdd6EWnI08gTSi/zIQXKz9YsvShsf
	6jq+e45QZBR0/bgWfjvswk2bBFCz3V5gvIcV4VPHQyg+wYfe8Kv7cz3qCv+avte9gvnbAPfMzhoNY
	RWG3YnLY9wH1NPjqNUVBBjTacsuQZNTBJTAY+r2rQlNw7nWEzWSEn6mbnFDDopAUZKOUD/kdlG+97
	wZWgZn+sjQBuOb9hvjMpqEAY99pDqs+7zIxyr5Lkq9ZNlM9WfDrlXrmfTRhLqPgf48LOeI0xUkZxv
	Pbekh31A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwk-0000000HWa2-2xfR;
	Fri, 11 Dec 2026 07:21:38 +0000
Received: from out-172.mta0.migadu.com ([2001:41d0:1004:224b::ac] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwg-0000000HWWf-2v5O
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 07:21:37 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=E7GfxTJgcye98zKklsO2jmOWd8Yf5oKCm4U3MPLf8i4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796973692; v=1; x=1797578492;
 b=VoZEdO3FjGAxVyQXS+eYxhajjk7k8NFrh3vlRR4lVLKTRmG2l9GQneGXBO0A7n54whNWqYai
 pP+0YhL8xOopUo2Zc7V28dyggaEv4g9yXty1u29UHeg7MwRAauyZuV9j01gLHTC/Py7nwktRhh3
 +e7mBNVeGvHt2RVG6Xra2Np4=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id ff050886e6aeaf9b;
	Fri, 11 Dec 2026 07:21:32 +0000
X-Mizu-Trace-ID: ff050886e6aeaf9b
X-Migadu-Flow: FLOW_OUT
Message-ID: <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
Date: Thu, 10 Dec 2026 23:21:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: yunhui cui <cuiyunhui@bytedance.com>,
 Yicong Yang <yang.yicong@picoheart.com>
Cc: anup@brainfault.org, will@kernel.org, mark.rutland@arm.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 thecharlesjenkins@gmail.com, linux-riscv@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
 <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
 <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232134_891493_3CD32DD7 
X-CRM114-Status: GOOD (  14.81  )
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

Ck9uIDEyLzEwLzI2IDc6NDYgUE0sIHl1bmh1aSBjdWkgd3JvdGU6Cj4gSGkgWWljb25nLAo+Cj4g
T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgNDo0NOKAr1BNIFlpY29uZyBZYW5nIDx5YW5nLnlpY29u
Z0BwaWNvaGVhcnQuY29tPiB3cm90ZToKPj4gT24gMjAyNi8xMi8xMCAxMzo1MCwgWXVuaHVpIEN1
aSB3cm90ZToKPj4+IEFmdGVyIHVuYmluZGluZyB0aGUgcmlzY3YtcG11LXNiaSBkcml2ZXIgYW5k
IGF0dGVtcHRpbmcgdG8gYmluZCBpdCBhZ2Fpbgo+Pj4gdGhyb3VnaCBzeXNmcywgYSBzdWJzZXF1
ZW50IHBlcmZfZXZlbnRfb3BlbigpIGRlcmVmZXJlbmNlcyBOVUxMIGluCj4+PiBwbXVfc2JpX2N0
cl9nZXRfd2lkdGgoKS4KPj4+Cj4+PiBUaGUgYnVpbHQtaW4gZHJpdmVyIGluaXRpYWxpemVzIGEg
c2luZ2xlIFBNVSBhdCBib290IGFuZCBoYXMgbm8gcmVtb3ZlCj4+PiBjYWxsYmFjay4gVW5iaW5k
aW5nIHRoZXJlZm9yZSBsZWF2ZXMgdGhlIG9yaWdpbmFsIFBNVSByZWdpc3RlcmVkLgo+Pj4gUmVi
aW5kaW5nIGZhaWxzIHdpdGggLUVFWElTVCwgYW5kIHRoZSBwcm9iZSBmYWlsdXJlIHBhdGggZnJl
ZXMgYW5kIGNsZWFycwo+Pj4gdGhlIGdsb2JhbCBwbXVfY3RyX2xpc3Qgc3RpbGwgdXNlZCBieSB0
aGUgb3JpZ2luYWwgUE1VLgo+Pj4KPj4+IENQVSBQTVUgZHJpdmVycyBnZW5lcmFsbHkgZG8gbm90
IG5lZWQgbWFudWFsIGJpbmRpbmcgb3IgdW5iaW5kaW5nLiBTZXQKPj4+IHN1cHByZXNzX2JpbmRf
YXR0cnMgdG8gZGlzYWJsZSB0aGVzZSBzeXNmcyBpbnRlcmZhY2VzLgo+Pj4KPj4+IEZpeGVzOiBl
OTk5MTQzNDU5NmYgKCJSSVNDLVY6IEFkZCBwZXJmIHBsYXRmb3JtIGRyaXZlciBiYXNlZCBvbiBT
QkkgUE1VIGV4dGVuc2lvbiIpCj4+PiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+Pj4gU2ln
bmVkLW9mZi1ieTogWXVuaHVpIEN1aSA8Y3VpeXVuaHVpQGJ5dGVkYW5jZS5jb20+Cj4+PiAtLS0K
Pj4+ICAgZHJpdmVycy9wZXJmL3Jpc2N2X3BtdV9zYmkuYyB8IDEgKwo+Pj4gICAxIGZpbGUgY2hh
bmdlZCwgMSBpbnNlcnRpb24oKykKPj4+Cj4+PiAtLS0gYS9kcml2ZXJzL3BlcmYvcmlzY3ZfcG11
X3NiaS5jCj4+PiArKysgYi9kcml2ZXJzL3BlcmYvcmlzY3ZfcG11X3NiaS5jCj4+PiBAQCAtMTU4
Nyw2ICsxNTg3LDcgQEAKPj4+ICAgICAgICAucHJvYmUgICAgICAgICAgPSBwbXVfc2JpX2Rldmlj
ZV9wcm9iZSwKPj4+ICAgICAgICAuZHJpdmVyICAgICAgICAgPSB7Cj4+PiAgICAgICAgICAgICAg
ICAubmFtZSAgID0gUklTQ1ZfUE1VX1NCSV9QREVWX05BTUUsCj4+PiArICAgICAgICAgICAgIC5z
dXBwcmVzc19iaW5kX2F0dHJzID0gdHJ1ZSwKPj4gcmVhc29uIGZvciBub3QgZml4aW5nIHRoZSBs
ZWdhY3kgZHJpdmVyIGFzIHdlbGw/IHRoZQo+PiBpc3N1ZSBhbHNvIGV4aXN0cyB0aGVyZS4KPiBJ
biBteSBvcGluaW9uLCB0aGUgbGVnYWN5IGRyaXZlciBtYXkgYmUgY2xlYW5lZCB1cCBzZXBhcmF0
ZWx5IGxhdGVyLgoKSSB0aGluayBpdCdzIHRpbWUgdG8gcmVtb3ZlIHRoZSBsZWdhY3kgZHJpdmVy
IGFsdG9nZXRoZXIuIEl0IHdhcyBhZGRlZCAKYmVjYXVzZSB0aGVyZQp3ZXJlIG5vdCBtYW55IHBs
YXRmb3JtcyBzdXBwb3J0aW5nIGhwbWNvdW50ZXIgYXQgdGhhdCB0aW1lLgoKSSB0aGluayB0aGVy
ZSBhcmUgZW5vdWdoIGJvYXJkcyBhdmFpbGFibGUgbm93LWEtZGF5cyBpbiBSSVNDLVYgdGhhdCBJ
IApkb3VidCBpZiBsZWdhY3kKZHJpdmVyIGdldHMgdXNlZCBhdCBhbGwuIEkgYW0gYWxsIGZvciBk
ZWxldGluZyBpdCBjb21wbGV0ZWx5LgoKSSB3aWxsIHRha2UgYSBzdGFiIGF0IGl0IG9uY2UgdGhl
IGNvdW50ZXIgZGVsZWdhdGlvbiBzZXJpZXMgaXMgbWVyZ2VkIGluIAo3LjUgdW5sZXNzIHNvbWVv
bmUKb2JqZWN0cyB0byBpdC4KCj4gVGhhbmtzLAo+IFl1bmh1aQo+Cj4+IHRoYW5rcy4KCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1h
aWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
