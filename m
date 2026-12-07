Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AC3606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 07:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KmcPxtr0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVqJEq8O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=feRPjcgwU4An5OJ+9MhtVDgwrDup/BG86ZCqap2UEI4=; b=KmcPxtr0pbMOCw+1fr8XGXg/or
	ToxNw1wRSg45HAKR96fn3Pri3o+S23EcHDCFN+vupOFTn3AAHsmX6mYacsxB60sWjcKIABor6ZhX6
	9RAW+XuKJyB63ph5CU6dHdOvPDLCO48aBgTXYBo4bFxCDdMsXSfj+BbmC5MDEC0dhicOZNzslS6Ep
	saV1MnXZxQdAji81JmtEPcZcoEVCENnREepFuHYhV33nuQVC1bMmmBmMYiCZ+c63jkDo5r4Q4zdSA
	EOvxRz+P8tpGM66cNH6Zlb4EINkBwy0H2QO/CEA5G5zBatGXDUx2ItBQUQQkWleET3R/QJJS+M9tN
	yhS3RnOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT9c-00000004nKp-0gde;
	Mon, 07 Dec 2026 07:28:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT9b-00000004nKX-2jGo
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 07:28:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 69EB5404AA;
	Mon,  7 Dec 2026 07:28:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87341F00936;
	Mon,  7 Dec 2026 07:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628535;
	bh=DhNQMt79If0zXHwLzYgEyUHY9gYNRrRCiPlDbL0KsPY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QVqJEq8O5jCNW+n0z8E4P4ggClTHoprrH3nldil/0B+cQzJUZxMoCM6KgVSYel+dY
	 +fUDV4lBIJuV3C6k0g/pBqBzT05NsuNcCcfXBJ1q4cPNVSz3fI6fmvcDoTOZj6qi6j
	 c/+/12a+gaCHIYK84yMCueRTui1vwkALL4JDwcJWudrSpwtmNArzYWizviH7pBfOvM
	 XIfNTA15wBLFZLmIsFWeA+rvj2EOMJnqV48X9V8TPCXe8L1g/qzn97EHUuxfMbNgf/
	 LnLsa55D7Vnsa2eDBcvZfiVVgXJ91v4jmyNChn6+EWqVS1kUIq/M8nsWkXT7q1x6xf
	 Agbgl7sTaHWuw==
