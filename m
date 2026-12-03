Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E30606A691
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IadIIroq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Zfjw4XGD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5thT86xxhRKp9fQ+ZloYOu4j+3ygsDY6+ZbgnqWdFR0=; b=IadIIroq2qday98KWgQ+Hyj/bi
	m/iFoibiYz3hhvJ/G//rUBNt45N0Kzbtr3gjH5waB7SmtpSQavO3pB47JkHiykLcyyKKTz0yLzC9C
	23CaOcBcjszvANQbxcVBTEejpNKpRola14I+xldeGbkX/8LD/eTOmhLFuUJXKeaygCMjcT0JhQJhp
	VQ3vQ/bUF6UuG756fcNUm0BSXMRxvdglzq3NZsV8w4KONT5sJ8bKsqkeWxuf17vMK8Bx8DFZQc5wS
	CoY87fDpo0DJviYZhQj7Uvs8z4hDjFVdJpPXrTREN2Dr6OJ+h6Khj41kJ4jr/SSctPSy2zxbd13e4
	RGGStC+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5jw-0000000EYbh-0vu2;
	Thu, 03 Dec 2026 12:16:44 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5js-0000000EYZM-3N2m
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:16:43 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-6b1afdf5196so5707926eaf.2
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:16:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300200; cv=none;
        d=google.com; s=arc-20260327;
        b=AgeaJtS0WLNyYpacYMF7TPSv4w3229h4QACaI4Dta1CFLMkryUauRjWf3XByTTytpu
         nonjFreRMmJvI2sqMxl9QgrGunlt7YAcwd9qy9aykVWZp4piq1zlRspeuv4AgSpwcFSP
         PyVQ2FdZcrhdQ7w1EC58qyn18w+df/yuvaBuQpELeLCu0uACzRQOMjyM7RAeU9BIuRRR
         /vSOe4PN2pBXyhWQ8oxZIZg9u7nErIHRkL0PWRkSyU6z6lHBe3kD/0coRHnKddyuawhk
         tDCQNAQr479zg2R6t5IWf1vhd86IfnPOyzjlSqk2l91ba87csMV9/FChOuqP+dGp9pDx
         nNJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L/+/Djdh5FHFJQ6PRvJDjeEz8fgymBGudOhOXre9JoM=;
        fh=N161zrnO8ToBHo5W6HwwJHTQ8mFbDG6dH5kh6w5bApw=;
        b=VWJ0psEImtWxQlUPN30Sd7XcryMArQSa7nzBh7juIyqT/zCq9niANYKYYvFIGzR+3k
         AEIfgc/Hf8cq3khe9rZWXBgoIeLdvCZidrs267fufc96cZi2nH0D9Rmt85aTDyidZ3fH
         ppjpeEWlAdkwQWZ33fUNJHT/GzQBxkaRl0ipEuasu8lAkCqxPU1OjoqhwFjFJR4P18tq
         kFT5nOqkzKrbMe2LUtwgb7iHVT76CcxBroKR3hS6yAGstpPq7eOhWNReG5TlSksu+aFV
         pWndsjJNzy+ebhse5h+CA5k1lmuyIP6ojXeJTwCvWp1GOK65ZbzP4IVG330K6iguHCZE
         R3Ag==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796300200; x=1796905000; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L/+/Djdh5FHFJQ6PRvJDjeEz8fgymBGudOhOXre9JoM=;
        b=Zfjw4XGDocFSjidvjStvj18kpVesxvjNRpZjLbfAxF2ftfz37ULhbJZlpQ7nGXlj3d
         pWoJ6S2GZONhNUPNcEC3XfJv8FBMMAOrn5HChAkSyn3hvMMe1D3OX00B4Kya4QSf13Wn
         5evoEvUyy6FhbLl4c9Vn5WeqXjsY8ztleqOMWbYhpTY4eIDSiO+0hHlinEC0N48XWwt4
         weSgKt64OnPdPrvf9wMn+s5ludQII3riInpLJYPiPctb+CqJZfWNi6G2fZmlqdaClIbL
         FSxiW1k4eY3Q/C4lTIZJmaQqoJKxBrYavYxjNFIQE2ngYJ1rST/r/EmSJUF1Z0TSTNEW
         o1dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300200; x=1796905000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L/+/Djdh5FHFJQ6PRvJDjeEz8fgymBGudOhOXre9JoM=;
        b=awi/kqFpso4rt54r47oMdigTXtZctPbFb3fMd1Y3/ARinud3AoTgkg7LYk6m32mlSF
         Dr2w56b5FahH95LVbuPV7GfmoUI4YPmIfgWH5pJeH25Xi+wKU5Djl+h+xsqPowhfwFXU
         iFJn/FRISMM3I47roopysM3IBGAuBVcU5FiySA6gOPpkZ7c9HH/R6jeE7ovBjUaz3qGZ
         NMslNCPcux30KThacQU4hdAfLTNHqio1EVL8PNgZ7AtQ2ZGFUHZ5oJtMU4Z/NGFgfCUe
         WUU8hLfp1deg51IDHuLsuhtq8V+QkuqXxNbjqrnvfcONxUpLfnT7O8ITqqm1CW8G275E
         UP+Q==
