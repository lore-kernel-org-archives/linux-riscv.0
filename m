Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288AE606A33C
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 12:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KOKwu3kh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=lWGaA4Yr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ynF/To+9f2P7rvsJL9mbpzQ09Jr096wHH3jJKaxFCgI=; b=KOKwu3khx/RB1oSyf24GWKgV1J
	nZDRBu7S0XfJIyLgL5iMSti39VMuk7qM8/D+2n7BLA9ZSquPQjNzaAjNqYxHi0xAvV46DmteMz1rb
	kuYzhBZ4r3rAerDLnycA628ZtGTYUACzyqM7Lcr0ZWWm60Ep6ot3HIugfi8nP2REw0L58OdAFZWJa
	4RZW4s6GJqmMkSRxsX0wTQBi0LRBQdxstayC8v6dhhnnuNOkvcZtRMeIm9x93oJH7SudIZwI4BG6K
	Q+PyMiRu6dR36S87nVGI9XYp3QW7kXhFihxE8BgUi9I8aKHBVaakCgP5OPYsrUC89cOnRfBcya1HP
	1mr2Q6fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGPZ-0000000BwQO-1362;
	Wed, 09 Dec 2026 12:04:41 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGPX-0000000BwPI-0YKG
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 12:04:40 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so4546485e9.0
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 04:04:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817876; cv=none;
        d=google.com; s=arc-20260327;
        b=P01stzlVZLw4QKiAeTSjUhft2TmFrdWYfGrkdOip7GzEbsWFoberrlRqdLGgL6HOgm
         Y9n9Fx2GylPGGwincXbVdTxZeP5nZY63wigPLq71jji3Ig+wh/gjYTA8IfFpzCww2Ccp
         BfRaIQ2rFMmrCpr/U065XHLwFgWbaY5MyaMbTKb66LNtz0XI2j0hVTaCDQGPfYR5q+DD
         Q3rLC8N/Ptj6ypqG9H9V4DqvQqc7gADvNq+ynPAXKeETevGO35BTsE8hIs7aS83xP1AD
         8dfmwgBy9XSAisGStzkS1JxdYNqcNL4btFgUeST1tJOxjPcQLo/ofi43c1Yh4dxwiun0
         3cjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        fh=8FJz0nzxWU45sMFz7G3VqMV035PnmWJ2+IBo7wPZ0xo=;
        b=osxHgtFjbB2xHj6jS2lh/CSSIerwxWZGeKX3UPNC8xBKIElRqqMpBnXLk9lszfaxmZ
         b1+an9tjq1TWMBpU8CBxJ40Tlq3v+EtMolL21VXajaDDdEE64aMOBzP/qSERb3TOvWcz
         KSM3n8oJpLB3/Th+gRNjfj2KmUFROGoZ+KeEQ5z+Njd2+SirX+dLpk6l9ecaP0NRUCHH
         2CG/0Z8Y01qIZaPK6wEAJFmIR4Vu6Z6KdSQqMzfZr8TW0jd6FB/cT9y2dYhvH8GCq49Z
         dVkxqYjlDyR9bfqiCGEXOCBOSurRy+nO9zL08odiNt7YKordn5GGErEuB+EqEYVYTXpW
         ZcBg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817876; x=1797422676; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=lWGaA4YrCD08Qkr055bzHQTipDDrZmy0IFJvhCztmn855IJV3R6f4O3kLZK51Ihj6Z
         y3/XnjrJjChDeqNi3AAmJmfGr1pqCeNd0Fhnp64RVqEz+DZk6JOuAkCD0SiM75WEQUGO
         HjOudK1/BwY+grvJDAxqSBGHuTSkG+52GZMoq4TBTo+Suqg/evjZ1ISappfbC/9XYXC+
         q7Myv2s/YdvX/nW3HeqwsJnBkihZDodsKdbVkaFXkWXcXIeLR0PAN7Q/nvWDbgxYKOb1
         JWW9YDFeAgqtpXyJ193zlKzVepXE5RqrHvoQbx1KnmryNrzrA6lGr5nePL0YquhYGKDG
         kl6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817876; x=1797422676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=nN/zRYnqBd4KdW0ypj0BUvX3VMxwE96VWLKhdHVwP3HTZ12IbitzVj2G8URp46HZvm
         tbtdoJOzyAEm4v9CqqmwDcjysLtzSovJwsjxvth7AVdxR65hlTRgCWS5W/8JBvNniKrq
         s3HCj7q4FQpqEIm7OVT2U0teMYTYXja7dToO399avwOMLHnDnALB7bPkXM+tF1G+abaJ
         rVMgtUjlvgZjcrDZpM/iGkY18OS62tHxqAXVxLExmOU8wxG1bv0Ah89To8oS+hWtF2T/
         h3Jv5SNDQQEt3vgApTrCoQio6beoUt+0DE8+8u5VYuIJj3lWqH9v6cvtIK5Xr1MCY/u8
         llnA==
