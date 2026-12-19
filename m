Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976FA606A332
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 14:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o1QhaHeR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bOOks5O7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=t/UMZg7yiRenAFWMzyAGMm7CiKTputrwnmShJQV1RIU=; b=o1QhaHeRB2O5F7PxHFBjcGPYgK
	+0ApbNH3UU/sFOgBrOw8W7ub+G+9mn/47d7jYgkqTiNdZb7u7XvdnZQ2f5DrVKJRSJflRmqzjbN6a
	qk5jH1JEKKd6c85MdGYKusZVcEf8AuhmAciRQAXv3f57IKHNTSwVUZ4lADEo6/xInvGPEKlDx+dAf
	jdTlxaxYXEOR2n3ms6h/b3Ez7eaSYuOVLvt7fGQsws1OmrJZC/DxUhURfLlv36A9rqOTE8RkVWpSn
	U+M/gw3/8HqJUIfT87IgOBpFxuIzXOtTNOtdWfybfiKrX7BUUlvRJSCew2Rg3LtbH1CLH1fxe/ylP
	OGIW2DjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevkn-00000004zYS-17TM;
	Sat, 19 Dec 2026 14:49:45 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevkk-00000004zXa-1IZD
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 14:49:44 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso816848f8f.3
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 06:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797691780; x=1798296580; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
        b=bOOks5O7ZRkErklCdeNs7WhFqmYK4rN2F6vXgA0LSRa6AGxLkbGiRKJEOYs9rK/v4Y
         1cMIkACDlY8ANOMfzNCeiz8AI1BnmjKzr18x8M1+mveMO3fwa1MwKPQ+jfp/b0oiU0qj
         hoJH+UxUhwEEvpZ5F62vux68welGn6+sqfLSQCi/f7a4rgPN1xLOA3t++2DoP5I7w9pt
         9pvLc6SHaz7mzJ85k59NKi1l20eC5OpaPH+VyyjpcfFIX7Jx1oNaOqf8dTFOPtSxji8F
         yQnNe2C7jQCQ+s5BtYKEDtZECWKV5fQZmhjvzmQFcT63HPwE5mYgA1fTapk+xjfgK9tT
         AX+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691780; x=1798296580;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fpUrTTZU2F8VoKX1jhKV2Hp3eI7I3kU0vgXY7NkWQ3A=;
        b=LkmEQ6IoKyTW2c5VwjghOyX/A7xCv3GruJC6/Z+yq8j9hUOOwnxualXQIUuw3Tsoin
         EhQxTG9rMDOHWPI9Z/URcWzFG9zLeEF1NIFFOUdQPVJKaYRQHQqJGMiALwRTM/Q7lCUI
         fr29XbdOK/PZ/HXVaX0uCqJhaGPbkUciVE4agHpaVUgQEWefs6zu3PUOkPMZuxu19PeR
         j0qsuq55LAhz+Nqju/AWBru98yoNN3VCnPsKFfAyRBXIA+W+V3cPtZMAuI/cI31WiCRk
         QbA5EQzk0v39heC+gLvffZkca5BAArOSrsj73wh1KLStHmZWVGyJm+gqwC/5aMYKZ1Sq
         NiIA==
X-Forwarded-Encrypted: i=1; AL+hErGIrDabzmI/Jw9OwCyQ+0wjkSzPFibPSf7/6+f6g9yEhVfSAz9n/gPPN9bLWwdLB40N7ID5mujgwaD4hw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFeptAIV+A4t3mh7f0UOcn2vMtSMYn1wdGCy11W2ViuApwXRqnO
	jbgXwi3MtVIXm1qJ7eKIrs4mT4WI6r18lkquNA3KRC/XEMK1Ql76Hp1VSpuH43eQgwA=
