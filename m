Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C9C606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 12:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bXM2ZAkw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Q6wGHgcG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A1LBL+Bf4zzliUif4HSvbF0sBJ0mVp2+EP3GmWVVNkg=; b=bXM2ZAkwqQMn6KSS5/6gdyDPnx
	HKn7WnN3kv4RpEoRgQffpjqoR6rMfYmnylQOWwDVCj3A78vJM2lqeGv3ijYNDcZW+vg4O77G8YnGX
	rcH2khXJP2jwb4y45FbBzz+INCbY1krVb/c+DsTLjBC8LwbLjot5UNcsliz0BpVYlEl03FuXsuBJI
	QjHhtuFVcCmFYDU+SBUxZ6TUQ9/5R9oJjtOmJSLIOPxLzQGcQ7/aHfWCXb/6bd9+X12xyshH8k7ZP
	d8Fx55SBqWVOK7JfNE+mD2/isfHxm+DZJbEMOvsUEnxsRkCBNzafjEWkY64EM+qJhjj2zZ4by7psk
	j/hfM77g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGOf-0000000BwFp-06tr;
	Wed, 09 Dec 2026 12:03:45 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGOc-0000000BwEn-3b6P
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 12:03:44 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so618808f8f.3
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 04:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817819; cv=none;
        d=google.com; s=arc-20260327;
        b=R+d77lC54S6fGfmMcdZnI0rfnrYJPEx4jBCb5k+2oIwVHCxCon2OC1GkTDb5oKCmzc
         6sgXGtYCvURAXPDoNn4C3Ya0CZSNFBuXOt9+ips7YGnUrexf5MASy2s68PkD0n+SYbKz
         GYzzDWuLhuyTYu8JzGvPYWhVxwfhSR8YKCszmsPdb5t6hyXhTBgERpFZGJqmgN40sDIi
         FliqfjbG5Ic8/ytIBskpTN2T2EqbpzPskUGwlgdAfmp9xV/c1qnEqb3Z/MT71jHHhUgg
         KCfKBhar2GgVJNH59lmwnl1qrH0s4Mxw0HioulqsHMv8LKagUesjm9PsnWDhgefbC150
         8/aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        fh=8vbi97UnDVEoXntvpKyQP/RXYMysRw7kny5zghyskKY=;
        b=Wiz/8iUvQNZMfiB47ZQCeUZmbaO9eq/CKWw42USUiopGcA46PjwpDlQJMGoZKMvamF
         V7eMxcmpxHK2FPDIppZWT9I0hx8Ubsks6E9sPXZjF0ulvIzyYmb9BPz1O00Nl2CKIyEE
         +SCyG72JWLEuapEIlO0JkOsoy1/tnz/kB3vhhXD53ldBm1nG+9n8TUshSg29G6cdGPEn
         HNR/hBmFRGX8IsAtS6B3BVuR9V51BmiePqnLTwZaJWNsvhGZUWY7A+JwtkWEYPCkUBCk
         UYqNc64zOJRWFbv8sg+GyTkf8Tlwmy99aDG7GnF+m8iFEU+yKtEGF5aZWR+CtJEAu9yV
         KRaw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817819; x=1797422619; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=Q6wGHgcGjfi0rGh1tstkwtKI9sZN2S6k3cmrkrE8+OJHLNN9pRw58Jn3ukqZmveyRJ
         OpK1yNOdvLi3si4kWahBfwAVdpMJazKxy9lQ/SC6/i1BrvE9v1wbclugYYcjxZZ3xp0R
         GrPwgMhsol8PVLPl2FjxcSGP7nQicE0dqlAb9iHXdaZrFMzHXDngQAVsgvF5DK3JsYeB
         YXa6IQ5oNzSdMHxSUowc4U1giEuIN7AW1vZO2bQZTd+vDNYWqwPAel7nngsb4gE3i3Jr
         n42VH/0D0NAeH9fwzpkndfzEdUjUHzE+2kM1XmGtV0P8EU5ao/qK2aT0qrztT3GSC58l
         Ohrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=1C8MVyAdE4vowcs20DjLLLSnb9enoe7XCK9VDjezbZiLhs7KY4BjTWh53uc5/3KLAm
         2qYjMlukYdDmTOcirSN60KE7UTjH878+vJiUM3BqPpjm+pijbiMIJq8Og7oLH6XfkGR+
         ba/A0T4YmiPEYlQQ85hTSgRp2omRfKNz36V9h3Nu3AL4bmXIAmPGEy5UQAa7vhKgyIrV
         oG/cGNqwQvaotMM2cdGudPE67AnP7Npkgtr1zEj1KrT1dwWu2hdnznS7ne13ei8zq6iS
         HWDe0wqHAcUNZuVnltnl2qH9+D/46Od8arXpTknk60NsDmh8kvy+40IE/wgTcQbxuGSm
         h6bA==
