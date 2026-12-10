Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A056606A331
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 09:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nprk/mM3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YldeG6yR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rRkjfzq/UOQwB1Oig1vGnL9edW6dqBWhBuDJS4io4AM=; b=nprk/mM3CHMsIB9GlXAEBXBjNn
	Pz+wbjW7V09FgpVZWA4/4mnIBUEMQ3re/APVrR4DrJhu/SlNVMhmWvYWqaOboWaqmx5sJug2SUHNK
	lO4e9ZZVtnaSwqKInT/u7wwKYuRKoWLFLEfWpT4guPriMXhcCf7hiRSsfU3rNB//thD6Ai/PAEpII
	WlX+cetATEowFLMPEY41ews87k6ArUa78AksauO8KhCx4hnEUE90ojw6DCXez/4t6z/vPVNtbiw+G
	XeXRO4Cgy+uZrGzj8z/hbWyV0N9+/mjRsK+29fKFZ3FPCkG0A0KMrwesQySmc6MgzqMG0nv0qRdoX
	w7UrT9vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTm-0000000EMay-2ovT;
	Thu, 10 Dec 2026 09:30:22 +0000
Received: from out-174.mta1.migadu.com ([2001:41d0:203:375::ae] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTi-0000000EMZa-0Zoz
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 09:30:20 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=GQMQagUqwP3laZuw5/UgwKPrAguKjCUSj2cll6Ch+1Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796895015; v=1; x=1797499815;
 b=YldeG6yRnGX9pb0STh9EKGlUr7CWNzDRr2Uwrn3PWIJUgAnxpTj1rvSmrfvwzngvpGkqRCJj
 OWgViEzg+G0bXzk/1bkSgYWW+PH2F+ABSMBx4JjAp93OYQa4w/PRL23zE1nxaXktP4EY0WG1a9z
 U9bO/ZvlCAuGrI+R0bPZiAIk=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 3c701d27d8796d15;
	Thu, 10 Dec 2026 09:30:15 +0000
X-Mizu-Trace-ID: 3c701d27d8796d15
X-Migadu-Flow: FLOW_OUT
Message-ID: <7e287e7a-2aac-4afe-8259-cd124c1e316a@linux.dev>
Date: Thu, 10 Dec 2026 01:30:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: yunhui cui <cuiyunhui@bytedance.com>, patchwork-bot+linux-riscv@kernel.org
Cc: linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org,
 anup@brainfault.org, irogers@google.com, robh@kernel.org, pjw@kernel.org,
 mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_013018_346973_E5AE8B1F 
X-CRM114-Status: GOOD (  17.63  )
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzkvMjYgNDoyMCBBTSwgeXVuaHVpIGN1aSB3cm90ZToKPiBIaSBQYXVsLAo+Cj4gT24g
V2VkLCBEZWMgOSwgMjAyNiBhdCA0OjMw4oCvUE0gPHBhdGNod29yay1ib3QrbGludXgtcmlzY3ZA
a2VybmVsLm9yZz4gd3JvdGU6Cj4+IEhlbGxvOgo+Pgo+PiBUaGlzIHNlcmllcyB3YXMgYXBwbGll
ZCB0byByaXNjdi9saW51eC5naXQgKGZvci1uZXh0KQo+PiBieSBQYXVsIFdhbG1zbGV5IDxwandA
a2VybmVsLm9yZz46Cj4+Cj4+IE9uIEZyaSwgMDcgQXVnIDIwMjYgMDE6MDg6NTUgLTA3MDAgeW91
IHdyb3RlOgo+Pj4gVGhpcyBzZXJpZXMgYWRkcyB0aGUgY291bnRlciBkZWxlZ2F0aW9uIGV4dGVu
c2lvbiBzdXBwb3J0LiBJdCBpcyBiYXNlZCBvbgo+Pj4gdmVyeSBlYXJseSBQb0Mgd29yayBkb25l
IGJ5IEtldmluIFh1ZSBhbmQgbW9zdGx5IHJld3JpdHRlbiBhZnRlciB0aGF0Lgo+Pj4gVGhlIGNv
dW50ZXIgZGVsZWdhdGlvbiBJU0EgZXh0ZW5zaW9uKFNtY2RlbGVnL1NzY2NmZykgYWN0dWFsbHkg
ZGVwZW5kcwo+Pj4gb24gbXVsdGlwbGUgSVNBIGV4dGVuc2lvbnMuCj4+Pgo+Pj4gMS4gU1ttfHNd
Y3NyaW5kIDogVGhlIGluZGlyZWN0IENTUiBleHRlbnNpb25bMV0gd2hpY2ggZGVmaW5lcyBhZGRp
dGlvbmFsCj4+PiAgICAgNSAoW018U3xWU11JUkVHMi1bTXxTfFZTXUlSRUc2KSByZWdpc3RlciB0
byBhZGRyZXNzIHNpemUgbGltaXRhdGlvbiBvZgo+Pj4gICAgIFJJU0MtViBDU1IgYWRkcmVzcyBz
cGFjZS4KPj4+IDIuIFNtc3RhdGVlbjogVGhlIHN0YXRlZW4gYml0WzYwXSBjb250cm9scyB0aGUg
YWNjZXNzIHRvIHRoZSByZWdpc3RlcnMKPj4+ICAgICBpbmRpcmVjdGx5IHZpYSB0aGUgYWJvdmUg
aW5kaXJlY3QgcmVnaXN0ZXJzLgo+Pj4gMy4gU21jZGVsZWcvU3NjY2ZnOiBUaGUgY291bnRlciBk
ZWxlZ2F0aW9uIGV4dGVuc2lvbnNbMl0KPj4+Cj4+PiBbLi4uXQo+PiBIZXJlIGlzIHRoZSBzdW1t
YXJ5IHdpdGggbGlua3M6Cj4+ICAgIC0gW3Y5LDAxLzIwXSBSSVNDLVY6IHBlcmY6IGZpeCByZXNv
dXJjZSBjbGVhbnVwIG9uIGRyaXZlciBwcm9iZSBmYWlsdXJlCj4+ICAgICAgKG5vIG1hdGNoaW5n
IGNvbW1pdCkKPj4gICAgLSBbdjksMDIvMjBdIFJJU0MtVjogQWRkIFNtY3NyaW5kIGFuZCBTc2Nz
cmluZCBJU0EgZXh0ZW5zaW9uIENTUiBkZWZpbml0aW9ucwo+PiAgICAgIChubyBtYXRjaGluZyBj
b21taXQpCj4+ICAgIC0gW3Y5LDAzLzIwXSBSSVNDLVY6IEFkZCBTbWNzcmluZCBhbmQgU3Njc3Jp
bmQgSVNBIGV4dGVuc2lvbiBkZWZpbml0aW9uIGFuZCBwYXJzaW5nCj4+ICAgICAgKG5vIG1hdGNo
aW5nIGNvbW1pdCkKPj4gICAgLSBbdjksMDQvMjBdIGR0LWJpbmRpbmdzOiByaXNjdjogYWRkIFNt
Y3NyaW5kIGFuZCBTc2NzcmluZCBJU0EgZXh0ZW5zaW9uIGRlc2NyaXB0aW9ucwo+PiAgICAgIChu
byBtYXRjaGluZyBjb21taXQpCj4+ICAgIC0gW3Y5LDA1LzIwXSBSSVNDLVY6IERlZmluZSBpbmRp
cmVjdCBDU1IgYWNjZXNzIGhlbHBlcnMKPj4gICAgICAobm8gbWF0Y2hpbmcgY29tbWl0KQo+PiAg
ICAtIFt2OSwwNi8yMF0gUklTQy1WOiBBZGQgU21jbnRycG1mIGV4dGVuc2lvbiBwYXJzaW5nCj4+
ICAgICAgKG5vIG1hdGNoaW5nIGNvbW1pdCkKPj4gICAgLSBbdjksMDcvMjBdIGR0LWJpbmRpbmdz
OiByaXNjdjogYWRkIFNtY250cnBtZiBJU0EgZXh0ZW5zaW9uIGRlc2NyaXB0aW9uCj4+ICAgICAg
KG5vIG1hdGNoaW5nIGNvbW1pdCkKPj4gICAgLSBbdjksMDgvMjBdIFJJU0MtVjogQWRkIFNzY2Nm
ZyBleHRlbnNpb24gQ1NSIGRlZmluaXRpb24KPj4gICAgICAobm8gbWF0Y2hpbmcgY29tbWl0KQo+
PiAgICAtIFt2OSwwOS8yMF0gUklTQy1WOiBBZGQgU3NjY2ZnL1NtY2RlbGVnIElTQSBleHRlbnNp
b24gZGVmaW5pdGlvbiBhbmQgcGFyc2luZwo+PiAgICAgIChubyBtYXRjaGluZyBjb21taXQpCj4+
ICAgIC0gW3Y5LDEwLzIwXSBkdC1iaW5kaW5nczogcmlzY3Y6IGFkZCBDb3VudGVyIGRlbGVnYXRp
b24gSVNBIGV4dGVuc2lvbnMgZGVzY3JpcHRpb24KPj4gICAgICAobm8gbWF0Y2hpbmcgY29tbWl0
KQo+PiAgICAtIFt2OSwxMS8yMF0gUklTQy1WOiBwZXJmOiBSZXN0cnVjdHVyZSB0aGUgU0JJIFBN
VSBjb2RlCj4+ICAgICAgaHR0cHM6Ly9naXQua2VybmVsLm9yZy9yaXNjdi9jLzJkNTRiYWM5ZTkz
NQo+PiAgICAtIFt2OSwxMi8yMF0gUklTQy1WOiBwZXJmOiBNb2RpZnkgdGhlIGNvdW50ZXIgZGlz
Y292ZXJ5IG1lY2hhbmlzbQo+PiAgICAgIGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcmlzY3YvYy9k
MDMwNTlkMjY4MWQKPj4gICAgLSBbdjksMTMvMjBdIFJJU0MtVjogcGVyZjogQWRkIGEgbWVjaGFu
aXNtIHRvIGRlZmluZWQgbGVnYWN5IGV2ZW50IGVuY29kaW5nCj4+ICAgICAgaHR0cHM6Ly9naXQu
a2VybmVsLm9yZy9yaXNjdi9jL2UwY2JkNzg4NjhmZQo+PiAgICAtIFt2OSwxNC8yMF0gUklTQy1W
OiBwZXJmOiBJbXBsZW1lbnQgc3VwZXJ2aXNvciBjb3VudGVyIGRlbGVnYXRpb24gc3VwcG9ydAo+
PiAgICAgIGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcmlzY3YvYy8xNGU3YTc2ZTk2MzgKPj4gICAg
LSBbdjksMTUvMjBdIFJJU0MtVjogcGVyZjogU2tpcCBQTVUgU0JJIGV4dGVuc2lvbiB3aGVuIG5v
dCBpbXBsZW1lbnRlZAo+PiAgICAgIGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcmlzY3YvYy8wYTQ0
NTcyY2ZlMWYKPj4gICAgLSBbdjksMTYvMjBdIFJJU0MtVjogcGVyZjogVXNlIGNvbmZpZzIvdmVu
ZG9yIHRhYmxlIGZvciBldmVudCB0byBjb3VudGVyIG1hcHBpbmcKPj4gICAgICBodHRwczovL2dp
dC5rZXJuZWwub3JnL3Jpc2N2L2MvOWVmMDQ5NmM1ZGZlCj4+ICAgIC0gW3Y5LDE3LzIwXSBSSVND
LVY6IHBlcmY6IEFkZCBsZWdhY3kgZXZlbnQgZW5jb2RpbmdzIHZpYSBzeXNmcwo+PiAgICAgIGh0
dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcmlzY3YvYy9iMmZiODZjOWRhNDcKPj4gICAgLSBbdjksMTgv
MjBdIFJJU0MtVjogcGVyZjogQWRkIFFlbXUgdmlydCBtYWNoaW5lIGV2ZW50cwo+PiAgICAgIGh0
dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcmlzY3YvYy84YWVkMmU5ZmM3NmUKPj4gICAgLSBbdjksMTkv
MjBdIHRvb2xzL3BlcmY6IFN1cHBvcnQgZXZlbnQgY29kZSBmb3IgYXJjaCBzdGFuZGFyZCBldmVu
dHMKPj4gICAgICBodHRwczovL2dpdC5rZXJuZWwub3JnL3Jpc2N2L2MvMTNjMDdjZjM4NjQ1Cj4+
ICAgIC0gW3Y5LDIwLzIwXSB0b29scy9wZXJmOiBBZGQgUklTQy1WIENvdW50ZXJJRE1hc2sgZXZl
bnQgZmllbGQKPj4gICAgICBodHRwczovL2dpdC5rZXJuZWwub3JnL3Jpc2N2L2MvYjA2MTE0Zjhl
NzQ2Cj4+Cj4+IFlvdSBhcmUgYXdlc29tZSwgdGhhbmsgeW91IQo+PiAtLQo+PiBEZWV0LWRvb3Qt
ZG90LCBJIGFtIGEgYm90Lgo+PiBodHRwczovL2tvcmcuZG9jcy5rZXJuZWwub3JnL3BhdGNod29y
ay9wd2JvdC5odG1sCj4gT25lIGlzc3VlIGluIHRoZSBhcHBsaWVkIDE0LzIwICgxNGU3YTc2ZTk2
MzgpOiB0aGUgZmlybXdhcmUtY291bnRlcgo+IGJyYW5jaCBmcm9tIHRoZSB2OSBwYXRjaCBpcyBt
aXNzaW5nLgo+Cj4gICAgICB9IGVsc2UgaWYgKHBtdV9zYmlfaXNfZndfZXZlbnQoZXZlbnQpKSB7
Cj4gICAgICAgICAgICAgIGN0cl9tYXNrID0gZmlybXdhcmVfY21hc2s7Cj4gICAgICB9Cj4KPiBX
aXRob3V0IGl0LCBydnBtdV9zYmlfY3RyX2dldF9pZHgoKSBvbmx5IHNlYXJjaGVzICpydnBtdS0+
Y21hc2ssIHNvIGEKPiBmaXJtd2FyZSBldmVudCBjYW4gbmV2ZXIgbWF0Y2ggYSBjb3VudGVyLiBU
b2dldGhlciB3aXRoIHRoZQo+IHVuaW5pdGlhbGl6ZWQgY2luZm8gaW4gMTIvMjAgKGQwMzA1OWQy
NjgpLCBmaXJtd2FyZSBwZXJmIGV2ZW50cyBhcmUKPiB1bnVzYWJsZS4KCkkgdGhpbmsgdGhlcmUg
YXJlIGNvdXBsZSBvZiBtaW5vciBvbmVzIG1pc3NlZCBiYXNlZCBvbiBteSBnbGFuY2Ugb24gbmV4
dCAKYnJhbmNoLgpMZXQgbWUgc2VuZCBhIHYxMCBiYXNlZCBvbiBuZXh0IGJyYW5jaCBmb3IgZWFz
aWVyIG1lcmdpbmcuCgo+IFNpbmNlIHRoZSBhcHBsaWVkIHBhdGNoZXMgZGlmZmVyIGZyb20gdGhl
IHY5IHBvc3RpbmcsIFNhc2hpa28gb25seSBzYXcKPiB0aGUgdjkgY29kZS4gSWYgdGhlIGFwcGxp
ZWQgdmVyc2lvbnMgd2VyZSBwb3N0ZWQsIFNhc2hpa28gY291bGQgcmV2aWV3Cj4gd2hhdCBhY3R1
YWxseSBnb2VzIGludG8gdjcuNS4KPgo+IFNhc2hpa28gc3RpbGwgbGlzdHMgYSBudW1iZXIgb2Yg
ZmluZGluZ3Mgb24gdGhlIHY5IHBvc3Rpbmc6Cj4gaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYwODA3LWNvdW50ZXJfZGVsZWdhdGlvbi12OS0wLTU4NjU4MTA0ZTQ4NyU0MG1ldGEu
Y29tCj4KTW9zdCBvZiB0aGVtIGFyZSByZXBldGl0aW9uIG9mIHNhc2hpa28gcmVwb3J0IG9uIHY4
IHdoaWNoIEkgcmVwbGllZC4gTGV0IAptZSBjaGVjayBhZ2FpbiBpZgpJIG1pc3NlZCBzb21lLgoK
PiBUaGFua3MsCj4gWXVuaHVpCj4KPj4KPj4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcmlzY3YK
