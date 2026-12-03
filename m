Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C60606A336
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 12:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ub34DNyO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bQ0h0KKC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=run2otl1AZVQhpwzyo2DAl2g+GT4558c3Q+Ot4cfXL0=; b=Ub34DNyOTJ1nOhZCGs6spzcDry
	EKid26owZ5tvkTXNEHfFxXIL4WZqu89M9XZ86TBAd1VEPXq83as89hesitJmFFIJUN8WYiG+PQBgM
	iSljCbrMz6eFRkx55vDTIdu2dj9nQe+u8kqj3x02XDoI19bJzjbbfuzyiLOuURe3kwtLyJk12Frn9
	HmRTi8Z13dwkQpch90luygYV+E5TlsUnVC4lLJeUb/2r18ZgaR++au5iQWh2TMCO1oSdDv2/J7Sku
	Lf9FqiYymPtdolVgKE4IoLu10VggTEeC0a6jZd2J5Oo0M/WN1cq1NhwZl1z+CzchxJyCESEhjItzM
	Adoe4Oow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6C7-0000000EcqO-3wkt;
	Thu, 03 Dec 2026 12:45:51 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6C5-0000000Ecpc-1mYG
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 12:45:50 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-71bec1453ddso84050eaf.1
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 04:45:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301948; cv=none;
        d=google.com; s=arc-20260327;
        b=YHdT5BN6Ay+sHJnShhhQsyFkEtEq7GPXgvgh5xPBmFoMNE5ELyC7EN3IfyRYUln1jF
         xwUlJEJC5pA68kMk6oubMQMTpMypbs0NmH8QCfdoUYOMCISWt7JhJWI1glCankND2EmJ
         xGH9c8Uxey8PQ5fRFjDmc3Zksh4v8ETTXlGdynZhXOSXnj+o+NM03USWdAJBU6eBmSSg
         Wb9YPRbTOK/qI/whgnQZIl3ZFZDWoN/E7wu64nwis/sRrVVFCzjhqHmOZNuYQ0ZdCKGo
         mhyEX3GUGe92ePOV5LIRAQJKVLHK06SrnNFVjDgTwxS5wykZupg6NGkI/kRTYlMbZWjv
         mLRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        fh=LndOFBGe8UrkiSqAjsB7mOn0Z9PV3Xs/sf2ogodoj38=;
        b=pZw6yLEoHKlyLgV+ayLs7X1nfjm0PW3qRIdyGstoOaEoFENlOffMs7NH1WnI6ZPLLf
         h0Ai+LjrhFPVws1JF6rDpiBBSKGivdx1D7g7NvaKFpAwQxAUabPrPcRL846Sv9+2BVSw
         reEn1Ra0EdXBvGfjv5zFZnRq6rzuJSVqvEWSUQN+P24CL0tKD89S62Wb6y/zL1vZo0kM
         v2qZ3l5XJFx0FPPG9HuD2TghMJ8VWe9tVBhno6wefiEpcpGl3OZjegaJrJlIy4eMgKE/
         yuK3yFkXf9pU5E4yHOFhRCNuRgu9kbjK4IP70VGPEqva2oiv3J2u+RuA6YUE6R9m/sHm
         GABA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301948; x=1796906748; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=bQ0h0KKCxIi5awBev4T7vy4kwa1Up20JwsFBg9HgAiZqdWxUqBlERcw/Mb/UdgtBH/
         RACJSmmCDNf5M9Z8KDomPTU9S3Mb3Jqonw9VxSxfcTG3lArmkyX10JY4iUIGE27f3vFj
         7exMpJT+7/5uT5XTDkeULUvLcUmVC8um9lT3ZZP/PdLju7e/N+NcQ83sAPVbfiw+M1wa
         pyzx2D9srMDefwzXFgI3LoQROLahz/aAorag9VXdQPTRB6xN6bDibLNmcD7AMTulG0gY
         vCP6Le3S5msTdpcmyZ8FZOBHlD+hzcMBGudzdu3JqsywOv8LMp70h4d3tpXEi+fz0bOv
         ECBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301948; x=1796906748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=PBYTb9HikdhY8ciCibJUJZDxCj7KV28KLsiNk4NbRRQW02lyIz5HeghBlT4+jvzCVM
         a21NbYTvisP+mLAtxr/29wPE4K9zFCw0Wml21ZKiptFQYCfZNooPobGXf4Cw+kUmoyCQ
         s275AZYyNAlQcfI9yDM7EqJUmauSw8vqxEDS1sNaBFFpwL9pEMW8tUi12viEAJqoMoD7
         VsmVAHb3JTKMjsrZmRwnwKFXrDPgeU0up+lGi2wUJZ7uHjghxmUKSbtAa5tEtjfzjR/o
         HNb5lXj76zNpQVUqSlMoMDyZIE5f8nb63vFaWJ+Hx6GGtt+OUmw0siukNOLoVot29Fgv
         LF1g==
