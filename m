Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C01606A680
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 13:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=19DWbRyr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=N2ifUovn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=huhXp9gWq3kRhOujLvLrd7Pmi7k0WWOKEiA3mAu0hZs=; b=19DWbRyr8PfZwhG51nHZXTuda1
	D7s2cLZsIQdbLNQa1cLS8gMe1u3biTQhDRfI1XR+sAP2EjRCw7glHXO9cvFtw4RfRjXT481Jwj+Uw
	rPwKUHfdoNtfxqFbqR3xCqXiJgHaFOCAlcLth8ZHkVqC2teKTk1hgw3VJaMmQ7Bbxy2Z4BTXtlRYX
	fC+HHmfVJQXHMj9hWon3Il2jSwyIM1aNAvPFQJ8dhpcH21vui2uiyBK+5tV5Ap2VEG0FkHomL1RD8
	h3hEMb5ydShCNKp6zFvfo0WNlF35qndXRWjlAT75nQ+zwujTBndceiAEgGAX1S5tcK7F1l1GbhDIw
	OrSG8vLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Ac-00000007gVL-3hbe;
	Mon, 14 Dec 2026 13:32:50 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Aa-00000007gUc-2deW
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 13:32:50 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-8629ef8613aso1275213a34.3
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 05:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255165; cv=none;
        d=google.com; s=arc-20260327;
        b=AW/Nih6G1t1bKrKcpKp3BeU4cw2RbMRvldbaajcK7Rg91NBmk9nKqiSfrtHjkzvzPI
         fjj62H97hpWjUDjgJybWQa37jOPAooBtRo5AbvmcZpAwDX87P259/r0SHfFCJOtpbVwZ
         VQIaADruOTOaxBLv9kqTikSPqpdOzLGSczTGov4Oja3XWiyMTKZQSUHAOA7LMMzs0tbb
         e/IfLZfcdNh9T6C/RyBvQhWYXrD/DfLTl+/aiI9jPhNcgJMs+t/1J09G91Qjkses0iEx
         OOpfqnGT2daRphV0Y1ytNTMsVD2pjdp1kyXFtkNqpS1GN5jSCmmr8txk8nIcykwf44H4
         AXkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        fh=DsnO+EiypUfLaq0ArS4WKxFqoNS4FMrY+Gy63bcHSTY=;
        b=Rorf2jD9f3IfOvMmigdOwnuBfTyxqDcIs+gXvFrj+2+Zg5D5haMffVgLz9Xe6UAOYK
         J8saAnFQ16ZL8KiYdX4u5Nvba0ep4fVDb8HJ70Do6f03Lc1c95FYHxxA90Ly0pc80jJG
         oQNf9TOku5LtI5FzSYkUi5/8UZG58S39ZbEfUM1d7wwonnEREeD/uHLbumCjsKEl/sUR
         n0UdxZNURxXHfXCQVqqmXxAlXGJQq4z4zzJFXcQfD/0K4fqnezn5i9vDAQR2GOdlvuss
         5ougNoQYDhRn0M/ZE1bM+AbPEKuqsXmmkAZVwX2+0O6N2OfLZpS2gBwIulrVw/e8uNjd
         qF2A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797255165; x=1797859965; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=N2ifUovn6+3N8e8Q48v/QZFAdXt0JjTmG7eweMod/Ip99aFgRDq+N+V/ZYUpskpBo/
         b/Shd42UQGS60bw56JKF+156sUrKe6RmEzyt6WcmQNfFGwzv1U5O47FFun7zqgGwG2Dz
         +sX1tKFqRP6o1hF89IUKE4g6hKWrGMTmAtvulQ7aCYFhNH72OrYGIOHShHDDaj0WBTEt
         mAQ43hYiJ8uhEM7G/o2O8oujo9CyUsvvtY4GzyMZFqCmkzB7I4lorJws6aRbXlUUQjaR
         of7M8cDxBV7f88Co7Y+EkCdDiixsVmgSz3WzM1NdVlk18t+kdHwVpZB62Qf6O9cU9CS3
         8Hag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255165; x=1797859965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=f5cmPgE4YjBBDHhsfXgQ9kvboLpqGw9vQaw9zp4CB7YB7rB6yrG9HxmWgrr2hD2v+H
         IKBuSkosi62bWCpdq4NxTJV0vx1p6OKicuxERHEJnRl+vGXrcnDChQl9kolQu+EmYE+T
         9zMAv+BV989a901K7RNlem+JgC3DIewRrAwY+omPrrsdGDfHgrYdarJ0+1HSPB2kRuLp
         BVnT9nZJ5OMnN9ASbwjbY0TsgUzUPzBK3bXc8EXp89ji8XMbSRR3xUg/uMcIu1WmVETA
         Gsb/8kcQ4j2ahXi/qZPk8bo+gfhe8tGnBnpBcWW/hWIpZRb1caapp/W5x2TVpLyY0BWa
         G16Q==
