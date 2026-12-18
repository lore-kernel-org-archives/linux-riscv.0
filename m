Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A267606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 05:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a+NTzbed;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ST16ZuXe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RjAb8XhxIdR1uCxtX6Iat2Mp0TiKdqwW+PZrU8CUS/g=; b=a+NTzbedWqJv/ijaNg2Tp2Q8b5
	DsGHawGKSwIm46sieVPHEvU3eXtX3Px1wHzJSshDbwp5yvFsJFEh+m17QD99xUy7hDZAMn7CKCw/O
	lNVoephOOWjvrsCOChYfQe+sFgIlYF+VwtTaistqL538eFPLvimfiuN2YZtYaCv1Cg8YmQP3uRhPB
	WY0fdPwJ8pAWeyCm61WT67pqtJTj3Hj2qy1kFHXQnxBB6fCUN+2PqIO3BMhMWogR3sgH55j8azh3M
	YeADRzBGF0qTroYcwk2X5aqtpvS0qP62WxT6uIqhqS3r0XF7fxAHwbAMbL102z2vMYxXvg77dVtO2
	Oe6uI9Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQpW-00000001Fi6-2izD;
	Fri, 18 Dec 2026 05:48:34 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQpQ-00000001Fhc-2IIJ
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 05:48:31 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so9466275e9.1
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 21:48:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797572906; cv=none;
        d=google.com; s=arc-20260327;
        b=WUcbPdyiVxJVOCNgTFtcMgyEhUkInFo7MIPqjTuWUTLDuNl3OOsobr0zuPLbT2OxWE
         Op3JCK7lSBn76xfBS9R8/rIz5C3IJQUGkxVNFsq9AlVkuncd0ASwexiTqgM8fzRvfGlP
         spaoXp8mdHqVlSIBvsEK79G7ppE9MOH+GRKiCK3l8q9TXt4g3xHn+VPE6T9OLmXjYDHT
         1wHoyUIRh30IgKO47el4FWYbtvk6xwl7mjjQOaOIOMgCzoljdQW4tpuVWIw218l2nsIN
         LlTAmEt2IBPuB8aVASClqqOr2ee4D2WYOqVQ3RMiqhR5QueotgF04VQbRpTE2o0qUFOG
         jvAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        fh=QulDFW5Tib7kL0TzDDeIPJVegcbiWv+SLLLo3YxwJN4=;
        b=QuQAOtJVBvttxggiy0Zg4stJ5MtWjJ2cbJOHnh9BY6aJw4RB+Xn1e4S5Mi4nh/Mmhu
         AO+nB3MTHSSBppV9JMMKEfwj7vAISWP7iHRIULvV+e49p1lyx3akdIzRtcEnjpvJCofA
         RGpqLFyRHRQr5ZI7w42v0kpfXGocRb1qE6jTQvr1DJ/eK7dW2r8iChV+miBa9FuuuS/6
         qgNNpThKEzurwTKl70d2jgc/xf/DqhmDNE7VzYLOJJD8Js6tv/v8NkF40qCRQBYYuk4w
         iSGpWHuIfdQ6ua6kYrEZx7AlkWsnEmgkgxFscdQ46TQj60cq2sazDdObBYBzfPT1X0yG
         FRuA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797572906; x=1798177706; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        b=ST16ZuXeeowELhSIhXORv9d1zCbgKt/dOetw9snO1cQ5ITnrMHAEiqL9Yzm1hnCn0m
         lfugb4oLOf/inyzUTAV7fciVZMqvnNRFvpHNdnrq8xq4LQ4374H7ZBqUzztvw1JOgkh6
         3Qf3xOJAKVkU8OzGFFaMLzBZ0cPLxNpwZ4SA0RiCCL5c5b0a/7D2L2Jv1KCr+UBs4H7/
         VJD8bx6qj/wgcM0yeI91h9osCdOB5ac8RZfLew0exeZ8JnYrd5QfqzVBvcEb/op+inx7
         iXFTskSSp4Z/g3eJV1Dd7CVKrrzVIzDnOc5sLKeoPivju+isCMTkr87qdZdiHE4ABYog
         sfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572906; x=1798177706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        b=YUUNuidSoZUQLz/Fwprx62CzMGXI2kLpUsc+RGkpoecLRqWIMFfYwzXjfpplq7E9Cs
         O9aNKYe3zrdrOAdwDkRvw+tW5b5t7arSNLhJziX4urVvDfS3r22rpvEtAxrqNKCqS96I
         +jpNh02w7EuQj2P2wm1b35IEowOPeYebI9E6wxzTh2i5nRZk2Zjy8o9IGba9eusJib78
         FS8S+shFaI2pGMqTXcw0b61Q+Ww0bKCO5kDQs+5vX1wx/b4ZYVgRBguRimvhZxl9rkcp
         QFZgQ0P2BpLQ19PC+nvx5ZlQZZGvVcZw45P7QJobr3sHsnyxgj3y8H8MBplydM3kZk64
         7D3w==
