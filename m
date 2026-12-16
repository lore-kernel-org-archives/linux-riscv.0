Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC35606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 09:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pObWebmo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=imLn5r+9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	References:In-Reply-To:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7aeG/kAMGNv/h15lF5H1wj1bkPabCW50M0EbVk/WwL0=; b=pObWebmoX9jZNAw/MPx7QOooKe
	PYA3HDiRTH2BJP7IxPoM3TcBB6nWc2SF4JZnctqDS05KVTnLupG4QOFEvQRSdcSBHwgKqkzvLTLEf
	n7J9OTe1AYZtuTrIH/nOT9pV/FHUqimV4m1Mp67XcsVcpGJEbPfzQVA1lyMbbr9W4ImnOhPH8Q/6W
	LJPMxz60tu3+wmjQS0Hx8PM3gqCslFpQXrII/h2mRkd44bRKk8UZtR5+1FAfHJKWAOhIy8n7vJ5r7
	DnS1y5urH1ji3+A1O3RvaYAwu6M7qcIIMHbvlHRZ/nlKLF8+c3f27I4/5rKbd0wm65BbPLwY6CIH1
	x+V0qybQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdleL-0000000DCXf-2GzL;
	Wed, 16 Dec 2026 09:50:17 +0000
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdleJ-0000000DCVY-0eQN
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 09:50:16 +0000
Received: by mail-yw1-x112b.google.com with SMTP id 00721157ae682-8b7c85ac7f6so1215797b3.2
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 01:50:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414611; cv=none;
        d=google.com; s=arc-20260327;
        b=PMsfom8xLyVNS84N5lThVkH/nqsdBBVCrLW0VfFahJlVANgV7asRCwohzL2cSJFJOk
         EZgF0qAzodcRuBUNYHWqbHckgM/qfN8afySAkSZKSaUf/MklpumMqHoQbDkfaSHdpn3m
         IetCJiGxxWYLwfdvsUZpV7avWJPYvSbPpVMODRw9n+15AI8B1aTd+cx2VLOldy+JeKil
         DHm2+RF8Coofi2MKxWDOnm64CoXGJM5vYqrcdjapE7SW1ygcvI23a/jBzaEPaXW8AJoB
         ohvN2ceeaiw5zRwofiLP/Ox1Ehyc/MRjgu0itYB8HEuHyKYUtnLsrG+xcT1qWl6CegFb
         UHCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :from:references:in-reply-to:mime-version:dkim-signature;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        fh=8BQ+vzqPlHM5LNVT5qoFzF41C9Sh42DQlIIne0SlZMQ=;
        b=BLrrqGP3kFQvvsQm2t7FzkaNVNv2dJ4Pe+E/MJldY/uXgqxGk5wGl9d8l0M5p8VxPR
         fHhaniLsDjZ9oEHYyuOtahM5w1OdMI+yEKn5kb70PGfTrRgcLpj82KBHZ7rbSOZLGznP
         WhJX/ZxBIVJoEtBFnhQg1t8tkDW5mbnMcF1/gYfjaBPjYmuekph98mlCryD0uE4/SfGV
         VnsfmoJTS5gRvp2lDlHYrb9JjqoL955px7WRuZ7yJea7Kj9RVEJSVoR7pLomNt8T9zVi
         2LbkrrIfTAULqIsL49iHrIF3QMjY1WVIqeG6gvonIwCJplHXRTBwXoDaETCEmV8p7Awu
         oBSw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797414611; x=1798019411; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=imLn5r+9CYcCLtL9AqwlyMQP+7jaiONp7TyBmACW+4GX85mgPtjPaXbGx8qoD1T64J
         j/k0UxbyY/4MT82PnjsA13SWxVZIeouFd6mYRXK7XfViDYP6M5r9iHpiCDMQrGOQxRcT
         ixYL/SHfCl+wg/4H0gpald1QsfyKUAv06PYA2nJ1JpJFfS46/a1cvtiSEUSr/xuHgMTk
         XPVkW3CEixqKz0dFWEA5NGNJFZa8QFsrehzOQUhgyXeclCSpjp3yK9q+9Aym7zlGq2WN
         tLfvjvY6DrWGNou5v78D/hdUyZYuPKePZAni+YWCMEr+yWCyeLB0/ftOf0Cn9pgz+tTt
         jJZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414611; x=1798019411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=yIGhzHBiscHje15YtixRC/qiuXpcd14AD4nLwGbWceax+CZFsrlVrVbhnU9FqaLxMo
         B6OqQyCEvS5ZJIIG/O4495fBhYFZkJ4uepBZcoFOKqtYFobsjoAt7vCppkg6f2MWHN/I
         cFn5Lvk4oB6C3voH5QPeu49/g8BV2S79llGHQY5CNscni60yAKYG32/3y5kCAQBFdukH
         2H3O1rARQpk5MLdsEDI5kGZMKwwdYOujFjf5MIkXYVgQBLVN7XKAfM4IgqWDX408oiHi
         hGt3372G7XfMYg2l6+n9gNwVDAP75kDKXe8nqU7PxO4wa9KaNFq9DKTrKS5ctQD3WLj/
         diog==