X-Forwarded-Encrypted: i=1; AL+hErGvoj9XT2P98xpzPPZj1K2MwQ0k36z9HW0c9DPI5Iv0GfXXiG6sM2Z57PuFSYeSx7oUrJrjrWagjbjs2g==@lists.infradead.org
X-Gm-Message-State: APuU4Z99VZ7joZlnlhzbNNwlhIi6fOB57rEpoLh7pED4DINWnK7AMTjN
	v3V9R7YddX9lextPK8N3U6dXdQ8Hb484fSin+TkSLI7dyXJYdX9VbQQdzTCViMe8jO1/EWpnnqU
	ROIivBkMejyHXdRH6V79OK6fkhWG9wsEozaAIL6t/Og==
X-Gm-Gg: AZFdTZdH22IImENQEaM8oErkzCIvzO8y1+ALHWCoSCG/btmIc7X3gCccUJo/Vqms311
	J+I4cJbq2rFJmZM41M3FptQFua9cmAkJuk3jAu4u2TI7kSi10LnbKjlGVIJJdhQ1j1B3vlPG2Cy
	2AdC+zqslCbDXqXE7JFbRdyKUVVR0rKXpOoD3JEzkMRIgeV8ZJpbZBJOlObXEr5zCA1dTx8WnLn
	k66lxh/9tmcwJ17NIyACHh7OfpbBpN5Nglus2U9I8RCbCZr4+TDY7ojka25ii+83F8YMKgtYCCB
	+zEYertRimIn9zcJK3hIzqiFk35j1eJ5W25SgQfVYbJuikfCwrHrSoG7oIyLbGhOq6EHsE5KU7W
	Nlzu1yAy0IpbVsHGjak+AzeSWETBkuFE5AnQEahozWvkuzbUBt7857pr3AnPY
X-Received: by 2002:a05:6830:4120:b0:864:49c0:eaab with SMTP id
 46e09a7af769-8646f5983c0mr7759950a34.4.1797255164578; Mon, 14 Dec 2026
 05:32:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev> <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
 <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
In-Reply-To: <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 14 Dec 2026 21:32:33 +0800
X-Gm-Features: Aa3M54qRtLYA--2w0y-EBC9oXKoU8tEGHCXNGTWCLI8krHQRPmmu6B_ZPdPFoA0
Message-ID: <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: Atish Patra <atish.patra@linux.dev>
Cc: Paul Walmsley <pjw@kernel.org>, patchwork-bot+linux-riscv@kernel.org, 
	linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org, 
	anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_053248_665346_27AF9A08 
