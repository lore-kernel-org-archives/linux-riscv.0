Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC85606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 07:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SVKBO1f6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AgHKbtkI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HTu1I4R8CKUdO4IHVj51rVNCtJpqC7sc1RbR14YBUNA=; b=SVKBO1f6/CmsW8AtUDctsYRwu7
	e9NlmZKP8m2Rnxn/9YE45Jyy0HzJk6nrI1v2IsjqM2bTz63FsDJv9dSk1a2zhZJWSmf6b2gpLwgrU
	LC0crbI2xMtkdWVZEqxMyilzx1Ma80oMxQdd5guex1NCoY/xjeNfhRoHW/5YmsvgG9TbQCJTLwdiP
	3eEOBTV6EOgObXr93DXpkVjNsgVWOSLPnrCdRL5rQ90JldGj7d+4DDd7qVD5PF19auNSAezUnzV5K
	vutOemzOg123V+6QD/h46GoCBPa+JmeB5fI+vJOxR2JPpfVXmTIU+xKdtokvQzt3aOsjrZSz0xJyh
	uYc1tseQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeNU-0000000ATYl-48us;
	Wed, 02 Dec 2026 07:03:44 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeNO-0000000ATWk-3cc5
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 07:03:43 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-385d8a00598so21923704eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 23:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796195018; x=1796799818; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=AgHKbtkIR5rKwv0eBfa2XJnNSq4bgEZWQHvKIFCPg9OE2fWeue8Hvmmo2VbJ/MnELl
         G4FW4uWD5cI1SMPuyTV3tfUkMcfBAjrJoX+lks8CnLsrMWw5i+Wbw312hMOmfKnHiRgT
         jJ2dhzDfQOtlZqV28IVTEknYPeHDWj7H6d4hkAhcxJR1ZWV81be5gZp0uHIzatklpCL3
         4g0APbRbLVFR1QN5ulDxq8vsUDHvTkY8oB/u3IhMIV/pIQOeV2UROt+MhjzEjXtwqP/K
         0BBqZ9n0fHHkh29E1Xy+oPf3dkskhm91rjUC1GDtWprvr1pPoHdndpIxuJzAdTjCRywR
         kx+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195018; x=1796799818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=VnT0T9+RjawsrKC7dTrkVjjjFhyQ4HOuCWQzJN5LlHa1x7TSTWzbYM3nY3aeKhbFDa
         bDiT/8iHlI5hcHaiXZXOd+J4Z4GplPV3M5V6i2O6P4nyqth/r4/Tgv7V3S+T1X/6I4lQ
         GevlArACq2IWxqAFzG6vSquMA/aHlXT8C6AdCkzNHgKeD341OaR1c275ltNGaocazDrP
         8HztS+0zJyh7fqcdLfufrL3JcEgIE9/3UdZK83FD/hdnyAi2gnGeoF/STdbM2wLE88gL
         M3/92RiE+bkIGCv2I5bv2YaFGP9H0CZ1+/XRkEauE6q4Y6Jej/ZprHepAOwBV2vJ2FMa
         eNgg==
X-Forwarded-Encrypted: i=1; AL+hErFzELF8DhL3Ta2+m55t1UWmVAfidS6kgqPsOTYnffeF57B4EVc5Kc3Yvfl6pXrCJKG9ObJ4+LDUoDZapg==@lists.infradead.org
X-Gm-Message-State: APuU4Z91YpLPMMXSGjajG5y10WELrZhv+c3PJ/wC7fqxfUzFFwU2ExjX
	zQR2XnbMafucSe0Y+uhNK8ejw3tBe/VNxZ5rgwKx7n3caJfSwtkyriY9pZvKcZILXoY=
