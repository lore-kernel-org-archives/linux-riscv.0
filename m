Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DE9606A32E
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 07:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kUq/xlDR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=FEfOE3zx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Mime-Version:Message-Id:
	From:Date:Subject:References:Cc:To:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ERPLbaen5ybUAJvF6gUsPtnGahRq0zRZLQBTGrRxK7w=; b=kUq/xlDR+yKbR4ZMy+DyDpBYnD
	XL9VehwE5Kv80KWkobD3aqOeH8+NhiZTmFupf6HtbM7xABAwfiNHr2FhnIrsd0P/TlSKHKcoOqq+r
	PF0C9GKPawvnWKhljbR6U/RU/Z1u+bFDw7EgBfYzvWYF7aVvRkVhyox6mIxprWsgQp06j+4rguPwm
	zj7tteLSq+c6hYu2lDMTd+Zf0L6cttNj9igS2fDfLBv5FNsL1nsJCc6yfzchQbSdJ9RzdnunoTl8y
	3YP86QS7nuWi0vTLJOB6XBroJhnnHJZuM1cORRlmzO/UmyPXk+kDs3xt4i5WlvU9/MEBwrUv5+bc6
	JNwZ8x4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0YI-00000006VCp-2JEO;
	Mon, 14 Dec 2026 07:32:54 +0000
