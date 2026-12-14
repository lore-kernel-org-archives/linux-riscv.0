Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40C1606A68D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 07:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHi6ADn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GQ0feCwCLmprbYEaMdta94rCURA+0+hwDLpq/L7ScrU=; b=bHi6ADn56yevY8Ts7eG+sD6PtZ
	l6HxnDy6F+cbkeaAMPD4Gt7ytZi8huujlvUFiEfPMYs7oitaaC9ZQYzdccChsX6iENkx0a5Q27S9v
	RACJktbF2wkjYP9NHQlkdRMqOExmBZoliN1OloG3JiNpHKvEY75XZcVMGHJw25MkpC7NAWJjeo/+Q
	P/VabjeCEIxvE6rdWmxN3yqA1lLq0lkAsF0YeuCzr9hwld7GuWbWwNqRm5nT8wUn3DM2leQJ8xo3h
	1FPSkBwbxu88cGZjmvFRYVnwmACDXipYBsVim9jLbpMj7UImg5a5E/fBAPIemOghBrMlUY0sAicfJ
	75f572Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0SY-00000006QS5-3w6z;
	Mon, 14 Dec 2026 07:26:58 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0ST-00000006QQo-1L9r
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 07:26:57 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowAAXsrc2mh9rAIE+Aw--.2202S2;
	Mon, 14 Dec 2026 15:26:47 +0800 (CST)
Message-ID: <c9a3671910a3bbb0be593a718e17bee96fd21271.camel@iscas.ac.cn>
Subject: Re: [PATCH 00/12] mailbox: th1520: add support for Zhihe A210
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei	
 <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, Paul
 Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>,  Alexandre Ghiti	 <alex@ghiti.fr>, Han Gao
 <gaohan@iscas.ac.cn>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org
