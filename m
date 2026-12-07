Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631B0606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Al2iuMkl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZO5u9tCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=etmn3J9MIiDthsrGQHBhHWeGtIPaVogC/0UEKkxlEPI=; b=Al2iuMkljGD3xkXTd3qbXnUcNn
	oZf8n1yssHq+F5/mHGUikyhz5YNQBCIH5obhsa48Ye42eyDTwbFXK7fa860uBBKeUAC29a/fd737o
	prpnMY1D385OKjImBIU8cTLoKu4/B7W8Kau95OCYS0A0NmHVMR43EQfgjNGuKcbZnevpBbKStEmSf
	Kui0OHk/GYV20FdbhMebrkwkfjK7b7NoxLJ+EtKARYPxR/xnPvPmXsqHxS77bj5mpeX/tGrJsNC8A
	0Oh5/7npwwugxWNkS3DQa8PTeeMJ9Lj7c5beBGPege/TPqIBKDiI9OV3+wLJ3GgUFUylzePvbSosw
	VRu8YVgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVtU-00000005EgB-3ES5;
	Mon, 07 Dec 2026 10:24:28 +0000
Received: from mail-dy2-x01.google.com ([2607:f8b0:4864:36::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVt8-00000005EcV-2IkF
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 10:24:28 +0000
Received: by mail-dy2-x01.google.com with SMTP id 5a478bee46e88-38753d0732aso1291403eec.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639046; x=1797243846; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5GeawpLjpB4AMZ4i9zC8qcfRhApE4XLJr63joX5hfCk=;
        b=ZO5u9tCRUpkZlDyJHgoj//xVfqxGHPbXHqbL3SESaktI5Wlby3Ib6MRoh+7jhfIS4S
         dvTCEx3y8DNBmaZDCk4iy3eq+zSsneRgtuojUMeYHmxn65gZSaq/0LvN/9S0RcTgZUJD
         zuloCf2VsVJeboLJzQbVmJDzPefoC4HKmMk3tl5LN5LoKzKvzf30n4scXv+eZDFZJd5d
         poDa3Il+ZJcDEBMcWAl5coYKx2JmOYBk4djZJVFX3LNVGCCNK5/1DmnmNJkCgqaQSHF2
         okm0ZN9fKqsrfHK3ncU0FEpSnV8vtABJsMLivp2vS6dlIywUC3j6a+ZD2Prrfn7QIFoB
         7Ewg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639046; x=1797243846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5GeawpLjpB4AMZ4i9zC8qcfRhApE4XLJr63joX5hfCk=;
        b=HQZenkZdYYGiTY0Ud7Dl4sEKCAg4NZ36MVKyrb8seOCEje1DD1mmzipZ5jlQWsDur3
         UDp0KdHRS+y7+Xrfebud53x0wwYPnax23RSpWfBx56BFoQDyXE4P8cxcd6WoYtSVir8b
         ooOzsjIUnyc8GTqfAy32zyc3V13QExzYj3C9WzSm/u7qS/QX/0ZLSXBxZ3yiZjQYmCYs
         bU4cu7LbVsWqQO+B87tZC3ZjoVQPyq94m37Zssm5MEFOQl1WIakHXgN1sSF9025bBxsq
         cuR/XqMHOS6EM13QlC5s8fsJr5gRFBaGP4ZfE1xf3JF5CR9Gs5US2LRmhGJNUhFlj6Rb
         2L5A==
X-Forwarded-Encrypted: i=1; AL+hErElOdtQS07lsZperKLKmTf4MpAbPpWVrfMJK81YMkUMu7YzFlDxRaCfLEQrBEBVTqvK58E2541bhhUVzA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8l/yTF7ExaOi01T/ZDSRN2tjoIKyO46JT0raMG6u5z2NdAp/5D
	2ldivAajh90tXj3lm5RPEtpN1M/3RBzq2jLA3R6JNRxutYeKew+G6PEw/K6kB2D+7r2FQA==
X-Gm-Gg: AZFdTZen7czZ/7ue/aR/YemukbI8SqHZQjkGKwUiWdOgJ56hSuzGFAcuLgcA2bYStb7
	4w7L6oH8SHhEhM13jjK+yIFMWH8HrmDWIniYW4VAGQH5OSZZJcjlnfWarQG8dXu5i4WBJ/L7uWD
	A6ppk+QmG4HRsGZWnCtX4JNRBPm66aSRcdDWy1CcyBNDxdbc9vCmhcVP1Z/w4AzcNKP+sBZcMYP
	D4i+fiUNjt+ShqEgyxFRhnmkzYZW9tjE9bwV4PtXfS+bdVYGr12jWNSz0xCHjf/xFxcJQ+3E6SQ
	DY50xLKBxofWtPIkj1iizPsnQsclolTJgw0ICsqkwZJ2ZwcoorbeNJ8vUDpUs2HLmGmEKwnXTEf
	5kW0NvYa57v4sudvsT0nFA6GZE8dQw69mEdEzJOrNMrfsX8mysE/N5zQO8EBsjh2diplggqalHY
	7vTu0qXjeHYU5hv+rk/QXNcCiLDIVkBIafJCDVQIQnlIdwidwR0bdDTX/LBTTpWrGH91Wbtgg+n
	oyKKx3ek9UfV/asV/mj1Pz8YRCgybK5Lf9kPWE/RfGBQDnNUAMcqNmTYL1ElPeAu52W71V7l9R1
	9JX5MpyePZbcWdhZ81iYU6ylBm6rP33UfYQ1b618vwK5QH55UAkmDDS0tYRYfNjsd1tusVQGNkL
	C+XhzzGTye7nHhkXW2679t9atn7MTcA==
X-Received: by 2002:a05:693c:41ce:20b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-38751fe4bc4mr11221621eec.4.1796639045444;
        Mon, 07 Dec 2026 02:24:05 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm46873157eec.0.2026.12.07.02.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:24:05 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] riscv: misaligned: Do not decode cm.push as c.fsdsp without Zcd
Date: Mon,  7 Dec 2026 10:24:01 +0000
Message-ID: <20261207102401.3998595-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <69e7d0d7-d0c3-433d-bebb-c82eefdbfe38@linux.dev>
References: <69e7d0d7-d0c3-433d-bebb-c82eefdbfe38@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_022406_586465_CCF8A027 
X-CRM114-Status: UNSURE (   9.15  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2zDqW1lbnQsCgpUaGFua3MgZm9yIGxvb2tpbmcgYXQgaXQgYWdhaW4uCgpSaWdodCwgWmNt
cCBhbmQgWmNtdCBhcmUgbm90IGV4cG9zZWQgdG9kYXksIGFuZCBJIGRvIG5vdCBrbm93IG9mIGEK
TGludXgtY2FwYWJsZSBjb3JlIHdpdGggWmNtcC4gVGhpcyBwYXRjaCBkb2VzIG5vdCBkZXBlbmQg
b24gdGhhdCwKdGhvdWdoLiBjLmZzZHNwIGlzIGEgWmNkIGluc3RydWN0aW9uLCBhbmQgdGhlIGVt
dWxhdG9yIHNob3VsZCBub3QKZW11bGF0ZSBpdCBvbiBhIGhhcnQgd2l0aG91dCBaY2QsIHdoYXRl
dmVyIGVsc2UgdGhlIGVuY29kaW5nIG1lYW5zCnRoZXJlLiBPbiBzdWNoIGEgaGFydCB0aGUgZW5j
b2RpbmcgY2FuIG9ubHkgcmVhY2ggdGhlIGVtdWxhdG9yIGFzIGEKbWlzYWxpZ25lZCBzdG9yZSBp
ZiBpdCBpcyBhIFpjbXAgY20ucHVzaCwgYW5kIHRvZGF5IHRoYXQgc2lsZW50bHkKY29ycnVwdHMg
dGhlIHN0YWNrIGluc3RlYWQgb2Ygc2VuZGluZyBTSUdCVVMuIFJJU0NWX0lTQV9FWFRfWkNEIGlz
CmFscmVhZHkgZGV0ZWN0ZWQsIHNvIHRoZSBjaGVjayBuZWVkcyBub3RoaW5nIG5ldy4KCklmIHlv
dSB3b3VsZCBsaWtlIFpjbXAgYW5kIFpjbXQgZGVzY3JpYmVkIHByb3Blcmx5LCBJIGNhbiBzZW5k
IGEKc2VwYXJhdGUgc2VyaWVzIHRoYXQgYWRkcyB0aGVtIHRvIGNwdWZlYXR1cmUuYyB3aXRoIHZh
bGlkYXRlIGNhbGxiYWNrcwooYm90aCBuZWVkIFpjYSBhbmQgYXJlIGluY29tcGF0aWJsZSB3aXRo
IFpjZCksIGV4cG9zZXMgdGhlbSB0aHJvdWdoCmh3cHJvYmUsIGFuZCBsZXRzIHRoZSBzZWxmdGVz
dCB1c2UgdGhhdCBpbnN0ZWFkIG9mIHByb2JpbmcgdGhlCmluc3RydWN0aW9uLiBXb3VsZCB0aGF0
IGJlIHVzZWZ1bCwgb3Igd291bGQgeW91IHJhdGhlciBrZWVwIFpjbXAgb3V0Cm9mIExpbnV4PwoK
VGhhbmtzLApaaWh1aQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1y
aXNjdgo=