X-Forwarded-Encrypted: i=1; AL+hErHH5iK6nlG3pD+CQ+DSC1xKFgDJUtYIeqKnn71Jv17n4hJnAJpy+Zl62nYmxCq7/WU1evQ+IidCmYNKvg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHJNrhTK1Kti1PtmSBaoVJybCZecmz0lESvTKa3FuGo18klbmuE
	r3wWjIatlnTeLacbgu93rTwAAmRyERI/dG9ChLHjsLQpN97Cqj+x12eq2nYfTSwdWczmtQZv27r
	1hdeOswjuxLv9NrMwyNWj2go5JV/AO4Xr/s7l67ytZQ==
X-Gm-Gg: AZFdTZcUWYn5zL/fVd7bljR8jgZrFbcDLdxRMQQsXxz6QLyDVFQbTJ7eFPEaP9TwNSn
	LuS7HXDzXv5hmqW8JP7tkkgsjC81DAn5Gn//cuaNsQK2fHfQ9NeSxaDtSkCWEkUZ1lzEGGAM/7E
	/+OxkZdQhe7OPHAZO9YOjv0ZIaa2GbMMtxaeQg0RcTWGitxVpjBvELqdMSv5F5ekaAYMWwmjESM
	rothlfuF+8MdgKTuiZycmSCuSGJqmNdxBc6Uf2Vv+C45itW2RKxd3wrvD1aoblV6goAdOhTpLCz
	zRBdtlbvaB+WgvgTEwhwurhqarE/VgFcB1mI9ih2KWIu1hkSy0yO1JjXORwloyNjmNWDd7TY8pQ
	Ta9u+NIk2MmbyLThLnMfGgmiN3DDy06bpYqqKadEC+SrkwjgyE27or5WJw9Cx
X-Received: by 2002:a05:690c:a213:10b0:8b4:ccfc:e38b with SMTP id
 00721157ae682-8b7bb0fc5b1mr5770027b3.24.1797414610871; Wed, 16 Dec 2026
 01:50:10 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 01:50:08 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
In-Reply-To: <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-14-zhangzhanpeng.jasper@bytedance.com> <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Date: Wed, 16 Dec 2026 01:50:08 -0800
X-Gm-Features: Aa3M54o_dyr64SMpUSK84_YJdOqQJZ4_4mlvZnputBR6KtGNhYmXyWUtC8w64Gc
Message-ID: <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Subject: Re: [PATCH v14 02/10] riscv: add support for SBI Supervisor Software
 Events extension
To: Clement Leger <clement.leger@linux.dev>, pjw@kernel.org, 
	himanshu.chauhan@oss.qualcomm.com
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	aou@eecs.berkeley.edu, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	alex@ghiti.fr, irogers@google.com, adrian.hunter@intel.com, 
	palmer@dabbelt.com, james.clark@linaro.org, will@kernel.org, tglx@kernel.org, 
	corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, conor@kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, anup.patel@oss.qualcomm.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015015_208018_0C666C8F 