X-Forwarded-Encrypted: i=1; AL+hErEXlE2rlg2mubzmbctC6vALq0j9mGICjtahiUn3cvXXL1UbRDKJsjmG/kk/Ca26nfeDcgDBaA5iezhf3A==@lists.infradead.org
X-Gm-Message-State: APuU4Z+zKc+HTxdo+dvORxJZJn4WB8qbAT0X3aq3R1Nz9LDIXrb65+fb
	4nipI1xBfCJBp16ux8cbu4DkhFO5CL/6FAGPJehuQ/gqm2B5zbckmsh333EhtbN9HM7T+znZe3j
	LtMRvDeU2yThtZm6vC+bFOhlkwbBWO5tbAk4FV6yfUQ==
X-Gm-Gg: AZFdTZetwYkTZ+r5CueBVn8emcw/Gq9H8b0/YY+k74MVv6MXyMP7Wx0rVRQzdAq33uV
	2i3/8+/iesjd/oY3+BHnUVAzcdZ1d9X7jgBrUFRHh0IyeGGs21aE1DqLjNqy+hxesCpseOuxrdl
	uqVllAz1fYWiRAYbp5rNgdDRKQg9Eh0AvqpcMzoHgWYtaBK8YdID0U0X84ltWh41sfaS92xYgim
	b1i4iVhl3UakqgKvp2HX+2Y3V4FT7Lao4bhYur64QIqCgFbFyY53bBn2ggtZGt13ht211OoWZBN
	2XIiFp8JZ+4WklQzj/P0dpfSORsJW14dX6ORUdTv702JNley0M6P6mr1F8qb10h191rTFvxN8wk
	jPxlNNCu5SjLlmjgSZcV4BE6DaMZYEA4jwyYhYaJ7ZwK6P8eFNp9c8a3uYT5D6zYlrqRv1LhImV
	YbUMf4hlafB/xWjKxMFXiAGcnIkjIfzbDHljQ/hSNVjPbgzuCS1KIkCRr/U1DbhS3Bh6YDniNei
	/AUiw==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc0ec7006fmr50694105e9.0.1796817875531; Wed, 09 Dec 2026
 04:04:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:34:19 +0530