X-Forwarded-Encrypted: i=1; AL+hErEdy3IjSuhrUH7uGMAMM8D+QR3SHGwKdti8IOh4u4iaQr8sYG0DElGchNGxSOtvjHVFqkvsv5Wl5iCghg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9qNqXi1vsSoJByRitFXV9py9niokKIp0cG3Ue6oSM6DlNELc+v
	He399dlNeAkQoIiNeHA3j/IeqnTCsXPOc3QR/OLTL6t/TrTO8QPW1TpJ1meTdiodXcEAs5v/5wO
	zKwNmjMEWYtU9DQkKlnPAKRiCukqIpWqZ8MQO4glicw==
X-Gm-Gg: AZFdTZf9ZRFTs/YpVybnUSPYAo5mTf7WcJYU/mmDNDE53Z8OzEDpt4zeWOWIKv5eVmV
	VPnbfvhnL8jrUbas+0teBCs/pzpQOozNhPLZlPOGT8TdQG+aBjvyQDYSENIhh7KSTmOoqkFU7rn
	/tsvbcxFmM2o8rmiwYsZA9DTlfFZYB0UNwzczWIYZPf4qyz63QIjT5xdaQsMtGK/z70494CYOy/
	uXM6hkzrmDcOoWnWeYREIoaqB40SOrTj2dtN9Kk6FYsPRG0hQft0NK4Qn9QbXLd9vQb9Cw6ZT7r
	DnR8v3RzeT6TlerjxVB+QNgrDqEmp/beiL260UdsugBxpKj8IrzreqFdRko0/DUGUkYlq7djHCW
	Vehb5TGYEikh4SaXXOQ0JDdHhX/pei/4expnFEEMeAMg=
X-Received: by 2002:a05:6820:571c:10b0:6cd:3fdc:a932 with SMTP id
 006d021491bc7-71b3958daaamr25105598eaf.79.1796300199386; Thu, 03 Dec 2026
 04:16:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119050049.174124-1-evers_chen@163.com> <390148175bd6ad32b78b63ecf0f93b1325bd3f3e.97e6a8d6.b10d.4af0.9cd4.cd65446467db@feishu.cn>
 <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
In-Reply-To: <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:16:24 +0800
X-Gm-Features: Aa3M54qLMibFl5GnSJzatflXaEvatx2VVX7r3FcEYPzgoV4qINtyv68yopwjxS4
Message-ID: <CAEEQ3wnWHMAjv8g0Y14iFmGwx7SgX_FGLoHi6WQEoyYhwuLOaA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] riscv: mm: Disable GCOV instrumentation in set_satp_mode()
To: cxg <evers_chen@163.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>, Paul Walmsley <pjw@kernel.org>, 
	Albert Ou <aou@eecs.berkeley.edu>, "Mike Rapoport (Microsoft)" <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Jisheng Zhang <jszhang@kernel.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Vivian Wang <wangruikang@iscas.ac.cn>, 
	Muchun Song <muchun.song@linux.dev>, 
	"Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>, Troy Mitchell <troy.mitchell@linux.dev>, 
	Nam Cao <namcao@linutronix.de>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_041640_865197_F7754581 