Message-ID: <ed1bdbc3-0b28-4df5-b907-5bd90d3421ff@kernel.org>
Date: Mon, 7 Dec 2026 08:28:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
To: Icenowy Zheng <uwu@icenowy.me>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>,
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Michal Wilczynski <m.wilczynski@samsung.com>,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
 <179662345195.586375.8520878504877754859.b4-reply@b4>
 <80d760386363bd5b68519484e9542538807b297b.camel@icenowy.me>
 <21ba2ae5-743a-40c0-b047-e3e6189c9dfb@kernel.org>
 <0d23a9f9a0cedbfce9f774c6db5517df3a83cdf8.camel@icenowy.me>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 xsFNBFVDQq4BEAC6KeLOfFsAvFMBsrCrJ2bCalhPv5+KQF2PS2+iwZI8BpRZoV+Bd5kWvN79
 cFgcqTTuNHjAvxtUG8pQgGTHAObYs6xeYJtjUH0ZX6ndJ33FJYf5V3yXqqjcZ30FgHzJCFUu
 JMp7PSyMPzpUXfU12yfcRYVEMQrmplNZssmYhiTeVicuOOypWugZKVLGNm0IweVCaZ/DJDIH
 gNbpvVwjcKYrx85m9cBVEBUGaQP6AT7qlVCkrf50v8bofSIyVa2xmubbAwwFA1oxoOusjPIE
 J3iadrwpFvsZjF5uHAKS+7wHLoW9hVzOnLbX6ajk5Hf8Pb1m+VH/E8bPBNNYKkfTtypTDUCj
 NYcd27tjnXfG+SDs/EXNUAIRefCyvaRG7oRYF3Ec+2RgQDRnmmjCjoQNbFrJvJkFHlPeHaeS
 BosGY+XWKydnmsfY7SSnjAzLUGAFhLd/XDVpb1Een2XucPpKvt9ORF+48gy12FA5GduRLhQU
 vK4tU7ojoem/G23PcowM1CwPurC8sAVsQb9KmwTGh7rVz3ks3w/zfGBy3+WmLg++C2Wct6nM
 Pd8/6CBVjEWqD06/RjI2AnjIq5fSEH/BIfXXfC68nMp9BZoy3So4ZsbOlBmtAPvMYX6U8VwD
 TNeBxJu5Ex0Izf1NV9CzC3nNaFUYOY8KfN01X5SExAoVTr09ewARAQABzSVLcnp5c3p0b2Yg
 S296bG93c2tpIDxrcnprQGtlcm5lbC5vcmc+wsGPBBMBCgA5AhsDBgsJCAcDAgYVCAIJCgsE
 FgIDAQIeAQIXgBYhBJvQfg4MUfjVlne3VBuTQ307QWKbBQJp2mE8AAoJEBuTQ307QWKbeaIP
 /ihHTkTW4KsN/DQ945JJbyu5tI0J80Wue7QyyLPglyKfhgb5cLLNPpOC8cCIJsc7+W3i2P38
 s2c1cOH6CYGE7E9ur3Vfme8NW2S2I/Z8VC7bZnzyS23wT17LrsdS/qCpx4o8U+pt/xdXDKph
 EGRYrIEmMpUWvyYzyYKGIe25FtaayIIKpq8eZYyFcp2f/sG5IkOW5uZzHPMPdcm87jU7fyuQ
 rAU2vx9r+ulUfQ/q9Z2roC/ode3l7t2pN7BCBCsUDp6JCrUyZrtT1e7EbA0ZRP3aOBNk2P2E
 DQOgJGjGdO5Yx2Y9LFtltu6JbsBJHi1syGRX3AtQYOMc4Y1WGoeZJmMlvKj2ZqqXNkcWi2DS
 IQEWB0uW6CqFsBBIMGDa+6OzdaVO/uAVXWDWml02Men3CILdI1MbVjoh8ECqYUY7OQ+JJvNN
 vnliuq5WM3Ghd3jg/LZZrxXjdIginRHFQCjIJYLKpLZWm1/iDFedcfzqRNYmTtqscdCNHW41
 oT3Z7BmO9xwdjuwBS6nmS6JJwkbf5Ot2QR4pB/DRU7ZwjT1qHe+9r9gF32wXVQatHNGK/VVu
 sfwOnkdxCWkp/qb2gdQRmZh+SedStWshigH6sNfuHBloF/q+hjMRc8b2m326OZdrbSHwY1Sz
 vti8Hn7n8NjdHO9LKB7BIdjkA9DA5WsqOuVCzsFNBFVDXDQBEADNkrQYSREUL4D3Gws46JEo
 Z9HEQOKtkrwjrzlw/tCmqVzERRPvz2Xg8n7+HRCrgqnodIYoUh5WsU84N03KlLueMNsWLJBv
 BaubYN4JuJIdRr4dS4oyF1/fQAQPHh8Thpiz0SAZFx6iWKB7Qrz3OrGCjTPcW6eiOMheesVS
 5hxietSmlin+SilmIAPZHx7n242u6kdHOh+/SyLImKn/dh9RzatVpUKbv34eP1wAGldWsRxb
 f3WP9pFNObSzI/Bo3kA89Xx2rO2roC+Gq4LeHvo7ptzcLcrqaHUAcZ3CgFG88CnA6z6lBZn0
 WyewEcPOPdcUB2Q7D/NiUY+HDiV99rAYPJztjeTrBSTnHeSBPb+qn5ZZGQwIdUW9YegxWKvX
 XHTwB5eMzo/RB6vffwqcnHDoe0q7VgzRRZJwpi6aMIXLfeWZ5Wrwaw2zldFuO4Dt91pFzBSO
 IpeMtfgb/Pfe/a1WJ/GgaIRIBE+NUqckM+3zJHGmVPqJP/h2Iwv6nw8U+7Yyl6gUBLHFTg2h
 YnLFJI4Xjg+AX1hHFVKmvl3VBHIsBv0oDcsQWXqY+NaFahT0lRPjYtrTa1v3tem/JoFzZ4B0
 p27K+qQCF2R96hVvuEyjzBmdq2esyE6zIqftdo4MOJho8uctOiWbwNNq2U9pPWmu4vXVFBYI
 GmpyNPYzRm0QPwARAQABwsF2BBgBCgAgAhsMFiEEm9B+DgxR+NWWd7dUG5NDfTtBYpsFAmna
 YUkACgkQG5NDfTtBYptX+BAApg32CkxwNucNEi8WfWA8oKkW0y8YDuY6ORMo9FWNGiT/OTy0
 vyJrLocrpn86zwfjVp+eCrssPYh8eqJfnWqmYv6ACQtHPYzPZQ3mSo8H97Z01oUxITzCxpXm
 ZkLgPIqtDPcC2E3dPM/fVxcyowM8XsaMA9wcsaUYrta8toOq2b9tKcjleKMfMrm0gQ9u7wUc
 QbLkwj6TCLOwucb07GXzLTNF9PZmaDUpKAZjMjmrW+le+SFvQbhamx0rxLWPR0NWntXpbCn+
 +ACch03p/JyTBVktxFsFyCt7pTPE1kEaeuXBTe/a2D9iQvRxRW19LvuO2e59/u1wYUiH/orz
 wbIC2S4dBsPAPihL3ztOU1yE86GPyQtSE0kU+/7snnLt4QGi6PChf3t5gnNjAzjUUovO8rgI
 c+5yN5heq5loYHgK6OQ9OlHzsPHO9e9MOQcKlFycs1pyijFGzDwdNUm/SchK8iWT2QApTx4A
 K9bCVaboTA2T77QYkRcRJYSsO1alGX0ome/hMLD1daXlkrNUp1HWa3K4iytLRXjCSIorWiGs
 n+q3krnpXu3TFkA8qtOFZMdnIiFuiq1yLT8hptsV5xh1TA2nsVvSYiaCr3q4s4BKjS/KrLDb
 qoxzw8ISjdUp4pA85vb6YLCmb39NgidD+7PmAr65lBNveIFynTgsja1rRQ4=