X-Gm-Gg: AZFdTZfMTgSp9Otlgi1xQtPluXl/m4MphSjkY/cOUqFQx5rbJpYxIqNAFwYRn3JO4dB
	HnC3ddZQZN0KFeZAp/Y+WAagGP7MwGzjRrwXrnYPFCoEn1otwG1X/vxN2HYzGFjTErdxqc9NXyt
	cbGuDeEs7A6RwGrL6otmiqkmD2h+P8kHhdNxEnQl7uwO5P43OlYL+m10mmdAgxGXSXhcuJfMkxZ
	pAqN+Is8N4KHzAz+SgZ5ZkOgyXYgCkFrSSUektzPUSxejHKYYUTMxTby6kQDSyC8rlk5fW/cKMQ
	8aBSnk/AD0IhpT+sQZnMXhPHwwtxP1SIRTqi7KdLHutXk3RpKd5iPhj26SWDeS291eAkw53At52
	dzIPQVVoQzoo5n+3cf+k6WB4cruKZXKGfQwkVA3YDMKccn2bcrme12u6Mgi3THV5WrwNHpwvwzY
	dQf01LzffvSlZZQDQrY9BBrhX4dhqPToHHLNEafbX9hR5ts71d0jRBehfUluTAcNlKzDG7e3jRZ
	+BkevIwQ7JQ1QTBI7iYWrANCo1/DKKHBrzWNDtLNftc8afmzRY/3VID+0M0lzGzy7nmG077IVOo
	fO+PRE9JpP30SsuOZHEmS53EUUnBNQe0Dv87cMUFByuWKtrqOpqGjr4A0KzqVHbXnR7naUcgPhM
	dUL4MTTf+oRvmr1QaDybZyhnJaHs=
