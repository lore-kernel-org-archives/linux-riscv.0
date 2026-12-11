Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A774606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 03:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lvY0qq1N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BtBByqAl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SrJ5LapHHM7TYqYTMd/89JpaO88r7aVZWV8p+t1wS6Q=; b=lvY0qq1NnxI+Fo6F4AHidiR/lT
	Hgjy90F0k+T6Xtpdmrx5kOPRX43cr039Jrkn3LA7GduuY08nH16hdH5Y1yIg/TrN52lrSZX9zZ1yO
	zCIPrxTAOanzWwnJut1IC2sQm02OMP3ayZSop/8Mu4m5fAHOz/9AxE+koGKkaIKPJCg+ZxmKpfiki
	/xQy5cdeO1dAzOixHJAvWcJZj0aQV1FN/TWgLIR5HMB0GvEQpOTbL68xD1OE7VSa+0XrszmC/S2Wx
	owztxjwdLkqxq9bOz/n7D4Zf0zRlTyjE/tlEn8t+SvjeTt2AP6W/gIktO9Yf9PfT51dg9Aah+iMq1
	+ILXCsQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrbT-0000000HD9o-0Inf;
	Fri, 11 Dec 2026 03:47:27 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrbQ-0000000HD8u-1aE1
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 03:47:25 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-8643d4fae53so264185a34.2
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 19:47:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796960842; cv=none;
        d=google.com; s=arc-20260327;
        b=iIB0fXWRm6+YQE9mj5p6sl+lwRTSGdsc9g6npK1y39q2RGyVZ8cSHqek6x9mdj4a28
         iQqA2ajxQ2X+eLqBP2gNHVrkQjnxv7Bi/5qL6nXw+UmrVSevpjv411+UGwgVp+m4UpO+
         KamXMJpslACQfI+RjgE53bxQkKO5YUeGVSa5+w0RfcBUhajN71BQXk5yzSJj3e1WKnYr
         OMBxRxd1hmUuVrvBe048NjSEQ8l7Roecy7G5hmyfnFnLjZ4owvLRzprMRqNSwT19CK0E
         JMaZZhdJVQjymWgnfXjue0TwGQS2vQWNE7kWt7ZmafguohCDWKEfCX12f8HG+P4yH/u6
         509Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        fh=DoOfKdETud/UmaGloVJiMHsZhRuIpMFJHNJeeFA+2H4=;
        b=BsNXIzhk/g97Ku1gFKuNW+xHMryTieSr8ON84tXdZqQPh9ygCKxiFOhpcnKJIqjghO
         UoH8biLPtjoR/W0EgDs3L2ivz+DOANSbNFwd+WauNWKPKL5miL0l8bZw2CnT9kxA/IXh
         hqgSRoajzysVDPP0K22W+YvWDnnWJ3GmoaYShd+xCg6Uq+cPKXqXOgqhP6gRcQbFJO+5
         xv8h49pXNUQJLgFmZVWXubuxpJX5XPeCyzFXYp9eu7x5Y/lloKQkUHWeIfoFE/ZcLoA5
         fQeNvREEOxWoW36NQEaTJKMk9Dxgkr4oNyPFhUS2LWZ0HgVZGMB0XRBJInvNiemDBkxn
         W46w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796960842; x=1797565642; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=BtBByqAl0ZFOGTpIHaBDFNcK2k2k8ZL6ULRnHwZS3EYW/r8ehf0fCa6QI8XQ3mtO2q
         lD0UvYVT1dpFYYVPMxuu/cSzXjfmgO3UrKEN+iDUls5Gh21DE29Vz/n5F1+lro/fEZbM
         dQeHZploUXp60e9F366MHklGeons/P9gIXb/MXIUbMHp31qDx1hI6v9M1m2QaW/C2Ekb
         x7JPTff5ZNECi8U6ssWjP4ZiBrfh/6Gzmhhq6PE6ifJzSTpXQ1dL/PuAopHTQKdT/Nfg
         mUj80Oy8CBLCfRuMgyc+9J+LyOY8lqoaMz/RGGVYN78gtS5jAKxtChQ/IL2Y8ysHJsPM
         2Elw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960842; x=1797565642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=MvTejbk/aLfjdC1ZGR7DLdqiqsg/Y2hmFvDtgs2is30eN+RzWlAFUI6TDDh/O/wZRm
         q9OHJ/QrtqJRPQptkkuxT/Sr/JLIACK10X8XYOfUubafw2Na/FICrZMY/kxkYZHn+bGc
         G7NuCfECOX07gUCx89cVUnTWq2yw78A5ogKOmurJxJ92uY+dtlbGTYNrMNl26SdMiYoe
         Jb+Qe2iDuTIMHuG5Xn+rRoSMFsXmvIDM6Lw25L3Hd7iLS03020bLboZ5RUyVUvxG2l8q
         O1IFng4gBZebFbffb/bsgPqIP0muRU4H770rQnis+3vdi9yB1DXM4mpRMRzaoniSTbaj
         xPVg==