Received: from va-2-35.ptr.blmpb.com ([209.127.231.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Y4-00000006V3U-2oio
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 07:32:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1797233551; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=je4VsYmrRgZ+012U79a1kUQ1SOjBGHZ0v+2ZiJI1PG4=;
 b=FEfOE3zxiqnn1vlR1mQ201uAmOxXg+8/UuSDLFAt887L+EbBiyliS+pimS3xOo6tLqxrFT
 Rc8/lTXWMqdLQYoWNxqmVjuSkPwwc1h6jp4w/jnrYRTGzpwWcQKwDvVrQOjw0YpyRuglfc
 FWompF1DQJc7wRnYNwZwgIO8cjYgaTDoQHEY7uqBCcImTNORsvnvcc/a+E6acwoUo3lx+y
 GYx1+KqAYo/gc4jP51vvmkVkaaXOiEpN8RGBT1smfHDE1Ns1aYO7HLsSNiNxW7SAdTUYL2
 6GHI/bJPnvqVKLkUYu4KLl2Y8EBwuQ2lnRCwLN9xOGhKTxtxG+x2PVwAGzzGMw==
To: "yunhui cui" <cuiyunhui@bytedance.com>, 
	"Atish Patra" <atish.patra@linux.dev>
Cc: <yang.yicong@picoheart.com>, <anup@brainfault.org>, <will@kernel.org>, 
	<mark.rutland@arm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>, 
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <thecharlesjenkins@gmail.com>, 
	<linux-riscv@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, 
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
References: <20261210055041.60488-1-cuiyunhui@bytedance.com> <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com> <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com> <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev> <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Mon, 14 Dec 2026 15:32:26 +0800
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Mon, 14 Dec 2026 15:32:28 +0800
X-Lms-Return-Path: <lba+26b1f9b8d+16522a+lists.infradead.org+yang.yicong@picoheart.com>
From: "Yicong Yang" <yang.yicong@picoheart.com>
Message-Id: <39eaf56a-c2ce-4a77-9421-c8a8196f630f@picoheart.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
In-Reply-To: <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Content-Language: en-US
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_233240_955385_D94B2E1A 
X-CRM114-Status: GOOD (  13.49  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi8xMi8xMSAxNToyNSwgeXVuaHVpIGN1aSB3cm90ZToKPiBIaSBBdGlzaCwKPiAKPiBP
biBGcmksIERlYyAxMSwgMjAyNiBhdCAzOjIx4oCvUE0gQXRpc2ggUGF0cmEgPGF0aXNoLnBhdHJh
QGxpbnV4LmRldj4gd3JvdGU6Cj4+Cj4+Cj4+IE9uIDEyLzEwLzI2IDc6NDYgUE0sIHl1bmh1aSBj
dWkgd3JvdGU6Cj4+PiBIaSBZaWNvbmcsCj4+Pgo+Pj4gT24gVGh1LCBEZWMgMTAsIDIwMjYgYXQg
NDo0NOKAr1BNIFlpY29uZyBZYW5nIDx5YW5nLnlpY29uZ0BwaWNvaGVhcnQuY29tPiB3cm90ZToK
Pj4+PiBPbiAyMDI2LzEyLzEwIDEzOjUwLCBZdW5odWkgQ3VpIHdyb3RlOgo+Pj4+PiBBZnRlciB1
bmJpbmRpbmcgdGhlIHJpc2N2LXBtdS1zYmkgZHJpdmVyIGFuZCBhdHRlbXB0aW5nIHRvIGJpbmQg
aXQgYWdhaW4KPj4+Pj4gdGhyb3VnaCBzeXNmcywgYSBzdWJzZXF1ZW50IHBlcmZfZXZlbnRfb3Bl
bigpIGRlcmVmZXJlbmNlcyBOVUxMIGluCj4+Pj4+IHBtdV9zYmlfY3RyX2dldF93aWR0aCgpLgo+
Pj4+Pgo+Pj4+PiBUaGUgYnVpbHQtaW4gZHJpdmVyIGluaXRpYWxpemVzIGEgc2luZ2xlIFBNVSBh
dCBib290IGFuZCBoYXMgbm8gcmVtb3ZlCj4+Pj4+IGNhbGxiYWNrLiBVbmJpbmRpbmcgdGhlcmVm
b3JlIGxlYXZlcyB0aGUgb3JpZ2luYWwgUE1VIHJlZ2lzdGVyZWQuCj4+Pj4+IFJlYmluZGluZyBm
YWlscyB3aXRoIC1FRVhJU1QsIGFuZCB0aGUgcHJvYmUgZmFpbHVyZSBwYXRoIGZyZWVzIGFuZCBj
bGVhcnMKPj4+Pj4gdGhlIGdsb2JhbCBwbXVfY3RyX2xpc3Qgc3RpbGwgdXNlZCBieSB0aGUgb3Jp
Z2luYWwgUE1VLgo+Pj4+Pgo+Pj4+PiBDUFUgUE1VIGRyaXZlcnMgZ2VuZXJhbGx5IGRvIG5vdCBu
ZWVkIG1hbnVhbCBiaW5kaW5nIG9yIHVuYmluZGluZy4gU2V0Cj4+Pj4+IHN1cHByZXNzX2JpbmRf
YXR0cnMgdG8gZGlzYWJsZSB0aGVzZSBzeXNmcyBpbnRlcmZhY2VzLgo+Pj4+Pgo+Pj4+PiBGaXhl
czogZTk5OTE0MzQ1OTZmICgiUklTQy1WOiBBZGQgcGVyZiBwbGF0Zm9ybSBkcml2ZXIgYmFzZWQg
b24gU0JJIFBNVSBleHRlbnNpb24iKQo+Pj4+PiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+
Pj4+PiBTaWduZWQtb2ZmLWJ5OiBZdW5odWkgQ3VpIDxjdWl5dW5odWlAYnl0ZWRhbmNlLmNvbT4K
Pj4+Pj4gLS0tCj4+Pj4+ICAgZHJpdmVycy9wZXJmL3Jpc2N2X3BtdV9zYmkuYyB8IDEgKwo+Pj4+
PiAgIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQo+Pj4+Pgo+Pj4+PiAtLS0gYS9kcml2
ZXJzL3BlcmYvcmlzY3ZfcG11X3NiaS5jCj4+Pj4+ICsrKyBiL2RyaXZlcnMvcGVyZi9yaXNjdl9w
bXVfc2JpLmMKPj4+Pj4gQEAgLTE1ODcsNiArMTU4Nyw3IEBACj4+Pj4+ICAgICAgICAucHJvYmUg
ICAgICAgICAgPSBwbXVfc2JpX2RldmljZV9wcm9iZSwKPj4+Pj4gICAgICAgIC5kcml2ZXIgICAg
ICAgICA9IHsKPj4+Pj4gICAgICAgICAgICAgICAgLm5hbWUgICA9IFJJU0NWX1BNVV9TQklfUERF
Vl9OQU1FLAo+Pj4+PiArICAgICAgICAgICAgIC5zdXBwcmVzc19iaW5kX2F0dHJzID0gdHJ1ZSwK
Pj4+PiByZWFzb24gZm9yIG5vdCBmaXhpbmcgdGhlIGxlZ2FjeSBkcml2ZXIgYXMgd2VsbD8gdGhl
Cj4+Pj4gaXNzdWUgYWxzbyBleGlzdHMgdGhlcmUuCj4+PiBJbiBteSBvcGluaW9uLCB0aGUgbGVn
YWN5IGRyaXZlciBtYXkgYmUgY2xlYW5lZCB1cCBzZXBhcmF0ZWx5IGxhdGVyLgo+Pgo+PiBJIHRo
aW5rIGl0J3MgdGltZSB0byByZW1vdmUgdGhlIGxlZ2FjeSBkcml2ZXIgYWx0b2dldGhlci4gSXQg
d2FzIGFkZGVkCj4+IGJlY2F1c2UgdGhlcmUKPj4gd2VyZSBub3QgbWFueSBwbGF0Zm9ybXMgc3Vw
cG9ydGluZyBocG1jb3VudGVyIGF0IHRoYXQgdGltZS4KPiAKPiBBZ3JlZWQsIHRoYXQgaXMgd2hh
dCBJIG1lYW50IGFzIHdlbGwuCj4gCgpmaW5lIGJ1dCBpdCdzIHR3byBkaWZmZXJlbnQgcXVlc3Rp
b25zLiB3ZSBzdGlsbCBuZWVkIHRvIGdldCB0aGUgbGVnYWN5CmRyaXZlciBmaXhlZCBhbmQgYmFj
a3BvcnQgdG8gdGhlIHN0YWJsZSBicmFuY2hlcyBhcyBpdCdzIGEgcmVhbCBpc3N1ZQp0aGF0IGNv
dWxkIGNyYXNoIHRoZSBzeXN0ZW0sIG5vIG1hdHRlciB3ZSdsbCByZW1vdmUgdGhlIHN1cHBvcnQg
b3Igbm90CmluIG5leHQgY3ljbGUuCgpzbyBwbGVhc2Ugc2VuZCBhIHNlcGFyYXRlZCBmaXggZm9y
IHRoZSBsZWdhY3kgZHJpdmVyLgoKdGhhbmtzLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yaXNjdgo=