In-Reply-To: <0d23a9f9a0cedbfce9f774c6db5517df3a83cdf8.camel@icenowy.me>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDcvMTIvMjAyNiAwODoyNiwgSWNlbm93eSBaaGVuZyB3cm90ZToKPiDlnKggMjAyNi0xMi0w
N+S4gOeahCAwODoyNCArMDEwMO+8jEtyenlzenRvZiBLb3psb3dza2nlhpnpgZPvvJoKPj4gT24g
MDcvMTIvMjAyNiAwODoyMSwgSWNlbm93eSBaaGVuZyB3cm90ZToKPj4+IOWcqCAyMDI2LTEyLTA3
5LiA55qEIDA3OjA0ICswMTAw77yMS3J6eXN6dG9mIEtvemxvd3NraeWGmemBk++8mgo+Pj4+IE9u
IDIwMjYtMTItMDQgMTc6MzIgKzA4MDAsIEljZW5vd3kgWmhlbmcgd3JvdGU6Cj4+Pj4+IFRoZSBU
SDE1MjAgbWFpbGJveCBoYXMgYSB3ZWlyZCBkZXNpZ246IGZvciB0aGUgTnRoIG1haWxib3gsIHRo
ZSBvdmVyYWxsCj4+Pj4+IGludGVycnVwdCBjb250cm9sIHJlZ2lzdGVycyBpcyBpbiB0aGUgTnRo
IDRLIHBhZ2UsIGFuZCB0aGUgb3RoZXIgNEsKPj4+Pj4gcGFnZXMgYXJlIDMgaW5kaXZpZHVhbCBj
aGFubmVscywgc28gbWFpbGJveGVzIHdpdGggZGlmZmVyZW50IElEIGJlaGF2ZQo+Pj4+PiBkaWZm
ZXJlbnRseS4KPj4+Pj4KPj4+Pj4gQXMgdGhlIHVzZXIgbWFudWFsIGFzc2lnbmVkIG5hbWVzIGZv
ciBhbGwgaW5kaXZpZHVhbCBtYWlsYm94ZXMsIGFkZAo+Pj4+PiBjb21wYXRpYmxlIHN0cmluZ3Mg
Zm9yIHRoZSBwcmV2aW91c2x5IHVuc3VwcG9ydGVkIG1haWxib3ggd2l0aCB0aGVpcgo+Pj4+PiBu
YW1lIGF0IHRoZSBlbmQgb2YgdGhlIGNvbXBhdGlibGUgc3RyaW5nLiBUaGUgY3VycmVudGx5IHN1
cHBvcnRlZCBmaXJzdAo+Pj4+PiBtYWlsYm94LCBjYWxsZWQgQzkxMFQsIGhhcyBpdHMgY29tcGF0
aWJsZSBzdHJpbmcga2VwdCB1bmNoYW5nZWQgZm9yCj4+Pj4+IGNvbXBhdGliaWxpdHkuCj4+Pj4+
Cj4+Pj4+IFNpZ25lZC1vZmYtYnk6IEljZW5vd3kgWmhlbmcgPHpoZW5neGluZ2RhQGlzY2FzLmFj
LmNuPgo+Pj4+PiAtLS0KPj4+Pj4gIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9t
YWlsYm94L3RoZWFkLHRoMTUyMC1tYm94LnlhbWwgfCA2ICsrKysrLQo+Pj4+PiAgMSBmaWxlIGNo
YW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Pj4+Pgo+Pj4+PiBkaWZmIC0t
Z2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21haWxib3gvdGhlYWQsdGgx
NTIwLW1ib3gueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tYWlsYm94
L3RoZWFkLHRoMTUyMC1tYm94LnlhbWwKPj4+Pj4gaW5kZXggMDk3MWZiOTc4OTZlZi4uMmQ1NDhh
YmU4ZmQ2ZiAxMDA2NDQKPj4+Pj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRp
bmdzL21haWxib3gvdGhlYWQsdGgxNTIwLW1ib3gueWFtbAo+Pj4+PiArKysgYi9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWFpbGJveC90aGVhZCx0aDE1MjAtbWJveC55YW1sCj4+
Pj4+IEBAIC0xNyw3ICsxNywxMSBAQCBtYWludGFpbmVyczoKPj4+Pj4gIAo+Pj4+PiAgcHJvcGVy
dGllczoKPj4+Pj4gICAgY29tcGF0aWJsZToKPj4+Pj4gLSAgICBjb25zdDogdGhlYWQsdGgxNTIw
LW1ib3gKPj4+Pj4gKyAgICBlbnVtOgo+Pj4+PiArICAgICAgLSB0aGVhZCx0aDE1MjAtbWJveCAj
IEM5MTBUCj4+Pj4+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1tYm94LWU5MDIKPj4+Pj4gKyAgICAg
IC0gdGhlYWQsdGgxNTIwLW1ib3gtYzkwNgo+Pj4+PiArICAgICAgLSB0aGVhZCx0aDE1MjAtbWJv
eC1jOTEwcgo+Pj4+Cj4+Pj4gTWlzc2luZyB1c2Vycywgc28gdGhpcyBwYXRjaCBpcyByZWR1bmRh
bnQvcG9pbnRsZXNzLiBTZWUgYWxzbwo+Pj4+IHJlcXVpcmVtZW50cyBtZW50aW9uZWQgaW4gc3Vi
bWl0dGluZyBwYXRjaGVzIGluIERULgo+Pj4KPj4+IEJUVyBJIHNlZSBub3RoaW5nIHJlcXVpcmlu
ZyBhIG1haW5saW5lZCB1c2VyIHdoZW4gc3VibWl0dGluZyBEVCBiaW5kaW5ncywKPj4+IGF0IGxl
YXN0IGluIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zdWJtaXR0aW5nLXBhdGNo
ZXMucnN0IC4KPj4KPj4gSG0/IFRoZXJlIGlzIGV4YWN0IHBhcmFncmFwaCAtIHBvaW50IDguCj4g
Cj4gV2VsbCwgInRoZWFkLHRoMTUyMC1tYm94IiBpcyBtYXRjaGVkIGJ5IGRyaXZlcnMvbWFpbGJv
eC9tYWlsYm94LXRoMTUyMC5jIC4KPiAKPiBJJ20gZG9jdW1lbnRpbmcgb3RoZXIgbWFpbGJveGVz
IHRoYXQgaXMgcHJhY3RpY2FsbHkgaW5jb21wYXRpYmxlIHdpdGggdGhpcwo+IG9uZSBpbiB0aGlz
IHBhdGNoLgp0aDE1MjAtbWJveCBkb2VzIG5vdCBtYXR0ZXIgaGVyZSwgYmVjYXVzZSBpdCBpcyBk
aWZmZXJlbnQgZGV2aWNlLiBUbwptYWtlIGl0IGVhc2llciBmb3IgeW91OiBzcGxpdCBpdCB0byBz
ZXBhcmF0ZSBiaW5kaW5nIGZpbGUuLi4KCgpCZXN0IHJlZ2FyZHMsCktyenlzenRvZgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFp
bGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
