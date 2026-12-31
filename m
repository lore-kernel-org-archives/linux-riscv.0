Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2029606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 14:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h8ieHWYt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wum5gaEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SQpHY/k0PrPbCmVlYDGclDBn4PnPPSH88/yuxbqxtg8=; b=h8ieHWYtkx+UojYJq1o9U6blAp
	wB4zm7Q2qrXe5prnNoOEIGjKdTjf/MjbUNCRYiPyF2ogtGHYag9IZbP7f2E1WOKHv2dSQRvZhf1Oq
	BlOwKO29x7yM0/UYXp0HiKk0Na4tAyCIPsT5qzkggILUUtOQLZytDvcHCakuoVxYHtNsinqa55ERI
	39njLKtCKX2vDdROQPmEPIWRBQwtcWVixhna8KQ6UupyvpUeKxsnFEhXqZiFl32M3IjWTftzOe1kl
	1Vp6zMcO5U8xYBZUbJwusWmLH0fHl63LMjLk90gu83oMJ7Jf/xHEBk7SBiI2syIwPg701F9GEvZVT
	d3lCJrng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHLS-00000000CMA-3tCb;
	Thu, 31 Dec 2026 14:41:34 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHLQ-00000000CLl-34GZ
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 14:41:34 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f16f23042fso2051425f8f.0
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 06:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728091; x=1799332891; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
        b=wum5gaEhooRmf+aKcJudjXF8NXdrsn7ffnsmJhKI5RWZXByMOwyGb9ec42hkVHczD6
         Byr4X5ScqDIptRZySBFUSeI5sL5xe/xmF7qoQkBzdqv/8wWjqPHDFaMoF1xKVuWD0nZ9
         rDZ02udcIB1Rq45umpqMMs4HPyRgI6tiebTQgaF2YTGJbTN/JqkBdHCZnDQ5bL8/CwSP
         3SuNDWUR6Z+vjd6aPpwp0wAuN8aMPflOzK9/2q2K9XJ7gQ42R9f08EPLWXV2ZhBDiN4M
         Z6hGh6WKgeB2kQW8Vi1zSrBoHesCSnnjPFLMT/Oa5hNSJmrX/jYkyuk8oHqWevAKd+Cz
         mLFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728091; x=1799332891;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNnTwnvfGGDY7EZWJ6jGmd7Yo8+8GdRztiLyX9f1/cY=;
        b=NUY+QdDsV+1LbkJ9aJinVE+uWmPUIobKBTZz++Lszp2qVzVUaENKZgeltbMulYhPjY
         89YisP3waAsnOfKgyCP2CoaEXwWZl1NIqYwAXPAO87hYmhB8i9TBqnUQ3V85GpZbIASx
         Zr7AcyVSWa2U8qPiJ7PUAPQLqm+Z12tzi16dCkGnVZNW+frYmysc4f3SNyH6GIlBuR1l
         Werw1YHWZT2HLJk6c3Inoh1lnNkIHWtAtgdifzLdXpGX5qHwUNeCbYpI5YEhO042899n
         +TCxrkEUOk/ID7NdW+koKzAPhwidq9CKlCU+FyE03zE1JXpXZlWZE4Ead+Yg69h6ui+k
         IyUg==
X-Forwarded-Encrypted: i=1; AL+hErHmKlk0ncOh11uE5xh0F00xUpeBTri/2f2cjrWidCJ6BfFTcY+jSEi/xZbrC6z2Vy1Q0X8FqQJmmZ3Vag==@lists.infradead.org
X-Gm-Message-State: AB4q+uFgw8rGqm9uEl507Gi+uXuy8VQWA5KDPkQPyW3/S74aGAaquIq8
	mw0x1nllSgPxVXe9MqsYGiDk6aUI2XEQwYcsD3cpzLd2zCZttvUsWJqe
