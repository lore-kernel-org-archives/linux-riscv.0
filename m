Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243AD606A325
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 06:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3H+uAJ2f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=H0uZiOBM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:Cc:To:From:Subject:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PxvCAE0VMqNcxfci5Sfx3WMy++XYOBmCeQ/0dRAufMY=; b=3H+uAJ2fl32FSY/jsAoBV7h0WF
	wV6qAaPxZ/In67XEf62+GkvdlCUcvqEpI+itwEo/7v6XivorLuOJgXeXoWl9VpEIxCh+ay7Afjk1r
	+3u9197TOneOWJav7thPSkGvxq6scieykhjVVe0mcbmAOfD7xHX64TXPsXEMDG5VTK2otiw0PSK8m
	1rcM5dTmmDLIvvpSnAYA/LPVDrxXlUUDK3BVZxfmDJMp3ZdKJ//uBr6iyhJclqNDQpjkXsc9SfqJS
	78cwydAnKxLwU3FEVvl1Utqz8NAZxALuJaQAOOT1cHQiLUzqBCaP1Y6Pthr1/FRf6apsji80hNgxS
	J2H4pQKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuW4-00000003MQq-1GIt;
	Mon, 30 Nov 2026 06:05:32 +0000
Received: from smtpbgeu2.qq.com ([18.194.254.142])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuVx-00000003MPF-1ADu
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 06:05:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796018706;
	bh=4jc3OoHz+CsVhamvKDzSd63as3I/Jyo0/N9sKzpFQAU=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=H0uZiOBMBagoUZdlSIcH0Gl1a6t+PoggJjpIe2eUb0tVb3pn4d+9sAOGPuQUNx6rl
	 TSAAJMOZj9/R8nG9b6DaZw3CDu4w8pZAof5POojV8EC915K2bc/bBI//E7tzAEcGhm
	 ZLennjadyXh/OSpbw53Zyu+KWSDklx3uXDrLGJIw=
X-QQ-mid: zesmtpsz3t1796018700t82e2fa66
X-QQ-Originating-IP: VztNI4h4M2AHkhRgITbvUH1i/t4cn2vNHJkxIw84iIA=
Received: from = ( [183.48.246.22])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 14:04:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12721602448604901668
EX-QQ-RecipientCnt: 18
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 30 Nov 2026 06:04:56 +0000
Message-Id: <DN8BHR16OEU4.3TLDZCMWW7W6O@linux.spacemit.com>
Subject: Re: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and
 temperature trim cells
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Jiayu Du" <duge1256@gmail.com>, <srini@kernel.org>
Cc: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <dlan@kernel.org>, <troy.mitchell@linux.spacemit.com>, <me@ziyao.cc>,
 <aurelien@aurel32.net>, <pjw@kernel.org>, <palmer@dabbelt.com>,
 <aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <p.zabel@pengutronix.de>,
 <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.21.0-reader-ipc4
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-4-duge1256@gmail.com>
In-Reply-To: <20261129144250.3212056-4-duge1256@gmail.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OCeVnjjBDJK9KeIs08EZHWG5K1nwmsxKeM8+h/pzyy5vw2zq0H3Evr3w
	+1Zpbll3PMXnVbznPCZyXIg40bl8SXaxuA8AFTqepjcVFPWsxgTapMCJ+beGo9R7fMvTE59
	x6XGeJYylwOiuuF6wEsOovNx/NvRnycplddMrt+sOydCmrYfNVCa88x7W9QExQpTLCMRz2H
	7v5l+txcbXh+py8H3RS6Iol7WSRlQZBeDW7y7mgks6Q7G1IUykGsqTa9j0PgRaBffvGqdV6
	T7YiDGEqqNIVx3M2njbOFo9FSv0A+RRUV32L4Agd0s0advSEq6haQ4L1QQTX3FvnSlkB8wd
	yMme7csM7Jv+1PIjBtfAT6fLHNto15rZHXnbCdTJTrRvqzjcH2UxndqS9Bn1R41ABXPpHzK
	+hSa+BJL19OTVPO7Tfv2LCzz+zgpvLMF7wdm9VDqQkHB1InqreX/MqeRZGa4g+GTajgou3y
	33HlQxGEy8zyu6PS1jCIf1dH32kFb3eDuPK9J5hSXEybxIwcearQXhBE5HZQUUqcCFhY0KW
	+xtEQt2nfCV3aIlYiI1X6YG0KI9hd0cvQKOO452OhppPELGVlvoYnbtu+UuZKydTTsIuwcj
	iSPsdi9TbHnSak8NQO59KpbtI2tFlbIAdxZbKisLorfJO/6NPUMrK6xpuzZJrqFt/0SE20g
	/8AaF/TsmsJc0JqHn5U6AeMooaQOPAVHapShjr2JB3hBQES8Har4nFJWkN5xABVKsen/xZ2
	6RJy0GtzLedxqNx2eX/8+ZsTBZt2Yoxyh6VZ70yv/TW7T9+tLZ/z36ph2BNeVuNNotvyb+S
	tNRQkC5igjKwv2XoM6HRyjzgz4zVafMKCREVsh521ByZ5v9yoTzyYULFr11e3Ucn7bwfRRR
	XqXklGYI31Tc7aqvG5KrTYyo2Fnc16AVkWh0CGhKAKoLhChyxdY2pjSxvO+ePz2pkHaw52E
	LHISnSOFMsobxSL+sCOiM6cj9DsNPqLMEOgG1dlHQFNPU8rlyuTw+4jETJ8QlyYlA6KjfRi
	rCZNrS6k0JQlymXeGvXCyvTY6jmz4btyUHkmu0aMZeysWGwOnGy+iqpnpYGIE7wTnsEs4Hj
	OELRQ205YOTXEbpFxdGCp0p7z5B1yTipCmCO2LN97lTNwrWvUycQTMl0C+xhDBDVA==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_220525_783008_5ECC01E5 
