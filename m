Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26582606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 19:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gVrP+H2u;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iF9aQrm9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=87qXt27q88PNEuqYm8l+a4ZFgUi2YhkaNGxGo4ut4+k=; b=gVrP+H2u2Xo2zZSkpDhrK0DzfQ
	Psb/Jhn+vrvEQWJ658g4BDcGPfjfSm68eT7DeiruZHle6Mfbcf0ZNgG8oxGfQ3rezN4AjJypPooWU
	jcAk/NkQ6WqjqUWsuoshJFo5WiusmCbKtOfQBuIaHeFGsr7ESJP3jOeoRLUNgscc39aAHCGIiEyWC
	fPPWRGE02dhZQQJszYuiEvcapnlb36MvocVbCWtArlzA9W+S4Q9IVtEZ1rXlI0HriNt5ps3ff1YFp
	V1zdaQIxKhO7YmImWpIZ7/DRa6tlRf+sIl2KnYq3gaNZ7V4F9Z7dJ0CZ0uUXzbq8RIQ17TiYVMjPY
	PwiQy+MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGiO-00000000CyS-1Ce7;
	Thu, 17 Dec 2026 19:00:32 +0000
Received: from out-195.mta0.migadu.com ([2001:41d0:1004:224b::c3] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGiL-00000000CvL-1yOb
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 19:00:31 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=J52K9dOPdXjxdzhHtTky43Qlo30G+bBuI5P44l8HMa0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797534025; v=1; x=1798138825;
 b=iF9aQrm9YPXWefaeXoFZEl45r/so4ocCGHmylA+kOv+dC8FoTICwxi6ULLDhgvgz5lGAhguE
 TPtJUr1XN1RuF1eueGSSGFGMXEiLb3LxvM1WgEVKpi8wSZqcs+tnN/xXkHaunJeg5rGjjAKxJYC
 v1TgJ4ZL/2wfi6BFZ6O81FNU=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f09076396ff817b4;
	Thu, 17 Dec 2026 19:00:20 +0000
X-Mizu-Trace-ID: f09076396ff817b4
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8adfe47-5e35-4e9b-8fc0-cf6fc3001b28@linux.dev>
Date: Thu, 17 Dec 2026 20:00:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 02/10] riscv: add support for SBI Supervisor Software
 Events extension
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, pjw@kernel.org,
 himanshu.chauhan@oss.qualcomm.com
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org,
 aou@eecs.berkeley.edu, mingo@redhat.com, acme@kernel.org,
 namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, alex@ghiti.fr,
 irogers@google.com, adrian.hunter@intel.com, palmer@dabbelt.com,
 james.clark@linaro.org, will@kernel.org, tglx@kernel.org, corbet@lwn.net,
 rdunlap@infradead.org, shuah@kernel.org, yuanzhu@bytedance.com,
 yang.susheng@zte.com.cn, conor@kernel.org, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 anup.patel@oss.qualcomm.com
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-14-zhangzhanpeng.jasper@bytedance.com>
 <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
 <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_110029_738476_D175310C 
