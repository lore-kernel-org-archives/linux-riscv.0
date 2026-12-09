Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B405606A330
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 12:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lt3I14mc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=cdqXNBoq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AiQsTR58BplbWFMTJ9KP8AmzPYbG88hX+rdkCuCGTF0=; b=lt3I14mcfFX9M6oQWnXKoRtIEt
	826QNUp78UCvkJTiCknoUKZZu09ZPBPf8mmVJ4vpEH17pPCefWK4E2/4vuu1WqsE9XuavW/3rcdNS
	XBiw9/exFlz8ZCbn2ZK/fS9RUBl3b0x4dQ468JGpyx1yTDFkdonOcdfIxMfaAYqnBYyWPVT+Y9QQA
	4YbUS80H7jEbXF3izMdoHZW6oDCKRWqhFD5nxZmRY1B65qxwWkFTp5HhrSskeyaTq/alMQJgJgMQ3
	1LPeV3z2AJPFmzCFuUv2pUQXzaUsnvkSw0HZvnwNUQCVcEBf9t57Y+DoRTZ8k4wtaX1ks2EeubEhF
	2xv41Ndg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGOH-0000000BwAy-3FyU;
	Wed, 09 Dec 2026 12:03:21 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGOF-0000000BwA9-10rS
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 12:03:20 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so952948a12.0
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 04:03:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=NFWQ4+yh5ONUPTDO3bFf5GYHj55KmS2sFe3+pUyOQ5q44DOFwobPE1frybTcUPU1y5
         T20wTQY0DRrUVfgq5EeT/++JWh8tRTkl5HRdTFAg6hWs1oxJwSXZgl02Stp5z4IzI6mJ
         U1iQg4afim+uPFc/Xz30RZB+S/HU+wOq3PdxQnjZnmIRb5HkanLOOLBF1KUQtOYvBdwG
         Askaj1Uafv5+EM+Yrd5W+lfk039y3bVIwUQ79Sw4Lhm0dtFMYUtOOstQBbDyRNEQWJr3
         EzFQ3wmvGzOvsILeVvvWvidOLMZudOCKRwy7iE1ixAKZTrHiOZu4mMPxIS8b4YWLz3t7
         rAXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=qJ+hjhXV4ObPdSY3sxjcc5JkME/4+qwguLbAF8lgBC4=;
        b=Lp6CqkGnsen+9iJ/H4umP8LJL7in0FGgBwzQrRxDzR3gpG/uBy4wh4ylxfcx0sYGcC
         E8An7ZqdR/LG5b4ZjgWqx7ZTjalQc3+mH1tfkofITvEzupjbZkHddBCEGyPbdaZ3xPm+
         h/zwlX/k+dUFy0P/X+4wHwiqizrsf0QRkDe+WWH3A9jj4jbXS5wk8WfOfic3Jv5m0+nN
         c5zWNA2D4EAr34URcxjvBueh8fXnGDeu0JznprAt2YuXkPhGdwpbrD8puXDUO9QJmxQL
         aRCW4AbA32VXDxE9DjvJzviwOpTEr2p45Sa2M5vK0rIBubQ30Rh3llDeWbGsEawJHElL
         GRPg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=cdqXNBoqkvk0TdC9d4sVUD1q+1+qPn46Sw75x1pwfKI9pmm643WCFYyZDKOqVMYhso
         GLSENSB1p9FG+7IGIkibLIffh5/mE17FKmDR7rjfFWumlS8/QsJZDOTOtUV39LT9D5dv
         +IIXC8WXQGHMhUuNmMyr2+0W+kA2ijKUlPW5tBQFKJ5oY8Qkbd1AwdyOOa5TFZ1Ay93O
         lk0BdMvTlvIab7EiMrETe3Iu8fuE1x0hXX3LQ4ULlqYRf/0eaMrVrpg7y0TeW28etMFa
         N66xF/Q6WZR/hwNumio051a8RVyOes7fRGeLS8XVGCDwa4vblLICP4Ecg+ieT1TJh2Hi
         /HTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=rZQ7OuuxNuovv+k7NFdPj1KmtDZq0iON5E5cJYveJ5U+PkHv0fnK2ld5gT6xgEDdPo
         3Ta3A+zyX5mDezhEJ5b8Nhm5SUZfYFeaS52k/6LBpGKEtP3eS9CDHpi0gN5a+H6SOn9r
         xwFsaptFpdMFdVq0zDo6oc0yLzZDla8gmX3QR7j01AwM95DjTZROhXkckvCyrrykKrcH
         UiOuAazD0rUHKrn5COWtrzQzc0e1UoyrPUWwjIKmB1vKlR4CCl32V/oDd1MTlMuJDV0q
         pOr5IkCUFJMvdET2hstH6hJsFMUUqnFHLsZXbrOQpOOwwLy5MXtV8gSxNtTcmIZdgie8
         SzLQ==
