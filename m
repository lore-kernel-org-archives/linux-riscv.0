Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F45606A32F
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 09:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CZam7CIK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU7nF7JB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YOUDmjFdsvMgtYFTvZqI7IBRRUsFZtSLpJ0sBQ/9Rj0=; b=CZam7CIKPtibELU3BDeSO+W4Gk
	RV/mCsY28T+AY9HVqJffk0No9E3hOAWJzI11TUo6FtEnQvr9stoD8+g6kK6by5lVuaAQ4hvd3xoHa
	I3Dlh6qDwh301jRloLWc6WY4WyNi9hkicTGse+I5Jsr3ZXDbbLnyIR8tRZUSKjqKQSbyQ4PHucIcP
	qT/TFPFHpmn76EGmvey36iqtza/tX/MS/e2cyJtuWv8VwWXSx/Dep6tPo2iYyYNVxTLzNN8FAivw7
	Y+vQ0CQHPACNZVj6foh0nTdWCiz4SpadhnHxu88YPqaok0TXhhH4lBke8pRj+YVfsZclANwq6fkoO
	EJXtvytw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPn0-0000000HObl-1kxF;
	Fri, 04 Dec 2026 09:41:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPmv-0000000HOaa-3UF2;
	Fri, 04 Dec 2026 09:41:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B27F40DC7;
	Fri,  4 Dec 2026 09:41:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60F81F000C2;
	Fri,  4 Dec 2026 09:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377269;
	bh=ckT589NiZA+Qa4qNF6J/0MPfTBKHQrxqzNCPw9h5Oyg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LU7nF7JBpyj01lraF4xUTq0JhPQaYVATObGnT/QL3N5hw1J975FgQhnKLNAKWFXt8
	 o6vH/IS9s9up5CzFnQ3yYdDKTUlV+1AR3T5sIbxE9iTd6js2pYSFa9/n3tnfEJuu1y
	 wxGbFcnpzZwZb5R/WbtB3ImvmSbRzJeSs42yI98fQBJotaeWnSYPfhRR/OG/n26qza
	 LyJhXdyektUEgEEsXokUTxblwQDga1UXgkedVMy2zuMJ++Ssxg+7+rk+yCLHBWraow
	 YwOOFQukjd0WFxZArLvps78078bzPY0GGnBiiWHQdPvDwpp0R7ZnplCkBPij0Y5uh9
	 jnz5XtnYGVnTQ==
Message-ID: <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
Date: Fri, 4 Dec 2026 10:40:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
To: Mike Rapoport <rppt@kernel.org>, Heiko Carstens <hca@linux.ibm.com>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Andy Lutomirski
 <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Borislav Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 David Hildenbrand <david@kernel.org>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett"
 <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com> <axF9BESVLl_aMnLm@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axF9BESVLl_aMnLm@kernel.org>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpMZSAwMy8xMi8yMDI2IMOgIDE1OjMwLCBNaWtlIFJhcG9wb3J0IGEgw6ljcml0wqA6Cj4gT24g
VGh1LCBEZWMgMDMsIDIwMjYgYXQgMTE6NDk6MjVBTSArMDEwMCwgSGVpa28gQ2Fyc3RlbnMgd3Jv
dGU6Cj4+IE9uIFRodSwgTm92IDI2LCAyMDI2IGF0IDAxOjE0OjU5UE0gKzAyMDAsIE1pa2UgUmFw
b3BvcnQgKE1pY3Jvc29mdCkgd3JvdGU6Cj4+PiBzZXRfbWVtb3J5X3J3bngoKSBoYXMgbm8gdXNl
cnMgc2luY2UgY29tbWl0IDMzYmQ4ZDE1M2MzMyAoInMzOTA6IEtlZXAKPj4+IGluaXR0ZXh0IHNl
Y3Rpb24gd3JpdGFibGUiKS4KPj4+Cj4+PiBSZW1vdmUgaXQuCj4+Pgo+Pj4gU2lnbmVkLW9mZi1i
eTogTWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KSA8cnBwdEBrZXJuZWwub3JnPgo+Pj4gLS0tCj4+
PiAgIGFyY2gvczM5MC9pbmNsdWRlL2FzbS9zZXRfbWVtb3J5LmggfCAxIC0KPj4+ICAgMSBmaWxl
IGNoYW5nZWQsIDEgZGVsZXRpb24oLSkKPj4KPj4gSSdkIHJhdGhlciBrZWVwIGl0LCBzaW5jZSBp
dCB3b3VsZCBiZSB1c2VmdWwgZm9yIGV4ZWNtZW1fZm9yY2VfcncoKSwgd2hpY2gKPj4gaXMgZG9p
bmcgc2V0X21lbW9yeV9ueCgpICsgc2V0X21lbW9yeV9ydygpLCB3aGljaCBjb3VsZCBiZSByZXBs
YWNlZCB3aXRoCj4+IHNldF9tZW1vcnlfcndueCgpLgo+Pgo+PiBzZXRfbWVtb3J5KigpIGNhbGxz
IGFyZSBxdWl0ZSBleHBlbnNpdmUgb24gczM5MCAoSSBndWVzcyB0aGF0J3MgdHJ1ZSBmb3IgYWxs
Cj4+IGFyY2hpdGVjdHVyZXMpLiBDb2xsYXBzaW5nIGNhbGxzIGRvZXNuJ3Qgc2VlbSB0byBiZSB0
aGUgd29yc3QgaWRlYS4KPiAKPiBJIGFncmVlIHRoYXQgaXQgbWFrZXMgc2Vuc2UuIHJpc2N2IGFs
c28gaGFzIHNldF9tZW1vcnlfcndueCgpIGFuZCBpdCBjYW4gYmUKPiBhZGRlZCBvbiB4ODYgYW5k
IG1heWJlIG90aGVycyBhcyB3ZWxsLgo+IAo+IFNpbmNlIHRoZSByZXdvcmsgaXMgZ29pbmcgdG8g
YmUgc2xvdywgSSBjYW4gdGFrZSBpdCBmcm9tIGhlcmUgYW5kIHBvc3QKPiBhIG1vcmUgZ2VuZXJh
bCBwYXRjaCB0aGF0IHVwZGF0ZXMgb3RoZXIgYXJjaGl0ZWN0dXJlcyB0b28uCgpSSVNDViBuYW1l
cyBpdCBzZXRfbWVtb3J5X3J3X254KCkgbm90IHNldF9tZW1vcnlfcndueCgpLgoKPiAgIAo+PiBT
b21ldGhpbmcgbGlrZSB0aGUgYmVsb3cgbWF5YmU/CgpZZXMgd291bGQgYmUgbmljZSB0byBqdXN0
IGRvIGxpa2UgZm9yIHNldF9tZW1vcnlfcm94KCksIHdpdGggYSBmYWxsYmFjayAKaW4gaW5jbHVk
ZS9saW51eC9zZXRfbWVtb3J5LmgKCkNocmlzdG9waGUKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1y
aXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcmlzY3YK
