Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F3E606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rt3MnRrz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdhzMbyS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3uHBHBMDAHbFRXkzRHORCWYPLyDy/sGuNEeWfocqTwc=; b=Rt3MnRrzKTz7gHcPyHZvdT/3Cs
	P04cacCuxn3pCW62W0N1691+VqJkbODsLkXWzmcMK3J3NQJMKcIPH3eanWzHK7psCvyTQEULGbb2c
	qIK2zcXqpUWkmBARks9TbpLjBojfLIsmtBv2dYxbjLbZP+EhRESxhC6E7TMzbmCjQYL/XBn0eFwh7
	+tyiq24OppMjhsBBkmntbwLaBRyGWoDxWFIk8CkeRkkL13+sm2APjWquF6OTmZTxNEmW325b6bMY+
	KKg1ixtDl7xrJLEHFM8bn0NE9LoTjeiLCCdvpvlIYC7oAJfuUe/7umVgaosgku+wAWR9/OSl4i+cM
	bnjK7X2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWKK-00000009YVF-48WD;
	Tue, 01 Dec 2026 22:27:57 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWKI-00000009YTK-1Cax
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 22:27:55 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10353183f8f.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 14:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164072; x=1796768872; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=XdhzMbySWEBq05J7i2jaEG3vZ36zpQ6OjObJOhtXb4z/xAXchSBAIdxXpgF5iOAK1y
         r4Dmhi0AY2bwIydkGXzBgO502oANbzfiywEz5qdP2LWpJ+oWNJK1TA3gRwW8EFwy4uaN
         /KADacnEjqJvx7STJ6mtzPV+8etMTrKmT7EIGxFG9PBcGNa8IEQokHs4NgdsmRsQkbMp
         I2kvvIFl4Eb9ckuSSeLRcfH+Ws8ReZUzmHRVDCf+6MFT/EJ14VdykKbWp80hppn8prY3
         X4NyWa3CIZUU4tMzzG2yTnGFDeBfoOCaUzrj+8eF6nsB15C/tnMnD/Z4B+AlR/OuWaC4
         pEGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164072; x=1796768872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=iOXVnPVsh9Ghi0ZyS84CvThuYv1u1paI2uPX13KDCSOQQG6OuWW56O0346OdZvU2SC
         8DEctR76mqp23RdorNZTDbq49ehAoAfto4R8dLMN7LlpLtk0IpKiXkXbzhQ8jzv6klfw
         Xch6CJzjZiDlcnp0cvL5mlx0n7l+6jAZYE40eVkBWYztCK5awWvyPvKza2nWuorx96MP
         q8LQQcjzq47ner74ErfOD9nBSy+gS3dx6VTPj7AqLvZIKbHSwigBkmSnNNfIemvoiURB
         iMVGTfR0alNBJbV1Doj+WHZEzkOyqsYUYto3HCLvXS3wqg/aIMRDwdU0pPdueAZz2KDm
         Tu3A==
X-Forwarded-Encrypted: i=1; AL+hErHEzvYARwZ/pTGpcWN4jjSfUHL06YpEWIJJgALWoJa3/iP67qCVdBI9NOEvfXhaEcbnBGTIzvwNW1karA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9EXNO69VtINB7NlQJM/e3CnS17TbjJsvQ3un06cNAhIGMqHfJj
	0wUs9L2M8FiNNrKsTPUXUOjnlzDMovxWbCAVH+ZD57H+w2pNV/TPYkbM
X-Gm-Gg: AZFdTZfZzvCgnKH+PRBDsRAV7qBSCbTQoqZzRcmSaf+pz0DGIef6goL6c38hYuEfdDx
	zv5vWG12/28rzM2NW5gB0HIqlPk8pc5bit7iRMNczBUVCl35zFmFZdgG9kHEKozO8e8F3C8Gc94
	7zNAVSUrmAzlV66WFPn7TPLaHONuo32tijBFBcQ9J81APgh9V6unT/X84EIhK6+5pjX5eDwRwus
	8uWCuWv0yrVXt4ofw+Pp/HhAifUZ+P/y5fvnWs7xVzHfPvokj68KSeF78ZS/YxmUGxaAHZN2IaT
	Iar9YHvGvD3wzyyxgfMD0vfNNFElUhXmmscDw/iKNDoTIguOPYFVdNB2CwSXv1EZokTUo+JMYSj
	psxwh/RUlvUf6ATu0Df6evzqOGuMzZ7kpX/x6jlc+Vzj+HIYAurYOBqhE7c08jJpvLMwstIzTgQ
	6BvnLIAQGwCmLlbk4rYap2bM8ozzjw5bL7ArwyXhjFGG1froqpUUa+ntE3fFBWj48y4iR6NA6Kg
	iEflmA3jDC8w0/s4HaDbhjYmudGhczGOprnLLiIijusszB6qHbPLBDHozPEhzhpJ3Ur/0MqPyFf
	4SHf6MOUU/F0Q4K72COwZGoGzpnHU63D4r3u4K8sy6dhhuzslpPDpPMg7dzA3m1Q
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr80962224f8f.6.1796164072148;
        Tue, 01 Dec 2026 14:27:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm80687526f8f.59.2026.12.01.14.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:27:51 -0800 (PST)