X-CRM114-Status: GOOD (  12.99  )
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
Content-Type: multipart/mixed; boundary="===============7515546373738389569=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7515546373738389569==
Content-Type: multipart/signed;
 boundary=39a2297a0b0de88417fa5437f142139f6db2007d9314efd2d8794dab720b;
 micalg=pgp-sha512; protocol="application/pgp-signature"

--39a2297a0b0de88417fa5437f142139f6db2007d9314efd2d8794dab720b
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 2:42 PM GMT, Jiayu Du wrote:
> Add the K3 eFuse controller and NVMEM cells for the temperature
> calibration data in bank 0 and bank 7.
>
> Signed-off-by: Jiayu Du <duge1256@gmail.com>
> Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> ---
>  arch/riscv/boot/dts/spacemit/k3.dtsi | 23 +++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
>
> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/s=
pacemit/k3.dtsi
> index e89d2cc5ca8c..af1a758788ff 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -1439,6 +1439,29 @@ saplic: interrupt-controller@e0804000 {
> =20
>  		/* sec_i2c3: 0xf0614000, not available from Linux */
> =20
> +		efuse: efuse@f0702800 {
> +			compatible =3D "spacemit,k3-efuse";
> +			reg =3D <0x0 0xf0702800 0x0 0x400>;
> +			clocks =3D <&syscon_apmu CLK_APMU_AES_WTM>;
> +			resets =3D <&syscon_apmu RESET_APMU_AES_WTM>;
> +
> +			nvmem-layout {
> +				compatible =3D "fixed-layout";
> +				#address-cells =3D <1>;
> +				#size-cells =3D <1>;
> +
> +				soc_rtemp_trim1: temperature-trim@1c {
> +					reg =3D <0x1c 0x1>;
> +					bits =3D <0 8>;
> +				};
> +
> +				soc_rtemp_trim: temperature-trim@ea {
> +					reg =3D <0xea 0x2>;
> +					bits =3D <4 8>;
> +				};
> +			};
> +		};
LGTM. Thanks.

Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>


--=20
Troy Mitchell


--39a2297a0b0de88417fa5437f142139f6db2007d9314efd2d8794dab720b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaw0SCCEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC+HswEA16XQOqb1IloD
/i3SI+8REz4pURncIeBWFjoKwiXkE7MA/2H4oS5ifvc/D2qIiFcgPQ2fCd+Sd8OR
/WLVISk7CMIA
=aPAQ
-----END PGP SIGNATURE-----

--39a2297a0b0de88417fa5437f142139f6db2007d9314efd2d8794dab720b--


--===============7515546373738389569==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7515546373738389569==--

