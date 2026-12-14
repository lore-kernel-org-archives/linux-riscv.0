Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC47606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 07:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OBjjhEAd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Rrc76Vmh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cbXH9wcBOiufVnOh4mIVVojRRpglKGA0huf5R1I8NCU=; b=OBjjhEAd20Cpb+vLt69YsNdxUE
	W0f9AkOedb/u8dX7cRyOW0AlF9YZnqN2SNjMA9cJ+qnFUh7PdB4VodhONAGBe74MVmdsvSVhGmr1V
	68RuqGMmHpnWy9OC48Fth64dFpik/oUi1nxTTlNLakUjodf0MGzMpBWZNgGdM6wtIf8oICLMoq5uH
	wT/1OYKWESCLO7586EjX3i6YA9yDsKLJc096IIHQrDKO7Do4zVw0fj5RXiO0tfUKkhYVLjCGL8AtH
	8fjlJaQaLY3M0dCaiMxs7XrRtK24ckp001fpkwyBW2fiOoXRL/utfJ80r/7rMBVms4mlsQcbPPR0B
	EuxQ3Swg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0mF-00000006Xnk-2kJE;
	Mon, 14 Dec 2026 07:47:19 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0m7-00000006XeM-0e1N;
	Mon, 14 Dec 2026 07:47:13 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=V6n7Ax5TFQwDipuRoK4hFmbWs+LdmGVxdbimFqntPC8=;
	b=Rrc76VmhNO8GXzxZl6PM8B4TUpwyeBD/ClIUAohRt25kXbwsUCNVLpAX++L57Hk5wzK6zz3iH
	Zrvo+kFcy3toF9bE7ZxgPNSoZzBNkI0uadK1XivSZHnyA+5JaVXxdTztGEohK70loZ8SbJKV8QY
	BlBOpo3qHfmznXjyilCNpYk=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jnsfb3NnDzpSvl;
	Mon, 14 Dec 2026 15:45:27 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 82C1E4057D;
	Mon, 14 Dec 2026 15:47:03 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:46:59 +0800
Message-ID: <e49c49f1-c63d-4c93-b19f-5a93e96b7b45@huawei.com>
Date: Mon, 14 Dec 2026 15:46:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/11] kexec: Rework segment loading and fix CMA
 retries
