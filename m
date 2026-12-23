Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99AA606A333
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TCDuMJi4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bJbIFJJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VwLc4hP3W4F+IH3ShiabL0lkfy0+l9Dgn1ZGcn4p2LM=; b=TCDuMJi43U57mwdNSAEzaD1rit
	zcdxXdS5JUeWWqtUOolNax9eNIe480KQbG/kipwL54S3BZVvRQ6PUelQFm+4ra0BWQLvzjCJLaAy/
	bNWLLT/NJQb+zAM8+ifXlgJw3i6MHo3Y0x24/VlECJwNisWxGTGNp3g/mLCx+QLtb8g+qCNy5lAyO
	y1rJeEa1z8N6mY2jOH4srSdt8ihreGYS5tVVzE4SM8a+zbjKNNQ82kDDv2wN04cJY1IcCycQgYIAJ
	i5xTUyCeniSMQDAKC7FS8Ehaqgy0ZMxw8Ub8Rsg4dvOPKi2nCTmyiCYKct0gcnkUTIq0xNzSLx2TB
	5q5qdDuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIp7-0000000CuLi-1WYB;
	Wed, 23 Dec 2026 09:39:53 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIp4-0000000CuKm-1jXI
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 09:39:51 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3246285eec.0
        for <linux-riscv@lists.infradead.org>; Wed, 23 Dec 2026 01:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798018789; x=1798623589; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
        b=bJbIFJJU+myK+kFUQ/KPANhig9oH3ErIWAA9DCXIjaGizKPjzkCCywE8mGgcG1Rt52
         7PzsAwTihWa1YOpguMdjE98ua6B6yCZmYVMySMc8jp3EOgwv+gG9YvwI7P0Q0io2eZia
         QLLwzRYmqhiMhVNbofehoBJ08p8tGd5e93bOCu/6KHsZ1CcPQS/Bflv83OhjlrdmrPjP
         G0T/oomrmvwsefElIBCmk6+M04sxmG1+VtgHz2NYs7owZhM2/sU18qE7GDVE4CZztaBI
         e3x9XC5dGeT6xZO4u0znPnVa7fg/kyXvQX0xJYQlHgaXktFBX5u/y/PHwqHBb26cXnxj
         CApw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018789; x=1798623589;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
        b=vhHE0ZM/6cw1YFO2F1QTY0iHoGIPYQ9CeUAVqSI2nrWWaGx/PpuNQFn3TATOr8WUYs
         HYM7fLWuRft+jRPqzjFw3fOiCHAYE1s9LdswUOPM7Qf5HzJkfDFFx7TNDl8af6XjO1Bd
         0RI+n2sJlWXyc3woBWlnG742UNK86ShXUERAjOeusIleiiko8oyxI2Y6kZJvqaa9HN1l
         JC5k9jwj1peDJIteXAKmQkDy5vfs8aAEUv0yPl0TRlPeWaYZfnYyWZcdvjKXvZkPWyMy
         TUMT8mq6F1tQqjx78+vp7/ytePlfY+WPL1CKmJnuBeSFICwpAUWVZgbHtvhbl2ekbP4T
         CNuQ==
X-Gm-Message-State: AB4q+uFd5m5NMpf2sULqCVVhfrzC16CPQTfdtNny0wPV8lzpsvq2yKh0
	P1S0PdFIdsIhmeUq/VNaCdH1dGQRvJCc2yUUVe4iprdm6HDq8AiDy59i8f3c8DEuNJK+9qDbGrD
	xxqra