Date: Mon, 14 Dec 2026 15:26:46 +0800
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowAAXsrc2mh9rAIE+Aw--.2202S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw18CFy7AF1xZr17CFykZrb_yoW8Kw15pa
	9xKr4fJFZ5JFy3WFn2qr1jvr4kXr95X3s8Jw13Kw17A3s8tF15J34fKa1F9r97Gr1SqF17
	A3ZY9rn5KwnIyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvE14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kI
	c2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbV
	WUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF
	67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42
	IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF
	0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWI
	evJa73UjIFyTuYvjfUonmRUUUUU
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_232653_745742_7FC8A777 
X-CRM114-Status: GOOD (  14.06  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMTTkuIDnmoQgMTQ6MzEgKzA4MDDvvIxJY2Vub3d5IFpoZW5n5YaZ6YGT77ya
Cj4gWmhpaGUgQTIxMCB1c2VzIHRoZSBzYW1lIG1haWxib3ggSVAgd2l0aCBULUhlYWQgVEgxNTIw
LCBidXQgd2l0aAo+IGEgZGlmZmVyZW50IG1haWxib3ggbnVtYmVyIGFuZCBkaWZmZXJlbnQgYXJy
YW5nZW1lbnQuCgpDbGFyaWZ5IGZvciBzb21lIFNhc2hpa28gY29tbWVudHM6CgpBMjEwIG1haWxi
b3hlcyBhbHNvIGhhdmUgNCBjaGFubmVscywgdGhlIGV4dHJhIDIgY2hhbm5lbHMgY2FuIGFsc28g
YmUKY29ubmVjdGVkIHdpdGggZWFjaCBvdGhlciBhbmQgcHJvcGVybHkgY29tbXVuaWNhdGUuCgpJ
IHdpbGwgbWVudGlvbiB0aGlzIGluIHRoZSBuZXh0IHJldmlzaW9uIG9mIHRoaXMgcGF0Y2hzZXQu
CgpUaGFua3MsCkljZW5vd3kKCj4gCj4gQWRkIHN1cHBvcnQgZm9yIGl0IHRvIHRoZSBtYWlsYm94
LXRoMTUyMCBkcml2ZXIuIE1hbnkgdGhpbmdzIGFyZQo+IGRlLWhhcmRjb2RlZCBmcm9tIHRoaXMg
ZHJpdmVyIGluIHRoaXMgcHJvY2VzcywgYW5kIHN1cHBvcnQgZm9yIHByb3RvY29scwo+IGJ5cGFz
c2luZyBBQ0sgaW50ZXJydXB0cyBpcyBhZGRlZCBmb3IgQVJNIFNDTUkgc3VwcG9ydC4KPiAKPiBJ
IGhhdmUgY29tbXVuaWNhdGVkIHdpdGggSGFuIEdhbywgYW5kIHdlIGFncmVlZCB0aGF0IHRoaXMg
cGF0Y2hzZXQgd291bGQKPiBkZXByZWNhdGUgaGlzIGRyaXZlciBhdCBbMV0uCj4gCj4gVGhlIGZp
cnN0IGJpbmRpbmcgcGF0Y2ggaXMgcHJldmlvdXNseSBzZW50IGF0IFsyXS4gSXRzIGNvbW1pdCBt
ZXNzYWdlIGlzCj4gY2hhbmdlZCB0byBhZGQgYSBUSDE1MjAgdXNlciBtYW51YWwgbGluay4KPiAK
PiBbMV0gaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5rLzIwMjYxMTIxLWEyMTAtc2NtaS12NC0zLTRh
Nzk1YTBhOWZjOUBpc2Nhcy5hYy5jbgo+IFsyXSBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAy
NjEyMDQtdGgxNTIwLW1ib3gtYmluZGluZy1vdGhlci1tYm94ZXMtdjEtMS00NzgxZjI2NThmNTJA
aXNjYXMuYWMuY24KPiAKPiBTaWduZWQtb2ZmLWJ5OiBJY2Vub3d5IFpoZW5nIDx6aGVuZ3hpbmdk
YUBpc2Nhcy5hYy5jbj4KPiAtLS0KPiBJY2Vub3d5IFpoZW5nICgxMik6Cj4gICAgICAgZHQtYmlu
ZGluZ3M6IG1haWxib3g6IHRoMTUyMDogYWRkIGNvbXBhdGlibGVzIGZvciBvdGhlciBtYm94ZXMK
PiAgICAgICBkdC1iaW5kaW5nczogbWFpbGJveDogdGgxNTIwOiBhZGQgYSBjZWxsIGZvciBjaGFu
bmVsIGZsYWdzCj4gICAgICAgZHQtYmluZGluZ3M6IG1haWxib3g6IHRoMTUyMDogYWRkIGRlZmlu
aXRpb25zIGZvciBjaGFubmVsIEFDSyBwb2xsIGZsYWdzCj4gICAgICAgZHQtYmluZGluZ3M6IG1h
aWxib3g6IHRoMTUyMDogYWRkIGNvbXBhdGlibGVzIGZvciBaaGloZSBBMjEwIG1haWxib3hlcwo+
ICAgICAgIG1haWxib3g6IHRoMTUyMDogcmVtb3ZlIHRoZSBoYXJkY29kZWQgMHg0MDAwIG9mZnNl
dAo+ICAgICAgIG1haWxib3g6IHRoMTUyMDogZGUtaGFyZGNvZGUgdGhlIGN1cnJlbnQgbWFpbGJv
eCBJRAo+ICAgICAgIG1haWxib3g6IHRoMTUyMDogYWNxdWlyaW5nIHJlbW90ZSBBQ0sgcG9sbGlu
ZyBpbmZvIGZyb20gZmxhZ3MKPiAgICAgICBtYWlsYm94OiB0aDE1MjA6IGFkZCBzdXBwb3J0IGZv
ciBjbGllbnQtc2lkZSBBQ0sKPiAgICAgICBtYWlsYm94OiB0aDE1MjA6IHByb3Blcmx5IGhhbmRs
ZSBzZW5kaW5nIE5VTEwgbWVzc2FnZQo+ICAgICAgIG1haWxib3g6IHRoMTUyMDogZHJvcCB0aDE1
MjBfbWJveF9pY3VfY3B1X2lkIGVudW0KPiAgICAgICBtYWlsYm94OiB0aDE1MjA6IGFkZCBzdXBw
b3J0IGZvciBaaGloZSBBMjEwIEFQIG1haWxib3gKPiAgICAgICByaXNjdjogZHRzOiB0aGVhZDog
dGgxNTIwOiBhZGFwdCBuZXcgbWFpbGJveCBiaW5kaW5nCj4gCj4gIC4uLi9iaW5kaW5ncy9tYWls
Ym94L3RoZWFkLHRoMTUyMC1tYm94LnlhbWwgICAgICAgIHwgIDE5ICsrLQo+ICBhcmNoL3Jpc2N2
L2Jvb3QvZHRzL3RoZWFkL3RoMTUyMC5kdHNpICAgICAgICAgICAgICB8ICAgNSArLQo+ICBkcml2
ZXJzL21haWxib3gvbWFpbGJveC10aDE1MjAuYyAgICAgICAgICAgICAgICAgICB8IDE3MCArKysr
KysrKysrKysrLS0tLS0tLS0KPiAgaW5jbHVkZS9kdC1iaW5kaW5ncy9tYWlsYm94L3RoZWFkLHRo
MTUyMC1tYm94LmggICAgfCAgMTcgKysrCj4gIDQgZmlsZXMgY2hhbmdlZCwgMTQ0IGluc2VydGlv
bnMoKyksIDY3IGRlbGV0aW9ucygtKQo+IC0tLQo+IGJhc2UtY29tbWl0OiAyOTJhYzliNjkzZmEw
Y2NiNTQxYWJiNTRjNjBhODUwNzUwN2NlMzY0Cj4gY2hhbmdlLWlkOiAyMDI2MTIxNC1tYWlsYm94
LXRoMTUyMC1hZGQtYTIxMC0zOTgyZjQ5NTJiNWIKPiAKPiBCZXN0IHJlZ2FyZHMsCj4gLS0gIAo+
IEljZW5vd3kgWmhlbmcgPHpoZW5neGluZ2RhQGlzY2FzLmFjLmNuPgoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlz
dApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
