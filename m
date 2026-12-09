Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB25606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 02:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VFXQo/0S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=QboPpMQv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:To:From:Subject:Message-Id:Date:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bv28PE4cXLXQ44QOh2Gvo2/HRqgUrMNmq2n7n5fAviA=; b=VFXQo/0SrRE9tmgDIlZy6Drb0Y
	9B/MPme14Pk5Ho74UZT6qzR4hWF16nFZkYXDnE350+XoBP1lVGY1dBZzR+YSmZyJQbyFk6Ns0u3FS
	UpqO/9ICPKLrmzNPGbU9YUgqzAzSgODEpl1B6D6RKNBJBMv8JqRcl+nEJNtIoJfryxz+qtUEwFfVJ
	tjZcYrk7Gs7S7sL4P8rzQCu1NtSErmRMrnTTYfJWrxBnT4q8kM/zvcjome5WlWBIRfZ8wsJWcjsdB
	7lQnobm8wTXZWvoqa9nQFGAlwkMfdyw5n1wXgoWTJ2OmOYo2c18W2HpBGP80BqQDsIOCx7O+V9jLJ
	Lik1D5pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7nW-0000000AlT7-3Sxt;
	Wed, 09 Dec 2026 02:52:56 +0000
Received: from smtpbgeu1.qq.com ([52.59.177.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7nP-0000000AlJb-2FN7
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 02:52:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796784730;
	bh=UDjBvirW/sHQoNMBEMowT/5wMTJGaH1cCkWcABU/hKI=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=QboPpMQvgG/xOk7bSw3dECuIVSXrfLQHnb4aUHpT7KWb21PvHZrkTaISf2hfW4+So
	 RzYWeBFSKK+lhVH6zDC6Vb5zgEN+KSOqiffzXfevK6Yrb0U97qK42fnSIPoUF2y6mL
	 NLZmwDHJURG6DL91n/dKxFnpx2ToJbdYWE6dC50c=
X-QQ-mid: zesmtpgz9t1796784728t94cc52ed
X-QQ-Originating-IP: rjLGfma4UEwrlmn+f8ZvHtlE1X2iUr7RdtQoz48J77M=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 10:52:06 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10002822700425507066
EX-QQ-RecipientCnt: 19
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:05 +0000
Message-Id: <DNFV0ZNRGNSQ.10IINVDW3KUW@linux.spacemit.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: timer: Add SpacemiT K1 timer
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>
X-Mailer: aerc 0.21.0-reader-ipc6
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com> <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com> <20261207-excellent-lovely-rook-dad16c@quoll>
In-Reply-To: <20261207-excellent-lovely-rook-dad16c@quoll>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MEYPBih2KuP9yx/E48b44ONKaMtSqN6Kym7ADHGGWHLgJlAcG0Xijxag
	x/odg8zOh5a+yqYw1aNV0GZ8iVLf56gkjkhpkqmgkEZieGT3K1vJ9aspVNWGMDunVEjHbfd
	bXS0C6N79JkLHU9mCRIctWSLuReyRalawhDMX8A8E58ZcZLdrqkU5iMq5QoMFmSKXWp+IoX
	AZkSSAfGy+NYYiZhxe30hpU35qX0Msh9ZSZNG2SYA6EH7h5YnRk+H+EN8vSB8y16dpNUQxi
	zsshd1hewzLmbE6SwQ7mdM+seH3dKJtqwALebKlbMJtzhv8UNP5qzTDX70f/K6uTFlCHIL/
	HgEGOXEMuqOlj2c8dzBEOrp7a9wmF1KvskzXvH8bP6OVBOc7goo5oS2Xow/UdLmhZzMufuc
	q+AlElmAt5CkWIxJ/qqjT0w1NuwUnH9kBCCc5diCoLimkk+YGYJ6zDso1D7ENdudYIO2XLE
	c9vdacJ78ZKfYgs7EZJK2jD9IdBzpUrMm03NBrkfTxe8fkUDKp3vcVasU337ddOy8V+Cbfl
	JNyGoXuoU0ONajDASB+Cl2SYxwPf2qvVc6EO4kmHI906WtVH56xGQkA0P2W5LOtY0uA+xl+
	8uUfwa4cE5XfDgOd4DXZXw0Lwp1rJm7R5/6Epz8BMt6lT1BtvMmS4O+qbCETz1K4z4XUeev
	MQ3MHgerdtKJe5iBrVrel4mivjZ6CIeeFsmddImgh8qSGlwkqmUrlf8c+0N6cwFCId4jsTC
	1PfsALUCqcpDp1KvxeFKoZESP8Lfh5aNe9G49G3UWujRsNhFjVgLxr7FJcBAGC4O+liGmLe
	k10ntcqsyoeucILAZZbJnNC0LYKVKb8RBiCq0H9YMcTKJa00Zg5Z+4YyKKbNhKugCH9Fml1
	EwdE+wjotTI24n9ECdP0D2CkBPHsZfl05Nmuz9aZ2CJIUTevtmKJiN0flFUorikm7/QjaOw
	xbOVld1DexG1OhgJ7fvatEezcvo/LlOH3kA4cY1o/oa9tcilfzs0c8SFkP5J2UCsDxslx57
	xvTVyxPcj3ctfnVcLYNjUdpQ6zIn25a0q4Uz3Q59n7SWSADEdtEFD6z2piO1eJOTjoi9waS
	1uGoY9cKpyM
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_185244_671575_ABED4A38 
X-CRM114-Status: UNSURE (   7.48  )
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
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Albert
 Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org, Daniel Lezcano <daniel.lezcano@kernel.org>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>, Thomas Gleixner <tglx@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Yixun Lan <dlan@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, spacemit@lists.linux.dev, Paul
 Walmsley <pjw@kernel.org>, Iker
 Pedrosa <ikerpedrosam@gmail.com>
Content-Type: multipart/mixed; boundary="===============8306244636583494217=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8306244636583494217==
Content-Type: multipart/signed;
 boundary=404503c7df6fa3100481b2996bd4e958b4307d3cd8aafc2738eccd0b6aa9;
 micalg=pgp-sha512; protocol="application/pgp-signature"

--404503c7df6fa3100481b2996bd4e958b4307d3cd8aafc2738eccd0b6aa9
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 4:12 AM GMT, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 06:01:31AM +0000, Troy Mitchell wrote:
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    items:
>> +      - description: Functional clock
>> +      - description: APB bus clock
>> +
>> +  clock-names:
>> +    items:
>> +      - const: func
>> +      - const: bus
>> +
>> +  interrupts:
>> +    minItems: 1
>
> Either your DTS is incomplete or commit msg misses explanation why this
> is flexible.

Thanks for you pointing it out. I'll use maxItems here in the next version.


--=20
Troy Mitchell


--404503c7df6fa3100481b2996bd4e958b4307d3cd8aafc2738eccd0b6aa9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaxjCVSEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC+l3wD+Od3FnbFa1eXv
tp5R7frTGruKTM9Zae0gTiF0rVINap4BAJw67V7TCDXkQSPdLzVQEOg5w2g9Rkhy
R0bIAtfI3TcE
=E1Vh
-----END PGP SIGNATURE-----

--404503c7df6fa3100481b2996bd4e958b4307d3cd8aafc2738eccd0b6aa9--


--===============8306244636583494217==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============8306244636583494217==--

