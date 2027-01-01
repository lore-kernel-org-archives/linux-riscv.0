Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800CE606A31F
	for <linux-riscv@archiver.kernel.org>; Fri,  1 Jan 2027 13:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oeLngmp+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/WfmVYT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KMzMh2OrOzn2mOV7DQn0qzIwTHV9OKbUQUGTwdJKQkY=; b=oeLngmp+u4WQsizHZDrT/K/KBd
	87XhxQAGQJYlCX+moDtK2tWMKc0VkO3I+ujYdUl3nc0GALBCuCCLvnxZoUvIfUxLXq3Vo/uplO4y+
	cOqlEYJFqlsJAgkOURXf3bN0BPHqKTkt3g4oUVhMRuJHamrDOlEplXkqPHN7WYqAW/H4rcsNwib0M
	x6IN+QfKUQjvgW0e0aZPCA2rBoY5mcl4vkZgkQNWyTZRGyIvFZ58KcRiX9lb1x55nP7eO9Iw9Ny/S
	sUfYSw5ahbXwTGSANc6TU+rYny2eAHdmQXxwx+aohTaEL6FkZSj9pl0qGUYvs0NM/KPPoiR66QZBF
	NLk5gNmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcVv-00000001Whs-0upe;
	Fri, 01 Jan 2027 13:17:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcVt-00000001Wgp-245J
	for linux-riscv@lists.infradead.org;
	Fri, 01 Jan 2027 13:17:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 439F14445C
	for <linux-riscv@lists.infradead.org>; Fri,  1 Jan 2027 13:17:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE881F000D1
	for <linux-riscv@lists.infradead.org>; Fri,  1 Jan 2027 13:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798809465;
	bh=9jmskdALJgckHr7lcR/2SmcKqqTXpPV65fdaGG5beEA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=F/WfmVYT2Kpw9usj4+lgjG8qlBiudPt37ieNK983cREhHFTb/TYD5khQmTPHaYamo
	 T8uCNh0Uv08tPKqNOAcp46Tsd6mKpgXJJM3CSFAkCKU0U47u9WmGjIF1CxLq3Y4obD
	 +p7bASaO3gysJSqf7+W8IRQzD3WB4A11LhZEAI+ILsAK/1TlsH4iSWr0zyTl5xBC45
	 ptoA7iMUUV0yhFcp8CoA4Q0zqkB2EpPSKArofy5f33kD+jja4X1vMRsm5UJve28jXF
	 dwaeDYuoUc+TbCd8ZuMsLoEoupMCVC+VmSjNxNqJZUarC4q3n6NVfmwSmPUtdmuYqg
	 iDCwHSnTQQWuw==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6e37784cd88so944109a12.1
        for <linux-riscv@lists.infradead.org>; Fri, 01 Jan 2027 05:17:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3UGvYFvmZgJ1n4A4Eobc+e4pSv3mDghHO+bX91rF15VIqKmWtxS9v9uhY9jKl5XKftUpXwTUUEENTCA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGJfQ9ChRUN7P3aSY/5rfNLi2bVL/UNWZkAclUkxeQ7tvDKmhG8
	7SSWvCxuaKlrQvnX5k6+O8gUZpHr07R0iRGPFCCGdYkqylfHdvcKMEi89glJb1NT7ndzZTPFcfH
	DTiYVtdvYERVLyYDrsNM5WxalpYFX98A=
X-Received: by 2002:a05:6402:2811:b0:6d4:55ba:6443 with SMTP id
 4fb4d7f45d1cf-6d455ba6786mr14062971a12.20.1798809463623; Fri, 01 Jan 2027
 05:17:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127100925.3019877-1-ruanjinjie@huawei.com> <20261127100925.3019877-12-ruanjinjie@huawei.com>