X-CRM114-Status: GOOD (  20.73  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQXRpc2gsCgpPbiBNb24sIERlYyAxNCwgMjAyNiBhdCA1OjI04oCvUE0gQXRpc2ggUGF0cmEg
PGF0aXNoLnBhdHJhQGxpbnV4LmRldj4gd3JvdGU6Cj4KPgo+IE9uIDEyLzExLzI2IDc6NDAgUE0s
IFBhdWwgV2FsbXNsZXkgd3JvdGU6Cj4gPiBIaSBBdGlzaCwKPiA+Cj4gPiBPbiBGcmksIDExIERl
YyAyMDI2LCBBdGlzaCBQYXRyYSB3cm90ZToKPiA+Cj4gPj4gSGkgUGF1bCwKPiA+PiBJIGhhdmUg
c2VudCBhIHYxMCBiYXNlZCBvbiByaXNjdi9mb3ItbmV4dCB0aGF0IHlvdSBjYW4gYXBwbHkgZGly
ZWN0bHkgYWZ0ZXIKPiA+PiBkcm9wcGluZyB0aGUgZXhpc3RpbmcgcGF0Y2hlcy4KPiA+PiBJZiBp
dCBpcyB0b28gbXVjaCBoYXNzbGUsIHBsZWFzZSBsZXQgbWUga25vdy4gSSBjYW4gc2VuZCB0aGUg
Zml4IGNvbW1pdHMgZm9yCj4gPj4gYXBwcm9wcmlhdGUgb3JpZ2luYWwgY29tbWl0cyB0aGF0Cj4g
Pj4geW91IGNhbiBzcXVhc2ggYXMgd2VsbC4gUGxlYXNlIGxldCBtZSBrbm93IHdoYXRldmVyIHlv
dSBwcmVmZXIuCj4gPj4KPiA+PiBUaGFua3MgZm9yIHJlYmFzZSBhbmQgcXVldWluZyB0aGUgcGF0
Y2hlcyEKPiA+IFRoYW5rIHlvdSBmb3IgdXBkYXRpbmcgdGhlIHNlcmllcyBzbyBxdWlja2x5LiAg
SSB3ZW50IGFoZWFkIGFuZCByZXBsYWNlZAo+ID4gdGhlIHJlYmFzZWQgdjkgd2l0aCB5b3VyIHYx
MCBpbiByaXNjdi9mb3ItbmV4dC4KPiA+Cj4gVGhhbmtzLiBTYXNoaWtvIGZvdW5kIGNvdXBsZSBv
ZiBtaW5vciByZWdyZXNzaW9uIGFnYWluc3QgbWFpbmxpbmUgdGhpcyB0aW1lCj4gZHVlIHRvIHBy
ZXZpb3VzIHJlYmFzZSBlcnJvcnMuIEkgd2lsbCBzZW5kIGEgc2VwYXJhdGUgZml4IGZvciB0aGF0
LiBJZgo+IHlvdSBjYW4gc3F1YXNoCj4gaXQsIHRoYXQgd291bGQgYmUgZ3JlYXQuCj4KPiBUaGUg
b3RoZXIgc2FzaGlrbyByZXZpZXcgY29tbWVudC9wcm9wb3NlZCBmaXhlcyBhcmUgbmV3IGNvcm5l
ciBjYXNlIGJ1Z3MKPiB0aGF0IEkgd2lsbAo+IHNlbmQgYSBzZXBhcmF0ZSBzZXJpZXMgdGhhdCBj
YW4gYmUgbWVyZ2VkIGxhdGVyLgo+CgpUaGFua3MgZm9yIHRoZSB1cGRhdGUgYW5kIGZvciB3b3Jr
aW5nIG9uIHRoZSBmaXhlcy4KClNhc2hpa28gcmV2aWV3OgpodHRwczovL3Nhc2hpa28uZGV2LyMv
cGF0Y2hzZXQvMjAyNjEyMTEtY291bnRlcl9kZWxlZ2F0aW9uLXYxMC0wLWYxY2YzZWJhODNhYiU0
MG1ldGEuY29tCgpTb21lIG9mIHRoZXNlIGFyZSByZWFsIGZ1bmN0aW9uYWwgaXNzdWVzLCBpbmNs
dWRpbmc6CgotIFBhdGNoZXMgNi8xMCBhbmQgOC8xMDogd2l0aCBwZXJmX3VzZXJfYWNjZXNzPTIs
IGEgY3ljbGVzIGV2ZW50IGNhbiBiZQphc3NpZ25lZCB0byBocG1jb3VudGVyMyBhbmQgYWR2ZXJ0
aXNlZCBhcyByZWFkYWJsZSBmcm9tIHVzZXJzcGFjZSwKYnV0IHJlYWRpbmcgaXQgY2F1c2VzIFNJ
R0lMTC4KCi4uLgoKUGVyc29uYWxseSwgSSdkIHN1Z2dlc3Qgc2VuZGluZyBhIHYxMSBpbmNvcnBv
cmF0aW5nIHRoZSBmdW5jdGlvbmFsCmZpeGVzIGFsb25nIHdpdGggdGhlIHJlYmFzZSBjb3JyZWN0
aW9ucywgc28gdGhlIGNvbXBsZXRlIHNlcmllcyBjYW4KYmUgcmV2aWV3ZWQgYW5kIHRlc3RlZCB0
b2dldGhlciBiZWZvcmUgaXQgaXMgc2VudCB1cHN0cmVhbS4KClRoYW5rcywKWXVuaHVpCgoKPgo+
ID4gLSBQYXVsCj4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
