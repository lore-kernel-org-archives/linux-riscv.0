Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B34606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 10:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3DD5inop;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAp4akAQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3hllpewxJgbHLvFdZD+4nIY1I4SxOh1gmXbTBTnM9QA=; b=3DD5inopVLHQj9jUTcagIGQDJy
	y+/BOhPYRXkWjCU2DJPDJkuIsIk6fFbOw2Sx+NAG2ZqagCKR4vi3sYOUUvVCD5qF95Mul56HWEOeT
	QO0rOl5/qTARhaDZfQVihqcNzoghx9BZ16QHEdMe+nfZUWUZdWZPOTgOtwIRWkYrtM9znx23n7g2K
	dVIW0OUh/hBTQjO/pBo7eDfGCSzHqm2+6dbyAroUyg+QOOqy4dgC+IgTSvunOFcgZfAmFj84Z+rg/
	qmOuH885K0d/8CrvNmS6+3Oi62ZSG58RSkZwktC/grHRp6Igv6NptJgt8E2o+5Jx0vRrqThf198QO
	YT4QoguA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWt-0000000HXVS-1TOY;
	Fri, 04 Dec 2026 10:28:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWg-0000000HXLc-0KIv;
	Fri, 04 Dec 2026 10:28:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F60C62C69;
	Fri,  4 Dec 2026 10:28:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82EE81F000C2;
	Fri,  4 Dec 2026 10:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380105;
	bh=QM44hBicAR+v5JbpMFl1pCsFDD8oesK2FTR+lG4xIHQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IAp4akAQJj1wCvUXHTx35VdTzp9CfpFff57dvqO/0hD3u7RANh3yPnUQV5WI247nv
	 dqc9fQ++ePLkhX5aLQkM3f+sScnCzs+30991yzR8M+svH4y8lN51ZUkFnD7k2Q5DcI
	 VShpn3/AzZBtHDxn7mG5w0f6+hb7Z5coBhU/zmhhnH3WMHv+trbfTad9QXiZ4eR2lw
	 0K5ufvqWLbqMBTxko7+W/b2tJkeWzKZs4f2Daopwe2uKZwS+bKfSdqLp4Yomk35olh
	 x68h9+e9effXU96og0SRAVVLzGxqNCJ++84HeNx6oVqjJKxfTu8W+G+8U/dlKGpjxe
	 KWlXAMWuKljZA==
Message-ID: <c8d58f15-a47d-4774-a519-b4399d806f0e@kernel.org>
Date: Fri, 4 Dec 2026 11:28:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] powerpc/vdso: Directly include the generic vDSO
 implementations
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
 <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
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

