Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2281E606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 03:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2mI/pQI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGUTMz6o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IW11I55puDUQEFJACAgTQdZ0UiEjMNpE2w3Rtm1HmVM=; b=y2mI/pQI1pQzNL0fABplUMS0H1
	RTZKeUAbOoZhpgRVJmi8aGXi/z9VG9l2s7vBKovu0YWtkvzp2M3j8b4aYgwnODpTNIEJ3R+aNt/Ve
	HSSQTeeRkANZRQB2UscQThQrWFD/W78pLJR0H2mFNpvwb77MWepbz6Hx+WAxztt1wAbb9148rFu/l
	kpPAh9S3pJts4sKRxpjgR88YM0FHs5+v7yekX5xuN7uezOFNmSdE4kBw/eIMqrO0eSlp9z6SBtwUc
	Eitff0u95ar8U1c/E6meM/LljkDKwdEnt/yLj9KZPw8uk94vBVec92wCjb0+B4VdDwfH1hTjIosrb
	GFek01CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi1dq-00000001XJR-0wmD;
	Mon, 28 Dec 2026 03:43:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi1do-00000001XJI-1dN1
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 03:43:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C78A2441E8
	for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 03:43:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A71BD1F00AF2
	for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 03:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798429399;
	bh=8avpcNVrWhBSs+n2KjCKnJjsJonEQRuPEPLbpGtYm+g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PGUTMz6ou035QPLAuoO+CIeY80wwFbqGCoiAw/ND/ZZym0Wk5b7OKzKg5QxcvtrbU
	 2m67hX+e1Qw6E1JFGhhTviijBJfF9X2Z4XM7F4btnzX4RZS81ZYKz5AioxbtGifVXp
	 D2oeJf/2M+kNSyo6l6jVE/zi/KjjSd+HqXAkq/oIeUVTE8D8C/PuQiYjVtgJPiEBVz
	 /Ve472mYbNaRZxaazvwJP1TZ1Y5MIyyB5Gm4H2sR0aywBhp2u2cEm9EkEGRb5ZTakH
	 XCaoYxWxiNk4L1YQR/14JsrkOpo0f1UuaVr8dlyv0dyh9zVxzDY1cmmx0w+nCRgstV
	 E3n8MD3xGZB/A==
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3078282f8f.0
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 19:43:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHh7N94+vKlEkESOY+KLf5zRWS1Ai0DtrdyfqMXSyzRj+0BOA17t4tJ5QITnWv2zWklh7WuDPX7rtnS0w==@lists.infradead.org
X-Gm-Message-State: AB4q+uESH1KdcQv4Hbg2CfmPw2Q+Wuc36JZwfKLetj+RokA10L71sc5Q
	SYIp+wiQLU+PriACaSKrhBLZ7fIyY78/rVKE+kiMffrBrywrz0Rwu1sMls2uOowq8fm6D1KSYpe
	ygIBKy6YxkSGEn3q/Iv8OTsfF+85Gsp4=
X-Received: by 2002:a05:6000:2381:b0:4a2:ee0f:4fa3 with SMTP id
 ffacd0b85a97d-4effb7a5b37mr29026281f8f.8.1798429398235; Sun, 27 Dec 2026
 19:43:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
 <20261226083806.1182153-1-tan.hu@zte.com.cn> <20261227123228.03335e23@pumpkin>