X-CRM114-Status: GOOD (  11.80  )
X-Spam-Score: 0.2 (/)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2zDqW1lbnQsCgpPbiAxMi8xNi8yNiA0OjUxIFBNLCBDbGVtZW50IExlZ2VyIHdyb3RlOgo+
Cj4KPlsuLi5dCj4KPiBIZXkgWmhhbnBlbmcsCj4KPiBXaGlsZSBkZXZlbG9wbmlnIHRnaGUgS1ZN
IFNTRSBzdXBwb3J0LCBJIGVuY291bnRlcmVkIHNvbWUgY3Jhc2ggd2hlbiBWUy0KPiBtb2RlIGlz
IGludGVycnVwdGVkIGFuZCBhbiBTU0UgZXZlbnQgaXMgZGVsaXZlcmVkLiBUaGUgcHJvYmxlbSBj
b21lcwo+IGZyb20gdGhlIGZhY3QgdGhhdCBoc3RhdHVzLlNQViBpcyBzZXQgYnkgdGhlIFNCSSB3
aGVuIGludGVycnVwdGluZyBWaXJ0Cj4gbW9kZS4gQnkgZG9pbmcgc28sIGlmIHRoZSBTU0UgYXNz
ZW1ibHkgaGFuZGxlciBkb2Vzbid0IGNsZWFyIFNQViwgaWYgYQo+IHRyYXAgaGFwcGVucyB3aGls
ZSBpbiB0aGXCoCBoYW5kbGVyIChwYWdlIGZhdWx0IG9yIHdoYXRldmVyKSwgdXBvbiB0cmFwCj4g
cmV0dXJuaW5nIChzcmV0KSwgdGhlIGV4ZWN1dGlvbiB3aWxsIHJlc3VtZSBpbiB2aXJ0IG1vZGUg
YW5kIGl0IHdpbGwgY3Jhc2guCj4KPiBUaGUgZml4IGlzIHRvIGNsZWFyIFNQViB3aGVuIGVudGVy
aW5nIHRoZSBoYW5kbGVyOgo+Cj4gIMKgIGxpIHM1LCAwCj4gIMKgIGxpIHQwLCBIU1RBVFVTX1NQ
Vgo+ICDCoCBBTFRFUk5BVElWRSgibm9wIiwgImNzcnJjIHM1LCBoc3RhdHVzLCB0MCIsIDAsIFJJ
U0NWX0lTQV9FWFRfSCwgMSkKPgo+IEFsc28sIHRyeSB0byBkbyB0aGF0IGFzIGVhcmx5IGFzIHBv
c3NpYmxlIChpZSByaWdodCBhZnRlciBzYXZpbmcgdGhlCj4gcmVnaXN0ZXJzIHNvIHRoYXQgYW55
IHRyYXAgaGFwcGVuaW5nIGVhcmx5IGluIHRoaXMgc2VjdGlvbiBiZWhhdmVzCj4gY29ycmVjdGx5
Lgo+ClRoYW5rcyBmb3IgY2F0Y2hpbmcgdGhpcyEKClNpbmNlIHRoZSBQTVUgY291bnRlciBkZWxl
Z2F0aW9uIHNlcmllcyBoYXMgbGFuZGVkIGluCnJpc2N2L2Zvci1uZXh0LCBJJ2xsIHJlYmFzZSB0
aGUgU1NFIHNlcmllcyBhbmQgcG9zdCB2MTUgYmVmb3JlIG5leHQKd2Vla2VuZC4gSSdsbCBpbmNs
dWRlIHlvdXIgc3VnZ2VzdGVkIGNoYW5nZSB0byBjbGVhciBTUFYgZWFybHkgb24gZW50cnkuCgpX
aGlsZSByZXZpZXdpbmcgdGhlIGVudHJ5IHBhdGgsIEkgYWxzbyBub3RpY2VkIHRoYXQgd2UgZG9u
J3QKcHJlc2VydmUgYGh0dmFsYCBhbmQgYGh0aW5zdGAgYWNyb3NzIFNTRSBoYW5kbGluZy4KCklm
IGFuIFNTRSBpbnRlcnJ1cHRzIHRoZSBLVk0gZ3Vlc3QgZXhpdCBwYXRoIGJlZm9yZSBLVk0gaGFz
IHNhdmVkCnRoZXNlIENTUnMsIGEgbmVzdGVkIHRyYXAgaW50byBIUy1tb2RlIGNvdWxkIG92ZXJ3
cml0ZSB0aGUgb3JpZ2luYWwKdHJhcCBpbmZvcm1hdGlvbi4KCkknbSBpbmNsaW5lZCB0byBwcmVz
ZXJ2ZSBib3RoIENTUnMgYXMgd2VsbCwgYWxvbmcgdGhlc2UgbGluZXM6CgogICAgIC8qIEVudHJ5
ICovCiAgICAgQUxURVJOQVRJVkUoIm5vcCIsICJjc3JyIHMxLCBodHZhbCIsIDAsIFJJU0NWX0lT
QV9FWFRfSCwgMSkKICAgICBBTFRFUk5BVElWRSgibm9wIiwgImNzcnIgczIsIGh0aW5zdCIsIDAs
IFJJU0NWX0lTQV9FWFRfSCwgMSkKCiAgICAgLyogRXhpdCAqLwogICAgIEFMVEVSTkFUSVZFKCJu
b3AiLCAiY3NydyBodHZhbCwgczEiLCAwLCBSSVNDVl9JU0FfRVhUX0gsIDEpCiAgICAgQUxURVJO
QVRJVkUoIm5vcCIsICJjc3J3IGh0aW5zdCwgczIiLCAwLCBSSVNDVl9JU0FfRVhUX0gsIDEpCgpJ
J3ZlIHJ1biBzb21lIGJhc2ljIHRlc3RzIHdpdGggYm90aCBjaGFuZ2VzLCBhbmQgaXQgbG9va3Mg
Z29vZC4KClRoYW5rcywKWmhhbnBlbmcKCj4gVGhhbmtzLAo+Cj4gQ2zDqW1lbnQKPgo+Cj4+IFsu
Li5dCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
