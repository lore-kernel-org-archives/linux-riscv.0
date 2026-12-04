Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26E6606A684
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 03:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GVgewyd9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=oc60WW3Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:From:Subject:To:Message-Id:Date:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EqdeP/9T1TK2YQ6hx7up+tmQCRZ2l3TFr/q8Esm8ZXM=; b=GVgewyd9lf4LpQWGVIojpuIM8o
	8QJU9DakNWv6eHmDJY/zgWvdJEdXlF/pAjVrDTzAA8GgWliK1jALRLAIhx9yr8EM3BpIdyJTbcSS7
	FmrM2qoJuC4m1OyR78JJriSXm6O+Kv+kEnVlmBLryFn8nhf67V0DA1Mpgl4miSjZuffaK8KJ1pQVA
	b5VV6lvg6Isj+ZviqllEfWdQmOr1MhAFYNzT/HClYyCAvlngy4fCyKrKWSQI1ZFpjbPTIBkCD/erz
	7GvinMOcOH/hE5xl0Q+cb7ynuMbIKECZ4riIgoVUV3INOfC+osNgm8NY0BYYnUJS/gBIeBkx5rCiW
	wy0nR9Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK4u-0000000GXfg-3n2h;
	Fri, 04 Dec 2026 03:35:20 +0000
Received: from smtpbgsg1.qq.com ([54.254.200.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZK4q-0000000GXcJ-1H7C
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 03:35:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796355294;
	bh=7btlTHEvxSIaINcedsse8aYuOpMelHg1vm3/6BK6Q/4=;
	h=Mime-Version:Date:Message-Id:To:Subject:From;
	b=oc60WW3ZxTU77ckZBbDuA2NVEJcUiTv2p2u89aeaRzLyXktH1T8QMuPCuuWY9+Tkr
	 90RuKUELl1Fj03qtPf5fM4cAitELVodON1TEG9frqPTCY6LILvQRYmd/OTRJ2YcJvW
	 r91iDCNgGglAclJUhh/KlbOUrsCPnJXp1lj0qI9U=
X-QQ-mid: zesmtpsz8t1796355287tc1c5fcd9
X-QQ-Originating-IP: sZrMZKAyMyC6p06yo4b2IFDAAwDVXuSWWiV43etwP/U=
Received: from = ( [183.48.244.222])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 11:34:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2147504190371659535
EX-QQ-RecipientCnt: 20
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Fri, 04 Dec 2026 03:34:44 +0000
Message-Id: <DNBMSX1298IG.189SASQWTB5M0@linux.spacemit.com>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>
Subject: Re: [PATCH v4 1/5] dt-bindings: timer: Add SpacemiT K1 timer
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
X-Mailer: aerc 0.21.0-reader-ipc6
References: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com> <20261201-spacemit-soc-timer-v4-1-738bd5a1f8ec@linux.spacemit.com> <54842438-6569-4144-a63a-ba6ee04d3dfd@kernel.org> <DNA0STECN4Y5.333G3CELZSPL2@linux.spacemit.com> <ff361636-cb9f-44ad-801b-ee129cf4bba1@kernel.org>
In-Reply-To: <ff361636-cb9f-44ad-801b-ee129cf4bba1@kernel.org>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MMnP0fEUKo/hGfH3U42gIzlower6mBUXvlRrY2ayz66F+GS3H0ruhsKM
	OMOE+iQSUpgtHdQwpHt8znGUyDvN3ihR16XFCtTvvL+KDoGUkqrCrmfkx5Nu8XiUslt2RWK
	iUVuTW+QaCMpAt/LBjHHBhbkAedDVEtXvWxSM1AUinHIlW0sN+QEm8trzRGptkO82FE5I3G
	gll7mN62tHcGCrst3rHC/QEner9p1Ke4nzx4yfBj1rgw4lSxYnZo2BRG5t2dPWa3XJOaaCV
	NbgaTuZ2ZmoTL5Zz1ZcP+m96KFsCyNT1LBnI5DuLSIyYiIOH0wboLBcZzBRjFQeBMQybptV
	pX3PtAtXN4+lpopfPM7xz0GJv6FRCTd2sVzST/SXoKULalp7hLe07EPrGCuHxQv9nPA4ele
	MEweFHnYl3dcNKRMWc9ZKWoTAhpCyn8qVebySWLny7Bh5KlGe8QrxjBeE93eVAp2DJAk8hg
	EIoEIYWlVB0L+1ogMsYHN+sEbLhTtODQSnEKm5Ow7NI9RE39WCq8x5OpP91+TpvJ3Moqmkl
	QN2C3MjOQqjsq32xG0yxuFv0E3a4f2/anFOKG6yhmTzfuWeouM9SHysBDMZmxBGgvQJOAoz
	0HdFq3pHrAjP+iARQmIhASNExyQs3046ZaPJ+8PXINgUr9yRII2agv0ZBSlnV17OApebI8A
	yytUyfopIN40r6FcGHcm2J6IJRiJeXLap+5P1btNjRr8qFRdNOBnNnl+V770hj+qKHgO5m3
	eXjoR/eB9jrNqXoChphsONPjbrgE2S24tigFUjNvG0A3UQT5lTNgaAA6Q6Lv2qhgklxJwtR
	M6bHb91wnMrAEp01XaInhWgyWaC0Bam0ICmd5fqmPKjoAFwhlrt8vHMOBtmXHpRGiJmuAeR
	QCPqPQHsinTrpt3i4RIf/tFLt1avkS6UUQ30xcbfLNT0jK1OihltqxjX7jhzkzSCtpWviLf
	ZEyxcOIx22kD5npYZF87esVj4PfnW3KRkA0zXqVoaPp4tzV0QE+iwx5BEIwaFMtaCy7UXW+
	Vyw57GtQ0hZYgLVgeZ/zWLu82zW6GpxN9JHM3oxnMwewNrkbVYKna7aIS/5vW4+g6Anu79h
	DEDomPvx9EH
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_193517_042583_A05AF0F0 
X-CRM114-Status: GOOD (  12.58  )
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
 Ou <aou@eecs.berkeley.edu>, =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org, Daniel Lezcano <daniel.lezcano@kernel.org>, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, Palmer Dabbelt <palmer@dabbelt.com>, Thomas Gleixner <tglx@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Yixun Lan <dlan@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, spacemit@lists.linux.dev, Paul
 Walmsley <pjw@kernel.org>, Iker
 Pedrosa <ikerpedrosam@gmail.com>
Content-Type: multipart/mixed; boundary="===============2968942731368062378=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2968942731368062378==
Content-Type: multipart/signed;
 boundary=35490be90802654274da067ea4fdb2b6f4b14f19f7c05d46ac5658d2666b;
 micalg=pgp-sha512; protocol="application/pgp-signature"

--35490be90802654274da067ea4fdb2b6f4b14f19f7c05d46ac5658d2666b
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Krzysztof,

On Wed Dec 2, 2026 at 10:48 AM GMT, Krzysztof Kozlowski wrote:
> On 02/12/2026 07:07, Troy Mitchell wrote:
>> On Tue, 1 Dec 2026 10:50:16 +0100, Krzysztof Kozlowski wrote:
>>> On 01/12/2026 07:01, Troy Mitchell wrote:
>>>> Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI=
-F3
>>>> Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
>>>> Reviewed-by: Anand Moon <linux.amoon@gmail.com>
>>>> Tested-by: Anand Moon <linux.amoon@gmail.com>
>>>
>>> Drop Tested-by tags, not applicable.
>>>
>>> Please do not add them blindly, when they make no sense.
>>=20
>> Sorry, will do. I'll drop them from the binding, the K3 DTS and the
>> MAINTAINERS patches, and keep them only on the driver and the K1 DTS,
>> which is what was tested on the BPI-F3.
>
> For the DTS they should stay - the are valid. Only the bindings and
> maintainers file are non-testable on hardware.

Both Tested-by tags are from testing on the BPI-F3, which is a K1 board.
Since the K3 DTS patch only gets compiled into the K3 DTBs, that code
was never actually executed on hardware, so I'll drop the tags from
the K3 patch as well.


--=20
Troy Mitchell


--35490be90802654274da067ea4fdb2b6f4b14f19f7c05d46ac5658d2666b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaxI01CEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC/+twD/RmRBoW4fSG+1
/GScJnQNXsbTRNqLrO8orm9Mia3V/04A/iDlC1JHZ4BJ96UokGCzfIwIc4plmCRP
QEt4QcdVq1AJ
=lwhP
-----END PGP SIGNATURE-----

--35490be90802654274da067ea4fdb2b6f4b14f19f7c05d46ac5658d2666b--


--===============2968942731368062378==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============2968942731368062378==--

