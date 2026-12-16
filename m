Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105C2606A322
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 08:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P0gsciqE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aJhbLCxo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yghHcvhuuIq4/vNU6WDS+xteFYlFmru2v/hFNM3Tfs8=; b=P0gsciqE5TKdZidR93JXRR6TCl
	bFrwS27Pg0kok8cCWnjKPv4ymgl/l82OH3LeOUtOUBNqYX0Fzl+2I8SHqZgdstjw6QAmzmzKlM1dn
	0tsUBp2F7wYxfHpRN7WlBrH11QIgLj0me4Z2TEk+x9MwdTBmFg8YA/4wgZBwgAyZu3RNltNLAOakT
	HkogIQI1c3cRcbFs2coCpIWzPjpJPK+Y0Qj6Up8fnorNWhV7FiHYfFQQYP4DdZ3Y02qPlbWMv5HbX
	Sa8iZjoNyqokInLGXHNaGeeNNs+vxi7G1px762vlTZnFCnpxTniMMw3oD5wQdN5/q/siWnfjKYbzf
	vD48GgrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkW2-0000000CyG6-0QX9;
	Wed, 16 Dec 2026 08:37:38 +0000
Received: from out-242.mta1.migadu.com ([2001:41d0:203:375::f2] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkVy-0000000CyFK-0eUW
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 08:37:36 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=XYIeME+Yw0o0kbLCyjAfAUB9tNBFzG5GWNqcATYWTtA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797410251; v=1; x=1798015051;
 b=aJhbLCxoCKUiKBZlX3URuSjRdLbXgMUsnm+fXkuwSLEoXXFw8lAAfuaOIsiF1eMidg2Gi9Hd
 sKU89lht2uMMO/VlG1VyAcM9CxuOMjb80L3b3mrQFyE/HjYHVcI9fAt609YzSWbnBCsxhFRL+Wi
 Fq4RaNBHjvS1Gew9wMxkyCpI=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 85fbae40607bdecd;
	Wed, 16 Dec 2026 08:37:31 +0000
X-Mizu-Trace-ID: 85fbae40607bdecd
X-Migadu-Flow: FLOW_OUT
Message-ID: <69a037b4-95ac-40fa-8f63-1f9e6b2b82ba@linux.dev>
Date: Wed, 16 Dec 2026 00:37:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: yunhui cui <cuiyunhui@bytedance.com>, Paul Walmsley <pjw@kernel.org>
Cc: patchwork-bot+linux-riscv@kernel.org, linux-riscv@lists.infradead.org,
 will@kernel.org, acme@kernel.org, anup@brainfault.org, irogers@google.com,
 robh@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
 <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
 <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
 <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_003734_757310_2D7FE23D 
X-CRM114-Status: GOOD (  19.82  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzE0LzI2IDU6MzIgQU0sIHl1bmh1aSBjdWkgd3JvdGU6Cj4gSGkgQXRpc2gsCj4KPiBP
biBNb24sIERlYyAxNCwgMjAyNiBhdCA1OjI04oCvUE0gQXRpc2ggUGF0cmEgPGF0aXNoLnBhdHJh
QGxpbnV4LmRldj4gd3JvdGU6Cj4+Cj4+IE9uIDEyLzExLzI2IDc6NDAgUE0sIFBhdWwgV2FsbXNs
ZXkgd3JvdGU6Cj4+PiBIaSBBdGlzaCwKPj4+Cj4+PiBPbiBGcmksIDExIERlYyAyMDI2LCBBdGlz
aCBQYXRyYSB3cm90ZToKPj4+Cj4+Pj4gSGkgUGF1bCwKPj4+PiBJIGhhdmUgc2VudCBhIHYxMCBi
YXNlZCBvbiByaXNjdi9mb3ItbmV4dCB0aGF0IHlvdSBjYW4gYXBwbHkgZGlyZWN0bHkgYWZ0ZXIK
Pj4+PiBkcm9wcGluZyB0aGUgZXhpc3RpbmcgcGF0Y2hlcy4KPj4+PiBJZiBpdCBpcyB0b28gbXVj
aCBoYXNzbGUsIHBsZWFzZSBsZXQgbWUga25vdy4gSSBjYW4gc2VuZCB0aGUgZml4IGNvbW1pdHMg
Zm9yCj4+Pj4gYXBwcm9wcmlhdGUgb3JpZ2luYWwgY29tbWl0cyB0aGF0Cj4+Pj4geW91IGNhbiBz
cXVhc2ggYXMgd2VsbC4gUGxlYXNlIGxldCBtZSBrbm93IHdoYXRldmVyIHlvdSBwcmVmZXIuCj4+
Pj4KPj4+PiBUaGFua3MgZm9yIHJlYmFzZSBhbmQgcXVldWluZyB0aGUgcGF0Y2hlcyEKPj4+IFRo
YW5rIHlvdSBmb3IgdXBkYXRpbmcgdGhlIHNlcmllcyBzbyBxdWlja2x5LiAgSSB3ZW50IGFoZWFk
IGFuZCByZXBsYWNlZAo+Pj4gdGhlIHJlYmFzZWQgdjkgd2l0aCB5b3VyIHYxMCBpbiByaXNjdi9m
b3ItbmV4dC4KPj4+Cj4+IFRoYW5rcy4gU2FzaGlrbyBmb3VuZCBjb3VwbGUgb2YgbWlub3IgcmVn
cmVzc2lvbiBhZ2FpbnN0IG1haW5saW5lIHRoaXMgdGltZQo+PiBkdWUgdG8gcHJldmlvdXMgcmVi
YXNlIGVycm9ycy4gSSB3aWxsIHNlbmQgYSBzZXBhcmF0ZSBmaXggZm9yIHRoYXQuIElmCj4+IHlv
dSBjYW4gc3F1YXNoCj4+IGl0LCB0aGF0IHdvdWxkIGJlIGdyZWF0Lgo+Pgo+PiBUaGUgb3RoZXIg
c2FzaGlrbyByZXZpZXcgY29tbWVudC9wcm9wb3NlZCBmaXhlcyBhcmUgbmV3IGNvcm5lciBjYXNl
IGJ1Z3MKPj4gdGhhdCBJIHdpbGwKPj4gc2VuZCBhIHNlcGFyYXRlIHNlcmllcyB0aGF0IGNhbiBi
ZSBtZXJnZWQgbGF0ZXIuCj4+Cj4gVGhhbmtzIGZvciB0aGUgdXBkYXRlIGFuZCBmb3Igd29ya2lu
ZyBvbiB0aGUgZml4ZXMuCj4KPiBTYXNoaWtvIHJldmlldzoKPiBodHRwczovL3Nhc2hpa28uZGV2
LyMvcGF0Y2hzZXQvMjAyNjEyMTEtY291bnRlcl9kZWxlZ2F0aW9uLXYxMC0wLWYxY2YzZWJhODNh
YiU0MG1ldGEuY29tCj4KPiBTb21lIG9mIHRoZXNlIGFyZSByZWFsIGZ1bmN0aW9uYWwgaXNzdWVz
LCBpbmNsdWRpbmc6Cj4KPiAtIFBhdGNoZXMgNi8xMCBhbmQgOC8xMDogd2l0aCBwZXJmX3VzZXJf
YWNjZXNzPTIsIGEgY3ljbGVzIGV2ZW50IGNhbiBiZQo+IGFzc2lnbmVkIHRvIGhwbWNvdW50ZXIz
IGFuZCBhZHZlcnRpc2VkIGFzIHJlYWRhYmxlIGZyb20gdXNlcnNwYWNlLAo+IGJ1dCByZWFkaW5n
IGl0IGNhdXNlcyBTSUdJTEwuClllcy4gSSBhbSB3b3JraW5nIG9uIGFsbCB0aGUgZnVuY3Rpb25h
bCBmaXhlcyBhbmQgd2lsbCB0cnkgdG8gc2VuZCBpdCAKdG9tb3Jyb3cuCgo+IC4uLgo+Cj4gUGVy
c29uYWxseSwgSSdkIHN1Z2dlc3Qgc2VuZGluZyBhIHYxMSBpbmNvcnBvcmF0aW5nIHRoZSBmdW5j
dGlvbmFsCj4gZml4ZXMgYWxvbmcgd2l0aCB0aGUgcmViYXNlIGNvcnJlY3Rpb25zLCBzbyB0aGUg
Y29tcGxldGUgc2VyaWVzIGNhbgo+IGJlIHJldmlld2VkIGFuZCB0ZXN0ZWQgdG9nZXRoZXIgYmVm
b3JlIGl0IGlzIHNlbnQgdXBzdHJlYW0uCgpJTU8sIHRoZXNlIGFyZSBqdXN0IGZpeGVzIGFuZCBj
YW4gZ28gaW4gc2VwYXJhdGVseS4gU29tZSBvZiB0aGVtIGV4aXN0IAptYWlubGluZSB3aGlsZSBz
b21lIHByZXNlbnQgaW4gdjEwLgpJIGNvdWxkIGdyb3VwIHRvZ2V0aGVyIHRoZSBmaXhlcyBiYXNl
ZCBvbiB2YXJpb3VzIGVzb3RlcmljIHVzZSBjYXNlcyAKU2FzaGlrbyBjb21lcyB1cApzbyB0aGF0
IGl0IHdvdWxkIGJlIGVhc2llciB0byByZXZpZXcgYW5kIHdlIGNhbiBsYW5kIGV2ZXJ5dGhpbmcg
YmVmb3JlIAo3LjUgcmVsZWFzZS4KSWYgc3F1YXNoZWQgaW50byB0aGUgdjExLCBpdCB3b3VsZCBi
ZSBqdXN0IGxvc3QgaW4gdGhlIGJpZyBzZXJpZXMuCgpCdXQgSSB3b3VsZCBnbyB3aXRoIHdoYXRl
dmVyIFBhdWwgcHJlZmVycyBhcyBJIHN1Z2dlc3RlZCBpbiB0aGUgb3RoZXIgCnRocmVhZC4KCj4g
VGhhbmtzLAo+IFl1bmh1aQo+Cj4KPj4+IC0gUGF1bAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJp
c2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yaXNjdgo=