X-Forwarded-Encrypted: i=1; AL+hErE6cSSqXb1vNcg2ag8q4sKCFCs4D04Pqdi11FWkWIduzYD4CW+BfobLA6gwo5lG+LxzQZNmC/fHr0tULg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/wjbOEMhjf5GFjWW7i1LCffiQurIrQOF/C+rDUHSs3j9Of3qHW
	AMIAnzu8kzoXaQsH44dHE/wR7tP+6d3DBkckcCXXahneaKWb5l9B3KBkDHBxARLaLqMqklKm5hP
	vOKIIK8PXk6fqKfm9zKDbZNg2dO9jAHs5RGsyQawb7A==
X-Gm-Gg: AZFdTZfQrOxU6SCS0E2P4dEd07haclbbyExWJ7fG19RtWDz9pb966OLjfh+PZ29eJ56
	AMMSufutYJX+gn3O18PJLLNwr7qjDSyLm3MRlIBG+6RqqYaCPylioNi0UEUI7iagTqlymg1J33p
	jZATyPF8019mjunCbouv96596Cr9+d10FRmJFcx1hSu1zn9j8uCAh3dnvHNZfvNp1FJSPtOU5eX
	g/8N/0vrACJ9avPtCndr56KZdK4qe7M1SD1s3zzdZoR9lQZgSDc3dDxKwC3YGfJhuRFM+Cgazw7
	/aT/dA+/ekgZSl0xhE+Qnh4knQGcf50Y4sViqtR/2xBrxOLRez3sMJLaEhd9QKuV+NucPxSzx5a
	XqPOrAc2BEfilluYsQoBfpYyt0n1vkdbW1KvyWeiY
X-Received: by 2002:a05:6830:4494:b0:862:b109:249d with SMTP id
 46e09a7af769-8645bfb6bd7mr1840939a34.31.1796960842500; Thu, 10 Dec 2026
 19:47:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com> <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
