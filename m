Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F230D606A320
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 16:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2KlUcVTB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sC9+OELy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gWTENfVN5f+XjRc+ymQLHeys5ckYGe9TSAFgCcyXdVo=; b=2KlUcVTBDu7xep6Y49P9oOi9LH
	cXApC+qhI0SMXNctoGxVmBXj6Fmz4ctAMY9uRSiJhOEi93uz4JbcL/akU9SofAwUWpm40Mr+vUGqB
	EcF44m1dkdVpDrRoTrEO2SdLd8C6IBx/EjGseTia3xFhy4LYERNSVeQKDOp/9PZ61N7J6JMAGKNdL
	8eSDjFfg95sTbL4VW6krf/qp0ccMKn9sV/rUoUmtesDiyGr1r+vKgnxH4gsaB/3oW3L1vVHnPkFdW
	ooaa9O3e0W+CpSrpogbyKyKXjvzIA1R4BQHkeC07iYFybeOmIu4HjreYcyGNnaE3figdh8AwENSkX
	jgJ9RxSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsLw-0000000EWG7-1zqL;
	Wed, 16 Dec 2026 16:59:44 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsLt-0000000EWEX-2V5X
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 16:59:42 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1080101b3a.2
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 08:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440380; x=1798045180; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=sC9+OELyA74lOLFZK8Srtk6ZBQCN7hTJ9gNhR4FbozYROa0ciOhTLJEr6w96LAfqyj
         GA7Z6H2rwL0dkBt8EWN/v05XezZ76UDwdJ3GnXJYcfIK+qlwZQkEeh4fYyGWmjnYryvj
         ZIylXEiyW/mjj1i+tEiHCBcqAKWOCP83kqDWB1eWC15CFfYSA9I5Fz+cLDfNl4Zrm3V9
         JqFYylxcYDZ1Ov1eexOyAQp8oVN11bYX3YUUVyZe4CrU5/K2WMxhm4cjOkqhIIRd0ZNJ
         VYmot67lfonx9sMpdmKLg30qGfGksPEisMpdjPBV5OODCLm/CBOwsY5F+FJHP9SNwYgW
         /bTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440380; x=1798045180;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=Z5VV3AYufRecdckq6MBh7zLuK79g213BxWwmxfi0G4hGSEDLPnwBip9+IYt0jPCNny
         4L5li2Lu4kZyvVum9bsob0My8t8Hqhbzr5IhtuLKEWIo8a1HuorUqUgP3U//lyf3lKOg
         kiMA0UGSTEIpTVOFkltYASlcZf1/keDEIdZjaqX9YXelv4r6nPwxgpINfKra8Izh8NKa
         AH+OYVHxRgcAFye/K8zI+VIlRNCWs7P0n8as36THaTnOJv52JiEi+MK2qYSEixcawUhT
         /NsU/owWDPrkfgkYurz69QmvVfUev6TVLbSEzQwBTrSIMkB5qU66VeM6Rxr5eZfXbOM6
         S7xA==
X-Forwarded-Encrypted: i=1; AL+hErG9Z7FbGJ/uv1Ah8vCoByEJBlqsS9W4UryGNAcQWnB1fegINuNhmMS6Quz/JtlnGsAUZpxF/i+0GyJXeA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF2L2ynMJhUB1xq+GB/U6IysC7eADngWg4ARRdQqksUkqlf7McO
	N5zr+UsSQ85r/ao/miWwCwdiXjL3M4vEbNr5rz8xgwdHfTIG68h1FC/a
