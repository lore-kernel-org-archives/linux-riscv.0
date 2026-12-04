Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2806A606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 12:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dh++uaCC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8AEYKzj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XTt9SfoVBkj2bDZ0XYvU8svmmrBSZRAFnpeJAir0PR4=; b=Dh++uaCC+1pFN3ayWFXWut3tEL
	1omHgYeyujtp+vGHoQ8HAI4t6nAn97H+aPAR7GCWyrQxY7zNh2NT0ZvNdXAkyeHDU1qKOcG/uGGxP
	fVHy2+GCrIUdqCv7vYGscQERsOx+NhVUzZ93tPVCPGpENsHWV9cvzmefkPnDSAmF/K6KSGP3zIixm
	nw8Tust2c1ZTa3gSYEXzP56UsDSDQTX6zKUOj3ATrR+y9wkD+zez5PE1JAunUQeLQmxQnzpOnZOSp
	NtWRpODRNMQhiWqDL/JCTdFy13W45CKoN6OP8po/mR24OAWpwCASRX3e1GHRgRmlxdJ1lpZYojhOZ
	WxwNYRcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSbN-00000000Jbt-08r0;
	Fri, 04 Dec 2026 12:41:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSb6-00000000JZW-3NcT
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 12:41:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F00B462B9
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 12:41:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 731511F00A12
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 12:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388068;
	bh=5MfehjmdMvEVtctrRL/CR5+rel/vJQxQpe/RfvLLAJM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=a8AEYKzjA6l2UQS6IF4O1qQsI7pt8tfTmZrfOhI2cgtYlWnPJRJb5GjkTbgL5cZPE
	 vHmB9+pURkJG7WcqvxYNjX9c7JP8VFS8VQM+wMEYjbPJ4cQRBZj+ARJgCdknL3sZNC
	 tnqYXAWkx+nA4eIIsJFAaX7VYzNbNCynnCx35tjLx8GG2EjPj9AoKazSaUh0rxNtLH
	 fRLy4xcu9OSBssDMaZUHpzpU4Cl03dMvGOdvQeVOKHpHiEYLOeyyaOFRmbxI/UPcd3
	 X3cChoyt1cDMg6AO39C+fzw/5T0Qi9DigtSEq20mOkSR7Db8et1lDJzsSeGW3mW2ed
	 uMxvp3qPIF6GA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c126f80426so821354e87.1
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 04:41:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE6g2oeKOKSbMV4ky/u0Av+nxueEFIQe8Pb5gHKS1rxIfeEh0V/gB+shVnuhng2xY1dspVYp5Tl1WU7Gg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+mp4rdqX7OE67h2oe5GmoVB2u1wNAOuVljK6xnxrLOF2NOOI+K
	eClYm3YX7EeYNrsrlJKRXQ3xRm7w4ccFqWdz7IkPDU/IhQGu9g4Shpyq2wA4rTxK4tUZ0t+eGQm
	fbYmchPJ61i/5Lcc0DHa8lBCu0JScJqY=
X-Received: by 2002:a05:6512:3d0d:b0:5c0:3996:4cef with SMTP id
 2adb3069b0e04-5c38615b2c6mr481253e87.19.1796388066847; Fri, 04 Dec 2026
 04:41:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu> <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 13:40:54 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
X-Gm-Features: Aa3M54pgWOtQQ21c-GgqHLx8BNK6iSc_JwycCWEEaT_jh45R3qjBln2cKvpTcAg
Message-ID: <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
Subject: Re: [PATCH 10/14] powercap/dtpm_cpu, hotplug: Update name & callback
 to match the hotplug state
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, 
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
	Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Etienne Carriere <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCA4OjIw4oCvUE0gU3JpdmF0c2EgUy4gQmhhdCAoTWljcm9z