X-Forwarded-Encrypted: i=1; AL+hErFVpFM20J0AhFRAFTDtnPb1AJkIPlBJKeTztxtXYXAggzZIPihsD1UVYUCmtG/I1NLZjSreDInnj+t/dQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9in0rrlVx6Xjw7khC/zJIvqaFI+ZuSmSOtuNZUM+KXN+IqRMIW
	v7trTpupeJ3TcvoCLUuCm0aTRpXdf7FlFy7VG3mo907VwlyRQtCJ/c46EuPCB3sTFbg5jd1yBnt
	aFmxr/QMKUjqLzYYuoCdFT/DEXqb3+2duXWi0jW8IUg==
X-Gm-Gg: AZFdTZf6loT0Rjwd+I9IoD/Jo9THlJgYCogB+UukZkju1zEBrDqbZFzTQlGHtUlB986
	y0/zrvRi9xNPAnG7W/A+MP5vKYcBcRgNI2nFJ3CphgyN9vCbRvdP50fL0wU+EtjqO3h0mxRQo0w
	UlV0SWFf/a/7PKjKtO0YT0Pp4dckVWn+DwqIwPyq92SI/PQSv2INuO37dEVA+0Dta3KjmpG2IGH
	hKuXE0sP/9fZWkZwGRZLIK90ImLfT3+z1baXiDF+e7/mWdXWL061EbRGozoCMfzz2RYZVgRJKNG
	8h8RAkeT2W3yfKeNlvlKlFieZRiXAJf2DTMaiSu5rRf5awdGyM5J42HycGvZb68iFit7L4/wDYX
	+Nu61q24WSI/Ob5i7GDCL/Gap7IqNbQILtENNp4vPDeI0
X-Received: by 2002:a05:6820:3284:b0:715:2787:e1e3 with SMTP id
 006d021491bc7-71b39404b4dmr33133352eaf.14.1796301948128; Thu, 03 Dec 2026
 04:45:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-6-cuiyunhui@bytedance.com> <20261112120928.24145d44@pumpkin>
In-Reply-To: <20261112120928.24145d44@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:45:32 +0800
X-Gm-Features: Aa3M54plKhhYTVJv5jmYIaYHbKPbZrSy2_OlDe_1GLCODGHVOQ5_d20XSOtwK04
Message-ID: <CAEEQ3w=cKqHnV_dntSLMMBBhB-n88YwmybK-KMFx17JNbBhUrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 5/9] riscv: implement preemptible
 this_cpu add_return operations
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
X-CRM114-CacheID: sfid-20261203_044549_470886_73A3BB9F 
X-CRM114-Status: GOOD (  10.96  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRGF2aWQsCgpPbiBUaHUsIE5vdiAxMiwgMjAyNiBhdCA4OjA54oCvUE0gRGF2aWQgTGFpZ2h0
CjxkYXZpZC5sYWlnaHQubGludXhAZ21haWwuY29tPiB3cm90ZToKPgo+IE9uIFRodSwgMTIgTm92
IDIwMjYgMTg6NDE6NDUgKzA4MDAKPiBZdW5odWkgQ3VpIDxjdWl5dW5odWlAYnl0ZWRhbmNlLmNv
bT4gd3JvdGU6Cj4KPiA+IEFwcGx5IHRoZSByZWNvdmVyYWJsZSBwZXItQ1BVIGFkZHJlc3MgaGFu
ZGxpbmcgdG8gYWRkLXJldHVybiBvcGVyYXRpb25zLgo+ID4KPiA+IE5hdGl2ZS13aWR0aCBBTU9z
IHJldHVybiB0aGUgb2xkIHZhbHVlLCBzbyBkZXJpdmUgdGhlIG5ldyB2YWx1ZSByZXF1aXJlZAo+
ID4gYnkgdGhlIHBlcmNwdSBBUEkgZnJvbSB0aGUgb3BlcmFuZC4gVXNlIFphYmhhIGZvciBzdWJ3
b3JkIG9wZXJhdGlvbnMgd2hlbgo+ID4gYXZhaWxhYmxlLCBvciBhIG1hc2tlZCBMUi9TQyBzZXF1
ZW5jZSB0aGF0IHJldHVybnMgdGhlIHVwZGF0ZWQgZmllbGQuCj4KPiBJIGNhbid0IGhlbHAgZmVl
bGluZyB0aGF0IHNvbWUgb2YgdGhpcyBjb2RlIGlzIHRoZSBzYW1lIGFzIHRoYXQgZm9yCj4gbm9y
bWFsIGF0b21pYyBhY2Nlc3Nlcy4KPiBDYW4gdGhleSBtZSBtZXJnZWQ/CgpJbiBuZXh0IHZlcnNp
b24sIHRoaXNfY3B1X2FkZCgpIGFuZCB0aGlzX2NwdV9hZGRfcmV0dXJuKCkgc2hhcmUgdGhlIHNh
bWUKaW1wbGVtZW50YXRpb24sIGFuZCBleGNoYW5nZSByZXVzZXMgdGhlIGNvbW1vbiBBTU8gaGVs
cGVyIHdoZXJlCmF2YWlsYWJsZS4gVGhlIGV4Y2hhbmdlIExSL1NDIGZhbGxiYWNrIGFuZCB0aGUg
Y29tcGFyZS1leGNoYW5nZQpzZXF1ZW5jZXMgc3RheSBzZXBhcmF0ZS4KClRoYW5rcywKWXVuaHVp
Cgo+Cj4gRGF2aWQKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlz
Y3YK