In-Reply-To: <20261227123228.03335e23@pumpkin>
From: Guo Ren <guoren@kernel.org>
Date: Mon, 28 Dec 2026 11:43:04 +0800
X-Gmail-Original-Message-ID: <CAJF2gTTBSX1_3K9eGPG-gJ4y5eD=3Kdk5Mv7yyFhAorgKfqPqQ@mail.gmail.com>
X-Gm-Features: Aa3M54pOwaUPnsMr9IEDR9S2YYv3K1QGJdE5dpba9NnnXtMXAjBIoJcRYYFO_ws
Message-ID: <CAJF2gTTBSX1_3K9eGPG-gJ4y5eD=3Kdk5Mv7yyFhAorgKfqPqQ@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: David Laight <david.laight.linux@gmail.com>
Cc: tan.hu@zte.com.cn, alex@ghiti.fr, aou@eecs.berkeley.edu, 
	cuiyunhui@bytedance.com, dai.hualiang@zte.com.cn, he.yilin@zte.com.cn, 
	iommu@lists.linux.dev, jia.yunxiang@zte.com.cn, jin.qi@zte.com.cn, 
	joro@8bytes.org, li.hao305@sanechips.com.cn, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, liu.qingtao2@zte.com.cn, 
	liu.wenhong35@zte.com.cn, lv.yating@zte.com.cn, palmer@dabbelt.com, 
	pjw@kernel.org, robin.murphy@arm.com, song.yuna@zte.com.cn, 
	tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org, 
	wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn, 
	yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn, 
	zhangzhanpeng.jasper@bytedance.com, zhu.chaomin@sanechips.com.cn, 
	zong.li@sifive.com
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBEZWMgMjcsIDIwMjYgYXQgODozMuKAr1BNIERhdmlkIExhaWdodAo8ZGF2aWQubGFp
Z2h0LmxpbnV4QGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBPbiBTYXQsIDI2IERlYyAyMDI2IDE2OjM3
OjIxICswODAwCj4gdGFuLmh1QHp0ZS5jb20uY24gd3JvdGU6Cj4KPiA+IFRoZXJlZm9yZSwgZnJv
bSBhIGNvbXBhdGliaWxpdHkgcGVyc3BlY3RpdmUsIEkgdGhpbmsgdGhhdCBvbiBhIDY0LWJpdCBo
YXJ0LCB0aGUgZHJpdmVyIHNob3VsZAo+ID4gYWNjZXNzIHJlZ2lzdGVycyB1c2luZyA4LWJ5dGUg
YWNjZXNzZXMgYnkgZGVmYXVsdCB0byBhdm9pZCByZWx5aW5nIG9uIHRoZSBjb3JyZWN0bmVzcyBv
ZiB0aGUKPiA+IGhhcmR3YXJl4oCZcyBzZW1hbnRpY3MgZm9yIHR3byA0LWJ5dGUgYWNjZXNzZXMu
Cj4KPiBJIGRvbid0IHRoaW5rIHRoZXJlIHdpbGwgYmUgdmVyeSBtdWNoIGRpZmZlcmVuY2UgYmV0
d2VlbiB0aGUgaGFyZHdhcmUgc3BsaXR0aW5nCj4gYSA2NC1iaXQgYWNjZXNzIGludG8gdHdvIDMy
LWJpdCBvbmVzIGFuZCB0aGUgc29mdHdhcmUgZ2VuZXJhdGluZyBzdWNoIGFjY2Vzc2VzCj4gaW4g
dGhlIGZpcnN0IHBsYWNlLgo+Cj4gQnV0IEkgZG9uJ3QgcmVtZW1iZXIgYW55dGhpbmcgaW4gdGhp
cyB0aHJlYWQgdGhhdCBzYXlzIHRoYXQgdGhlIGhhcmR3YXJlCj4gZG9lc24ndCBoYXZlIHRvIHN1
cHBvcnQgNjQtYml0IGFjY2Vzc2VzLgpDb252ZXJzZWx5LCBJIGRvbid0IHNlZSBhbnl0aGluZyBp
biB0aGUgc3BlY2lmaWNhdGlvbiB0aGF0IGV4cGxpY2l0bHkKbWFuZGF0ZXMgNjQtYml0IE1NSU8g
c3VwcG9ydCBmb3IgYWxsIElPTU1VIGltcGxlbWVudGF0aW9ucy4KCkZvciBleGFtcGxlLCB3aHkg
c2hvdWxkIGFuIElPTU1VIGluIGFuIFJWMzItb25seSBzeXN0ZW0sIHdoZXJlIG5vIGJ1cwptYXN0
ZXIgY2FuIGlzc3VlIGEgNjQtYml0IE1NSU8gdHJhbnNhY3Rpb24sIGJlIHJlcXVpcmVkIHRvIHN1
cHBvcnQKb25lPyBGdXJ0aGVybW9yZSwgaWYgdHdvIDMyLWJpdCBhY2Nlc3NlcyBhcmUgYXJjaGl0
ZWN0dXJhbGx5IHZhbGlkIG9uClJWMzIsIHdoYXQgbWFrZXMgdGhlbSBhbnkgbGVzcyB2YWxpZCBv
biBSVjY0PwoKPiBUaGF0IGRvZXNuJ3QgbWVhbiB0aGVyZSBhcmVuJ3QgYnJva2VuIGltcGxlbWVu
dGF0aW9ucy4uLgo+IFNvIGFsd2F5cyB1c2luZyA2NC1iaXQgYWNjZXNzZXMgaXMgcHJvYmFibHkg
YmVzdC4KPiBUaGV5IGFyZSBsaWtlbHkgdG8gYmUgY29uc2lkZXJhYmx5IGZhc3RlciB0aGFuIGRv
aW5nIHR3byAzMi1iaXQgYWNjZXNzZXMKPiBpbiBzb2Z0d2FyZSBmb3IgYWxsIHNvcnRzIG9mIHJl
YXNvbnMuCj4gWW91IGFsc28gZG9uJ3QgaGF2ZSB0byB3b3JyeSBhYm91dCB0aGUgY3B1IGNoYW5n
aW5nIHRoZSBvcmRlciBvZiB0aGUgdHdvCj4gMzItYml0IGFjY2Vzc2VzICh3aGljaCB0aGUgY3B1
IG1heSBiZSBhbGxvd2VkIHRvIGRvKS4KPgo+IEknZCBpbWFnaW5lIHRoYXQgYSBtb3N0IG9mIHRo
ZSB3cml0ZSBhY2Nlc3NlcyBhcmUgYWN0dWFsbHkgZG9uZSB1bmRlciBhIGRyaXZlcgo+IGxvY2sg
YW5kIHdoZW4gY29kZSBsb2dpYyBzdG9wcyB0aGUgdmFsdWUgb2YgdGhlIHBoeXNpY2FsIHJlZ2lz
dGVyIG1hdHRlcmluZy4KPgo+IEknZCBndWVzcyB0aGUgbWFpbiBpc3N1ZSBpcyByZWFkaW5nIGNv
dW50ZXJzIHdoZXJlIHRoZXJlIG1pZ2h0IGJlIGEgY2FycnkKPiBpbnRvIHRoZSBoaWdoIDMyLWJp
dHMgYmV0d2VlbiB0aGUgdHdvIHJlYWRzLgo+IFRoZXJlIGFyZSBhbGwgc29ydHMgb2Ygc2NoZW1l
cyBmb3IgZ2V0dGluZyBhIHZhbHVlIGZvciB0aGUgY291bnRlciB0aGF0Cj4gaGFwcGVuZWQgYmV0
d2VlbiB3aGVuIHlvdSBzdGFydGVkIHJlYWRpbmcgaXQgYW5kIHdoZW4geW91IGZpbmlzaC4KPiBJ
ZiB0aGUgaGFyZHdhcmUgc3BsaXRzIHRoZSA2NC1iaXQgY3ljbGUgeW91IGNhbiBhc3N1bWUgdGhh
dCBpZiB0aGUgbG93Cj4gMzItYml0cyBhcmUgbGFyZ2VyIHRoYW4gc29tZSB2YWx1ZSAod2hpY2gg
bWlnaHQgYmUgMCkgdGhlIHZhbHVlIGlzIGNvcnJlY3QuCj4KPiBEYXZpZAo+Cj4KCgotLQpCZXN0
IFJlZ2FyZHMKIEdVTyBSZW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