To: Mike Rapoport <rppt@kernel.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<chenhuacai@kernel.org>, <kernel@xen0n.name>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <pjw@kernel.org>,
	<palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, <alex@ghiti.fr>,
	<tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <robh@kernel.org>,
	<saravanak@kernel.org>, <akpm@linux-foundation.org>, <baoquan.he@linux.dev>,
	<pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <ben@cressey.dev>,
	<leitao@debian.org>, <mpilaniy@redhat.com>, <yeoreum.yun@arm.com>,
	<coiby.xu@gmail.com>, <Yeking@Red54.com>, <prudo@redhat.com>,
	<bradley.morgan@linux.dev>, <sourabhjain@linux.ibm.com>, <blum@kernel.org>,
	<hbathini@linux.ibm.com>, <qirui.001@bytedance.com>,
	<hui.wang@canonical.com>, <sohammetha01@gmail.com>, <guoren@kernel.org>,
	<gaohan@iscas.ac.cn>, <ionut.nechita@windriver.com>,
	<vishal.l.verma@intel.com>, <seanjc@google.com>, <ardb@kernel.org>,
	<arnd@arndb.de>, <tzimmermann@suse.de>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <mhklinux@outlook.com>, <piliu@redhat.com>,
	<shradhagupta@linux.microsoft.com>, <thuth@redhat.com>,
	<ebiggers@kernel.org>, <me@linux.beauty>, <mclapinski@google.com>,
	<graf@amazon.com>, <tangyouling@kylinos.cn>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <loongarch@lists.linux.dev>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-riscv@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<kexec@lists.infradead.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <179717188470.3624414.12619726060857444333.b4-review@b4>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <179717188470.3624414.12619726060857444333.b4-review@b4>
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234711_546477_CDB67F9C 
X-CRM114-Status: GOOD (  11.18  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMi8xMyAyMjoyNCwgTWlrZSBSYXBvcG9ydCDlhpnpgZM6Cj4gSGkgSmluamll
LAoKSGkgTWlrZSwKCj4gCj4+IEFSTTY0LCBMb29uZ0FyY2gsIFJJU0MtViwgeDg2IGFuZCBQb3dl
cnBjIGJ1aWxkIHRoZSBlbGYgY29yZSBoZWFkZXIKPj4gYW5kIHBsYWNlIGl0IHRvZ2V0aGVyIHdp
dGggdGhlIGluaXRyZCBhbmQgdGhlIERUQiB3aXRoIGFsbW9zdCBpZGVudGljYWwKPj4gY29kZS4K
Pj4KPj4gVGhpcyBzZXJpZXMgcmV3b3JrcyB0aGF0IHBhdGggaW50byBjb21tb24gaGVscGVycyB0
aGF0IHRoZSBhcmNoaXRlY3R1cmVzCj4+IHJldXNlLCBhbmQgZml4ZXMgdGhlIENNQSBwYWdlIGFu
ZCBlbGYgY29yZSBoZWFkZXIgbGVha3MgaW4gdGhlIGFybTY0Cj4+IGFuZCBMb29uZ0FyY2ggcGxh
Y2VtZW50IHJldHJ5IGxvb3BzLgo+Pgo+PiBUaGUgcGF0Y2ggb3JnYW5pemF0aW9uIGlzIGFzIGZv
bGxvd3M6Cj4+Cj4+IC0gUGF0Y2ggMSBtb3ZlcyB0aGUgcmVsZWFzZSBvZiB0aGUgZWxmIGNvcmUg
aGVhZGVyIGludG8gdGhlIGdlbmVyaWMKPj4gICBwb3N0LWxvYWQgY2xlYW51cCwgc28gdGhhdCB0
aGUgYXJjaGl0ZWN0dXJlcyBubyBsb25nZXIgZnJlZSBpdAo+PiAgIHRoZW1zZWx2ZXMuCj4+Cj4+
IC0gUGF0Y2ggMiBhZGRzIHRoZSBjb21tb24gaGVscGVycyBmb3IgcmV1c2UuCj4+Cj4+IC0gUGF0
Y2hlcyAzLTcgY29udmVydCBhcm02NCwgTG9vbmdBcmNoLCBSSVNDLVYsIFg4NiBhbmQgUG93ZXJw
YyB0bwo+PiAgIHJldXNlIHRoZSBjb21tb24gaGVscGVycwo+Pgo+PiAtIFBhdGNoZXMgOC0xMSBm
aXggdGhlIENNQSBwYWdlcyBsZWFrZWQgYnkgdGhlIHJldHJ5IGxvb3BzIGFuZAo+PiAgIHRoZSBs
b29wIHRoYXQgbWFrZXMgbm8gcHJvZ3Jlc3MKPj4KPj4gVGVzdGVkIHdpdGgga2V4ZWNfZmlsZV9s
b2FkKCkgb24gYXJtNjQsIExvb25nQXJjaCwgUklTQy1WLCBYODYgYW5kCj4+IFBvd2VycGMgdW5k
ZXIgUUVNVSwgaW5jbHVkaW5nIHRoZSBDTUEgcmV0cnkgcGF0aHMsIGxvYWRpbmcgYSBjcmFzaAo+
PiBrZXJuZWwgYW5kIGJvb3RpbmcgdGhlIHNlY29uZCBrZXJuZWwsIHdpdGggdGhlIGFnZW50IGhl
bHAuCj4+Cj4+IFRoaXMgc2VyaWVzIGlzIGFsc28gYXZhaWxhYmxlIGF0Ogo+PiAgICAgICAgIGh0
dHBzOi8vZ2l0aHViLmNvbS9ydWFuamluamllLWVuZy9saW51eC90cmVlL2tleGVjX3Jld29ya19j
bWFfYnVnZnhfdjkKPiAKPiBJIGRpZG4ndCBkaWcgaW50byBhbGwgdGhlIGRldGFpbHMgeWV0LCBi
dXQgdGhlIGFwcHJvYWNoIHNlZW1zIGdvb2QgdG8KPiBtZS4KPiAKPiBUaGVyZSBhcmUgYSBmZXcg
bml0cyBpbiBzb21lIHBhdGNoZXMgYW5kIHRoZXkgYXJlIHN0aWxsIG1pc3NpbmcgYWNrcwo+IGZy
b20gYXJjaCBtYWludGFpbmVycy4KCkluIG15IG9waW5pb24sIHRoZSBtYWluIGlzc3VlIGlzIHRo
ZSBpbmFjY3VyYXRlIGJ1Z2ZpeCBub19jbWEgY29tbWVudHMuClRoZSBkaXNjdXNzaW9uIGluIHY4
IGhhcyBkZXRlcm1pbmVkIHRoYXQgdGhlIGVsZiBjb3JlIGhlYWRlciByZXNlcnZhdGlvbgprZWVw
cyBpbiBhcmNoaXRlY3R1cmUgKGdlbmVyYWxpemUgaXQgd2hlbiBkbyBBUk02NCBjcmFzaCBob3Rw
bHVnKS4gSQp3aWxsIGNoYXNlIHRoZSBhcmNoIG1haW50YWluZXIgdG8gZ2l2ZSBzb21lIGFja3Mu
CgpMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvYXdnbWxuaWJGUnBqZ0cyYUBrZXJu
ZWwub3JnLwoKVGhhbmtzLApKaW5qaWUKCj4gCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yaXNjdgo=