X-Forwarded-Encrypted: i=1; AL+hErHBoektad13SzuaxpMW5ltbPUyIArscYv+wNh8hi9Iai1kta+nfzI/XgjiijbjTzUrMzYQ6IKR6D0ERUw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGAHbfoMtBaOjg71b7lerSUjh3e1zy5ALDGNJwVF/TD57EdIfv4
	l1Mhp5gIIKt21XXC0BxbSiiwjjWc4jiGDyQngb4Ggp3UeMhLTqssTciG4JjNRTuh/dWFBnsNfaI
	yvkVo4TrJQeZA5g8P9HfVLDbLEoeYAbeNYpb4EqFbzQ==
X-Gm-Gg: AZFdTZepCnNeCiNWyQudTQaov4HocsYzTNeHtsD3Gdagjob5zOx2fB09Xie1M2XGYoJ
	qGJEEXV1WSxJigkN+XM2EZnYY9bPJD+hLAUPLd/UMZkT+f+cNVpGbTjt4EiJsc7NNGCCfus65cZ
	UEfEScF4BV9sacAArknPa38bkLOArCL01ytSgHRpspcvd4x0eN8yGp1SOwtLOSLuIvcmrRHnBlS
	B+TwArA6Sdhyg91EzMpyhyyVqoYtaijngJhOIi5EKlxtcGS23n9pjaWX0FRyqp/q1mcEhY3zpkn
	c7qXkXR1rXANzMebs6HmEYvapJ0Uc0QmTwfga1HYZ5tW9N1yiIrR9SVMdBSIKGenWSbmXhSiS2K
	EQ58F4tZdYRsOSNj5xYH5zqVMYcfruoTCi8d+d6XBgIhbshNjdT1OCG3SXNcogtSGnqYc9ez0xX
	oIaZme/UKaPYeoL7AYwRsGyi0DSs1xYpf+2vIl5ULyc7+0AehAB11uoDCJ
X-Received: by 2002:a05:6000:112:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4e04a07f9d1mr3543544f8f.36.1796817819147; Wed, 09 Dec 2026
 04:03:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:23 +0530