In-Reply-To: <20261127100925.3019877-12-ruanjinjie@huawei.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 1 Jan 2027 21:17:32 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7ZxwYB0Wa08XjJmTB6h66HiJm5qNB448rCquD7OfZV-A@mail.gmail.com>
X-Gm-Features: Aa3M54qvMvAUnginbKZvwzOuKnHBIPVB3viL2z2_-Qn97vtMSsvPegV14iMEoHo
Message-ID: <CAAhV-H7ZxwYB0Wa08XjJmTB6h66HiJm5qNB448rCquD7OfZV-A@mail.gmail.com>
Subject: Re: [PATCH v9 11/11] LoongArch: kexec_file: Fix CMA segment placement retries
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org, 
	akpm@linux-foundation.org, baoquan.he@linux.dev, rppt@kernel.org, 
	pasha.tatashin@soleen.com, pratyush@kernel.org, ben@cressey.dev, 
	leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com, 
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com, 
	bradley.morgan@linux.dev, sourabhjain@linux.ibm.com, blum@kernel.org, 
	hbathini@linux.ibm.com, qirui.001@bytedance.com, hui.wang@canonical.com, 
	sohammetha01@gmail.com, guoren@kernel.org, gaohan@iscas.ac.cn, 
	ionut.nechita@windriver.com, vishal.l.verma@intel.com, seanjc@google.com, 
	ardb@kernel.org, arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org, 
	rick.p.edgecombe@intel.com, mhklinux@outlook.com, piliu@redhat.com, 
	shradhagupta@linux.microsoft.com, thuth@redhat.com, ebiggers@kernel.org, 
	me@linux.beauty, mclapinski@google.com, graf@amazon.com, 
	tangyouling@kylinos.cn, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, kexec@lists.infradead.org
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWNrZWQtYnk6IEh1YWNhaSBDaGVuIDxjaGVuaHVhY2FpQGxvb25nc29uLmNuPgoKCk9uIEZyaSwg
Tm92IDI3LCAyMDI2IGF0IDY6MTDigK9QTSBKaW5qaWUgUnVhbiA8cnVhbmppbmppZUBodWF3ZWku
Y29tPiB3cm90ZToKPgo+IFRoZSBmaWxlLWJhc2VkIGtleGVjIHN5c3RlbSBjYWxsIHBsYWNlcyBz
ZWdtZW50cyB3aXRoIGtleGVjX2FkZF9idWZmZXIoKSwKPiB3aGljaCB0YWtlcyB0aGVtIGZyb20g
Q01BIHdoZW4ga2V4ZWNfYWxsb2NfY29udGlnKCkgc3VjY2VlZHMsIHRvIGF2b2lkCj4gY29weWlu
ZyB0aGUgcGF5bG9hZCBhdCBrZXhlYyB0aW1lLgo+Cj4gV2hlbiBsb2FkX290aGVyX3NlZ21lbnRz
KCkgY2Fubm90IHBsYWNlIHRoZSBpbml0cmQsIHRoZSBzZWdtZW50cyBvZiB0aGUKPiBhdHRlbXB0
IGFyZSBkcm9wcGVkIGJ1dCB0aGVpciBDTUEgcGFnZXMgYXJlIGxlYWtlZC4gIFJlbGVhc2UgdGhl
bSB3aXRoCj4ga2V4ZWNfcm9sbGJhY2tfc2VnbWVudHMoKSBpbiB0aGUgcmV0cnkgbG9vcCBhbmQg
aW4gdGhlIGVycm9yIHBhdGggb2YKPiBsb2FkX290aGVyX3NlZ21lbnRzKCkuCj4KPiBUaGUgbG9v
cCBtYWtlcyBwcm9ncmVzcyBieSBhZHZhbmNpbmcgYnVmX21pbiBwYXN0IGEgc2VnbWVudCBwbGFj
ZWQgYnkgdGhlCj4gd2Fsay4gIGtleGVjX2FsbG9jX2NvbnRpZygpIGlnbm9yZXMgYnVmX21pbiwg
c28gb25jZSB0aGUgcGFnZXMgb2YgYSBDTUEKPiBzZWdtZW50IGFyZSByZWxlYXNlZCwgdGhlIG5l
eHQgYXR0ZW1wdCBjYW4gZ2V0IHRoZSBzYW1lIHJlZ2lvbiBhZ2FpbiBhbmQKPiB0aGUgcmV0cnkg
bWFrZXMgbm8gcHJvZ3Jlc3MuICBEaXNhYmxlIENNQSBmb3IgdGhlIHJldHJ5Lgo+Cj4gQSBDTUEg
c2VnbWVudCBjYW4gYmUgYW55d2hlcmUgaW4gUkFNLCBzbyBtb3ZpbmcgYnVmX21pbiB0byBpdHMg
ZW5kIGNhbgo+IHJhaXNlIHRoZSB3YWxrJ3MgbG93ZXIgYm91bmQgY2xvc2UgdG8gdGhlIHRvcCBv
ZiBtZW1vcnkgYW5kIGxlYXZlIHRoZQo+IHJldHJ5IHdpdGggdG9vIGxpdHRsZSBzcGFjZSBmb3Ig
dGhlIGluaXRyZCwgZmFpbGluZyB3aXRoIC1FQUREUk5PVEFWQUlMLgo+IE9ubHkgYWR2YW5jZSBi
dWZfbWluIGZvciBzZWdtZW50cyBmb3VuZCBieSB0aGUgd2Fsay4KPgo+IFRlc3RlZCB3aXRoIGEg
bm9uLWNyYXNoIGtleGVjX2ZpbGVfbG9hZCgpIG9uIFFFTVUgdmlydCwgMiBHaUIgUkFNIGFuZAo+
IGNtYT02NE1AMHhlODAwMDAwMCwgd2hpY2ggbGVhdmVzIG9ubHkgNjQgTWlCIGFib3ZlIHRoZSBD
TUEgYXJlYS4KPgo+IEJlZm9yZSB0aGUgZml4Ogo+ICAgICAgICAgVGhlIHJldHJ5IGxlYWtzIHRo
ZSBDTUEgcGFnZXMgYW5kIGtleGVjX2ZpbGVfbG9hZCgpIHJldHVybnMKPiAgICAgICAgIC1FQURE
Uk5PVEFWQUlMIGV2ZW4gdGhvdWdoIFJBTSBiZWxvdyBDTUEgaXMgZnJlZS4KPgo+IEFmdGVyIHRo
ZSBmaXg6Cj4gICAgICAgICBUaGUga2VybmVsIGFuZCBpbml0cmQgYXJlIHBsYWNlZCBiZWxvdyBD
TUEgYW5kIHRoZSBzZWNvbmQKPiAgICAgICAgIGtlcm5lbCBib290cy4KPgo+IEZpeGVzOiA1NWQ5
OTBmMDA4NGMgKCJMb29uZ0FyY2g6IEFkZCBFRkkgYmluYXJ5IHN1cHBvcnQgZm9yIGtleGVjX2Zp
bGUiKQo+IENjOiBIdWFjYWkgQ2hlbiA8Y2hlbmh1YWNhaUBrZXJuZWwub3JnPgo+IENjOiBXQU5H
IFh1ZXJ1aSA8a2VybmVsQHhlbjBuLm5hbWU+Cj4gQ2M6IFlvdWxpbmcgVGFuZyA8dGFuZ3lvdWxp
bmdAa3lsaW5vcy5jbj4KPiBDYzogTWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KSA8cnBwdEBrZXJu
ZWwub3JnPgo+IENjOiBTb3VyYWJoIEphaW4gPHNvdXJhYmhqYWluQGxpbnV4LmlibS5jb20+Cj4g
Q2M6IEtlZXMgQ29vayA8a2Vlc0BrZXJuZWwub3JnPgo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwu
b3JnCj4gU2lnbmVkLW9mZi1ieTogSmluamllIFJ1YW4gPHJ1YW5qaW5qaWVAaHVhd2VpLmNvbT4K
PiBMaW5rOiBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjA3MjkwMzEyMzUuMjg0
MDI1NS0xLXJ1YW5qaW5qaWUlNDBodWF3ZWkuY29tCj4gLS0tCj4gIGFyY2gvbG9vbmdhcmNoL2tl
cm5lbC9rZXhlY19lZmkuYyAgICAgICAgICB8IDEyICsrKysrKysrLS0tLQo+ICBhcmNoL2xvb25n
YXJjaC9rZXJuZWwvbWFjaGluZV9rZXhlY19maWxlLmMgfCAgMiArLQo+ICAyIGZpbGVzIGNoYW5n
ZWQsIDkgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9hcmNo
L2xvb25nYXJjaC9rZXJuZWwva2V4ZWNfZWZpLmMgYi9hcmNoL2xvb25nYXJjaC9rZXJuZWwva2V4
ZWNfZWZpLmMKPiBpbmRleCA0ODI0YzQ3OTA3YWMuLjFmYmQwZWUxZGViNiAxMDA2NDQKPiAtLS0g
YS9hcmNoL2xvb25nYXJjaC9rZXJuZWwva2V4ZWNfZWZpLmMKPiArKysgYi9hcmNoL2xvb25nYXJj
aC9rZXJuZWwva2V4ZWNfZWZpLmMKPiBAQCAtODIsMTEgKzgyLDE1IEBAIHN0YXRpYyB2b2lkICpl
Zmlfa2V4ZWNfbG9hZChzdHJ1Y3Qga2ltYWdlICppbWFnZSwKPiAgICAgICAgICAgICAgICAgICAg
ICAgICBicmVhazsKPgo+ICAgICAgICAgICAgICAgICAvKgo+IC0gICAgICAgICAgICAgICAgKiBX
ZSBjb3VsZG4ndCBmaW5kIHNwYWNlIGZvciB0aGUgb3RoZXIgc2VnbWVudHM7IGVyYXNlIHRoZQo+
IC0gICAgICAgICAgICAgICAgKiBrZXJuZWwgc2VnbWVudCBhbmQgdHJ5IHRoZSBuZXh0IGF2YWls
YWJsZSBob2xlLgo+ICsgICAgICAgICAgICAgICAgKiBrZXhlY19hbGxvY19jb250aWcoKSBpZ25v
cmVzIGJ1Zl9taW4gYW5kIGFsd2F5cyByZXR1cm5zCj4gKyAgICAgICAgICAgICAgICAqIENNQSBt
ZW1vcnksIHNvIGRpc2FibGUgaXQgYW5kIGtlZXAgYnVmX21pbi4KPiAgICAgICAgICAgICAgICAg
ICovCj4gLSAgICAgICAgICAgICAgIGltYWdlLT5ucl9zZWdtZW50cyAtPSAxOwo+IC0gICAgICAg
ICAgICAgICBrYnVmLmJ1Zl9taW4gPSBrZXJuZWxfc2VnbWVudC0+bWVtICsga2VybmVsX3NlZ21l
bnQtPm1lbXN6Owo+ICsgICAgICAgICAgICAgICBpZiAoaW1hZ2UtPnNlZ21lbnRfY21hW2tlcm5l
bF9zZWdtZW50X251bWJlcl0pCj4gKyAgICAgICAgICAgICAgICAgICAgICAgaW1hZ2UtPm5vX2Nt
YSA9IHRydWU7Cj4gKyAgICAgICAgICAgICAgIGVsc2UKPiArICAgICAgICAgICAgICAgICAgICAg
ICBrYnVmLmJ1Zl9taW4gPSBrZXJuZWxfc2VnbWVudC0+bWVtICsga2VybmVsX3NlZ21lbnQtPm1l
bXN6Owo+ICsKPiArICAgICAgICAgICAgICAga2V4ZWNfcm9sbGJhY2tfc2VnbWVudHMoaW1hZ2Us
IGtlcm5lbF9zZWdtZW50X251bWJlcik7Cj4gICAgICAgICAgICAgICAgIGtidWYubWVtID0gS0VY
RUNfQlVGX01FTV9VTktOT1dOOwo+ICAgICAgICAgfQo+Cj4gZGlmZiAtLWdpdCBhL2FyY2gvbG9v
bmdhcmNoL2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYyBiL2FyY2gvbG9vbmdhcmNoL2tlcm5l
bC9tYWNoaW5lX2tleGVjX2ZpbGUuYwo+IGluZGV4IDAwOTQwZjIwYjQ1ZS4uYWRmNzQxNmZmNDlm
IDEwMDY0NAo+IC0tLSBhL2FyY2gvbG9vbmdhcmNoL2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUu
Ywo+ICsrKyBiL2FyY2gvbG9vbmdhcmNoL2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYwo+IEBA
IC0xOTAsNyArMTkwLDcgQEAgaW50IGxvYWRfb3RoZXJfc2VnbWVudHMoc3RydWN0IGtpbWFnZSAq
aW1hZ2UsCj4gICAgICAgICByZXR1cm4gMDsKPgo+ICBvdXRfZXJyOgo+IC0gICAgICAgaW1hZ2Ut
Pm5yX3NlZ21lbnRzID0gb3JpZ19zZWdtZW50czsKPiArICAgICAgIGtleGVjX3JvbGxiYWNrX3Nl
Z21lbnRzKGltYWdlLCBvcmlnX3NlZ21lbnRzKTsKPiAgICAgICAgIGtmcmVlKG1vZGlmaWVkX2Nt
ZGxpbmUpOwo+ICAgICAgICAgcmV0dXJuIHJldDsKPiAgfQo+IC0tCj4gMi4zNC4xCj4KPgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3Yg
bWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