In-Reply-To: <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 11:46:54 +0800
X-Gm-Features: Aa3M54oShJK7GkFt3390MS2Er52VUkgPdCWp7mZ9vUMyTiS-asgC-JEMC959QNg
Message-ID: <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: atish.patra@linux.dev, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_194724_446714_08ADB926 
X-CRM114-Status: GOOD (  16.37  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgWWljb25nLAoKT24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgNDo0NOKAr1BNIFlpY29uZyBZYW5n
IDx5YW5nLnlpY29uZ0BwaWNvaGVhcnQuY29tPiB3cm90ZToKPgo+IE9uIDIwMjYvMTIvMTAgMTM6
NTAsIFl1bmh1aSBDdWkgd3JvdGU6Cj4gPiBBZnRlciB1bmJpbmRpbmcgdGhlIHJpc2N2LXBtdS1z
YmkgZHJpdmVyIGFuZCBhdHRlbXB0aW5nIHRvIGJpbmQgaXQgYWdhaW4KPiA+IHRocm91Z2ggc3lz
ZnMsIGEgc3Vic2VxdWVudCBwZXJmX2V2ZW50X29wZW4oKSBkZXJlZmVyZW5jZXMgTlVMTCBpbgo+
ID4gcG11X3NiaV9jdHJfZ2V0X3dpZHRoKCkuCj4gPgo+ID4gVGhlIGJ1aWx0LWluIGRyaXZlciBp
bml0aWFsaXplcyBhIHNpbmdsZSBQTVUgYXQgYm9vdCBhbmQgaGFzIG5vIHJlbW92ZQo+ID4gY2Fs
bGJhY2suIFVuYmluZGluZyB0aGVyZWZvcmUgbGVhdmVzIHRoZSBvcmlnaW5hbCBQTVUgcmVnaXN0
ZXJlZC4KPiA+IFJlYmluZGluZyBmYWlscyB3aXRoIC1FRVhJU1QsIGFuZCB0aGUgcHJvYmUgZmFp
bHVyZSBwYXRoIGZyZWVzIGFuZCBjbGVhcnMKPiA+IHRoZSBnbG9iYWwgcG11X2N0cl9saXN0IHN0
aWxsIHVzZWQgYnkgdGhlIG9yaWdpbmFsIFBNVS4KPiA+Cj4gPiBDUFUgUE1VIGRyaXZlcnMgZ2Vu
ZXJhbGx5IGRvIG5vdCBuZWVkIG1hbnVhbCBiaW5kaW5nIG9yIHVuYmluZGluZy4gU2V0Cj4gPiBz
dXBwcmVzc19iaW5kX2F0dHJzIHRvIGRpc2FibGUgdGhlc2Ugc3lzZnMgaW50ZXJmYWNlcy4KPiA+
Cj4gPiBGaXhlczogZTk5OTE0MzQ1OTZmICgiUklTQy1WOiBBZGQgcGVyZiBwbGF0Zm9ybSBkcml2
ZXIgYmFzZWQgb24gU0JJIFBNVSBleHRlbnNpb24iKQo+ID4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5l
bC5vcmcKPiA+IFNpZ25lZC1vZmYtYnk6IFl1bmh1aSBDdWkgPGN1aXl1bmh1aUBieXRlZGFuY2Uu
Y29tPgo+ID4gLS0tCj4gPiAgZHJpdmVycy9wZXJmL3Jpc2N2X3BtdV9zYmkuYyB8IDEgKwo+ID4g
IDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQo+ID4KPiA+IC0tLSBhL2RyaXZlcnMvcGVy
Zi9yaXNjdl9wbXVfc2JpLmMKPiA+ICsrKyBiL2RyaXZlcnMvcGVyZi9yaXNjdl9wbXVfc2JpLmMK
PiA+IEBAIC0xNTg3LDYgKzE1ODcsNyBAQAo+ID4gICAgICAgLnByb2JlICAgICAgICAgID0gcG11
X3NiaV9kZXZpY2VfcHJvYmUsCj4gPiAgICAgICAuZHJpdmVyICAgICAgICAgPSB7Cj4gPiAgICAg
ICAgICAgICAgIC5uYW1lICAgPSBSSVNDVl9QTVVfU0JJX1BERVZfTkFNRSwKPiA+ICsgICAgICAg
ICAgICAgLnN1cHByZXNzX2JpbmRfYXR0cnMgPSB0cnVlLAo+Cj4gcmVhc29uIGZvciBub3QgZml4
aW5nIHRoZSBsZWdhY3kgZHJpdmVyIGFzIHdlbGw/IHRoZQo+IGlzc3VlIGFsc28gZXhpc3RzIHRo
ZXJlLgoKSW4gbXkgb3BpbmlvbiwgdGhlIGxlZ2FjeSBkcml2ZXIgbWF5IGJlIGNsZWFuZWQgdXAg
c2VwYXJhdGVseSBsYXRlci4KClRoYW5rcywKWXVuaHVpCgo+Cj4gdGhhbmtzLgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