X-CRM114-Status: GOOD (  17.30  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi8xNi8yNiAxMDo1MCwgWmhhbnBlbmcgWmhhbmcgd3JvdGU6Cj4gSGkgQ2zDqW1lbnQs
Cj4gCj4gT24gMTIvMTYvMjYgNDo1MSBQTSwgQ2xlbWVudCBMZWdlciB3cm90ZToKPj4KPj4KPj4g
Wy4uLl0KPj4KPj4gSGV5IFpoYW5wZW5nLAo+Pgo+PiBXaGlsZSBkZXZlbG9wbmlnIHRnaGUgS1ZN
IFNTRSBzdXBwb3J0LCBJIGVuY291bnRlcmVkIHNvbWUgY3Jhc2ggd2hlbiBWUy0KPj4gbW9kZSBp
cyBpbnRlcnJ1cHRlZCBhbmQgYW4gU1NFIGV2ZW50IGlzIGRlbGl2ZXJlZC4gVGhlIHByb2JsZW0g
Y29tZXMKPj4gZnJvbSB0aGUgZmFjdCB0aGF0IGhzdGF0dXMuU1BWIGlzIHNldCBieSB0aGUgU0JJ
IHdoZW4gaW50ZXJydXB0aW5nIFZpcnQKPj4gbW9kZS4gQnkgZG9pbmcgc28sIGlmIHRoZSBTU0Ug
YXNzZW1ibHkgaGFuZGxlciBkb2Vzbid0IGNsZWFyIFNQViwgaWYgYQo+PiB0cmFwIGhhcHBlbnMg
d2hpbGUgaW4gdGhlwqAgaGFuZGxlciAocGFnZSBmYXVsdCBvciB3aGF0ZXZlciksIHVwb24gdHJh
cAo+PiByZXR1cm5pbmcgKHNyZXQpLCB0aGUgZXhlY3V0aW9uIHdpbGwgcmVzdW1lIGluIHZpcnQg
bW9kZSBhbmQgaXQgd2lsbCBjcmFzaC4KPj4KPj4gVGhlIGZpeCBpcyB0byBjbGVhciBTUFYgd2hl
biBlbnRlcmluZyB0aGUgaGFuZGxlcjoKPj4KPj4gICDCoCBsaSBzNSwgMAo+PiAgIMKgIGxpIHQw
LCBIU1RBVFVTX1NQVgo+PiAgIMKgIEFMVEVSTkFUSVZFKCJub3AiLCAiY3NycmMgczUsIGhzdGF0
dXMsIHQwIiwgMCwgUklTQ1ZfSVNBX0VYVF9ILCAxKQo+Pgo+PiBBbHNvLCB0cnkgdG8gZG8gdGhh
dCBhcyBlYXJseSBhcyBwb3NzaWJsZSAoaWUgcmlnaHQgYWZ0ZXIgc2F2aW5nIHRoZQo+PiByZWdp
c3RlcnMgc28gdGhhdCBhbnkgdHJhcCBoYXBwZW5pbmcgZWFybHkgaW4gdGhpcyBzZWN0aW9uIGJl
aGF2ZXMKPj4gY29ycmVjdGx5Lgo+Pgo+IFRoYW5rcyBmb3IgY2F0Y2hpbmcgdGhpcyEKPiAKPiBT
aW5jZSB0aGUgUE1VIGNvdW50ZXIgZGVsZWdhdGlvbiBzZXJpZXMgaGFzIGxhbmRlZCBpbgo+IHJp
c2N2L2Zvci1uZXh0LCBJJ2xsIHJlYmFzZSB0aGUgU1NFIHNlcmllcyBhbmQgcG9zdCB2MTUgYmVm
b3JlIG5leHQKPiB3ZWVrZW5kLiBJJ2xsIGluY2x1ZGUgeW91ciBzdWdnZXN0ZWQgY2hhbmdlIHRv
IGNsZWFyIFNQViBlYXJseSBvbiBlbnRyeS4KPiAKPiBXaGlsZSByZXZpZXdpbmcgdGhlIGVudHJ5
IHBhdGgsIEkgYWxzbyBub3RpY2VkIHRoYXQgd2UgZG9uJ3QKPiBwcmVzZXJ2ZSBgaHR2YWxgIGFu
ZCBgaHRpbnN0YCBhY3Jvc3MgU1NFIGhhbmRsaW5nLgo+IAo+IElmIGFuIFNTRSBpbnRlcnJ1cHRz
IHRoZSBLVk0gZ3Vlc3QgZXhpdCBwYXRoIGJlZm9yZSBLVk0gaGFzIHNhdmVkCj4gdGhlc2UgQ1NS
cywgYSBuZXN0ZWQgdHJhcCBpbnRvIEhTLW1vZGUgY291bGQgb3ZlcndyaXRlIHRoZSBvcmlnaW5h
bAo+IHRyYXAgaW5mb3JtYXRpb24uCj4gCj4gSSdtIGluY2xpbmVkIHRvIHByZXNlcnZlIGJvdGgg
Q1NScyBhcyB3ZWxsLCBhbG9uZyB0aGVzZSBsaW5lczoKPiAKPiAgICAgICAvKiBFbnRyeSAqLwo+
ICAgICAgIEFMVEVSTkFUSVZFKCJub3AiLCAiY3NyciBzMSwgaHR2YWwiLCAwLCBSSVNDVl9JU0Ff
RVhUX0gsIDEpCj4gICAgICAgQUxURVJOQVRJVkUoIm5vcCIsICJjc3JyIHMyLCBodGluc3QiLCAw
LCBSSVNDVl9JU0FfRVhUX0gsIDEpCj4gCj4gICAgICAgLyogRXhpdCAqLwo+ICAgICAgIEFMVEVS
TkFUSVZFKCJub3AiLCAiY3NydyBodHZhbCwgczEiLCAwLCBSSVNDVl9JU0FfRVhUX0gsIDEpCj4g
ICAgICAgQUxURVJOQVRJVkUoIm5vcCIsICJjc3J3IGh0aW5zdCwgczIiLCAwLCBSSVNDVl9JU0Ff
RVhUX0gsIDEpCj4gCgpIZXkgWmhhbnBlbmcsCgpJcyB0aGVyZSBhbnkgc3BlY2lmaWMgcmVhc29u
IHRvIHNhdmUgdGhlc2Ugb25lcyA/IEkgbWVhbiwgZGlkIHlvdSAKaWRlbnRpZmllZCBhIHNjZW5h
cmlvIHRoYXQgaW52b2x2ZSBodHZhbCBhbmQgaHRpbnN0IGJlaW5nIGNsb2JiZXJlZCA/IGllIApj
YW4gc29tZSBjb2RlIGJlIGV4ZWN1dGVkIGluIFNTRSBjb250ZXh0IGFuZCBjbG9iYmVycyB0aGVz
ZSA/CgpUaGFua3MsCgpDbMOpbWVudAoKPiBJJ3ZlIHJ1biBzb21lIGJhc2ljIHRlc3RzIHdpdGgg
Ym90aCBjaGFuZ2VzLCBhbmQgaXQgbG9va3MgZ29vZC4KPiAKPiBUaGFua3MsCj4gWmhhbnBlbmcK
PiAKPj4gVGhhbmtzLAo+Pgo+PiBDbMOpbWVudAo+Pgo+Pgo+Pj4gWy4uLl0KCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5n
IGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