Date: Tue, 1 Dec 2026 22:27:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201222750.5f97992a@pumpkin>
In-Reply-To: <c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201111333.2bc36726@pumpkin>
	<c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_142754_334933_C778545C 
X-CRM114-Status: GOOD (  13.24  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAxIERlYyAyMDI2IDIzOjAzOjU1ICswMTAwCiJDaHJpc3RvcGhlIExlcm95IChDUyBH
Uk9VUCkiIDxjaGxlcm95QGtlcm5lbC5vcmc+IHdyb3RlOgoKPiBMZSAwMS8xMi8yMDI2IMOgIDEy
OjEzLCBEYXZpZCBMYWlnaHQgYSDDqWNyaXTCoDoKPiA+IE9uIE1vbiwgMzAgTm92IDIwMjYgMjA6
MjE6MzkgLTA4MDAKPiA+IFNvbmcgTGl1IDxzb25nQGtlcm5lbC5vcmc+IHdyb3RlOgo+ID4gICAK
PiA+PiBTaW5jZSBjb21taXQgNDU5NTllZTdhYTY0ICgiZnRyYWNlOiBEbyBub3QgZnVuY3Rpb24g
dHJhY2UgaW5saW5lZAo+ID4+IGZ1bmN0aW9ucyIpLCBldmVyeSBmdW5jdGlvbiBtYXJrZWQgaW5s
aW5lIGlzIGFsc28gbm90cmFjZS4gV2hlbiB0aGUKPiA+PiBjb21waWxlciBkb2VzIG5vdCBpbmxp
bmUgc3VjaCBhIGZ1bmN0aW9uLCB0aGUgb3V0LW9mLWxpbmUgY29weSBjYW5ub3QKPiA+PiBiZSB0
cmFjZWQgd2l0aCBmdHJhY2UsIGNhbm5vdCBiZSBhIEJQRiBmZW50cnkvZmV4aXQgdGFyZ2V0LCBh
bmQgY2Fubm90Cj4gPj4gYmUgbGl2ZXBhdGNoZWQuICAKPiA+IAo+ID4gVGhhdCBzZWVtcyBlbnRp
cmVseSByZWFzb25hYmxlIHRvIG1lLgo+ID4gQW55dGhpbmcgbWFya2VkIGlubGluZSBpcyByZWFs
bHkgZXhwZWN0ZWQgdG8gYmUgaW5saW5lZCAoZXZlbiBpZiB0aGUKPiA+IGNvbXBpbGVyIGRlY2lk
ZXMgb3RoZXJ3aXNlKS4gIAo+IAo+IE9idmlvdXNseSBub3QsIHNlZSBjb21taXQgNjBhM2NkZDA2
Mzk0ICgieDg2OiBhZGQgb3B0aW1pemVkIGlubGluaW5nIikKClRoYXQgaXMganVzdCBiZWNhdXNl
IHNvbWUgdGhpbmdzIGFyZSBtYXJrZWQgaW5saW5lIHRoYXQgcmVhbGx5IHNob3VsZG4ndCBiZS4K
QW5kIHRoZXkgYXJlIHN0aWxsIG1hcmtlZCBpbmxpbmUsIGFuZCB0aGUgY29kZSBhdXRob3IgcHJv
YmFibHkgZXhwZWN0ZWQgdGhlbQp0byBiZSBpbmxpbmVkLCB0aGF0IHBhdGNoIGp1c3QgbGV0cyB0
aGUgY29tcGlsZXIgbm90IGlubGluZSB0aGVtLgpJdCBoYXMgYWxzbyBmb3JjZWQgYSBsb3Qgb2Yg
b3RoZXIgY29kZSBiZSBtYXJrZWQgYWx3YXlzX2lubGluZSAKSSByZW1lbWJlciB0aGUgc2hlZXIg
YW1vdW50IG9mIG9iamVjdCBjb2RlIHRoYXQgc29tZSBsYXJnZSAodG9vIGxhcmdlKQpuZXN0ZWQg
I2RlZmluZXMgZ2VuZXJhdGVkIG9uIHRoZSBTWVNWIGtlcm5lbCAtIGlubGluZWQgYmxvYXQgaXNu
J3QgbmV3LgoKRGF2aWQKCj4gCj4gQ2hyaXN0b3BoZQoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1y
aXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcmlzY3YK