X-Forwarded-Encrypted: i=1; AL+hErFlMtILKMhYomt7W7lH8diTSQcrQ0gMQ0QafXf+Eb3YfpPSAqumDO/KShZ+qKgZ3W3ov+CwyKmDdfv7oA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGEafHDu8SBMd4IkulYRC8ilIJQa88em9qHh8BswkYMq+13cZ4w
	sdwYVqa6XUs3MphY0b01a7+QC5aLThMOTNrPI2DYpIkyuS+e/CcH/FVxSoIm6XijSXIXrSOi2dp
	6vm6S/yng3srmovme+h3E7HUxzuKaiyLkdG0+b2BVKw==
X-Gm-Gg: AZFdTZec/5YnVMLySxeTKdLCfP0Q7Au5Af9EBxJjbs0/O3DXc4iFe7+X6d9u5s8PwHf
	P4yHEAskSeH23l/CwvA4WwRK+b1Qv453XPAq7QbDSxNaIi+ACXgFGUfdAL71zo7aHCzFnkIgi5g
	V6SGbiAokgOoM3ozFKA5hutntFmXKJhdUwhAUGDaDx3hsejgOSjGfQ617qQKg+mYrzJ7a4XAFm+
	CcO+6cGmxuufoxKJ9iXn1ebZe0lwr2u7iejpjIK0p7uqX/ahRY0Kh9ADeEe14BVRDeAm8+ryBCE
	4kZ+IJOjj1nNZuhgi1JazDilZ+ntAh5VWqMyvEhPlUsQgrzlbZoaG4NSUGIE8C/0X0p1Wo6hv+G
	7TX0W2wAOO5yLpvyFnvqaJsvWpj05wlbbN1aqbLWSmBpQrb9ohh7LY4d2iF6WrQ1bHc+6WfMI4e
	x6DRRT+t0rLJEtur4zpcH9F19VZ5HG+igu3cc7xCUgbwKe3S4aq5ulu4WpgWIn7Byx23fHzXPAM
	0JlwMw=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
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
X-CRM114-CacheID: sfid-20261209_040319_352602_7D59CBEF 
X-CRM114-Status: GOOD (  20.99  )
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

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCAyOjAw4oCvUE0gU3JpdmF0c2EgUy4gQmhhdCAoTWljcm9z
b2Z0KQo8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4gd3JvdGU6Cj4KPiBUaGUgY3B1aW5mbyBDUFUg
aG90cGx1ZyBjYWxsYmFjayBpcyByZWdpc3RlcmVkIGF0IENQVUhQX0FQX09OTElORV9EWU4sCj4g
YnV0IGl0cyBzdGF0ZSBuYW1lIGlzICJyaXNjdi9jcHVpbmZvOnN0YXJ0aW5nIi4gVGhpcyBpcyBt
aXNsZWFkaW5nCj4gYmVjYXVzZSB0aGUgJ3N0YXJ0aW5nJyBzdWZmaXggZGVub3RlcyB0aGUgZWFy
bGllciwgaW50ZXJydXB0cy1kaXNhYmxlZAo+IFNUQVJUSU5HIHNlY3Rpb24sIGFuZCBub3QgdGhl
IE9OTElORSBzZWN0aW9uLgo+Cj4gUmVuYW1lIGl0IHRvICJyaXNjdi9jcHVpbmZvOm9ubGluZSIs
IGZvbGxvd2luZyB0aGUgbmFtaW5nIGNvbnZlbnRpb24KPiBkb2N1bWVudGVkIGluIERvY3VtZW50
YXRpb24vY29yZS1hcGkvY3B1X2hvdHBsdWcucnN0Lgo+Cj4gQWxzbywgcmVuYW1lIHRoZSByZWdp
c3RlcmVkIENQVSBob3RwbHVnIHN0YXJ0dXAgYW5kIHRlYXJkb3duIGNhbGxiYWNrcwo+IHRvIG1h
dGNoIHRoZSBzdGF0ZXMgdGhhdCB0aGV5IGFyZSBhc3NvY2lhdGVkIHdpdGguCj4KPiBObyBmdW5j
dGlvbmFsIGNoYW5nZSBpbnRlbmRlZCwgZXhjZXB0IGZvciB0aGUgdXBkYXRlIHRvIHRoZSBuYW1l
IHN0cmluZywKPiB3aGljaCBnZXRzIHJlZmxlY3RlZCBpbiBzeXNmcyBvdXRwdXQgYW5kIGluc3Ry
dW1lbnRhdGlvbi4KPgo+IFJldmlld2VkLWJ5OiBQcmFzYW5uYSBLdW1hciBUIFMgTSA8cHRzbUBs
aW51eC5taWNyb3NvZnQuY29tPgo+IFNpZ25lZC1vZmYtYnk6IFNyaXZhdHNhIFMuIEJoYXQgKE1p
Y3Jvc29mdCkgPHNyaXZhdHNhQGNzYWlsLm1pdC5lZHU+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFu
dXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpSZWdhcmRzLApBbnVwCgo+IC0tLQo+ICBh
cmNoL3Jpc2N2L2tlcm5lbC9jcHUuYyB8IDYgKysrLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAzIGlu
c2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9r
ZXJuZWwvY3B1LmMgYi9hcmNoL3Jpc2N2L2tlcm5lbC9jcHUuYwo+IGluZGV4IGFmODRiOTdhZjNh
MS4uMmViNGJkMzQ2ZjMwIDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlzY3Yva2VybmVsL2NwdS5jCj4g
KysrIGIvYXJjaC9yaXNjdi9rZXJuZWwvY3B1LmMKPiBAQCAtMTkyLDcgKzE5Miw3IEBAIHVuc2ln
bmVkIGxvbmcgcmlzY3ZfY2FjaGVkX21pbXBpZCh1bnNpZ25lZCBpbnQgY3B1X2lkKQo+ICB9Cj4g
IEVYUE9SVF9TWU1CT0wocmlzY3ZfY2FjaGVkX21pbXBpZCk7Cj4KPiAtc3RhdGljIGludCByaXNj
dl9jcHVpbmZvX3N0YXJ0aW5nKHVuc2lnbmVkIGludCBjcHUpCj4gK3N0YXRpYyBpbnQgcmlzY3Zf
Y3B1aW5mb19jcHVfb25saW5lKHVuc2lnbmVkIGludCBjcHUpCj4gIHsKPiAgICAgICAgIHN0cnVj
dCByaXNjdl9jcHVpbmZvICpjaSA9IHRoaXNfY3B1X3B0cigmcmlzY3ZfY3B1aW5mbyk7Cj4KPiBA
QCAtMjIxLDggKzIyMSw4IEBAIHN0YXRpYyBpbnQgX19pbml0IHJpc2N2X2NwdWluZm9faW5pdCh2
b2lkKQo+ICB7Cj4gICAgICAgICBpbnQgcmV0Owo+Cj4gLSAgICAgICByZXQgPSBjcHVocF9zZXR1
cF9zdGF0ZShDUFVIUF9BUF9PTkxJTkVfRFlOLCAicmlzY3YvY3B1aW5mbzpzdGFydGluZyIsCj4g
LSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByaXNjdl9jcHVpbmZvX3N0YXJ0aW5nLCBO
VUxMKTsKPiArICAgICAgIHJldCA9IGNwdWhwX3NldHVwX3N0YXRlKENQVUhQX0FQX09OTElORV9E
WU4sICJyaXNjdi9jcHVpbmZvOm9ubGluZSIsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICByaXNjdl9jcHVpbmZvX2NwdV9vbmxpbmUsIE5VTEwpOwo+ICAgICAgICAgaWYgKHJldCA8
IDApIHsKPiAgICAgICAgICAgICAgICAgcHJfZXJyKCJjcHVpbmZvOiBmYWlsZWQgdG8gcmVnaXN0
ZXIgaG90cGx1ZyBjYWxsYmFja3MuXG4iKTsKPiAgICAgICAgICAgICAgICAgcmV0dXJuIHJldDsK
Pgo+IC0tCj4gMi40My4wCj4KPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1yaXNjdgo=
