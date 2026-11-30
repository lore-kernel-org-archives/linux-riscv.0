Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BC3606A31C
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 12:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CRu/21gT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:Date:Message-ID:From:
	References:Cc:To:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+UuQT+PXC5IOfPA3K0ocMNDYDBbHffDok92OgSMfGPs=; b=CRu/21gTf/+7VEtI6A5glLTZzI
	YU8jfrPf8jhyuvh2RUIpo+vgtWy+hefRH9oTYjk5yNsPLt19GC2zmJ/4qfngCx5xpf2ba130vlN3v
	AoOo+uwIJDaXREDM8w+GEc5ka/rciM7HpQhemgJeJwLMXvnC9n1KJkqUjcAyEWbbaC3lPrigtUxmJ
	Rje3orLGXZeOUUTHvewAxD5dfJ3loV+lE1cVHYQS9yZIp+5P/DnkDA62scMqKsBMlv6pG+DppMFVY
	ewFBSSQtB/XBN9VeMHKeHGsmRGzxDACk7o4xRSf1JPc2ZFh2dTMZLZSoamXK9AAFeNBvDxXDbNcL0
	93x/glpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0No-00000004TzL-3Oav;
	Mon, 30 Nov 2026 12:21:24 +0000
Received: from mail.loongson.cn ([114.242.206.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0Nm-00000004TyO-07az
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 12:21:24 +0000
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8CxPNA4ag1rvUgkAA--.8797S3;
	Mon, 30 Nov 2026 20:21:12 +0800 (CST)
Received: from [127.0.0.1] (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxg8w1ag1rCEc4AA--.17830S2;
	Mon, 30 Nov 2026 20:21:10 +0800 (CST)
Subject: Re: [PATCH bpf-next v1] riscv, bpf: Remove invoke_bpf_mod_ret in code
 comment
To: Pu Lehui <pulehui@huawei.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>, Puranjay Mohan <puranjay@kernel.org>
Cc: linux-riscv@lists.infradead.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261130090000.2848-1-yangtiezhu@loongson.cn>
 <676a79e8-2c68-4d04-85c1-ab94ea7656cf@huawei.com>
From: Tiezhu Yang <yangtiezhu@loongson.cn>
Message-ID: <0e7d9ed9-bfa2-a66d-c6b5-76427dddcf7d@loongson.cn>
Date: Mon, 30 Nov 2026 20:21:08 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <676a79e8-2c68-4d04-85c1-ab94ea7656cf@huawei.com>
Content-Language: en-US
X-CM-TRANSID: qMiowJDxg8w1ag1rCEc4AA--.17830S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxCF48Ary8GF48Zw4kuF48AFc_yoW5Gw4rpr
	WrJF4fArWq9rnYqFyIqa18XFy7Jr1qg3ZrGry8KFWrAanFqryjqr1Sqa1Y9FW5Ar4FyF40
	vrWUKwn8u3WkZFXCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU9Sb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07
	AlzVAYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwCFI7km07C2
	67AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI
	8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWU
	CwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBI
	daVFxhVjvjDU0xZFpf9x07j0sjUUUUUU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_042122_551974_FC0C434D 
X-CRM114-Status: GOOD (  20.55  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTEvMzAvMjYgNzo1NiBQTSwgUHUgTGVodWkgd3JvdGU6Cj4gCj4gCj4gT24gMjAyNi8xMS8z
MCAxNzowMCwgVGllemh1IFlhbmcgd3JvdGU6Cj4+IFRoZXJlIGlzIG5vIGZ1bmN0aW9uIGludm9r
ZV9icGZfbW9kX3JldCgpLCByZW1vdmUgaXQgaW4gdGhlIGNvZGUgY29tbWVudAo+PiB0byByZWZs
ZWN0IHRoZSByZWFsaXR5Lgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBUaWV6aHUgWWFuZyA8eWFuZ3Rp
ZXpodUBsb29uZ3Nvbi5jbj4KPj4gLS0tCj4+IEkgZ3Vlc3MgdGhpcyBpcyBhIGNvcHktcGFzdGUg
aXNzdWUgZnJvbSBvdGhlciBhcmNoaXRlY3R1cmVzLAo+PiBiZWNhdXNlIHRoZXJlIHdhcyBhbHJl
YWR5IG5vIGludm9rZV9icGZfbW9kX3JldCgpIGluIHRoZSBpbml0aWFsCj4+IGNvbW1pdCA0OWI1
ZTc3YWUzZTIgKCJyaXNjdiwgYnBmOiBBZGQgYnBmIHRyYW1wb2xpbmUgc3VwcG9ydCBmb3IgUlY2
NCIpOgo+Pgo+PiAkIGdyZXAgLXJuICJicmFuY2hlcyBzYXZlZCBpbiBpbnZva2VfYnBmX21vZF9y
ZXQgd2l0aCIgLgo+PiAuL2FyY2gveDg2L25ldC9icGZfaml0X2NvbXAuYzo0NTUyOsKgwqDCoMKg
wqDCoMKgIC8qIFVwZGF0ZSB0aGUgYnJhbmNoZXMgCj4+IHNhdmVkIGluIGludm9rZV9icGZfbW9k
X3JldCB3aXRoIHRoZQo+PiAuL2FyY2gvYXJtNjQvbmV0L2JwZl9qaXRfY29tcC5jOjM1MjQ6wqDC
oMKgIC8qIHVwZGF0ZSB0aGUgYnJhbmNoZXMgc2F2ZWQgCj4+IGluIGludm9rZV9icGZfbW9kX3Jl
dCB3aXRoIGNibnogKi8KPj4gLi9hcmNoL3Bvd2VycGMvbmV0L2JwZl9qaXRfY29tcC5jOjExNTA6
wqDCoMKgIC8qIFVwZGF0ZSBicmFuY2hlcyBzYXZlZCBpbiAKPj4gaW52b2tlX2JwZl9tb2RfcmV0
IHdpdGggYWRkcmVzcyBvZiBkb19mZXhpdCAqLwo+PiAuL2FyY2gvcmlzY3YvbmV0L2JwZl9qaXRf
Y29tcDY0LmM6MTMwMDrCoMKgwqAgLyogdXBkYXRlIGJyYW5jaGVzIHNhdmVkIGluIAo+PiBpbnZv
a2VfYnBmX21vZF9yZXQgd2l0aCBibmV6ICovCj4+Cj4+IMKgIGFyY2gvcmlzY3YvbmV0L2JwZl9q
aXRfY29tcDY0LmMgfCAyICstCj4+IMKgIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwg
MSBkZWxldGlvbigtKQo+Pgo+PiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9uZXQvYnBmX2ppdF9j
b21wNjQuYyAKPj4gYi9hcmNoL3Jpc2N2L25ldC9icGZfaml0X2NvbXA2NC5jCj4+IGluZGV4IGE3
YTdkMmY5ZGE4NS4uZmI1ODUyNGNkMDk1IDEwMDY0NAo+PiAtLS0gYS9hcmNoL3Jpc2N2L25ldC9i
cGZfaml0X2NvbXA2NC5jCj4+ICsrKyBiL2FyY2gvcmlzY3YvbmV0L2JwZl9qaXRfY29tcDY0LmMK
Pj4gQEAgLTEyOTcsNyArMTI5Nyw3IEBAIHN0YXRpYyBpbnQgX19hcmNoX3ByZXBhcmVfYnBmX3Ry
YW1wb2xpbmUoc3RydWN0IAo+PiBicGZfdHJhbXBfaW1hZ2UgKmltLAo+PiDCoMKgwqDCoMKgwqDC
oMKgwqAgZW1pdF9zZChSVl9SRUdfRlAsIC0ocmV0dmFsX29mZiAtIDgpLCByZWdtYXBbQlBGX1JF
R18wXSwgY3R4KTsKPj4gwqDCoMKgwqDCoCB9Cj4+IC3CoMKgwqAgLyogdXBkYXRlIGJyYW5jaGVz
IHNhdmVkIGluIGludm9rZV9icGZfbW9kX3JldCB3aXRoIGJuZXogKi8KPiAKPiBJIHRoaW5rIHRo
aXMgaXMgYSBiaXQgdmFndWUuIEhvdyBhYm91dDoKPiAvKiBwYXRjaCBmbW9kX3JldCBub3BzIHdp
dGggYm5leiB0byBza2lwIG9yaWdfY2FsbCAqLwo+IAo+PiArwqDCoMKgIC8qIHVwZGF0ZSBicmFu
Y2hlcyB3aXRoIGJuZXogKi8KPj4gwqDCoMKgwqDCoCBmb3IgKGkgPSAwOyBjdHgtPmluc25zICYm
IGkgPCBmbW9kX3JldC0+bnJfbm9kZXM7IGkrKykgewo+PiDCoMKgwqDCoMKgwqDCoMKgwqAgb2Zm
c2V0ID0gbmluc25zX3J2b2ZmKGN0eC0+bmluc25zIC0gYnJhbmNoZXNfb2ZmW2ldKTsKPj4gwqDC
oMKgwqDCoMKgwqDCoMKgIGluc24gPSBydl9ibmUoUlZfUkVHX1QxLCBSVl9SRUdfWkVSTywgb2Zm
c2V0ID4+IDEpOwoKVGhlIHJlYXNvbiBJIHdyb3RlCi8qIHVwZGF0ZSBicmFuY2hlcyB3aXRoIGJu
ZXogKi8KaXMgdG8ga2VlcCBpdCBzeW1tZXRyaWMgd2l0aCB0aGUgZWFybGllciBjb21tZW50Ci8q
IHVwZGF0ZSBicmFuY2ggd2l0aCBiZXF6ICovCmluIGludm9rZV9icGZfcHJvZygpLCBhbmQgYWxz
byBjb25zaXN0ZW50IHdpdGggdGhlIExvb25nQXJjaApCUEYgSklUIGltcGxlbWVudGF0aW9uIChh
cmNoL2xvb25nYXJjaC9uZXQvYnBmX2ppdC5jKSwgd2hpY2gKdXNlcyB0aGUgZXhhY3Qgc2FtZSBw
aHJhc2luZyBpbiBib3RoIHBsYWNlcy4KCkFsc28sIGJyYW5jaGVzX29mZltdIGlzIHBvcHVsYXRl
ZCByaWdodCBhYm92ZSB0aGlzIGxvb3Agd2l0aAp0aGUgY29tbWVudCAvKiBub3AgcmVzZXJ2ZWQg
Zm9yIGNvbmRpdGlvbmFsIGp1bXAgKi8sIHNvIHRoZQpjb250ZXh0IGlzIHF1aXRlIGNsb3NlIGFu
ZCBjbGVhciBoZXJlLgoKSSBhbSBmaW5lIHdpdGggZWl0aGVyIHdheSwgbGV0J3Mgc2VlIHdoYXQg
QmrDtnJuIGFuZCBQdXJhbmpheQp0aGluaywgYW5kIEkgY2FuIHNlbmQgYSB2MiBpZiB0aGUgbW9y
ZSBkZXNjcmlwdGl2ZSBjb21tZW50IGlzCnByZWZlcnJlZC4KClRoYW5rcywKVGllemh1CgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3Yg
bWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