CgpMZSAwNC8xMi8yMDI2IMOgIDA4OjMwLCBUaG9tYXMgV2Vpw59zY2h1aCBhIMOpY3JpdMKgOgo+
IFRoZSBpbmNsdXNpb24gb2YgdGhlIGdlbmVyaWMgdkRTTyBpbXBsZW1lbnRhdGlvbiB0aHJvdWdo
IGNvbXBpbGVyCj4gYXJndW1lbnRzIGlzIGNvbXBsaWNhdGVkIGFuZCBub24tb2J2aW91cy4KPiAK
PiBEaXJlY3RseSBpbmNsdWRlIHRoZSAuYyBmaWxlcyBpbnN0ZWFkLgo+IAo+IFNpZ25lZC1vZmYt
Ynk6IFRob21hcyBXZWnDn3NjaHVoIDx0aG9tYXMud2Vpc3NzY2h1aEBsaW51dHJvbml4LmRlPgo+
IC0tLQo+ICAgYXJjaC9wb3dlcnBjL2tlcm5lbC92ZHNvL01ha2VmaWxlICAgICAgICB8IDEwICst
LS0tLS0tLS0KPiAgIGFyY2gvcG93ZXJwYy9rZXJuZWwvdmRzby92Z2V0cmFuZG9tLmMgICAgfCAg
MiArKwo+ICAgYXJjaC9wb3dlcnBjL2tlcm5lbC92ZHNvL3ZnZXR0aW1lb2ZkYXkuYyB8ICAyICsr
Cj4gICAzIGZpbGVzIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKPiAK
PiBkaWZmIC0tZ2l0IGEvYXJjaC9wb3dlcnBjL2tlcm5lbC92ZHNvL01ha2VmaWxlIGIvYXJjaC9w
b3dlcnBjL2tlcm5lbC92ZHNvL01ha2VmaWxlCj4gaW5kZXggMGQxYTQ5NTI5ODg1Li4zODZlYjM3
Nzg5MzQgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9wb3dlcnBjL2tlcm5lbC92ZHNvL01ha2VmaWxlCj4g
KysrIGIvYXJjaC9wb3dlcnBjL2tlcm5lbC92ZHNvL01ha2VmaWxlCj4gQEAgLTExLDE5ICsxMSwx
MSBAQCBvYmotdmRzbzY0ID0gc2lndHJhbXA2NC02NC5vIGdldHRpbWVvZmRheS02NC5vIGRhdGFw
YWdlLTY0Lm8gY2FjaGVmbHVzaC02NC5vIG5vdAo+ICAgb2JqLXZkc28zMiArPSBnZXRyYW5kb20t
MzIubyB2Z2V0cmFuZG9tLWNoYWNoYS0zMi5vCj4gICBvYmotdmRzbzY0ICs9IGdldHJhbmRvbS02
NC5vIHZnZXRyYW5kb20tY2hhY2hhLTY0Lm8KPiAgIAo+IC1pZm5lcSAoJChjLWdldHRpbWVvZmRh
eS15KSwpCj4gLSAgQ0ZMQUdTX3ZnZXR0aW1lb2ZkYXktMzIubyArPSAtaW5jbHVkZSAkKGMtZ2V0
dGltZW9mZGF5LXkpCj4gICAjIEdvIHByaW9yIHRvIDEuMTYueCBhc3N1bWVzIHIzMCBpcyBub3Qg
Y2xvYmJlcmVkIGJ5IGFueSBWRFNPIGNvZGUuIFRoYXQgdXNlZCB0byBiZSB0cnVlCj4gICAjIGJ5
IGFjY2lkZW50IHdoZW4gdGhlIFZEU08gd2FzIGhhbmQtd3JpdHRlbiBhc20gY29kZSwgYnV0IG1h
eSBub3QgYmUgbm93IHRoYXQgdGhlIFZEU08gaXMKPiAgICMgY29tcGlsZXIgZ2VuZXJhdGVkLiBU
byBhdm9pZCBicmVha2luZyBHbyB0ZWxsIEdDQyBub3QgdG8gdXNlIHIzMC4gSW1wYWN0IG9uIGNv
ZGUKPiAgICMgZ2VuZXJhdGlvbiBpcyBtaW5pbWFsLCBpdCB3aWxsIGp1c3QgdXNlIHIyOSBpbnN0
ZWFkLgo+IC0gIENGTEFHU192Z2V0dGltZW9mZGF5LTY0Lm8gKz0gLWluY2x1ZGUgJChjLWdldHRp
bWVvZmRheS15KSAkKGNhbGwgY2Mtb3B0aW9uLCAtZmZpeGVkLXIzMCkKPiAtZW5kaWYKPiAtCj4g
LWlmbmVxICgkKGMtZ2V0cmFuZG9tLXkpLCkKPiAtICBDRkxBR1NfdmdldHJhbmRvbS0zMi5vICs9
IC1pbmNsdWRlICQoYy1nZXRyYW5kb20teSkKPiAtICBDRkxBR1NfdmdldHJhbmRvbS02NC5vICs9
IC1pbmNsdWRlICQoYy1nZXRyYW5kb20teSkKPiAtZW5kaWYKPiArQ0ZMQUdTX3ZnZXR0aW1lb2Zk
YXktNjQubyArPSAkKGNhbGwgY2Mtb3B0aW9uLCAtZmZpeGVkLXIzMCkKCk1heWJlIGl0IGlzIHRp
bWUgdG8gZ2V0IHJpZCBvZiB0aGlzIGZpeGVkIHIzMCB3b3JrYXJvdW5kID8KCkl0IHdhcyBpbnRy
b2R1Y2VkIGluIEp1bHkgMjAyMSBieSBjb21taXQgYTg4NjAzZjRiOTJlICgicG93ZXJwYy92ZHNv
OiAKRG9uJ3QgdXNlIHIzMCB0byBhdm9pZCBicmVha2luZyBHbyBsYW5nIikKCkJ1dCBnbyAxLjE1
IGhhcyBiZWVuIG9ic29sZXRlZCBpbiBBdWd1c3QgMjAyMS4KCkFsbHRob3VnaHQgdGhlIGNvbW1l
bnQgZ2l2ZXMgdGhlIGltcHJlc3Npb24gdG8gZ28gMS4xNiBpcyBvaywgaXQgaXMgb25seSAKZnJv
bSBnbyAxLjE2LjcgdGhhdCB0aGUgcHJvYmxlbSBpcyBmaXhlZC4gSG93ZXZlciBnbyAxLjE3IG9u
d29hcmRzIGFyZSAKZml4ZWQsIGFuZCBnbyAxLjE2IHdhcyBvYnNvbGV0ZWQgYnkgbWkgbWFyY2gg
MjAyMi4KCj4gICAKPiAgICMgQnVpbGQgcnVsZXMKPiAgIAo+IGRpZmYgLS1naXQgYS9hcmNoL3Bv
d2VycGMva2VybmVsL3Zkc28vdmdldHJhbmRvbS5jIGIvYXJjaC9wb3dlcnBjL2tlcm5lbC92ZHNv
L3ZnZXRyYW5kb20uYwo+IGluZGV4IGNjNzliOTYwYTU0MS4uZTE2NGUyMDUyNjE1IDEwMDY0NAo+
IC0tLSBhL2FyY2gvcG93ZXJwYy9rZXJuZWwvdmRzby92Z2V0cmFuZG9tLmMKPiArKysgYi9hcmNo
L3Bvd2VycGMva2VybmVsL3Zkc28vdmdldHJhbmRvbS5jCj4gQEAgLTcsNiArNyw4IEBACj4gICAj
aW5jbHVkZSA8bGludXgvdGltZS5oPgo+ICAgI2luY2x1ZGUgPGxpbnV4L3R5cGVzLmg+Cj4gICAK
PiArI2luY2x1ZGUgIi4uLy4uLy4uLy4uL2xpYi92ZHNvL2dldHJhbmRvbS5jIgo+ICsKPiAgIHNz
aXplX3QgX19jX2tlcm5lbF9nZXRyYW5kb20odm9pZCAqYnVmZmVyLCBzaXplX3QgbGVuLCB1bnNp
Z25lZCBpbnQgZmxhZ3MsIHZvaWQgKm9wYXF1ZV9zdGF0ZSwKPiAgIAkJCSAgICAgc2l6ZV90IG9w
YXF1ZV9sZW4pCj4gICB7Cj4gZGlmZiAtLWdpdCBhL2FyY2gvcG93ZXJwYy9rZXJuZWwvdmRzby92
Z2V0dGltZW9mZGF5LmMgYi9hcmNoL3Bvd2VycGMva2VybmVsL3Zkc28vdmdldHRpbWVvZmRheS5j
Cj4gaW5kZXggNGI3MTJmYjAxYTNmLi4xMWE2OTQxMWUwNGEgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9w
b3dlcnBjL2tlcm5lbC92ZHNvL3ZnZXR0aW1lb2ZkYXkuYwo+ICsrKyBiL2FyY2gvcG93ZXJwYy9r
ZXJuZWwvdmRzby92Z2V0dGltZW9mZGF5LmMKPiBAQCAtNSw2ICs1LDggQEAKPiAgICNpbmNsdWRl
IDxsaW51eC90aW1lLmg+Cj4gICAjaW5jbHVkZSA8bGludXgvdHlwZXMuaD4KPiAgIAo+ICsjaW5j
bHVkZSAiLi4vLi4vLi4vLi4vbGliL3Zkc28vZ2V0dGltZW9mZGF5LmMiCj4gKwo+ICAgI2lmZGVm
IF9fcG93ZXJwYzY0X18KPiAgIGludCBfX2Nfa2VybmVsX2Nsb2NrX2dldHRpbWUoY2xvY2tpZF90
IGNsb2NrLCBzdHJ1Y3QgX19rZXJuZWxfdGltZXNwZWMgKnRzLAo+ICAgCQkJICAgICBjb25zdCBz
dHJ1Y3QgdmRzb190aW1lX2RhdGEgKnZkKQo+IAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNj
dkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcmlzY3YK