X-Gm-Gg: AZFdTZd1zCreOpG0OiEBlfx/0O8G/IHm0+3z56e0zYWbGUpc2HRzuYBBd8RV01NL9qo
	eemnFZhLuG7+Hx1rYhSGyGkiBRCsIHVhzq4yzyxJiAu3CuzyX8Hguy0SiiAUFP1wnkuG06ETltC
	GOwQeJmUDMyXnAroASCqi9DZQvB22yeMrJSf+erNetrpAV1BChji6eYTueaSCIKlrO7ctzYfFcZ
	9qfHYy59NYswjZs77mKxNvgSmYzjWi/6FX2xCjlU2oUM2mj6k3EYCem1kpJnwoeyMC6eSKiB2L8
	zlfZqV0FCBqT5ecAUfyqVzyuV1Gw5eQFhyN617l4kd63k88dwFkzrxG9TZDAuKvuZ9LHT/vXnpl
	G4V+QO+64ImE2YfncgtWMJlziuPuaLrC5dqsh5zWnpncy7fOBVNYcjXbN5/nEHXEdrg23tOPwRB
	xNopOtY0+p8dRjhJtS61VVfLdYxcaVB4r48QekGnU0CIiAHRuw3x+Nw2/Ocwho+exvNcLgr4LAA
	oCbwO50wJD62tNfPRhsQJYQXNa2ZVnQc0DQGYWLYxqqn4k4To8EDlO3tPe8HuA+A6WyzMV772wj
	5ZNWIG5SmmmLAIUiDOptQ6iIjP1CuxuwTirFf14tx+nIZlIpyq8d/pV9
X-Received: by 2002:adf:e18d:0:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4eee38b9342mr3542681f8f.25.1797691780008;
        Sat, 19 Dec 2026 06:49:40 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm4240957f8f.33.2026.12.19.06.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:49:39 -0800 (PST)
Date: Sat, 19 Dec 2026 15:49:36 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, 
	kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	regressions@lists.linux.dev, linux-next@vger.kernel.org
Subject: [REGRESSION, next] build failure in commit 664c6a508d93
Message-ID: <ayaW_d8BYlI9X970@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_064942_435540_8AD8D382 
X-CRM114-Status: UNSURE (   8.01  )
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
Content-Type: multipart/mixed; boundary="===============0429860705017380757=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============0429860705017380757==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="kyhjju4lpvdomayh"
Content-Disposition: inline


--kyhjju4lpvdomayh
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [REGRESSION, next] build failure in commit 664c6a508d93
MIME-Version: 1.0

Hello,

starting with commit next-20261218~57^2~1 =3D 664c6a508d93 ("RISC-V: KVM:
Introduce gstage TLB flush and yield callbacks") (which is also in
next-20261217) a build failure is introduced for an ARCH=3Driscv allmodconf=
ig build:

  CC [M]  arch/riscv/kvm/mmu.o
arch/riscv/kvm/mmu.c: In function =E2=80=98kvm_arch_flush_shadow_memslot=E2=
=80=99:
arch/riscv/kvm/mmu.c:210:14: error: unused variable =E2=80=98flush=E2=80=99=
 [-Werror=3Dunused-variable]
  210 |         bool flush;
      |              ^~~~~

#regzbot introduced: 664c6a508d930cafd9d3c7d7d63d693eed30a180

The commit originates from

	https://github.com/kvm-riscv/linux.git riscv_kvm_next

and as of now is still in that branch.

The fix is to just remove that line.

I didn't find the mail thread where this commit originates, so this
report is sent in a new thread.

Best regards
Uwe

--kyhjju4lpvdomayh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsmmX0ACgkQj4D7WH0S
/k4V/gf/Xzkqa88GNyEmWlv98UUsg5tdvM/fftFW1mLsv0sr4zI7PevWd5RfDkye
iJspcHqfHtr6aqn+bAbHqxHO8iW35kzQsscRSiefjEgFpYMyS9tVvsAo7E/pIaE2
SibxvCd4hszOd4cfCOB/C2JL72GCTXHe+64KvyHFrpbF0Y5MM4mHoZ7GXQxO1Ae+
5s2ofOR59M7fDCw9MbpoeJS0b+oE7H0eVxndsWHvxtXvduQ8pIHEvm5v7A6ipWQR
U9d2034nUL9ZHz7LkJvtejheX+dD7Ke+ip5na+5DyaNNEG4ghXZauOriG/HUp4XB
UYdE5CKd3fgJ9P5mJfXObq8ukDamIA==
=XmFC
-----END PGP SIGNATURE-----

--kyhjju4lpvdomayh--


--===============0429860705017380757==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============0429860705017380757==--