X-Gm-Gg: AZFdTZdfWSrXFZdoecZaBIzXr2BBQNvsKT8WFy8ieaKyDOOC/1xaiKsjPxCL8yhLcLp
	qRMC4ZmLm8FEvjy+n4AeC2ohu3V4TbKjwCkOlkUP5Qzr6kgGuy6Xaoh42nVNQSb8u71ncHvDQI9
	iyBMc5lWUn+s3V3MV8vxNxNz1PWmfl57DNstKzvIY8jZJcDK6mw0z9RnNzuARyjCRoM84m6Q5qX
	OXtT2N0LF0Bjwk4lhwjzhfbqIIc2G4WgsPFDiFLeoTzfbAEh+bmbw1BdoM1sXdkMNgn2HgLs9Bt
	HhBWKpEBV1Oj+of3opzYV+ys4ySO5AMKEG1j1ApeaEXZqx/k1L48vHCRYlETPpOgo6hwVA+Pkp0
	TKfiCVn+/HoY9iBtSQpK2Ma7naO3JK9OJhSyTBj0gyjFN42upC2ueIHJ/XhIw8/CNm9dYdFTDQ4
	rC10IEMLY3zw1poGVYiI6Cf296vN3OIbgwbgBW2cmnMbi20aN2dUuQNFWr4Zz4UURHR9zVBY0sT
	wxB915UGG7CL88JPcq5M1FcUJ+wI7uBNV6hW3+jOJL1TB9AfW0dyxemWKRHZhUh35Xf+qeII26v
	8Nkwo2LoKg2l0uz8Q5OIyyEVK1bL5vpQFP5cl4ZR1zgyUTc=
X-Received: by 2002:a05:6a00:408f:b0:8e2:a5ee:b3bc with SMTP id d2e1a72fcca58-8f08c547ba1mr2780461b3a.19.1797440380039;
        Wed, 16 Dec 2026 08:59:40 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm5984035b3a.19.2026.12.16.08.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:59:39 -0800 (PST)