X-Gm-Gg: AZFdTZfFy6X3vfEedvTBKqOh1yNZzYa23RmeNtaVcXxDlICTSJjJ38F9jdo3K0v12i6
	E8EXB/myMl12YLt0+iDbOYJhyhLNkvvyIyLpD+9nEGJnax6aprplwSb1q95yfl+GIgjR/1JDYRX
	BreRbizyys0y/FC6YAfaiXyjd6Nocz2gI0gZeISl5aaxJ7p3JDYK9QNz1mu4qhdZ3DkgqKeXl6b
	NxEv54EtKL31d3S51Z+pw95pTtZ9EY5JokhKb7p/TmCEvd0w2PbPW4YkMaIEZUJcqchNe5jZnhr
	zUcUqw+illlTr4YggSh0p3MF+QjK9lECfUfS5gXHHXUM51Z27dZL7/vR9vSAlIdaEJmvks6KnrP
	yOaBsZq4v56YnuQI3FFRVwLRlN6Uiv4QLQntIg0cvSGjbNzVOVYPc8m1f9hvij+xMRx9ZEyvYqm
	1fVVDJn9M2P2s8abnG5JoIAc9YH1wW47Z5cEgndjjX4wjUjRB+CfD3S1HAHIj1jWMcK0+Ugn2ku
	m6aO2poTricQxV255dW/9i25yvWLRsXkNOZ1a9PEHoCYmcnx+BkBBMCyT7ZSrws9RtJYjz7G6kC
	O+dbyzS6LxVsPIDXhUZzcNgFiHgEA5IUwXiOdz9e9mAktqAdMkpZXcWnr+8/FJLM7vHwS+py49f
	2sEwTq3PqYCvKBNUuFp3nxW3+MA==
X-Received: by 2002:a05:7300:7256:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-38b2787c522mr5262789eec.7.1798018789295;
        Wed, 23 Dec 2026 01:39:49 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm43172540eec.26.2026.12.23.01.39.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 01:39:48 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: clement.leger@linux.dev
Cc: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	anup@brainfault.org,
	alex@ghiti.fr,
	atish.patra@linux.dev,
	himanshu.chauhan@oss.qualcomm.com
Subject: Re: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
Date: Wed, 23 Dec 2026 17:39:15 +0800
Message-ID: <20261223093939.46798-2-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220140727.1258131-8-clement.leger@linux.dev>
References: <20261220140727.1258131-8-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_013950_456908_D8A8C019 
X-CRM114-Status: UNSURE (   4.86  )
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
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2zDqW1lbnQsCgpEaWQgeW91IHRlc3QgdGhpcyB3aXRoIFBNVSBvdmVyZmxvd3MgZGVsaXZl
cmVkIHZpYSBTU0Ugb24gdGhlIGhvc3QKYXMgd2VsbCwgb3Igd2l0aCB0aGUgaG9zdCB1c2luZyB0
aGUgcmVndWxhciBQTVUgaW50ZXJydXB0PwoKV2hlbiBhIGhvc3QgUE1VIFNTRSBpbnRlcnJ1cHRz
IGEgZ3Vlc3QsIHJ2cG11X292Zl9oYW5kbGVyKCkgdXBkYXRlcwp0aGUgY291bnRlciBhbmQgcGVy
aW9kIGJ1dCBza2lwcyBwZXJmX2V2ZW50X292ZXJmbG93KCkuIFRoYXQgYWxzbwpza2lwcyBrdm1f
cmlzY3ZfcG11X292ZXJmbG93KCkgZm9yIGEgS1ZNLW93bmVkIGV2ZW50LCBzbyBuZWl0aGVyCnRo
ZSBndWVzdCBTU0UgaW5qZWN0aW9uIG5vciB0aGUgSVJRIGZhbGxiYWNrIGhlcmUgZ2V0cyBhIGNo
YW5jZQp0byBydW4gZm9yIHRoYXQgb3ZlcmZsb3cuCgpIb3cgYWJvdXQgaGFuZGxpbmcgS1ZNLW93
bmVkIGV2ZW50cyBzZXBhcmF0ZWx5IHdoaWxlIGtlZXBpbmcgdGhlCmd1ZXN0IHNhbXBsZSBmaWx0
ZXIgZm9yIGhvc3QgcGVyZiBldmVudHM/IEkgY2FuIGhlbHAgd2l0aCB0aGUgaG9zdApQTVUgc2lk
ZSBhbmQgdGVzdCBib3RoIGRlbGl2ZXJ5IG1vZGVzIHdpdGggeW91LgoKVGhhbmtzLApaaGFucGVu
ZwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
cmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