X-Gm-Message-State: AB4q+uFjtR8c2lRr6yfa0UI3GCdO4Ob0f+HnCJk00eIET/kuODlYxLJW
	Y7DLiiuoxJ8zx+h4nb5PDpcAI+i/QCM4++34JjbUx98EPgdcajHO88rBRwnVUZEcZBOq/crZQQm
	GciY40brh7z/B2AQ5ANDrduX8To5bnkS7j5QM+Mcaew==
X-Gm-Gg: AZFdTZdilDIPDjRh3ely7IUS1ZbmqsMRajVEU2rfT0Se7vQw8dnx6E0O8kRiSMlVH9P
	h47I+WvGoKn+bPMDsGalC90R0g6JtQGFbbXqT4NrALqaDyaqNk5i0Y/1oOB/ZE/8FYoSZLsNlwB
	NnaUlATQf+2F98FdNpI58yItX0eH0UjE2jXhfYqGzmehd44FjRuIBXnRoPkXGzOuBDYug3A/WxI
	4elE2bu7feTfsr7lCV5KKATsXixmkQpdACchT0lbX4qmxYuVkZMx91wg58CXdNQa0FLdJrgPy7K
	PQyFYajbFybofVlpKIv3ASDcxhZ+AdMQYxAFfaI28VIJBBOUo8Ss5hEfHUdjY4jPWCAundyF3Hu
	FeylE7geKeQHm3fZZb/s8vXzhKf/nrdmDBUs6PDU4pVDPb+ny/FtZ7lcO5dF3sLDHk7rUtBA/Ym
	VcNnXhHzNRWO0ecVZr6u/fp9HzGOrmtecLi2hqBjyobid/X0zL/2+dc1zf4fyaC5b/DWLuraagR
	5LfFA==
X-Received: by 2002:a05:600c:3f16:b0:4a1:fa27:df7c with SMTP id
 5b1f17b1804b1-4bd9e0fa802mr64974765e9.34.1797572906233; Thu, 17 Dec 2026
 21:48:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260924073714.1650588-1-himanshu.chauhan@oss.qualcomm.com> <20260924073714.1650588-8-himanshu.chauhan@oss.qualcomm.com>
In-Reply-To: <20260924073714.1650588-8-himanshu.chauhan@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 11:18:13 +0530
X-Gm-Features: Aa3M54qlzhUBurwzO2Exo4I7gpnDkDgcFH5klTpSWnBaodKZggUpd5eA1oRd5pk
Message-ID: <CAAhSdy2AxtRdQtgYv0AzBd21pfkxgDDf3OWeLap0rhgiFyyoAw@mail.gmail.com>
Subject: Re: [PATCH v5 7/9] riscv: Introduce HEST SSE notification handlers
To: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-efi@vger.kernel.org, 
	acpica-devel@lists.linux.dev, anup.patel@oss.qualcomm.com, ardb@kernel.org, 
	conor@kernel.org, james.morse@arm.com, lenb@kernel.org, palmer@dabbelt.com, 
	paul.walmsley@sifive.com, robert.moore@intel.com, sunilvl@oss.qualcomm.com, 
	tony.luck@intel.com, zhangzhanpeng.jasper@bytedance.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_214830_497840_57693627 