Date: Thu, 17 Dec 2026 00:59:27 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_085941_635869_BC00AB4C 
X-CRM114-Status: GOOD (  17.51  )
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
Cc: rafael@kernel.org, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, aurelien@aurel32.net, daniel.lezcano@kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSWtlciwKCk9uIFN1biwgRGVjIDEzLCAyMDI2IGF0IDA2OjQ0OjM4UE0gKzAxMDAsIElrZXIg
UGVkcm9zYSB3cm90ZToKPiAKPiBIaSBKaWF5dSwKPiAKPiBJIGhhdmUgdGVzdGVkIHRoaXMgc2Vy
aWVzIG9uIGEgU3BhY2VtaVQgSzMgUGljby1JVFggYm9hcmQgd2l0aCB0aGUgZUZ1c2UKPiB2NCBz
ZXJpZXMgYXBwbGllZCBhbmQgY2FuIHNoYXJlIHRoZSBmb2xsb3dpbmcgb2JzZXJ2YXRpb25zOgo+
IAo+IC0gQm90aCBkcml2ZXJzIHByb2JlIGNsZWFubHkuIFRoZSBlRnVzZSBiYW5rcyBob2xkaW5n
IHRoZSB0cmltIGNlbGxzCj4gcmVhZCBiYWNrIGFsbC16ZXJvIG9uIHRoaXMgdW5pdCAod2hpY2gg
SSBoYXZlIGNvbmZpcm1lZCB0byBiZSB1bmZ1c2VkKSwKPiBzbyB0aGUgZHJpdmVyIHRha2VzIHRo
ZSBkZWZhdWx0LWNhbGlicmF0aW9uIHBhdGggYW5kIGxvZ3MgIlVzaW5nIGRlZmF1bHQKPiB0ZW1w
ZXJhdHVyZSBjYWxpYnJhdGlvbiIgYXMgZXhwZWN0ZWQuCj4gLSBBbGwgc2V2ZW4gem9uZXMgYXBw
ZWFyIHRocm91Z2ggYm90aCB0aGUgdGhlcm1hbCBhbmQgaHdtb24gaW50ZXJmYWNlcy4KPiAtIElk
bGUgdGVtcGVyYXR1cmVzIHNpdCBhdCAzNOKAkzM4IMKwQyBhY3Jvc3MgdGhlIHNldmVuIGNoYW5u
ZWxzLiBVbmRlciBhbgo+IDgtQ1BVIHN0cmVzcyBsb2FkLCBhbGwgem9uZXMgY2xpbWIgdG8gNDHi
gJM0OCDCsEMgYW5kIGRlY2F5IGJhY2sgdG8KPiBiYXNlbGluZSBvbmNlIHRoZSBsb2FkIHN0b3Bz
LiBSZXBlYXRlZCByZWFkcyBzaG93IG5vIGRyaWZ0IGJldHdlZW4gY2hhbm5lbHMuCj4gLSBSZWdh
cmRpbmcgdGhlIGluaXRpYWxpc2F0aW9uIHNlcXVlbmNlOiB3aXRoIENGRyBiaXRzIDI1LzI2IGxl
ZnQgYXQKPiB0aGVpciByZXNldCBkZWZhdWx0cywgdGhlIHNlbnNvcnMgc2FtcGxlIGFuZCB0cmFj
ayBsb2FkIHByb3Blcmx5IG9uIHRoaXMKPiBib2FyZC4gVGhhdCBpcyBvbmUgZGF0YSBwb2ludCBz
dWdnZXN0aW5nIHRoZSBkb3duc3RyZWFtIHNlcXVlbmNlIGlzIG5vdAo+IHN0cmljdGx5IHJlcXVp
cmVkIGZvciBiYXNpYyBwb2xsaW5nLCB0aG91Z2ggaXQgc2F5cyBub3RoaW5nIGFib3V0IHNlbnNv
cgo+IGFjY3VyYWN5IG9uIGZ1c2VkIHByb2R1Y3Rpb24gdW5pdHMuIEkgYW0gYWxzbyBjdXJpb3Vz
IHRvIGhlYXIgd2hhdAo+IFNwYWNlbWlUIHNheSBhYm91dCB0aG9zZSBiaXRzLCBhcyB1bmRlcnN0
YW5kaW5nIHRoZWlyIHB1cnBvc2Ugd291bGQgaGVscAo+IHNldHRsZSB3aGV0aGVyIHRoZSBzZXF1
ZW5jZSBpcyBuZWVkZWQuCgpUaGFua3MgZm9yIHRlc3RpbmcgYm90aCBzZXJpZXMgb24gdGhlIFBp
Y28tSVRYISBJdCdzIGdvb2QgdG8gc2VlIGFsbApzZXZlbiBjaGFubmVscyB0cmFjayB0aGUgbG9h
ZCB3aXRoIHRoZSBkZWZhdWx0IGNhbGlicmF0aW9uLgoKU3BhY2VtaVQgY29uZmlybWVkIHRoYXQg
c2V0dGluZyBDRkcgYml0IDI1IGVuYWJsZXMgYXV0by16ZXJvCmNhbGlicmF0aW9uLiBXaXRoIGJp
dCAyNiBjbGVhciwgVFNFTiByZXBvcnRzIHRlbXBlcmF0dXJlLiBTZXR0aW5nCmJpdCAyNiBzZWxl
Y3RzIGFuIGludGVybmFsIHZvbHRhZ2UgZm9yIGRlYnVnZ2luZy4KCk9uIG15IENPTTI2MCwgYml0
IDI1IHdhcyBhbHJlYWR5IHNldCBhbmQgYml0IDI2IHdhcyBjbGVhciBhdCBwcm9iZS4KRm9yIHYx
LCBJJ3ZlIHNldCBiaXQgMjUgYW5kIGNsZWFyZWQgYml0IDI2IGV4cGxpY2l0bHkgYmVmb3JlIGVu
YWJsaW5nClRTRU4uIFRoZXJlJ3Mgbm8gbmVlZCB0byB0b2dnbGUgdGhlbSBhZnRlcndhcmRzLgoK
V291bGQgeW91IG1pbmQgcmVwZWF0aW5nIHRoZSBsb2FkIHRlc3Qgd2hlbiBJIHBvc3QgdjE/CgpC
ZXN0IHJlZ2FyZHMsCkppYXl1IER1Cgo+IAo+IFRlc3RlZC1ieTogSWtlciBQZWRyb3NhIDxpcGVk
cm9zYUByZWRoYXQuY29tPgo+IAo+IC0tIAo+IEJlc3QgcmVnYXJkcywKPiBJa2VyIFBlZHJvc2EK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJp
c2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