X-CRM114-Status: GOOD (  25.24  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ3hnLAoKT24gVGh1LCBEZWMgMywgMjAyNiBhdCA1OjU44oCvUE0gY3hnIDxldmVyc19jaGVu
QDE2My5jb20+IHdyb3RlOgo+Cj4gSGksCj4KPiBHZW50bGUgcGluZyBvbiB0aGlzIHBhdGNoLgo+
Cj4gQW55IGZlZWRiYWNrIHdvdWxkIGJlIGFwcHJlY2lhdGVkLgo+Cj4gVGhhbmtzLAo+IFhpb25n
Z3VpCj4KPgo+ID4gRnJvbTogWGlvbmdndWkgQ2hlbiA8Y2hlbnhpb25nZ3VpQGxhbnhpbmNvbXB1
dGluZy5jb20+Cj4gPgo+ID4gV2hlbiBDT05GSUdfR0NPVl9QUk9GSUxFX0FMTCBpcyBlbmFibGVk
LCBHQ0MgaW5zdHJ1bWVudHMKPiA+IHNldF9zYXRwX21vZGUoKSB3aXRoIEdDT1YgY291bnRlciB1
cGRhdGVzLgo+ID4KPiA+IFRoZSBmdW5jdGlvbiB0ZW1wb3JhcmlseSBlbmFibGVzIGFuIGlkZW50
aXR5IG1hcHBpbmcgdG8gcHJvYmUKPiA+IHN1cHBvcnRlZCBTQVRQIG1vZGVzLiBHQ09WIGluc3Ry
dW1lbnRhdGlvbiBtYXkgYWNjZXNzIGNvdW50ZXJzCj4gPiBvdXRzaWRlIHRoaXMgdGVtcG9yYXJ5
IG1hcHBpbmcgd2hpbGUgU0FUUCBpcyBlbmFibGVkLCBjYXVzaW5nCj4gPiBhIFN0b3JlL0FNTyBw
YWdlIGZhdWx0IGR1cmluZyBlYXJseSBib290Lgo+ID4KPiA+IE9uIFFFTVUgdmlydCB3aXRoIExp
bnV4IDcuNC4wLXJjMSwgdGhlIGZhdWx0IG9jY3VycyBpbW1lZGlhdGVseQo+ID4gYWZ0ZXIgd3Jp
dGluZyBzYXRwLiBUaGUgZmF1bHRpbmcgaW5zdHJ1Y3Rpb24gaXMgYW4gYW1vYWRkLmQKPiA+IHVw
ZGF0aW5nIGEgR0NPViBjb3VudGVyIGluIHNldF9zYXRwX21vZGUoKS4KPiA+Cj4gPiBNYXJrIHNl
dF9zYXRwX21vZGUoKSB3aXRoIF9fbm9fcHJvZmlsZSB0byBwcmV2ZW50IEdDT1YgY291bnRlcgo+
ID4gYWNjZXNzZXMgZHVyaW5nIFNBVFAgcHJvYmluZywgd2hpbGUgcHJlc2VydmluZyBHQ09WIGNv
dmVyYWdlCj4gPiBmb3IgdGhlIG90aGVyIGZ1bmN0aW9ucyBpbiBpbml0LmMuCj4gPgo+ID4gV2l0
aG91dCB0aGlzIGNoYW5nZSwgUUVNVSBmYWlscyBkdXJpbmcgZWFybHkgYm9vdC4gV2l0aCB0aGlz
Cj4gPiBjaGFuZ2UsIHRoZSBrZXJuZWwgcmVhY2hlcyByb290IGZpbGVzeXN0ZW0gbW91bnRpbmcu
Cj4gPgo+ID4gVGhlIGZpeCB3YXMgYWxzbyB2ZXJpZmllZCBvbiBSSVNDLVYgaGFyZHdhcmUgd2l0
aCBMaW51eCA3LjIuMC4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBYaW9uZ2d1aSBDaGVuIDxjaGVu
eGlvbmdndWlAbGFueGluY29tcHV0aW5nLmNvbT4KPiA+IC0tLQo+ID4gIGFyY2gvcmlzY3YvbW0v
aW5pdC5jIHwgNSArKysrLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9tbS9pbml0LmMgYi9h
cmNoL3Jpc2N2L21tL2luaXQuYwo+ID4gaW5kZXggMDcwZWU2OWVhYmIzLi5mMWM3NzhhODIxNTcg
MTAwNjQ0Cj4gPiAtLS0gYS9hcmNoL3Jpc2N2L21tL2luaXQuYwo+ID4gKysrIGIvYXJjaC9yaXNj
di9tbS9pbml0LmMKPiA+IEBAIC04MzMsOCArODMzLDExIEBAIHN0YXRpYyBib29sIF9faW5pdCBp
c192YWRkcl92YWxpZCh1bnNpZ25lZCBsb25nIHZhKQo+ID4gICAqIFRoZSBtYXhpbXVtIFNBVFAg
bW9kZSBpcyBsaW1pdGVkIGJ5IGJvdGggdGhlIGNvbW1hbmQgbGluZSBhbmQgdGhlCj4gPiAibW11
LXR5cGUiCj4gPiAgICogcHJvcGVydHkgaW4gdGhlIGRldmljZSB0cmVlLCBzaW5jZSBzb21lIHBs
YXRmb3JtcyBtYXkgaGFuZyBpZiBhbgo+ID4gdW5zdXBwb3J0ZWQKPiA+ICAgKiBTQVRQIG1vZGUg
aXMgYXR0ZW1wdGVkLgo+ID4gKyAqCj4gPiArICogR0NPViBpbnN0cnVtZW50YXRpb24gbXVzdCBi
ZSBkaXNhYmxlZCBiZWNhdXNlIHRoZSB0ZW1wb3JhcnkgaWRlbnRpdHkKPiA+ICsgKiBtYXBwaW5n
IGRvZXMgbm90IGNvdmVyIEdDT1YgY291bnRlcnMgd2hpbGUgcHJvYmluZyBTQVRQIG1vZGVzLgo+
ID4gICAqLwo+ID4gLXN0YXRpYyBfX2luaXQgdm9pZCBzZXRfc2F0cF9tb2RlKHVpbnRwdHJfdCBk
dGJfcGEpCj4gPiArc3RhdGljIF9faW5pdCBfX25vX3Byb2ZpbGUgdm9pZCBzZXRfc2F0cF9tb2Rl
KHVpbnRwdHJfdCBkdGJfcGEpCj4gPiAgewo+ID4gICAgICAgICAgdTY0IGlkZW50aXR5X3NhdHAs
IGh3X3NhdHA7Cj4gPiAgICAgICAgICB1aW50cHRyX3Qgc2V0X3NhdHBfbW9kZV9wbWQgPSAoKHVu
c2lnbmVkIGxvbmcpc2V0X3NhdHBfbW9kZSkKPiA+ICYgUE1EX01BU0s7Cj4gPiAtLQo+ID4gMi41
My4wCj4KPgoKVGVzdGVkLWJ5OiBZdW5odWkgQ3VpIDxjdWl5dW5odWlAYnl0ZWRhbmNlLmNvbT4K
UmV2aWV3ZWQtYnk6IFl1bmh1aSBDdWkgPGN1aXl1bmh1aUBieXRlZGFuY2UuY29tPgoKVGhhbmtz
LApZdW5odWkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
