Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2B2606A321
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 11:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RMBklTja;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=iMnSMkQu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LXbI4tzqelFNo9E6FQq9j4wzeToss5AqCInyG+QdJ3E=; b=RMBklTjaRTPQZ1Nb0kB7cq60QX
	/N5qkfODPPEW/pO50G6UNxJCyFq51gtvEJSZqWOhfcGmmArtjFy+P1Vk4UbZvId2rkYmEhgt3LLaJ
	0cZQZH0FMsOTGH8g2KBQn/l61xG5NIJBlHCfjaFyD2WOy42RESafrIKB/GsNGg7bajX/6zxL+dKl6
	8J4jJ3k2S5rnA45BrVcsnM0helo5+7vaaBP4YAwl6Big6pYOzf73p0YRgd73jYtTCkCp455R07fqw
	mMeiWu/onCg1pO4paF3DyQeJYJL5wcygnqk731XyBWBAvl0rgQCKWzAvTNaDRpJCq9CllG/vXYag6
	dXyu1esw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmvN-0000000DW9C-2cOV;
	Wed, 16 Dec 2026 11:11:57 +0000
Received: from mail-oa1-x34.google.com ([2001:4860:4864:20::34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmvL-0000000DW8V-0Wtg
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 11:11:56 +0000
Received: by mail-oa1-x34.google.com with SMTP id 586e51a60fabf-48eee44b908so1027998fac.1
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 03:11:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797419514; cv=none;
        d=google.com; s=arc-20260327;
        b=TWxWgBZUwa5bxMJ58969UjgxAcs2IWngOqQJCwohO7JMDlOb0kbKlopNs206XVSqZP
         2zwrR4xkJNvJEmk7CYGUmYBpeEsPV1YR3ydJ+LH/NleS2DpMrLqtcKCOrHZQR5BwBobN
         mUHoKUmqNzZXX0allJGLUMNy++htoRBjgiU82eyt5IYvtpHKpEGcZycKEvokSsyBO1qc
         HQXmnCz2pk8hNwFgkc3qRJ34yFvBPZ71CDCUnvzapwPJrhWG+VofvJuNLmFbfWeEJjBv
         yGgOLxB1MxmmnmDbU76jl3+hrSgtuH1AiNX5V4Es6fKryIWjqIpyS4AaJ/z2ef3OtThq
         edRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        fh=wquj945ObCElao02oEeAVRMKeopVWC2xyNy3gbjd4gE=;
        b=Yox3TvUNgbs++IWDzaFVbGkQLCRqj8gWHDGvL1j8rUi+kW3bnNWvMen8zvnsIrN9ag
         YKpDHp2xpYtMoOWH+iMndnfnyG2oGWczwENHL6OmJgcUNZYe3hf1ZLM9eueTiE0opQi5
         TZocnfaTBw7HSwBqXg0PlkmVf60IIV2TxIOt5t4LHqj7piuSSHs4OGR121NRweNTvUfB
         QxI4CDEam/Gu/eTJnBqNjrK2l5EpZEzkXK2+WEW/wpELNfspMrSWr3+g43siRl87cmpN
         ZQ/kvJyzPYeG3BELYaxUNMZeY1SGUpG0ukzlFUm02GBidoYvIho71J/IQ2w0k2G+FiBd
         NvzA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797419514; x=1798024314; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=iMnSMkQusEG07DVAKogacfSohWuBwk0srk6BB1K93Mf/x80jnJKoBnxy7dkbmARY9S
         uWktz1INT13m28+xRFH1/Fe3vIZ7Svp11rvLKxzQ9mrUxDeAafAsxxOWoCJkHiVs6fFU
         qEsfAGbUFQVtC1mi+Zod+cHK5NTky4ae4s1xLmh0uDguh+GErduYONHgmP9MxZBqV7tt
         wkxTY9RHWJPkl2WM/+3odTyJUvKo+BUfRg30BCjrlFeQEt59SWXj06IGlkmP9h0OX7PB
         Kcdd5B16Is0JOlGDNVIsueuR1Pnw8N2W9JwlMZbrRDAkikL+LY09TSNdSSCZ1ruLyLgX
         sBIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419514; x=1798024314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=dlcNGqW1ppyk4giVyIw+S+tqa/Q2zi2dmU+7mSo6UhvKD7wdU/DYSb1hTG6imSjay9
         /3LSTA2NS/TwULAxZoAu5JzUDQVnTCYhCKTcjgbzsKf3FpmWc49WsZJtM/WtrlrUPx5Q
         irltCHBI4pWFpn9MWHuu7UJL6I5Fg89XPZI4rby5NIelFyfNLRyiUxBBH46TPZupgfe6
         LcPFks13vzxfVOAQNxp3B5zbyi5pyWWzEABkPM65miYknPQuNeF61qRk5IoQqtddOkCl
         xseYDn/hQEtfn4hf6BwrIjoUU8GPCXKky7yE/0rfu4izjcALv5WasIIgbDTKRAfdk8IT
         ijnA==
X-Forwarded-Encrypted: i=1; AL+hErH9/kFCnPDBuUoMcXiUkjuC4kpgpTM0iYXtZ9QhrY0EMsIcVXF6ARFbXSFXShjvoxg/oYUqoW+6P0OfLg==@lists.infradead.org
X-Gm-Message-State: AB4q+uH3DA+ZWHACdHgzue2FffuLDhENXKIHR7F1znFhfXx+f0Gm10bq
	D6qqtnHWADKodyfp1KcOlDUq2prjWMFpMqlHcksZF3DJytKqovG5hQpBsWV0UTnhXKJWRLwyi79
	RHTKH0XtpaDT3eakJ+dqpuIamDQGucOCBzimYFyXjkQ==
X-Gm-Gg: AZFdTZe3FyQrA2Mmyh4pE+zpTnnFW06Gfo1O2AdayYRvJNwktznyrH8tS/c/g7NMCNb
	CjEgpna0I8J+GLRc3K+EKbGxuH5qywRjDJGddj6IP43x86UO45xo+8ym7iZod1J07arS6WiZzRk
	Rp9dYgsqgQxnoWCdspQyUbp0fevOOrvcmimD1cfDGyhOi7PUTI1aqLAtwxGkP8tLaNW7VQJcC7K
	WKK2vwGp4YjDpqE2eLCnSW2rJASLOfSgfwfwLVof93a+3y5F+4k/cA8as4fldOaWzs9JCz5SZVD
	Y/FNqd1hW0jgluYkNFPoCFSsrtVElRIzH7gyGkPod71BGi5zuFEhGGzIB0+OF+r6rzaE4sHH1yB
	A+U49IRoQy9WD5wskpBjsmaLDsXIhKZ5ifdsbwj5+J22KzAQ/5rMSBJIof5dfySwg
X-Received: by 2002:a05:6820:a008:b0:6f5:467a:aedb with SMTP id
 006d021491bc7-71f57554d37mr1582985eaf.6.1797419513447; Wed, 16 Dec 2026
 03:11:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
 <20261208034923.62248-1-cuiyunhui@bytedance.com> <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208090837.37fbdabf@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 16 Dec 2026 19:11:41 +0800
X-Gm-Features: Aa3M54qLKpMXhQ9BQ0mzv7mYQJWsrKgvVgJhUuXiNVDxFYvcWX4TP2MCs-otgPs
Message-ID: <CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] riscv: clean up AMOCAS handling in
 this_cpu cmpxchg
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031155_183804_53229EC6 
X-CRM114-Status: GOOD (  22.86  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRGF2aWQsCgpPbiBUdWUsIERlYyA4LCAyMDI2IGF0IDU6MDjigK9QTSBEYXZpZCBMYWlnaHQK
PGRhdmlkLmxhaWdodC5saW51eEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gT24gVHVlLCAgOCBEZWMg
MjAyNiAxMTo0OToyMyArMDgwMAo+IFl1bmh1aSBDdWkgPGN1aXl1bmh1aUBieXRlZGFuY2UuY29t
PiB3cm90ZToKPgo+ID4gVGhlIG5hdGl2ZS13aWR0aCBhbmQgc3Vid29yZCBBTU9DQVMgcGF0aHMg
ZHVwbGljYXRlIHRoZSBwZXItQ1BVIGFkZHJlc3MKPiA+IGhhbmRsaW5nIGFuZCBvcGVyYW5kIGNv
bnN0cmFpbnRzLiBUaGlzIGlzIGEgY2xlYW51cCBzdWdnZXN0ZWQgaW4gcmV2aWV3LAo+ID4gd2l0
aCBubyBmdW5jdGlvbmFsIGNoYW5nZS4KPiA+Cj4gPiBGYWN0b3Igb3V0IHRoZSBzaGFyZWQgYXNz
ZW1ibHkgd2hpbGUgcHJlc2VydmluZyB0aGUgZXhwZWN0ZWQtdmFsdWUKPiA+IGlucHV0L291dHB1
dCBjb25zdHJhaW50IGFuZCBoZWxwZXIgaW50ZXJmYWNlcy4KPiA+Cj4gPiBMaW5rOiBodHRwczov
L3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDcwMjM1NTMuNDU5MS0xLWN1aXl1bmh1aSU0
MGJ5dGVkYW5jZS5jb20/cGFydD04Cj4gPiBTaWduZWQtb2ZmLWJ5OiBZdW5odWkgQ3VpIDxjdWl5
dW5odWlAYnl0ZWRhbmNlLmNvbT4KPiA+IC0tLQo+ID4gUGxlYXNlIGZvbGQgdGhpcyBjbGVhbnVw
IGludG8gW1BBVENIIHYxMyA4LzEwXSAicmlzY3Y6IGltcGxlbWVudAo+ID4gcHJlZW1wdGlibGUg
dGhpc19jcHUgY21weGNoZyBvcGVyYXRpb25zIi4KPiA+Cj4gPiAgYXJjaC9yaXNjdi9pbmNsdWRl
L2FzbS9wZXJjcHUuaCB8IDUxICsrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLQo+ID4g
IDEgZmlsZSBjaGFuZ2VkLCAyNCBpbnNlcnRpb25zKCspLCAyNyBkZWxldGlvbnMoLSkKPiA+Cj4g
PiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9wZXJjcHUuaCBiL2FyY2gvcmlz
Y3YvaW5jbHVkZS9hc20vcGVyY3B1LmgKPiA+IGluZGV4IDI3NWFiZGQxYzVhNzYuLjFiYjJkN2U1
ZDk5MmQgMTAwNjQ0Cj4gPiAtLS0gYS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL3BlcmNwdS5oCj4g
PiArKysgYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL3BlcmNwdS5oCj4gPiBAQCAtMjkwLDMwICsy
OTAsMzggQEAgX19wZXJjcHVfeGNoZ19jYXNlXyMjc3oodm9pZCBfX3BlcmNwdSAqcGNwLCB1bnNp
Z25lZCBsb25nIHZhbCkgICAgICAgICAgXAo+ID4gIF9fUEVSQ1BVXzhfMTZfWENIR19DQVNFKDgs
IC5iKQo+ID4gIF9fUEVSQ1BVXzhfMTZfWENIR19DQVNFKDE2LCAuaCkKPiA+Cj4gPiArI2RlZmlu
ZSBfX1BFUkNQVV9BTU9DQVMoc2Z4LCBpc2EsIHJldF9hcmcsIHBjcF9hcmcsIG5ld19hcmcpICAg
ICAgICAgXAo+ID4gK2RvIHsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIFwKPiA+ICsgICAgIF9fUENQVV9PUF9DT05URVhUKCk7
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgXAo+ID4gKyAgICAgYXNtIHZvbGF0aWxlIChfX1BDUFVfR1BSU19CRUdJTihncHJzLCBw
Y3AsIG9mZiwgYWRkciwgICAgICAgICAgIFwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgcGNwdV9vZmZzZXQpICAgICAgICAgICAgICAgICAgICBcCj4gPiArICAgICAg
ICAgICAgICIub3B0aW9uIHB1c2hcbiIgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgXAo+ID4gKyAgICAgICAgICAgICAiLm9wdGlvbiBhcmNoLCArIiBpc2EgIlxuIiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIFwKPiA+ICsgICAgICAgICAgICAgImFtb2NhcyIgI3Nm
eCAiICVbcmV0XSwgJVtuZXddLCAwKCVbYWRkcl0pXG4iICAgICAgICAgICBcCj4gPiArICAgICAg
ICAgICAgICIub3B0aW9uIHBvcFxuIiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgXAo+ID4gKyAgICAgICAgICAgICBfX1BDUFVfR1BSU19FTkQoZ3BycykgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIFwKPiA+ICsgICAgICAgICAgICAgOiBbZ3Byc10gIj1t
IiAoX190aS0+cGNwdV9ncHJzKSwgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiArICAgICAg
ICAgICAgICAgW29mZl0gIj0mciIgKF9fb2ZmKSwgW2FkZHJdICI9JnIiIChfX2FkZHIpLCAgICAg
ICAgICAgXAo+ID4gKyAgICAgICAgICAgICAgIFtyZXRdICIrJnIiIChyZXRfYXJnKSAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIFwKPiA+ICsgICAgICAgICAgICAgOiBbcGNwdV9vZmZz
ZXRdICJtIiAoX190aS0+cGNwdV9vZmZzZXQpLCAgICAgICAgICAgICAgICBcCj4gPiArICAgICAg
ICAgICAgICAgW3BjcF0gInIiIChwY3BfYXJnKSwgW25ld10gInIiIChuZXdfYXJnKSAgICAgICAg
ICAgICAgXAo+ID4gKyAgICAgICAgICAgICA6ICJtZW1vcnkiKTsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIFwKPiA+ICt9IHdoaWxlICgwKQo+ID4gKwo+Cj4gRG9u
J3QgYmVsaWV2ZSBldmVyeXRoaW5nIHRoZSBBSSBib3RzIHN1Z2dlc3QgOi0pCj4KClRoYW5rcyBm
b3IgdGhlIHN1Z2dlc3Rpb24uIFRoZSBkdXBsaWNhdGlvbiBub3RlZCBieSBTYXNoaWtvIGlzIHJl
YWwsCmFuZCB5b3UncmUgcmlnaHQgdGhhdCB0aGUgY3VycmVudCBoZWxwZXIgaGlkZXMgdGhlIG9w
ZXJhbmQgY29uc3RyYWludHMKZnJvbSB0aGUgY2FsbCBzaXRlcy4KCj4gVGhpcyBhZGRzIGJhY2sg
aGlkZGVuIGFyZ3VtZW50cy4KPiBTb21ldGhpbmcgbGlrZToKPiAjZGVmaW5lIEFNT0NBUyhzZngs
IC4uLikgXAo+ICAgICAgICAgIi5vcHRpb24gcHVzaFxuIiAgICAgICAgXAo+ICAgICAgICAgIi5v
cHRpb24gYXJjaCAremFjYXMgK3phYmhhXG4iICBcCj4gICAgICAgICAiYW1vY2FzIiAjc2Z4ICIs
ICIgI19fVkFfQVJHU19fICJcbiIgICAgXAo+ICAgICAgICAgIi5vcHRpb24gcG9wXG4iCj4gd2l0
aCB0aGUgZGVmaW5lIGJlbG93IHRoZW4gaGF2aW5nOgo+ICAgICAgICAgQU1PQ0FTKHNmeCwgJVty
ZXRdLCAlW25ld10sIDAoJVthZGRyXSkpCj4gd291bGQgZmFjdG9yIG91dCBtb3N0IG9mIHRoZSBy
ZXBlYXRlZCBtZXNzLgo+Cj4gQWx0aG91Z2ggZm9yIGdyZXBhYmlsaXR5IHBhc3NpbmcgYW1vY2Fz
X3NmeCB0aHJvdWdoIGluc3RlYWQgb2YKPiBwYXN0aW5nIG9uIHRoZSBzdWZmaXggd291bGRuJ3Qg
ZG8gYW55IGhhcm0uCj4gSW4gd2hpY2ggY2FzZSB0aGUgbmFtZSBvZiB0aGUgZGVmaW5lIGNvdWxk
IGJlIG1vcmUgZ2VuZXJpYy4KPgoKVGhlIGhlbHBlciBpcyB1c2VkIG9ubHkgaW50ZXJuYWxseSwg
ZGVmaW5lcyBpdHMgb3duIGNvbnRleHQgYW5kCnRlbXBvcmFyeSB2YXJpYWJsZXMsIGFuZCB0YWtl
cyBleHBsaWNpdCBkYXRhIGFyZ3VtZW50cy4gS2VlcGluZyB0aGUKY29tbW9uIGNvbnN0cmFpbnRz
IGluIG9uZSBwbGFjZSBhbHNvIGtlZXBzIHRoZSBjYWxsIHNpdGVzIGNvbmNpc2UuCkRvZXMgdGhh
dCBzb3VuZCByZWFzb25hYmxlIHRvIHlvdT8KClRoYW5rcywKWXVuaHVpCgo+IFRoZSAiLm9wdGlv
biBhcmNoIiBpcyB0aGVyZSB0byBzdG9wIHRoZSBhc3NlbWJsZXIgcmVqZWN0aW5nIHRoZSBvcGNv
ZGUuCj4gSXQgY2FuJ3QgbWF0dGVyIGlmIGFsbCB0aGUgcG9zc2libGUgZXh0ZW5zaW9ucyBhcmUg
YWx3YXlzIHJlcXVlc3RlZAo+IHByb3ZpZGVkIHRoZSBzYW1lIHZlcnNpb24gb2YgdGhlIGFzc2Vt
YmxlciBhZGRzIHRoZW0gYWxsLgo+Cj4gRGF2aWQKPgo+ID4gICNkZWZpbmUgX19QRVJDUFVfQ01Q
WENIR19DQVNFKHN6LCBzZngpICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
XAo+ID4gIHN0YXRpYyBfX2Fsd2F5c19pbmxpbmUgdW5zaWduZWQgbG9uZyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIFwKPiA+ICBfX3BlcmNwdV9jbXB4Y2hnX2Nhc2VfIyNzeih2b2lk
IF9fcGVyY3B1ICpwY3AsIHVuc2lnbmVkIGxvbmcgb2xkLCAgICBcCj4gPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgdW5zaWduZWQgbG9uZyBuZXcpICAgICAgICAgICAgICAgICAgICAgICAgICAg
XAo+ID4gIHsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIFwKPiA+IC0gICAgIF9fUENQVV9PUF9DT05URVhUKCk7ICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiAgICAgICB1IyNzeiBy
ZXQgPSAodSMjc3opb2xkOyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
XAo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIFwKPiA+ICAgICAgIGlmIChJU19FTkFCTEVEKENPTkZJR19SSVND
Vl9JU0FfWkFDQVMpICYmICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiAgICAgICAgICAgSVNf
RU5BQkxFRChDT05GSUdfVE9PTENIQUlOX0hBU19aQUNBUykgJiYgICAgICAgICAgICAgICAgICAg
XAo+ID4gICAgICAgICAgIHJpc2N2X2hhc19leHRlbnNpb25fdW5saWtlbHkoUklTQ1ZfSVNBX0VY
VF9aQUNBUykpIHsgICAgICAgIFwKPiA+IC0gICAgICAgICAgICAgYXNtIHZvbGF0aWxlIChfX1BD
UFVfR1BSU19CRUdJTihncHJzLCBwY3AsIG9mZiwgYWRkciwgcGNwdV9vZmZzZXQpXAo+ID4gLSAg
ICAgICAgICAgICAgICAgICAgICIub3B0aW9uIHB1c2hcbiIgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIFwKPiA+IC0gICAgICAgICAgICAgICAgICAgICAiLm9wdGlvbiBhcmNoLCAremFj
YXNcbiIgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiAtICAgICAgICAgICAgICAgICAgICAg
ImFtb2NhcyIgI3NmeCAiICVbcmV0XSwgJVtuZXddLCAwKCVbYWRkcl0pXG4iICAgXAo+ID4gLSAg
ICAgICAgICAgICAgICAgICAgICIub3B0aW9uIHBvcFxuIiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIFwKPiA+IC0gICAgICAgICAgICAgICAgICAgICBfX1BDUFVfR1BSU19FTkQoZ3By
cykgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiAtICAgICAgICAgICAgICAgICAgICAg
OiBbZ3Byc10gIj1tIiAoX190aS0+cGNwdV9ncHJzKSwgICAgICAgICAgICAgICAgXAo+ID4gLSAg
ICAgICAgICAgICAgICAgICAgICAgW29mZl0gIj0mciIgKF9fb2ZmKSwgW2FkZHJdICI9JnIiIChf
X2FkZHIpLCAgIFwKPiA+IC0gICAgICAgICAgICAgICAgICAgICAgIFtyZXRdICIrJnIiIChyZXQp
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiAtICAgICAgICAgICAgICAgICAgICAg
OiBbcGNwdV9vZmZzZXRdICJtIiAoX190aS0+cGNwdV9vZmZzZXQpLCAgICAgICAgXAo+ID4gLSAg
ICAgICAgICAgICAgICAgICAgICAgW3BjcF0gInIiIChwY3ApLCBbbmV3XSAiciIgKCh1IyNzeilu
ZXcpICAgICAgIFwKPiA+IC0gICAgICAgICAgICAgICAgICAgICA6ICJtZW1vcnkiKTsgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiArICAgICAgICAgICAgIF9fUEVSQ1BV
X0FNT0NBUyhzZngsICJ6YWNhcyIsIHJldCwgcGNwLCAodSMjc3opbmV3KTsgICAgXAo+ID4gICAg
ICAgfSBlbHNlIHsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIFwKPiA+ICsgICAgICAgICAgICAgX19QQ1BVX09QX0NPTlRFWFQoKTsgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiAgICAgICAgICAgICAgIGNvbnN0IGxv
bmcgY21wID0gKGxvbmcpKHMjI3N6KSh1IyNzeilvbGQ7ICAgICAgICAgICAgICAgXAo+ID4gICAg
ICAgICAgICAgICB1bnNpZ25lZCBsb25nIHJjOyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIFwKPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiBAQCAtMzU3LDIwICszNjUsOCBAQCBf
X3BlcmNwdV9jbXB4Y2hnX2Nhc2VfIyNzeih2b2lkIF9fcGVyY3B1ICpwY3AsIHVuc2lnbmVkIGxv
bmcgb2xkLCAgICAgICAgXAo+ID4gICAgICAgICAgIElTX0VOQUJMRUQoQ09ORklHX1RPT0xDSEFJ
Tl9IQVNfWkFDQVMpICYmICAgICAgICAgICAgICAgICAgIFwKPiA+ICAgICAgICAgICByaXNjdl9o
YXNfZXh0ZW5zaW9uX3VubGlrZWx5KFJJU0NWX0lTQV9FWFRfWkFCSEEpICYmICAgICAgICBcCj4g
PiAgICAgICAgICAgcmlzY3ZfaGFzX2V4dGVuc2lvbl91bmxpa2VseShSSVNDVl9JU0FfRVhUX1pB
Q0FTKSkgeyAgICAgICAgXAo+ID4gLSAgICAgICAgICAgICBfX1BDUFVfT1BfQ09OVEVYVCgpOyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKPiA+IC0gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4g
PiAtICAgICAgICAgICAgIGFzbSB2b2xhdGlsZSAoX19QQ1BVX0dQUlNfQkVHSU4oZ3BycywgcGNw
LCBvZmYsIGFkZHIsIHBjcHVfb2Zmc2V0KVwKPiA+IC0gICAgICAgICAgICAgICAgICAgICAiLm9w
dGlvbiBwdXNoXG4iICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiAtICAgICAg
ICAgICAgICAgICAgICAgIi5vcHRpb24gYXJjaCwgK3phY2FzLCAremFiaGFcbiIgICAgICAgICAg
ICAgICAgXAo+ID4gLSAgICAgICAgICAgICAgICAgICAgICJhbW9jYXMiICNzZnggIiAlW3JldF0s
ICVbbmV3XSwgMCglW2FkZHJdKVxuIiAgIFwKPiA+IC0gICAgICAgICAgICAgICAgICAgICAiLm9w
dGlvbiBwb3BcbiIgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiAtICAgICAg
ICAgICAgICAgICAgICAgX19QQ1BVX0dQUlNfRU5EKGdwcnMpICAgICAgICAgICAgICAgICAgICAg
ICAgICAgXAo+ID4gLSAgICAgICAgICAgICAgICAgICAgIDogW2dwcnNdICI9bSIgKF9fdGktPnBj
cHVfZ3BycyksICAgICAgICAgICAgICAgIFwKPiA+IC0gICAgICAgICAgICAgICAgICAgICAgIFtv
ZmZdICI9JnIiIChfX29mZiksIFthZGRyXSAiPSZyIiAoX19hZGRyKSwgICBcCj4gPiAtICAgICAg
ICAgICAgICAgICAgICAgICBbcmV0XSAiKyZyIiAocmV0KSAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgXAo+ID4gLSAgICAgICAgICAgICAgICAgICAgIDogW3BjcHVfb2Zmc2V0XSAibSIgKF9f
dGktPnBjcHVfb2Zmc2V0KSwgICAgICAgIFwKPiA+IC0gICAgICAgICAgICAgICAgICAgICAgIFtw
Y3BdICJyIiAocGNwKSwgW25ld10gInIiICgodSMjc3opbmV3KSAgICAgICBcCj4gPiAtICAgICAg
ICAgICAgICAgICAgICAgOiAibWVtb3J5Iik7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgXAo+ID4gKyAgICAgICAgICAgICBfX1BFUkNQVV9BTU9DQVMoc2Z4LCAiemFjYXMsICt6
YWJoYSIsIHJldCwgcGNwLCAgICAgICAgIFwKPiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICh1IyNzeiluZXcpOyAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiAgICAgICB9
IGVsc2UgeyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgXAo+ID4gICAgICAgICAgICAgICBfX1BDUFVfOF8xNl9MUlNDX0NPTlRFWFQoc3osIHBj
cCwgdW5zaWduZWQgbG9uZyk7ICAgICAgIFwKPiA+ICAgICAgICAgICAgICAgY29uc3QgdW5zaWdu
ZWQgbG9uZyBvbGRfZmllbGQgPSAgICAgICAgICAgICAgICAgICAgICAgICBcCj4gPiBAQCAtNTMy
LDYgKzUyOCw3IEBAIF9fcGVyY3B1X2NtcHhjaGcxMjhfY2FzZSh2b2lkIF9fcGVyY3B1ICpwY3As
IHUxMjggb2xkLCB1MTI4IG5ldykKPiA+ICAjdW5kZWYgX19QRVJDUFVfOF8xNl9PUF9DQVNFCj4g
PiAgI3VuZGVmIF9fUEVSQ1BVX1hDSEdfQU1PX0NBU0UKPiA+ICAjdW5kZWYgX19QRVJDUFVfOF8x
Nl9YQ0hHX0NBU0UKPiA+ICsjdW5kZWYgX19QRVJDUFVfQU1PQ0FTCj4gPiAgI3VuZGVmIF9fUEVS
Q1BVX0NNUFhDSEdfQ0FTRQo+ID4gICN1bmRlZiBfX1BFUkNQVV84XzE2X0NNUFhDSEdfQ0FTRQo+
ID4gICN1bmRlZiBfX1BDUFVfOF8xNl9MUlNDX0NPTlRFWFQKPiA+Cj4gPiBiYXNlLWNvbW1pdDog
M2U5NzE1Yzc1NzM1ODU2OWQxZmFkZDEyMzFjMDQ2NjcxMzlkMDA1NQo+CgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxp
c3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