X-Gm-Features: Aa3M54pYACqgr4Q0aqZbWTnTvLCmz2_0oVW4lYPqd6qtv7J5Vp-Hun36hjJZTXk
Message-ID: <CAAhSdy1g+BF4Dt57RR5kPd6CTwJD1p9QCC1eVQ+xEcnGGyPgXg@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] cpuidle/riscv, cpu/hotplug: Update name &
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
X-CRM114-CacheID: sfid-20261209_040342_970759_24F1F168 
X-CRM114-Status: GOOD (  20.48  )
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

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCAyOjAx4oCvUE0gU3JpdmF0c2EgUy4gQmhhdCAoTWljcm9z
b2Z0KQo8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4gd3JvdGU6Cj4KPiBUaGUgUklTQy1WIFNCSSBp
ZGxlIGRyaXZlciByZWdpc3RlcnMgaXRzIGhvdHBsdWcgY2FsbGJhY2tzIGF0Cj4gQ1BVSFBfQVBf
Q1BVX1BNX1NUQVJUSU5HLCBidXQgaXRzIHN0YXRlIG5hbWUgZW5kcyBpbiAnOm9ubGluZScuIFRo
aXMgaXMKPiBtaXNsZWFkaW5nIGJlY2F1c2UgdGhpcyBzdGF0ZSBiZWxvbmdzIHRvIHRoZSBTVEFS
VElORyBzZWN0aW9uLCB3aG9zZQo+IGNhbGxiYWNrcyBydW4gd2l0aCBpbnRlcnJ1cHRzIGRpc2Fi
bGVkLCBhbmQgbm90IHRvIHRoZSBPTkxJTkUgc2VjdGlvbi4KPgo+IENoYW5nZSB0aGUgc3VmZml4
IHRvICc6c3RhcnRpbmcnLCBmb2xsb3dpbmcgdGhlIG5hbWluZyBjb252ZW50aW9uCj4gZG9jdW1l
bnRlZCBpbiBEb2N1bWVudGF0aW9uL2NvcmUtYXBpL2NwdV9ob3RwbHVnLnJzdC4KPgo+IEFsc28s
IHJlbmFtZSB0aGUgcmVnaXN0ZXJlZCBDUFUgaG90cGx1ZyBzdGFydHVwIGFuZCB0ZWFyZG93biBj
YWxsYmFja3MKPiB0byBtYXRjaCB0aGUgc3RhdGVzIHRoYXQgdGhleSBhcmUgYXNzb2NpYXRlZCB3
aXRoLgo+Cj4gTm8gZnVuY3Rpb25hbCBjaGFuZ2UgaW50ZW5kZWQsIGV4Y2VwdCBmb3IgdGhlIHVw
ZGF0ZSB0byB0aGUgbmFtZSBzdHJpbmcsCj4gd2hpY2ggZ2V0cyByZWZsZWN0ZWQgaW4gc3lzZnMg
b3V0cHV0IGFuZCBpbnN0cnVtZW50YXRpb24uCj4KPiBSZXZpZXdlZC1ieTogUHJhc2FubmEgS3Vt
YXIgVCBTIE0gPHB0c21AbGludXgubWljcm9zb2Z0LmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBTcml2
YXRzYSBTLiBCaGF0IChNaWNyb3NvZnQpIDxzcml2YXRzYUBjc2FpbC5taXQuZWR1PgoKTEdUTS4K
ClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKUmVnYXJkcywK
QW51cAoKPiAtLS0KPiAgZHJpdmVycy9jcHVpZGxlL2NwdWlkbGUtcmlzY3Ytc2JpLmMgfCAxMCAr
KysrKy0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25z
KC0pCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9jcHVpZGxlL2NwdWlkbGUtcmlzY3Ytc2JpLmMg
Yi9kcml2ZXJzL2NwdWlkbGUvY3B1aWRsZS1yaXNjdi1zYmkuYwo+IGluZGV4IGVhY2ZmZDRjMDJm
ZS4uOTRlOWM1NGViZGQ2IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY3B1aWRsZS9jcHVpZGxlLXJp
c2N2LXNiaS5jCj4gKysrIGIvZHJpdmVycy9jcHVpZGxlL2NwdWlkbGUtcmlzY3Ytc2JpLmMKPiBA
QCAtMTQ0LDcgKzE0NCw3IEBAIHN0YXRpYyBpbnQgc2JpX2VudGVyX3MyaWRsZV9kb21haW5faWRs
ZV9zdGF0ZShzdHJ1Y3QgY3B1aWRsZV9kZXZpY2UgKmRldiwKPiAgICAgICAgIHJldHVybiBfX3Ni
aV9lbnRlcl9kb21haW5faWRsZV9zdGF0ZShkZXYsIGRydiwgaWR4LCB0cnVlKTsKPiAgfQo+Cj4g
LXN0YXRpYyBpbnQgc2JpX2NwdWlkbGVfY3B1aHBfdXAodW5zaWduZWQgaW50IGNwdSkKPiArc3Rh
dGljIGludCBzYmlfY3B1aWRsZV9jcHVfc3RhcnRpbmcodW5zaWduZWQgaW50IGNwdSkKPiAgewo+
ICAgICAgICAgc3RydWN0IGRldmljZSAqcGRfZGV2ID0gX190aGlzX2NwdV9yZWFkKHNiaV9jcHVp
ZGxlX2RhdGEuZGV2KTsKPgo+IEBAIC0xNTQsNyArMTU0LDcgQEAgc3RhdGljIGludCBzYmlfY3B1
aWRsZV9jcHVocF91cCh1bnNpZ25lZCBpbnQgY3B1KQo+ICAgICAgICAgcmV0dXJuIDA7Cj4gIH0K
Pgo+IC1zdGF0aWMgaW50IHNiaV9jcHVpZGxlX2NwdWhwX2Rvd24odW5zaWduZWQgaW50IGNwdSkK
PiArc3RhdGljIGludCBzYmlfY3B1aWRsZV9jcHVfZHlpbmcodW5zaWduZWQgaW50IGNwdSkKPiAg
ewo+ICAgICAgICAgc3RydWN0IGRldmljZSAqcGRfZGV2ID0gX190aGlzX2NwdV9yZWFkKHNiaV9j
cHVpZGxlX2RhdGEuZGV2KTsKPgo+IEBAIC0xNzUsOSArMTc1LDkgQEAgc3RhdGljIHZvaWQgc2Jp
X2lkbGVfaW5pdF9jcHVocCh2b2lkKQo+ICAgICAgICAgICAgICAgICByZXR1cm47Cj4KPiAgICAg
ICAgIGVyciA9IGNwdWhwX3NldHVwX3N0YXRlX25vY2FsbHMoQ1BVSFBfQVBfQ1BVX1BNX1NUQVJU
SU5HLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAiY3B1aWRsZS9z
Ymk6b25saW5lIiwKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2Jp
X2NwdWlkbGVfY3B1aHBfdXAsCj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHNiaV9jcHVpZGxlX2NwdWhwX2Rvd24pOwo+ICsgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAiY3B1aWRsZS9zYmk6c3RhcnRpbmciLAo+ICsgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBzYmlfY3B1aWRsZV9jcHVfc3RhcnRpbmcsCj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNiaV9jcHVpZGxlX2NwdV9keWluZyk7
Cj4gICAgICAgICBpZiAoZXJyKQo+ICAgICAgICAgICAgICAgICBwcl93YXJuKCJGYWlsZWQgJWQg
d2hpbGUgc2V0dXAgY3B1aHAgc3RhdGVcbiIsIGVycik7Cj4gIH0KPgo+IC0tCj4gMi40My4wCj4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJp
c2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