X-Gm-Gg: AZFdTZceqplXwuI7+AZQGipYlD0tnH/qODiF+tvqks3F1cTWiV9BD7/667iGha6gwLS
	htXiwncV9BMsGKlu5kN70wecx92fpWWk7IPRAxhlhcuC2YKJcc9rYZAoitp/ZM9dc8rjby/dVnV
	lhAFhGOFL7LVYwBesw552BkCrMOxsJKJGjNrsteyUmwwTd92w1oU/FeuZnuFXIb7qrh6BNBQezI
	y3jecCH2m/1LzAEDT0wLOAfClGBabNXBIEdnuNtqlRyv0WL1yia4S8GMEpVyQlPel5g73eqevo/
	Zeg9GsBikNbiuEmwmPb+u1Gna5rxEuVWGnAKeYw+35b0FQv9PWxfxKGp9bblXte25Y4EJVgbOTz
	iLqW1n360saTIRvNsm7JSs2rOjbD+KGRFjxU6LjwyjQjVyslSLwUj024eg7aOVBIaC1BcYs/j1d
	NKOEw1T36TNCbQ2sYMGCDLv6vsYrrY16bd6sMqbF3YwF7oXL/eiBzQ4A8S0Q62ygbbUst4xlgx/
	jLWqjIyH7aFcpleggvnm0AkbsdHoZ3QcKieqzehVkmkTiWD78K0HSc7OJHNtt+wir2Mfxa5pfxe
	yHEFAjuYTf6NAmSklRUhiKmLL3vL1W8GvcITsjDMZ1wa31A+YgAxxv4fTw3hSwai6N555BZ/lsG
	iKHF/GJ1Cbnrl3w79WdFDDpCgpskFphIeFF684ZiGaw1cDS2o/7/Azg==
X-Received: by 2002:a5d:5f47:0:b0:4ef:f30f:28ed with SMTP id ffacd0b85a97d-4f00e1e60femr46161494f8f.53.1798728090747;
        Thu, 31 Dec 2026 06:41:30 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm75844127f8f.58.2026.12.31.06.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:41:30 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 4/9] tee: optee: add RPMI shared-memory and parameter support
Date: Thu, 31 Dec 2026 14:41:22 +0000
Message-ID: <T8-RPMI-review-p4-5f932228c0c3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-4-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-4-975b574667e2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_064132_777364_57C028D0 
X-CRM114-Status: UNSURE (   8.54  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW1pcnJlemEsCgo+ICsJcmMgPSBpZGFfYWxsb2NfbWluKCZvcHRlZS0+cnBtaS5ub25jZV9p
ZGEsIDEsIEdGUF9LRVJORUwpOwoKQW4gSURBIGhhbmRzIG91dCB0aGUgbG93ZXN0IGZyZWUgSUQs
IGFuZCB0aGUgbm9uY2UgaXMgZnJlZWQgd2hlbiB0aGUKcGFyY2VsIGlzIHJlY2xhaW1lZC4gU28g
YSBuZXcgcGFyY2VsIGNhbiBnZXQgdGhlIG5vbmNlIHRoYXQgd2FzIGp1c3QKZnJlZWQuIElmIHRo
ZSBmaXJtd2FyZSByZXVzZXMgdGhlIHBhcmNlbCBJRCB0b28gKEkgZG9uJ3Qga25vdyBpdHMKcG9s
aWN5KSwgdGhlIG9sZCBhbmQgdGhlIG5ldyBwYXJjZWwgaGF2ZSB0aGUgc2FtZSBnbG9iYWxfaWQu
CgpUaGUgY2hhbmdlbG9nIHNheXMgdGhlIHJldXNlIGlzIG9uIHB1cnBvc2UsIGJ1dCB0aGlzIGlz
IHRoZSBjb2xsaXNpb24gaW4KdGhlIHNwZWMgdGV4dCBKZW5zIHF1b3RlZCBvbiB2Miwgd2hlcmUg
aGUgYXNrZWQgZm9yIGEgbmV3IG5vbmNlIHdpdGggZWFjaApwYXJjZWwuIFdvdWxkIGEgY291bnRl
ciB0aGF0IHNraXBzIDAgZG8/IEkgdGhpbmsgaWRhX2Rlc3Ryb3koKSBhbmQgdGhlCmJyYW5jaGVz
IHRoYXQga2VlcCB0aGUgbm9uY2UgY291bGQgdGhlbiBnby4KCkkgb25seSByZWFkIHRoZSBjb2Rl
LCBJIGhhdmVuJ3QgYnVpbHQgb3IgcnVuIGFueXRoaW5nLgoKVGhhbmtzLApKb8OjbwoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFp
bGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
