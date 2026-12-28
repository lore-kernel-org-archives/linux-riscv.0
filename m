Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5DE606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 18:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Grjnj24V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+ZRRiKJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EdDIUTGMVnVH7VKp/98NNdaR31H+844767SDPz7xxWI=; b=Grjnj24VZ2dXqT3D7BOhLXZQ8d
	NvC08mvJ5RK78fq03e2ErUuTHemBLpSs7r5qT62uIYdzOJ3P1h6O9nvFo3S4KtAnJPve9Rrub0Bhk
	l+KiLovW4SKYjnTq4R0LR54Az8aNfqBWDmEUw7MlzcY30Pw65rYFiUadgySYYZM1mmc7Qy7fZTm6Y
	5O5DbxfH64uyZ7VdJlK0l3CU7oBmiF7g79Ufr5/x64OraFdf9AEPqJOP3fB3k0OI1O8AqSd02O+rq
	O4sv03wQ7SyYHNQwbKgR9+jtA+9W+8RkE8Q+/xJE9rJyT/vK6eis4+v/g0cgDv2L1o1sQWcqzQDS/
	lMHAoZwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFYV-00000002j0R-2CIZ;
	Mon, 28 Dec 2026 18:34:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFYU-00000002j0K-0Fy2
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 18:34:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 20FAA61372;
	Mon, 28 Dec 2026 18:34:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3D01F008B3;
	Mon, 28 Dec 2026 18:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482884;
	bh=lFG+R3YAWfUHpooyu5iTygTfewMb96VCtqhz5hIEoNk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O+ZRRiKJ1bgudBwkBwV8OF8Y32xW7SJ4k7b3SGsGYBFxUdM0kiNGIdvOM1u6cNhce
	 K5BxsIBYpTna8b0jWpdSfW6kiZTfD3oIBzOcPy/JTlyAyk32vX55RB1TYU5vO1If1b
	 zy27ewoc7oHnua3vq6JpqcmAbQChIalV8l4gQLCfMkxxdaN+FksRAWISLGdTaWGDuK
	 OhhqnNjXwKf2U9yFZ8ymnRXzFY5kc8QMSm1I8T79pD9yF4zw1SMfuwu0HTcsATWHHI
	 2Mvz00XNH1Tqva4Z+Qv0LvWetc1nW7awmmda3ijvODzDi8ZmNPIcVW8lDgvh6ds7jG
	 fYXXtivxjEcMw==
Date: Mon, 28 Dec 2026 10:34:43 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-crypto@vger.kernel.org, Jason@zx2c4.com, ardb@kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
Subject: Re: [RFC PATCH 0/5] riscv: Use Zbb and carry-less multiply in scalar
 crypto paths
Message-ID: <20261228183443.GF2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 04:50:17PM +0800, Zhanpeng Zhang wrote:
> Motivation
> ----------
> 
> RV64 CPUs can support the vector extension without providing the
> vector crypto instructions for GHASH or SHA-256. RVA23, for example,
> requires V but leaves those instructions optional.

Yes, and that's a bug in RVA23.  Vector crypto needs to be required.
The RISC-V people need to get their act together and stop the pointless
fragmentation into two completely different cryptography extensions.

- Eric

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