X-Received: by 2002:a05:7301:6405:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38570355b25mr41258847eec.27.1796195017938;
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.03.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 08/10] MAINTAINERS: add RISC-V SSE maintainers and file coverage
Date: Wed,  2 Dec 2026 15:00:12 +0800
Message-ID: <20261202070003.42491-20-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_230338_904769_421A2200 
X-CRM114-Status: UNSURE (   6.91  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TGlzdCBaaGFucGVuZyBaaGFuZywgSGltYW5zaHUgQ2hhdWhhbiBhbmQgQ2zDqW1lbnQgTMOpZ2Vy
IGFzIGNvLW1haW50YWluZXJzCmZvciBSSVNDLVYgU3VwZXJ2aXNvciBTb2Z0d2FyZSBFdmVudHMs
IHdpdGggWXVuaHVpIEN1aSBhcyByZXZpZXdlci4KQ292ZXIgdGhlIGFyY2hpdGVjdHVyZSBlbnRy
eSwgZmlybXdhcmUgZHJpdmVyLCBQTVUgZG9jdW1lbnRhdGlvbiBhbmQKc2VsZnRlc3RzIGluIGEg
c2VwYXJhdGUgcGF0Y2gsIGFzIHJlcXVlc3RlZCBieSBIaW1hbnNodS4gQWxzbyBhZGQKY292ZXJh
Z2UgZm9yIFJJU0MtViBmaXJtd2FyZSBkcml2ZXJzIGFuZCB0aGUgYXJjaGl0ZWN0dXJlIHNlbGZ0
ZXN0cy4KCkxpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvYXM3OU1IdE5ZZC1WYlV1Z0Bo
dS1oaW1jaGF1LWJsci5xdWFsY29tbS5jb20vClNpZ25lZC1vZmYtYnk6IFpoYW5wZW5nIFpoYW5n
IDx6aGFuZ3poYW5wZW5nLmphc3BlckBieXRlZGFuY2UuY29tPgotLS0KIE1BSU5UQUlORVJTIHwg
MjMgKysrKysrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAyMyBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvTUFJTlRBSU5FUlMgYi9NQUlOVEFJTkVSUwppbmRleCA5M2FiYmIz
MTUwNjUuLmMyZDI4Mzg5NWVmNCAxMDA2NDQKLS0tIGEvTUFJTlRBSU5FUlMKKysrIGIvTUFJTlRB
SU5FUlMKQEAgLTI0MDYwLDYgKzI0MDYwLDcgQEAgQzoJaXJjOi8vaXJjLmxpYmVyYS5jaGF0L3Jp
c2N2CiBQOglEb2N1bWVudGF0aW9uL2FyY2gvcmlzY3YvcGF0Y2gtYWNjZXB0YW5jZS5yc3QKIFQ6
CWdpdCBnaXQ6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvcmlzY3Yv
bGludXguZ2l0CiBGOglhcmNoL3Jpc2N2LworRjoJdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvcmlz
Y3YvCiBOOglyaXNjdgogSzoJcmlzY3YKIApAQCAtMjQwNzIsNiArMjQwNzMsMTMgQEAgVDoJZ2l0
IGdpdDovL2dpdC5rZXJuZWwub3JnL3B1Yi9zY20vbGludXgva2VybmVsL2dpdC9pb21tdS9saW51
eC5naXQKIEY6CURvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9pb21tdS9yaXNjdixp
b21tdS55YW1sCiBGOglkcml2ZXJzL2lvbW11L3Jpc2N2LwogCitSSVNDLVYgRklSTVdBUkUgRFJJ
VkVSUworTToJQ29ub3IgRG9vbGV5IDxjb25vckBrZXJuZWwub3JnPgorTDoJbGludXgtcmlzY3ZA
bGlzdHMuaW5mcmFkZWFkLm9yZworUzoJTWFpbnRhaW5lZAorVDoJZ2l0IGdpdDovL2dpdC5rZXJu
ZWwub3JnL3B1Yi9zY20vbGludXgva2VybmVsL2dpdC9jb25vci9saW51eC5naXQKK0Y6CWRyaXZl
cnMvZmlybXdhcmUvcmlzY3YvCisKIFJJU0MtViBNSUNST0NISVAgU1VQUE9SVAogTToJQ29ub3Ig
RG9vbGV5IDxjb25vci5kb29sZXlAbWljcm9jaGlwLmNvbT4KIFI6CVZhbGVudGluYSBGZXJuYW5k
ZXogPHZhbGVudGluYS5mZXJuYW5kZXphbGFuaXNAbWljcm9jaGlwLmNvbT4KQEAgLTI0MTI4LDYg
KzI0MTM2LDcgQEAgTToJQXRpc2ggUGF0cmEgPGF0aXNoLnBhdHJhQGxpbnV4LmRldj4KIFI6CUFu
dXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CiBMOglsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCiBTOglTdXBwb3J0ZWQKK0Y6CURvY3VtZW50YXRpb24vYXJjaC9yaXNjdi9wbXUt
c3NlLnJzdAogRjoJZHJpdmVycy9wZXJmL3Jpc2N2X3BtdS5jCiBGOglkcml2ZXJzL3BlcmYvcmlz
Y3ZfcG11X2xlZ2FjeS5jCiBGOglkcml2ZXJzL3BlcmYvcmlzY3ZfcG11X3NiaS5jCkBAIC0yNDE3
Niw2ICsyNDE4NSwyMCBAQCBGOglhcmNoL3Jpc2N2L2Jvb3QvZHRzL3NwYWNlbWl0LwogTjoJc3Bh
Y2VtaXQKIEs6CXNwYWNlbWl0CiAKK1JJU0MtViBTVVBFUlZJU09SIFNPRlRXQVJFIEVWRU5UUwor
TToJWmhhbnBlbmcgWmhhbmcgPHpoYW5nemhhbnBlbmcuamFzcGVyQGJ5dGVkYW5jZS5jb20+CitN
OglIaW1hbnNodSBDaGF1aGFuIDxoaW1hbnNodS5jaGF1aGFuQG9zcy5xdWFsY29tbS5jb20+CitN
OglDbMOpbWVudCBMw6lnZXIgPGNsZW1lbnQubGVnZXJAbGludXguZGV2PgorUjoJWXVuaHVpIEN1
aSA8Y3VpeXVuaHVpQGJ5dGVkYW5jZS5jb20+CitMOglsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRl
YWQub3JnCitTOglNYWludGFpbmVkCitGOglhcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL3NzZS5oCitG
OglhcmNoL3Jpc2N2L2tlcm5lbC9zYmlfc3NlLmMKK0Y6CWFyY2gvcmlzY3Yva2VybmVsL3NiaV9z
c2VfZW50cnkuUworRjoJZHJpdmVycy9maXJtd2FyZS9yaXNjdi9yaXNjdl9zYmlfc3NlLmMKK0Y6
CWluY2x1ZGUvbGludXgvcmlzY3Zfc2JpX3NzZS5oCitGOgl0b29scy90ZXN0aW5nL3NlbGZ0ZXN0
cy9yaXNjdi9zc2UvCisKIFJJU0MtViBURU5TVE9SUkVOVCBTb0MgU1VQUE9SVAogTToJRHJldyBG
dXN0aW5pIDxmdXN0aW5pQGtlcm5lbC5vcmc+CiBNOglKb2VsIFN0YW5sZXkgPGptc0Bvc3MudGVu
c3RvcnJlbnQuY29tPgotLSAKMi41MC4xIChBcHBsZSBHaXQtMTU1KQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlz
dApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
