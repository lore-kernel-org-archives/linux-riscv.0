Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B150606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 15:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5ESG7CF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vuvxmnr5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mDLTl/lBzsNXseK/as7SJwdyDFFcxaC8wCcS2E4Zbkk=; b=o5ESG7CF4YMgKpFNSfhXRizDoi
	XiMYo5NNuSSw5AY0epaZtQK6Bcj4uOyNYUzEoQTbyPGl9nLj41hqNYW98DlO4GPk9WYnyd7tnNCFq
	qm9Ewd/z5Au6dfwGhWUCiaCoBBQMskAP+GMVFKVppYapN7i4hsr0/wU7905GXs4wHEgQH4Qc0JYE1
	JZWCwcxG+CQYIJs0du7+Q/+qfT91PqlGrB1mgoB0kTEYeTYUk8Ckd4FxRPaBYK7WCxu1GQfdYf/EA
	BtAdeEXsjosTzgUDmxGJv8RAgrcsy/lP9kTHoNu+SVAPejsNiDX0c5iwEDg6Mp0cpaGovna112K9Q
	/aT9Ppbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9k-0000000Bw3V-1NSN;
	Wed, 02 Dec 2026 15:22:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm9i-0000000Bw1k-3Ilk
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 15:22:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 895FF43EEC;
	Wed,  2 Dec 2026 15:22:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224922;
	b=ne62HzatdAYNa5GZ0iDpzNqICGXT6A5lDe1FNFRxaGA5t9NHoaxBCMdPGoWTOySdkw1N
	 hLsX8fISroTx3GAfnCKoGXDDSHQiH9b3aAvsaC270s3HUQeUAdy2LM9fAt/vd/7+5550l
	 Oh8lA3vAGYl4uVE1szeIewmgivZbRQ5UFY4FbfnVQAgzsxlKf2fy079Q0Kq7nYkC+lEJr
	 qyWj3eu8T22RmtGssvyndRa81BFfl4Z1j1DBdY2MaPK9Bjg2Ue7wt6ZBQ03hvkzgVM7rY
	 nMESZpm8XzZ/OLsLQi777yt3P7iPRajMyBZyUMAZZI05OwSHmF2wMM5uJpAkk2s6W2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224922;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=61UlToY13TvSwwcocKDYyejjoT9WGv3HL1erg4Usm28=;
	b=caa5MDAPYrhoZ2DBDGsB9ftU5wWbil7PBu296yhMYoAgvEq1RKY1h+1mSRb7iSwOlFMB
	 +3SMXjs3krIRGWD684N9jyM/mWW9KCR3McCaLI2kuMcvIE1r3f/dk2nXJUB3ZPZFdYwXr
	 xdM78o8BWdhAhO78VIwI4YlaPOz+RBpIwdNzAEnXxhdI9d5TbwObv/j2maZZ/X34TO2Id
	 5U6MwETCMlUBPCcLEdAxekoJ/VMcNWyaO1xtJDwnz/FGzzRgvf1uR/vc3GmODORLsmuny
	 rH9o9gAeja/mST8U2BQqkGzeoIMJQOYL92GMSrJQ3PbVXCTccDlx2IjWI0o7tTcEL1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BBFCC1F00924;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224922;
	bh=61UlToY13TvSwwcocKDYyejjoT9WGv3HL1erg4Usm28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Vuvxmnr5zedSxwYbKAbV7JA5TwzVfhoeRCzhYxfpDonCLlXNuP8dNfr6uThMk/eSo
	 1cApIwSZ13uCpcE6iI2qJ0uZjlQ1CzaN31GHfFxmieDrRJklKeLnBOHcsHHCfXp/uI
	 zXS5WjEFo8zCbQCzRYxD/pCWnf0LA3kc+BU0Jg+ykp5HEW1w+VFf0MVnsRT8DbI/dL
	 lMnryNip5G29J69jqn25N1LXnIYHInFudjmjTJGlrvSlJ4E7wPKLF+eqCZSUxSjKBL
	 VUVKSQ4QjVA6zx2iDjYwkRLR5fAtUP0lQ5pTXasFGBXHGXMfJ6oZ3autKlPtyqkIoX
	 1QelQ9G9c8vKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 352944F4CD;
	Wed,  2 Dec 2026 15:21:33 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:28 +0100
Subject: [PATCH v5 8/8] riscv: defconfig: Enable MIPS SoCs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-p8700-dts-v5-8-9d8829ef4841@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
 Anup Patel <anup@brainfault.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, 
 Chao-Ying Fu <chao-ying.fu@globalfoundries.com>, 
 Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=702;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=466tDeyPbrAH0ZZbXJHUmWZAi2oQm3IXvaEsJZHNtNU=;
 b=vBA7uuAU32zrpiWEEzEL9s+W4QUBxND/a11MZnvlP/q1JFQsOwzNzIuz7+WoyNIFxgz5QDx5k
 ONimGJbIZWmA11ydPrPMD8PwAcLhYQ78hLrkN1JS5f3ymjzHmcjAkLp
X-Developer-Key: i=aleksa.paunovic@htecgroup.com; a=ed25519;
 pk=Dn4KMnDdgyhlXJNspQQrlHJ04i7/irG29p2H27Avd+8=
X-Endpoint-Received: by B4 Relay for aleksa.paunovic@htecgroup.com/20250806
 with auth_id=476
X-Original-From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: aleksa.paunovic@htecgroup.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Build the MIPS P8700 Boston dtb by default.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 arch/riscv/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 04ae305d5511bb0760247f50d4b69b1e3a00527b..1b0b5346603934058d8348ddb3aa9d7616af999c 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -26,6 +26,7 @@ CONFIG_ARCH_ANDES=y
 CONFIG_ARCH_ANLOGIC=y
 CONFIG_ARCH_ESWIN=y
 CONFIG_ARCH_MICROCHIP=y
+CONFIG_ARCH_MIPS=y
 CONFIG_ARCH_SIFIVE=y
 CONFIG_ARCH_SOPHGO=y
 CONFIG_ARCH_SPACEMIT=y

-- 
2.43.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
