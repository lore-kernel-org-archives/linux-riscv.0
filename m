Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241DA606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 18:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wTZXD4CR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uf6Es9l4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:From:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zNpFBKEb5PTlZ/VF2dTQQwFvGEoqRiz+u7qhKqUu3q4=; b=wTZXD4CR4JucJrVInjiLcPY6t2
	mqQfm07yEA9fAlLHlF5rfyggCUp+U+BquJi6tPt+vGJM99sF4F0Jg6cjsCsbLeXk4578rTTDndLhr
	XE1gDKRT2iWmRKAIcCKBfc7zH6g8icqyGDUTycW9l1Zkdlnf3j0tVP1SImI+5wsasBradd9I6uJls
	ApSGTIASspz93NHIya/msg/UugNXvvo/iaMkM2NPP11lknESyeH1vjLM+ZdkbUfdJGGllU9Q9k+I4
	ur7ShjwQGmqhmdu2PJ4AIs0CfXikPnPgbjjujveTTTD7JUi+z3eUsmEGSpQ7BMEf/RyaLfW8ufqwv
	kXGHiXhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBi9-0000000FbLo-2qb9;
	Thu, 03 Dec 2026 18:39:17 +0000
Received: from out-69.mta1.migadu.com ([2001:41d0:203:375::45] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBi5-0000000FbKP-1Aqj
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 18:39:16 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=WiM/ohxt6cIGJCFOXUQHomeZbGlcNUlgA1uRAZKW95g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796323149; v=1; x=1796927949;
 b=uf6Es9l4/1YMBULUwkl3NmenSSaeUF+ryIv5lnXJylS7ILnTotxVCyPKoGYDl6WJ2br0yde1
 30nSwQiLtBEelC+F8yjaPlWu2v2dIX0NCgGtY6yJrjsUGOCDXlgNvLE0BGgLzCWN5g5TQd8RSgx
 Nl9qlir9SQ2F8uctq8vMdWuM=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 95b865984a24dcc8;
	Thu, 03 Dec 2026 18:39:08 +0000
X-Mizu-Trace-ID: 95b865984a24dcc8
X-Migadu-Flow: FLOW_OUT
Message-ID: <8e9e1b6e-239d-43f4-a6dd-8834acc60788@linux.dev>
Date: Thu, 3 Dec 2026 19:39:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Clement Leger <clement.leger@linux.dev>
Subject: Re: [PATCH] riscv: misaligned: Do not decode cm.push as c.fsdsp
 without Zcd
To: Zihui Guo <youzih27@gmail.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261203053317.24927-1-youzih27@gmail.com>
Content-Language: en-US
In-Reply-To: <20261203053317.24927-1-youzih27@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_103915_205903_B0123E02 
X-CRM114-Status: GOOD (  22.70  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzMvMjYgMDY6MzMsIFppaHVpIEd1byB3cm90ZToKPiBUaGUgbWlzYWxpZ25lZCBzdG9y
ZSBlbXVsYXRpb24gZGVjb2RlcyB0aGUgYy5mc2RzcCBlbmNvZGluZyB3aXRob3V0Cj4gY2hlY2tp
bmcgZm9yIFpjZC4gWmNtcCBhbmQgWmNtdCByZXVzZSB0aGF0IGVuY29kaW5nIGZvciBjbS5wdXNo
LAo+IGNtLnBvcCwgY20ucG9wcmV0LCBjbS5wb3ByZXR6LCBjbS5tdnNhMDEsIGNtLm12YTAxcywg
Y20uanQgYW5kCj4gY20uamFsdCwgYW5kIGJvdGggZXh0ZW5zaW9ucyBhcmUgaW5jb21wYXRpYmxl
IHdpdGggWmNkLiBPbiBhIGhhcnQKPiB3aXRoIFpjbXAsIGEgY20ucHVzaCB3aXRoIGEgbWlzYWxp
Z25lZCBzcCB0cmFwcyBhbmQgaXMgZW11bGF0ZWQgYXMKPiBjLmZzZHNwOiBlaWdodCBieXRlcyBv
ZiBhIGZsb2F0aW5nLXBvaW50IHJlZ2lzdGVyIGFyZSBzdG9yZWQgaW5zdGVhZAo+IG9mIHRoZSBy
ZWdpc3RlciBsaXN0LCBzcCBpcyBub3QgYWRqdXN0ZWQsIGFuZCB0aGUgdGFzayBjb250aW51ZXMg
d2l0aAo+IHRoZSB3cm9uZyBzdGFjayBjb250ZW50cy4KPiAKPiBPbmx5IGFjY2VwdCB0aGUgYy5m
c2RzcCBlbmNvZGluZyB3aGVuIFpjZCBpcyBwcmVzZW50LiBPdGhlcndpc2UgdGhlCj4gc3RvcmUg
aXMgbm90IGVtdWxhdGVkIGFuZCB0aGUgdGFzayBnZXRzIFNJR0JVUywgYXMgZm9yIGFueSBvdGhl
ciBzdG9yZQo+IHRoZSBlbXVsYXRvciBkb2VzIG5vdCBoYW5kbGUuCj4gCj4gRml4ZXM6IDdjNTg2
YTU1NWE0OCAoInJpc2N2OiBhZGQgZmxvYXRpbmcgcG9pbnQgaW5zbiBzdXBwb3J0IHRvIG1pc2Fs
aWduZWQgYWNjZXNzIGVtdWxhdGlvbiIpCj4gU2lnbmVkLW9mZi1ieTogWmlodWkgR3VvIDx5b3V6
aWgyN0BnbWFpbC5jb20+Cj4gLS0tCj4gVGVzdGVkIG9uIFNwaWtlIChydjY0aW1hZmRfemljc3Jf
emlmZW5jZWlfemljbnRyX3ppaHBtX3pjYV96Y21wLCBubyBDCj4gb3IgWmNkKSB3aXRoIE9wZW5T
QkkgbWFzdGVyLCBhbmQgTGludXggYnVpbHQgd2l0aCBSSVNDVl9JU0FfQz1uIGFuZAo+IFJJU0NW
X1NCSV9GV0ZUX0RFTEVHQVRFX01JU0FMSUdORUQ9eSwgc28gdGhhdCBtaXNhbGlnbmVkIHN0b3Jl
cyBhcmUKPiBlbXVsYXRlZCBieSB0aGUga2VybmVsICgiU0JJIG1pc2FsaWduZWQgYWNjZXNzIGV4
Y2VwdGlvbiBkZWxlZ2F0aW9uCj4gb2siKS4gQSB1c2VyIHByb2Nlc3MgZXhlY3V0ZXMgY20ucHVz
aCB7cmF9LCAtMTYgKDB4Yjg0Mikgd2l0aAo+IHNwID0gNCBtb2QgOC4KPiAKCj4gQmVmb3JlOiB0
aGUgc3RvcmUgaXMgZW11bGF0ZWQgYXMgYy5mc2RzcC4gc3AgaXMgdW5jaGFuZ2VkLCB0aGUgdmFs
dWUgb2YKPiBmMTYgaXMgd3JpdHRlbiBhdCBzcC04LCBhbmQgdGhlIHByb2Nlc3MgY29udGludWVz
IHdpdGhvdXQgYSBzaWduYWwuCj4gQWZ0ZXI6IHRoZSBwcm9jZXNzIGdldHMgU0lHQlVTIChCVVNf
QURSQUxOKS4KPiBXaXRoIGFuIGFsaWduZWQgc3AsIGNtLnB1c2ggYmVoYXZlcyBjb3JyZWN0bHkg
b24gYm90aCBrZXJuZWxzLgo+IAo+IE5vdCB0ZXN0ZWQgb24gaGFyZHdhcmU7IHRoZSB0ZXN0IHBy
b2dyYW0gaXMgYXZhaWxhYmxlIG9uIHJlcXVlc3QuCgpIaSBaaWh1aSwKCkNvdWxkIHlvdSBhZGQg
dGhlIHJlcHJvZHVjZXIgYXMgYSBzZWxmdGVzdCBpZiBwb3NzaWJsZSA/Cgo+IAo+IEFzc2lzdGVk
LWJ5OiBDbGF1ZGU6Y2xhdWRlLW9wdXMtNS01CgpJIHRoaW5rIHRoZSBjb25zZW5zdXMgaXMgdGhh
dCB0aGlzIGxpbmUgY2FuIG5vdyBiZSBvbWl0dGVkLgoKPiAKPiAgIGFyY2gvcmlzY3Yva2VybmVs
L3RyYXBzX21pc2FsaWduZWQuYyB8IDQgKysrLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2tlcm5l
bC90cmFwc19taXNhbGlnbmVkLmMgYi9hcmNoL3Jpc2N2L2tlcm5lbC90cmFwc19taXNhbGlnbmVk
LmMKPiBpbmRleCA2ZThhZTZjNjYzMjIuLjRlNWQxZDA5YTcxZSAxMDA2NDQKPiAtLS0gYS9hcmNo
L3Jpc2N2L2tlcm5lbC90cmFwc19taXNhbGlnbmVkLmMKPiArKysgYi9hcmNoL3Jpc2N2L2tlcm5l
bC90cmFwc19taXNhbGlnbmVkLmMKPiBAQCAtMzg3LDcgKzM4Nyw5IEBAIHN0YXRpYyBpbnQgaGFu
ZGxlX3NjYWxhcl9taXNhbGlnbmVkX3N0b3JlKHN0cnVjdCBwdF9yZWdzICpyZWdzKQo+ICAgCQlm
cCA9IDE7Cj4gICAJCWxlbiA9IDg7Cj4gICAJCXZhbC5kYXRhX3U2NCA9IEdFVF9GNjRfUlMyUyhp
bnNuLCByZWdzKTsKPiAtCX0gZWxzZSBpZiAoKGluc24gJiBJTlNOX01BU0tfQ19GU0RTUCkgPT0g
SU5TTl9NQVRDSF9DX0ZTRFNQKSB7Cj4gKwl9IGVsc2UgaWYgKChpbnNuICYgSU5TTl9NQVNLX0Nf
RlNEU1ApID09IElOU05fTUFUQ0hfQ19GU0RTUCAmJgo+ICsJCSAgIHJpc2N2X2hhc19leHRlbnNp
b25fdW5saWtlbHkoUklTQ1ZfSVNBX0VYVF9aQ0QpKSB7Cj4gKwkJLyogV2l0aG91dCBaY2QsIHRo
aXMgZW5jb2RpbmcgaXMgY20ucHVzaCwgY20uanQgYW5kIHRoZSBsaWtlICovCgpJIHdvdWxkbid0
IGJvdGhlciB3aXRoIHRoZSBjb21tZW50LgoKT3RoZXJ3aXNlLCBsb29rcyBnb29kIHRvIG1lICh3
aXRoIGEgdGVzdCBhZGRlZCBpbiBzZWxmdGVzdHMpLgoKVGhhbmtzLAoKQ2zDqW1lbnQKCj4gICAJ
CWZwID0gMTsKPiAgIAkJbGVuID0gODsKPiAgIAkJdmFsLmRhdGFfdTY0ID0gR0VUX0Y2NF9SUzJD
KGluc24sIHJlZ3MpOwo+IAo+IGJhc2UtY29tbWl0OiAxOWNjMDhjMWE2YTY1MGY4ZTU0YzA0NjFm
ZjE5OGJlNjQ0OGY0MjVkCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1yaXNjdgo=