X-CRM114-Status: GOOD (  23.82  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBTZXAgMjQsIDIwMjYgYXQgMToxM+KAr1BNIEhpbWFuc2h1IENoYXVoYW4KPGhpbWFu
c2h1LmNoYXVoYW5Ab3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4KPiBBZGQgY29uZmlnIG9wdGlv
biB0byBlbmFibGUgU1NFIGluIEFQRUkuIFdoZW4gaXQgaXMgZW5hYmxlZCwgZnVuY3Rpb25zCj4g
dG8gcmVnaXN0ZXIvdW5yZWdpc3RlciBhIGdoZXMgZW50cnkgd2l0aCBTU0UgYXJlIGF2aWxhYmxl
IGFsb25nIHdpdGgKPiBsb3cgYW5kIGhpZ2ggcHJpb3JpdHkgZXZlbnQgaGFuZGVycy4gSWYgYSBT
U0Ugbm90aWZpY2F0aW9uIHR5cGUgaXMKPiBkZXRlcm1pbmVkLCBhIGdoZXMgY29tbW9uIGhhbmRs
ZXIgdG8gaGFuZGxlIGFuIGVycm9yIGV2ZW50IGlzIHJlZ2lzdGVyZWQuCj4KPiBTaWduZWQtb2Zm
LWJ5OiBIaW1hbnNodSBDaGF1aGFuIDxoaW1hbnNodS5jaGF1aGFuQG9zcy5xdWFsY29tbS5jb20+
Cj4gLS0tCj4gIGRyaXZlcnMvYWNwaS9hcGVpL0tjb25maWcgfCAgNSArKwo+ICBkcml2ZXJzL2Fj
cGkvYXBlaS9naGVzLmMgIHwgOTkgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0t
LS0tCj4gIDIgZmlsZXMgY2hhbmdlZCwgOTMgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0p
Cj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9hY3BpL2FwZWkvS2NvbmZpZyBiL2RyaXZlcnMvYWNw
aS9hcGVpL0tjb25maWcKPiBpbmRleCA0Mjg0NThjNjIzZjAuLjg5NWE4NDNkMGUzNiAxMDA2NDQK
PiAtLS0gYS9kcml2ZXJzL2FjcGkvYXBlaS9LY29uZmlnCj4gKysrIGIvZHJpdmVycy9hY3BpL2Fw
ZWkvS2NvbmZpZwo+IEBAIC00Niw2ICs0NiwxMSBAQCBjb25maWcgQUNQSV9BUEVJX1NFQQo+ICAg
ICAgICAgZGVwZW5kcyBvbiBBUk02NCAmJiBBQ1BJX0FQRUlfR0hFUwo+ICAgICAgICAgZGVmYXVs
dCB5Cj4KPiArY29uZmlnIEFDUElfQVBFSV9TU0UKPiArICAgICAgIGJvb2wKPiArICAgICAgIGRl
cGVuZHMgb24gUklTQ1YgJiYgUklTQ1ZfU0JJX1NTRSAmJiBBQ1BJX0FQRUlfR0hFUwo+ICsgICAg
ICAgZGVmYXVsdCB5Cj4gKwo+ICBjb25maWcgQUNQSV9BUEVJX01FTU9SWV9GQUlMVVJFCj4gICAg
ICAgICBib29sICJBUEVJIG1lbW9yeSBlcnJvciByZWNvdmVyaW5nIHN1cHBvcnQiCj4gICAgICAg
ICBkZXBlbmRzIG9uIEFDUElfQVBFSSAmJiBNRU1PUllfRkFJTFVSRQo+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL2FjcGkvYXBlaS9naGVzLmMgYi9kcml2ZXJzL2FjcGkvYXBlaS9naGVzLmMKPiBpbmRl
eCBmZTEwYWIwZTAyZjYuLjFhNmQyMWY3OTkyYiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2FjcGkv
YXBlaS9naGVzLmMKPiArKysgYi9kcml2ZXJzL2FjcGkvYXBlaS9naGVzLmMKPiBAQCAtMTcsNiAr
MTcsOCBAQAo+ICAgKiAgIEF1dGhvcjogSHVhbmcgWWluZyA8eWluZy5odWFuZ0BpbnRlbC5jb20+
Cj4gICAqLwo+Cj4gKyNpbmNsdWRlIDxsaW51eC9lcnIuaD4KPiArI2luY2x1ZGUgPGxpbnV4L3Jp
c2N2X3NiaV9zc2UuaD4KPiAgI2luY2x1ZGUgPGxpbnV4L2FybV9zZGVpLmg+Cj4gICNpbmNsdWRl
IDxsaW51eC9rZXJuZWwuaD4KPiAgI2luY2x1ZGUgPGxpbnV4L21vZHVsZXBhcmFtLmg+Cj4gQEAg
LTEwMCw2ICsxMDIsMTEgQEAKPiAgI2RlZmluZSBGSVhfQVBFSV9HSEVTX1NERUlfQ1JJVElDQUwg
ICAgX19lbmRfb2ZfZml4ZWRfYWRkcmVzc2VzCj4gICNlbmRpZgo+Cj4gKyNpZm5kZWYgQ09ORklH
X1JJU0NWX1NCSV9TU0UKPiArI2RlZmluZSBGSVhfQVBFSV9HSEVTX1NTRV9MT1dfUFJJT1JJVFkg
X19lbmRfb2ZfZml4ZWRfYWRkcmVzc2VzCj4gKyNkZWZpbmUgRklYX0FQRUlfR0hFU19TU0VfSElH
SF9QUklPUklUWSAgICAgICAgX19lbmRfb2ZfZml4ZWRfYWRkcmVzc2VzCj4gKyNlbmRpZgo+ICsK
PiAgc3RhdGljIEFUT01JQ19OT1RJRklFUl9IRUFEKGdoZXNfcmVwb3J0X2NoYWluKTsKPgo+ICBz
dGF0aWMgaW5saW5lIGJvb2wgaXNfaGVzdF90eXBlX2dlbmVyaWNfdjIoc3RydWN0IGdoZXMgKmdo
ZXMpCj4gQEAgLTE2ODIsNiArMTY4OSw2MyBAQCBzdGF0aWMgaW50IGFwZWlfc2RlaV91bnJlZ2lz
dGVyX2doZXMoc3RydWN0IGdoZXMgKmdoZXMpCj4gICAgICAgICByZXR1cm4gc2RlaV91bnJlZ2lz
dGVyX2doZXMoZ2hlcyk7Cj4gIH0KPgo+ICsjaWYgZGVmaW5lZChDT05GSUdfQUNQSV9BUEVJX1NT
RSkKPiArLyogU1NFIEhhbmRsZXJzICovCj4gK3N0YXRpYyBpbnQgX19naGVzX3NzZV9jYWxsYmFj
ayhzdHJ1Y3QgZ2hlcyAqZ2hlcywKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZW51
bSBmaXhlZF9hZGRyZXNzZXMgZml4bWFwX2lkeCkKPiArewo+ICsgICAgICAgaWYgKCFnaGVzX2lu
X25taV9xdWV1ZV9vbmVfZW50cnkoZ2hlcywgZml4bWFwX2lkeCkpIHsKPiArICAgICAgICAgICAg
ICAgaXJxX3dvcmtfcXVldWUoJmdoZXNfcHJvY19pcnFfd29yayk7Cj4gKwo+ICsgICAgICAgICAg
ICAgICByZXR1cm4gMDsKPiArICAgICAgIH0KPiArCj4gKyAgICAgICByZXR1cm4gLUVOT0VOVDsK
PiArfQo+ICsKPiArLyogTG93IHByaW9yaXR5ICovCj4gK3N0YXRpYyBpbnQgZ2hlc19zc2VfbG9f
Y2FsbGJhY2sodTMyIGV2ZW50X251bSwgdm9pZCAqYXJnLCBzdHJ1Y3QgcHRfcmVncyAqcmVncykK
PiArewo+ICsgICAgICAgc3RhdGljIERFRklORV9SQVdfU1BJTkxPQ0soZ2hlc19ub3RpZnlfbG9j
a19zc2VfbG8pOwo+ICsgICAgICAgc3RydWN0IGdoZXMgKmdoZXMgPSBhcmc7Cj4gKyAgICAgICBp
bnQgZXJyOwo+ICsKPiArICAgICAgIHJhd19zcGluX2xvY2soJmdoZXNfbm90aWZ5X2xvY2tfc3Nl
X2xvKTsKPiArICAgICAgIGVyciA9IF9fZ2hlc19zc2VfY2FsbGJhY2soZ2hlcywgRklYX0FQRUlf
R0hFU19TU0VfTE9XX1BSSU9SSVRZKTsKPiArICAgICAgIHJhd19zcGluX3VubG9jaygmZ2hlc19u
b3RpZnlfbG9ja19zc2VfbG8pOwo+ICsKPiArICAgICAgIHJldHVybiBlcnI7Cj4gK30KPiArCj4g
Ky8qIEhpZ2ggcHJpb3JpdHkgKi8KPiArc3RhdGljIGludCBnaGVzX3NzZV9oaV9jYWxsYmFjayh1
MzIgZXZlbnRfbnVtLCB2b2lkICphcmcsIHN0cnVjdCBwdF9yZWdzICpyZWdzKQo+ICt7Cj4gKyAg
ICAgICBzdGF0aWMgREVGSU5FX1JBV19TUElOTE9DSyhnaGVzX25vdGlmeV9sb2NrX3NzZV9oaSk7
Cj4gKyAgICAgICBzdHJ1Y3QgZ2hlcyAqZ2hlcyA9IGFyZzsKPiArICAgICAgIGludCBlcnI7Cj4g
Kwo+ICsgICAgICAgcmF3X3NwaW5fbG9jaygmZ2hlc19ub3RpZnlfbG9ja19zc2VfaGkpOwo+ICsg
ICAgICAgZXJyID0gX19naGVzX3NzZV9jYWxsYmFjayhnaGVzLCBGSVhfQVBFSV9HSEVTX1NTRV9I
SUdIX1BSSU9SSVRZKTsKPiArICAgICAgIHJhd19zcGluX3VubG9jaygmZ2hlc19ub3RpZnlfbG9j
a19zc2VfaGkpOwo+ICsKPiArICAgICAgIHJldHVybiBlcnI7Cj4gK30KPiArCj4gK3N0YXRpYyBp
bnQgYXBlaV9zc2VfcmVnaXN0ZXJfZ2hlcyhzdHJ1Y3QgZ2hlcyAqZ2hlcykKPiArewo+ICsgICAg
ICAgcmV0dXJuIHNzZV9yZWdpc3Rlcl9naGVzKGdoZXMsIGdoZXNfc3NlX2xvX2NhbGxiYWNrLAo+
ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdoZXNfc3NlX2hpX2NhbGxiYWNrKTsK
PiArfQo+ICsKPiArc3RhdGljIGludCBhcGVpX3NzZV91bnJlZ2lzdGVyX2doZXMoc3RydWN0IGdo
ZXMgKmdoZXMpCj4gK3sKPiArICAgICAgIHJldHVybiBzc2VfdW5yZWdpc3Rlcl9naGVzKGdoZXMp
Owo+ICt9Cj4gKyNlbHNlIC8qIENPTkZJR19BQ1BJX0FQRUlfU1NFICovCj4gK3N0YXRpYyBpbnQg
YXBlaV9zc2VfcmVnaXN0ZXJfZ2hlcyhzdHJ1Y3QgZ2hlcyAqZ2hlcykgeyByZXR1cm4gLUVPUE5P
VFNVUFA7IH0KPiArc3RhdGljIGludCBhcGVpX3NzZV91bnJlZ2lzdGVyX2doZXMoc3RydWN0IGdo
ZXMgKmdoZXMpIHsgcmV0dXJuIC1FT1BOT1RTVVBQOyB9Cj4gKyNlbmRpZgo+ICsKPiAgc3RhdGlj
IGludCBnaGVzX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKmdoZXNfZGV2KQo+ICB7Cj4g
ICAgICAgICBzdHJ1Y3QgYWNwaV9oZXN0X2dlbmVyaWMgKmdlbmVyaWM7Cj4gQEAgLTE3MjgsNiAr
MTc5MiwxNCBAQCBzdGF0aWMgaW50IGdoZXNfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAq
Z2hlc19kZXYpCj4gICAgICAgICAgICAgICAgIHByX3dhcm4oR0hFU19QRlggIkdlbmVyaWMgaGFy
ZHdhcmUgZXJyb3Igc291cmNlOiAlZCBub3RpZmllZCB2aWEgbG9jYWwgaW50ZXJydXB0IGlzIG5v
dCBzdXBwb3J0ZWQhXG4iLAo+ICAgICAgICAgICAgICAgICAgICAgICAgIGdlbmVyaWMtPmhlYWRl
ci5zb3VyY2VfaWQpOwo+ICAgICAgICAgICAgICAgICBnb3RvIGVycjsKPiArICAgICAgIGNhc2Ug
QUNQSV9IRVNUX05PVElGWV9TU0U6Cj4gKyAgICAgICAgICAgICAgIGlmICghSVNfRU5BQkxFRChD
T05GSUdfQUNQSV9BUEVJX1NTRSkpIHsKPiArICAgICAgICAgICAgICAgICAgICAgICBwcl93YXJu
KEdIRVNfUEZYICJHZW5lcmljIGhhcmR3YXJlIGVycm9yIHNvdXJjZTogJWQgbm90aWZpZWQgdmlh
IFNTRSBpcyBub3Qgc3VwcG9ydGVkXG4iLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgZ2VuZXJpYy0+aGVhZGVyLnNvdXJjZV9pZCk7Cj4gKyAgICAgICAgICAgICAgICAgICAgICAg
cmMgPSAtRU9QTk9UU1VQUDsKPiArICAgICAgICAgICAgICAgICAgICAgICBnb3RvIGVycjsKPiAr
ICAgICAgICAgICAgICAgfQo+ICsgICAgICAgICAgICAgICBicmVhazsKPiAgICAgICAgIGRlZmF1
bHQ6Cj4gICAgICAgICAgICAgICAgIHByX3dhcm4oRldfV0FSTiBHSEVTX1BGWCAiVW5rbm93biBu
b3RpZmljYXRpb24gdHlwZTogJXUgZm9yIGdlbmVyaWMgaGFyZHdhcmUgZXJyb3Igc291cmNlOiAl
ZFxuIiwKPiAgICAgICAgICAgICAgICAgICAgICAgICBnZW5lcmljLT5ub3RpZnkudHlwZSwgZ2Vu
ZXJpYy0+aGVhZGVyLnNvdXJjZV9pZCk7Cj4gQEAgLTE3OTUsNiArMTg2NywxNyBAQCBzdGF0aWMg
aW50IGdoZXNfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqZ2hlc19kZXYpCj4gICAgICAg
ICAgICAgICAgIGlmIChyYykKPiAgICAgICAgICAgICAgICAgICAgICAgICBnb3RvIGVycjsKPiAg
ICAgICAgICAgICAgICAgYnJlYWs7Cj4gKwo+ICsgICAgICAgY2FzZSBBQ1BJX0hFU1RfTk9USUZZ
X1NTRToKPiArICAgICAgICAgICAgICAgcmMgPSBhcGVpX3NzZV9yZWdpc3Rlcl9naGVzKGdoZXMp
Owo+ICsgICAgICAgICAgICAgICBpZiAocmMpIHsKPiArICAgICAgICAgICAgICAgICAgICAgICBw
cl9lcnIoR0hFU19QRlggIkZhaWxlZCB0byByZWdpc3RlciBmb3IgU1NFIG5vdGlmaWNhdGlvbiBv
biB2ZWN0b3IgJWRcbiIsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdlbmVyaWMt
Pm5vdGlmeS52ZWN0b3IpOwo+ICsgICAgICAgICAgICAgICAgICAgICAgIGdvdG8gZXJyOwo+ICsg
ICAgICAgICAgICAgICB9Cj4gKyAgICAgICAgICAgICAgIHByX2VycihHSEVTX1BGWCAiUmVnaXN0
ZXJlZCBTU0Ugbm90aWZpY2F0aW9uIG9uIHZlY3RvciAlZFxuIiwKPiArICAgICAgICAgICAgICAg
ICAgICAgIGdlbmVyaWMtPm5vdGlmeS52ZWN0b3IpOwoKSSBoYWQgbWVudGlvbmVkIG9uIHlvdXIg
cHJldmlvdXMgdmVyc2lvbiB0byByZXBsYWNlIHRoaXMgcHJfZXJyKCkKdG8gcHJfaW5mbygpIG9y
IHByX2RlYnVnKCkuCgo+ICsgICAgICAgICAgICAgICBicmVhazsKPiAgICAgICAgIGRlZmF1bHQ6
Cj4gICAgICAgICAgICAgICAgIEJVRygpOwo+ICAgICAgICAgfQo+IEBAIC0xODI0LDcgKzE5MDcs
NiBAQCBzdGF0aWMgaW50IGdoZXNfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqZ2hlc19k
ZXYpCj4KPiAgc3RhdGljIHZvaWQgZ2hlc19yZW1vdmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAq
Z2hlc19kZXYpCj4gIHsKPiAtICAgICAgIGludCByYzsKPiAgICAgICAgIHN0cnVjdCBnaGVzICpn
aGVzOwo+ICAgICAgICAgc3RydWN0IGFjcGlfaGVzdF9nZW5lcmljICpnZW5lcmljOwo+Cj4gQEAg
LTE4NTgsMTYgKzE5NDAsMTEgQEAgc3RhdGljIHZvaWQgZ2hlc19yZW1vdmUoc3RydWN0IHBsYXRm
b3JtX2RldmljZSAqZ2hlc19kZXYpCj4gICAgICAgICAgICAgICAgIGdoZXNfbm1pX3JlbW92ZShn
aGVzKTsKPiAgICAgICAgICAgICAgICAgYnJlYWs7Cj4gICAgICAgICBjYXNlIEFDUElfSEVTVF9O
T1RJRllfU09GVFdBUkVfREVMRUdBVEVEOgo+IC0gICAgICAgICAgICAgICByYyA9IGFwZWlfc2Rl
aV91bnJlZ2lzdGVyX2doZXMoZ2hlcyk7Cj4gLSAgICAgICAgICAgICAgIGlmIChyYykgewo+IC0g
ICAgICAgICAgICAgICAgICAgICAgIC8qCj4gLSAgICAgICAgICAgICAgICAgICAgICAgICogUmV0
dXJuaW5nIGVhcmx5IHJlc3VsdHMgaW4gYSByZXNvdXJjZSBsZWFrLCBidXQgd2UncmUKPiAtICAg
ICAgICAgICAgICAgICAgICAgICAgKiBvbmx5IGhlcmUgaWYgc3RvcHBpbmcgdGhlIGhhcmR3YXJl
IGZhaWxlZC4KPiAtICAgICAgICAgICAgICAgICAgICAgICAgKi8KPiAtICAgICAgICAgICAgICAg
ICAgICAgICBkZXZfZXJyKCZnaGVzX2Rldi0+ZGV2LCAiRmFpbGVkIHRvIHVucmVnaXN0ZXIgZ2hl
cyAoJXBlKVxuIiwKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEVSUl9QVFIocmMp
KTsKPiAtICAgICAgICAgICAgICAgICAgICAgICByZXR1cm47Cj4gLSAgICAgICAgICAgICAgIH0K
PiArICAgICAgICAgICAgICAgYXBlaV9zZGVpX3VucmVnaXN0ZXJfZ2hlcyhnaGVzKTsKPiArICAg
ICAgICAgICAgICAgYnJlYWs7Cj4gKwo+ICsgICAgICAgY2FzZSBBQ1BJX0hFU1RfTk9USUZZX1NT
RToKPiArICAgICAgICAgICAgICAgYXBlaV9zc2VfdW5yZWdpc3Rlcl9naGVzKGdoZXMpOwo+ICAg
ICAgICAgICAgICAgICBicmVhazsKPiAgICAgICAgIGRlZmF1bHQ6Cj4gICAgICAgICAgICAgICAg
IEJVRygpOwo+IC0tCj4gMi40My4wCj4KPgoKUmVnYXJkcywKQW51cAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0
CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