b2Z0KQo8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4gd3JvdGU6Cj4KPiBUaGUgcG93ZXJjYXAgZHRw
bV9jcHUgZHJpdmVyIHJlZ2lzdGVycyBhIENQVSBob3RwbHVnIHRlYXJkb3duIGNhbGxiYWNrCj4g
YXQgQ1BVSFBfQVBfRFRQTV9DUFVfREVBRCwgYnV0IG5hbWVzIHRoZSBzdGF0ZSAiZHRwbV9jcHU6
b2ZmbGluZSIuIFRoaXMKPiBpcyBtaXNsZWFkaW5nIGJlY2F1c2UgdGhlICdvZmZsaW5lJyBzdWZm
aXggZGVub3RlcyB0aGUgKHRlYXJkb3duLW9ubHkKPiBzdGF0ZSB3aXRoaW4gdGhlKSBPTkxJTkUg
c2VjdGlvbiwgYW5kIG5vdCB0aGUgUFJFUEFSRSBzZWN0aW9uIHdoZXJlIHRoaXMKPiBjYWxsYmFj
ayBhY3R1YWxseSBydW5zLgo+Cj4gUmVuYW1lIGl0IHRvICJkdHBtX2NwdTpkZWFkIiwgZm9sbG93
aW5nIHRoZSBuYW1pbmcgY29udmVudGlvbiBkb2N1bWVudGVkCj4gaW4gRG9jdW1lbnRhdGlvbi9j
b3JlLWFwaS9jcHVfaG90cGx1Zy5yc3QuCj4KPiBBbHNvLCByZW5hbWUgdGhlIHJlZ2lzdGVyZWQg
Q1BVIGhvdHBsdWcgdGVhcmRvd24gY2FsbGJhY2sgdG8gbWF0Y2ggdGhlCj4gc3RhdGUgdGhhdCBp
dCBpcyBhc3NvY2lhdGVkIHdpdGguCj4KPiBObyBmdW5jdGlvbmFsIGNoYW5nZSBpbnRlbmRlZCwK
ClNvIEZpeGVzOiBpcyBub3QgYXBwbGljYWJsZSBBRkFJQ1MuCgo+IGV4Y2VwdCBmb3IgdGhlIHVw
ZGF0ZSB0byB0aGUgbmFtZSBzdHJpbmcsCj4gd2hpY2ggZ2V0cyByZWZsZWN0ZWQgaW4gc3lzZnMg
b3V0cHV0IGFuZCBpbnN0cnVtZW50YXRpb24uCj4KPiBGaXhlczogNDU3MGRkZGE0MzM4ICgicG93
ZXJjYXAvZHJpdmVycy9kdHBtOiBFbmNhcHN1bGF0ZSBldmVuIG1vcmUgdGhlIGNvZGUiKQo+IFNp
Z25lZC1vZmYtYnk6IFNyaXZhdHNhIFMuIEJoYXQgKE1pY3Jvc29mdCkgPHNyaXZhdHNhQGNzYWls
Lm1pdC5lZHU+Cj4gLS0tCj4gIGRyaXZlcnMvcG93ZXJjYXAvZHRwbV9jcHUuYyB8IDYgKysrLS0t
Cj4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4KPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9wb3dlcmNhcC9kdHBtX2NwdS5jIGIvZHJpdmVycy9wb3dlcmNh
cC9kdHBtX2NwdS5jCj4gaW5kZXggMjEzNTVkYjY0MTlkLi4zOWRkMDdiZjAzODAgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9wb3dlcmNhcC9kdHBtX2NwdS5jCj4gKysrIGIvZHJpdmVycy9wb3dlcmNh
cC9kdHBtX2NwdS5jCj4gQEAgLTE2Nyw3ICsxNjcsNyBAQCBzdGF0aWMgc3RydWN0IGR0cG1fb3Bz
IGR0cG1fb3BzID0gewo+ICAgICAgICAgLnJlbGVhc2UgICAgICAgICA9IHBkX3JlbGVhc2UsCj4g
IH07Cj4KPiAtc3RhdGljIGludCBjcHVocF9kdHBtX2NwdV9vZmZsaW5lKHVuc2lnbmVkIGludCBj
cHUpCj4gK3N0YXRpYyBpbnQgY3B1aHBfZHRwbV9jcHVfZGVhZCh1bnNpZ25lZCBpbnQgY3B1KQo+
ICB7Cj4gICAgICAgICBzdHJ1Y3QgZHRwbV9jcHUgKmR0cG1fY3B1Owo+Cj4gQEAgLTI5Miw4ICsy
OTIsOCBAQCBzdGF0aWMgaW50IGR0cG1fY3B1X2luaXQodm9pZCkKPiAgICAgICAgICAqIGNhbGxi
YWNrcyBhdCBkaWZmZXJlbnQgbW9tZW50cyB3aGVuIHRoZSBDUFUgb25saW5lIG1hc2sgaXMKPiAg
ICAgICAgICAqIGNvbnNpc3RlbnQgd2l0aCB0aGUgcG93ZXIgbnVtYmVycyB3ZSB3YW50IHRvIHVw
ZGF0ZS4KPiAgICAgICAgICAqLwo+IC0gICAgICAgcmV0ID0gY3B1aHBfc2V0dXBfc3RhdGUoQ1BV
SFBfQVBfRFRQTV9DUFVfREVBRCwgImR0cG1fY3B1Om9mZmxpbmUiLAo+IC0gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgTlVMTCwgY3B1aHBfZHRwbV9jcHVfb2ZmbGluZSk7Cj4gKyAgICAg
ICByZXQgPSBjcHVocF9zZXR1cF9zdGF0ZShDUFVIUF9BUF9EVFBNX0NQVV9ERUFELCAiZHRwbV9j
cHU6ZGVhZCIsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBOVUxMLCBjcHVocF9k
dHBtX2NwdV9kZWFkKTsKPiAgICAgICAgIGlmIChyZXQgPCAwKQo+ICAgICAgICAgICAgICAgICBy
ZXR1cm4gcmV0Owo+Cj4KPiAtLQo+IDIuNDMuMAo+CgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlz
Y3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