X-Gm-Features: Aa3M54oXnhjtAyU12SJv5Zwcfs7-pV9ZpHc0jt_xB9YaOLbCfg-rJyYQlo3fr6w
Message-ID: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_040439_575333_1F48302F 
X-CRM114-Status: GOOD (  20.89  )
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

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCAyOjAy4oCvUE0gU3JpdmF0c2EgUy4gQmhhdCAoTWljcm9z
b2Z0KQo8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4gd3JvdGU6Cj4KPiBUaGUgQVBMSUMgZGlyZWN0
LW1vZGUgZHJpdmVyIHJlZ2lzdGVycyBpdHMgQ1BVIGhvdHBsdWcgY2FsbGJhY2tzIGF0Cj4gQ1BV
SFBfQVBfT05MSU5FX0RZTiwgYnV0IGxhYmVscyB0aGUgc3RhdGUgImlycWNoaXAvcmlzY3YvYXBs
aWM6c3RhcnRpbmciLgo+IFRoaXMgaXMgbWlzbGVhZGluZyBiZWNhdXNlIHRoZSAnc3RhcnRpbmcn
IHN1ZmZpeCBkZW5vdGVzIHRoZSBlYXJsaWVyLAo+IGludGVycnVwdHMtZGlzYWJsZWQgU1RBUlRJ
Tkcgc2VjdGlvbiwgYW5kIG5vdCB0aGUgT05MSU5FIHNlY3Rpb24uCj4KPiBSZW5hbWUgaXQgdG8g
ImlycWNoaXAvcmlzY3YvYXBsaWM6b25saW5lIiwgZm9sbG93aW5nIHRoZSBuYW1pbmcKPiBjb252
ZW50aW9uIGRvY3VtZW50ZWQgaW4gRG9jdW1lbnRhdGlvbi9jb3JlLWFwaS9jcHVfaG90cGx1Zy5y
c3QuCj4KPiBBbHNvLCByZW5hbWUgdGhlIHJlZ2lzdGVyZWQgQ1BVIGhvdHBsdWcgc3RhcnR1cCBh
bmQgdGVhcmRvd24gY2FsbGJhY2tzCj4gdG8gbWF0Y2ggdGhlIHN0YXRlcyB0aGF0IHRoZXkgYXJl
IGFzc29jaWF0ZWQgd2l0aC4KPgo+IE5vIGZ1bmN0aW9uYWwgY2hhbmdlIGludGVuZGVkLCBleGNl
cHQgZm9yIHRoZSB1cGRhdGUgdG8gdGhlIG5hbWUgc3RyaW5nLAo+IHdoaWNoIGdldHMgcmVmbGVj
dGVkIGluIHN5c2ZzIG91dHB1dCBhbmQgaW5zdHJ1bWVudGF0aW9uLgo+Cj4gUmV2aWV3ZWQtYnk6
IFByYXNhbm5hIEt1bWFyIFQgUyBNIDxwdHNtQGxpbnV4Lm1pY3Jvc29mdC5jb20+Cj4gU2lnbmVk
LW9mZi1ieTogU3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KSA8c3JpdmF0c2FAY3NhaWwubWl0
LmVkdT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9y
Zz4KClJlZ2FyZHMsCkFudXAKCj4gLS0tCj4gIGRyaXZlcnMvaXJxY2hpcC9pcnEtcmlzY3YtYXBs
aWMtZGlyZWN0LmMgfCAxMCArKysrKy0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlv
bnMoKyksIDUgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9pcnFjaGlwL2ly
cS1yaXNjdi1hcGxpYy1kaXJlY3QuYyBiL2RyaXZlcnMvaXJxY2hpcC9pcnEtcmlzY3YtYXBsaWMt
ZGlyZWN0LmMKPiBpbmRleCBiZmQxMWE4ODQzMTYuLjJiNThkYjQ1MjgyNCAxMDA2NDQKPiAtLS0g
YS9kcml2ZXJzL2lycWNoaXAvaXJxLXJpc2N2LWFwbGljLWRpcmVjdC5jCj4gKysrIGIvZHJpdmVy
cy9pcnFjaGlwL2lycS1yaXNjdi1hcGxpYy1kaXJlY3QuYwo+IEBAIC0xODEsNyArMTgxLDcgQEAg
dm9pZCBhcGxpY19kaXJlY3RfcmVzdG9yZV9zdGF0ZXMoc3RydWN0IGFwbGljX3ByaXYgKnByaXYp
Cj4gICAgICAgICAgICAgICAgIGFwbGljX2lkY19zZXRfZGVsaXZlcnkocGVyX2NwdV9wdHIoJmFw
bGljX2lkY3MsIGNwdSksIHRydWUpOwo+ICB9Cj4KPiAtc3RhdGljIGludCBhcGxpY19kaXJlY3Rf
ZHlpbmdfY3B1KHVuc2lnbmVkIGludCBjcHUpCj4gK3N0YXRpYyBpbnQgYXBsaWNfZGlyZWN0X2Nw
dV9vZmZsaW5lKHVuc2lnbmVkIGludCBjcHUpCj4gIHsKPiAgICAgICAgIGlmIChhcGxpY19kaXJl
Y3RfcGFyZW50X2lycSkKPiAgICAgICAgICAgICAgICAgZGlzYWJsZV9wZXJjcHVfaXJxKGFwbGlj
X2RpcmVjdF9wYXJlbnRfaXJxKTsKPiBAQCAtMTg5LDcgKzE4OSw3IEBAIHN0YXRpYyBpbnQgYXBs
aWNfZGlyZWN0X2R5aW5nX2NwdSh1bnNpZ25lZCBpbnQgY3B1KQo+ICAgICAgICAgcmV0dXJuIDA7
Cj4gIH0KPgo+IC1zdGF0aWMgaW50IGFwbGljX2RpcmVjdF9zdGFydGluZ19jcHUodW5zaWduZWQg
aW50IGNwdSkKPiArc3RhdGljIGludCBhcGxpY19kaXJlY3RfY3B1X29ubGluZSh1bnNpZ25lZCBp
bnQgY3B1KQo+ICB7Cj4gICAgICAgICBpZiAoYXBsaWNfZGlyZWN0X3BhcmVudF9pcnEpIHsKPiAg
ICAgICAgICAgICAgICAgZW5hYmxlX3BlcmNwdV9pcnEoYXBsaWNfZGlyZWN0X3BhcmVudF9pcnEs
Cj4gQEAgLTMxNCw5ICszMTQsOSBAQCBpbnQgYXBsaWNfZGlyZWN0X3NldHVwKHN0cnVjdCBkZXZp
Y2UgKmRldiwgdm9pZCBfX2lvbWVtICpyZWdzKQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAq
IGludGVycnVwdCBvbiBhbGwgQ1BVcwo+ICAgICAgICAgICAgICAgICAgICAgICAgICAqLwo+ICAg
ICAgICAgICAgICAgICAgICAgICAgIGNwdWhwX3NldHVwX3N0YXRlKENQVUhQX0FQX09OTElORV9E
WU4sCj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgImlycWNoaXAv
cmlzY3YvYXBsaWM6c3RhcnRpbmciLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIGFwbGljX2RpcmVjdF9zdGFydGluZ19jcHUsCj4gLSAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgYXBsaWNfZGlyZWN0X2R5aW5nX2NwdSk7Cj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgImlycWNoaXAvcmlzY3YvYXBsaWM6
b25saW5lIiwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBhcGxp
Y19kaXJlY3RfY3B1X29ubGluZSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBhcGxpY19kaXJlY3RfY3B1X29mZmxpbmUpOwo+ICAgICAgICAgICAgICAgICB9Cj4g
ICAgICAgICB9Cj4KPgo+IC0tCj4gMi40My4wCj4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNj
dkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcmlzY3YK
