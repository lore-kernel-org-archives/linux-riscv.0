Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31DC606A31F
	for <linux-riscv@archiver.kernel.org>; Fri,  1 Jan 2027 15:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ylRTNcKo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3qVaLXI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=znaUjvtuJoOtwKcJwZqdf+Uvza2is8HS9SBzfQNVnjw=; b=ylRTNcKoULlkYH2L+U7HzdvNrO
	+hqWHCFrHzh8pxxTElfOKW2z6cRDqQwrSolbZfW186UATsSiu8FNtU6tTB35vKhnQPmMREeOdrnwX
	EX32OsPs9ZJctBzxiIrn7fNxqGfjitz+RZiwPpX0VQtvJ17nvvFC9jvtYe6lkNxta8WMqJrkljQOU
	2XdfpwJCrIH5dsszmhtBYHWwQUDeQfmrcOghxiG4AGSlfkM5aDndIE84r82LvB9ooSEqvWNf1jD2X
	Yki8oPPPGMKRc4JNcyuDzecs3jl00CpgjrOCPI0VzAvjNUMVmtg9Cf8VJx7bOTdx3TVeBqg1X9P4Y
	xAoh2brA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjelK-00000001chS-2LfD;
	Fri, 01 Jan 2027 15:41:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjelJ-00000001ch8-01rO
	for linux-riscv@lists.infradead.org;
	Fri, 01 Jan 2027 15:41:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A44C41756;
	Fri,  1 Jan 2027 15:41:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798818108;
	b=MzuPWUOX9AfiO9Zwek3Lp/WW8pj87UJDuWL0iun7nQ+sRZDpSJR1VueEj+mkWL8RgUMh
	 NIxYKfATer5zCkVCnUyaHYiDKKYSqipqEzMHmWZJKRH37ekO+lRuk0zL1JdSylcDLatfP
	 uJ3KlDtRauKrL04o7l0XEo6BLert3l3UdB3oAVONyVqbtTCoxK9LJBQ5WaEks6dkE/kZU
	 AAms90WsTpOMJ2q5v4+AAhSY3ODmJPNekRr4R4Fxy3MMYnbZnTFeNnErDaWh+HPT1TGHs
	 DwhYMSrNuoa7omA3/lZTOkO9tSCiFk5gpxIJcXeTKznASxqrD5IkKRojlMsRCMM1aqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798818108;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EJs8K1uG6NWSZCRL412sFEQPlKsohRMSUhfaXp2FIwY=;
	b=r/KleBMVUuG8yroEbMgfcPKnbFBiHYWGwwHpABxivIPyx1jtMmUQNNMTQhFyH0gb7Xe7
	 riWNDyN29MqUDbT3L+Ol+BVf+iKyGeaZdJXmaR7OB33lDDGZ/RcK1r2/jbWop5xT9Reot
	 Fb/7TYLB+4S36Z/atCGalam1gaZ+9egAPalcp34n0w8LZ7GiLlJtjJDhUwZyjMys9g5MO
	 m2WIXwJVYRIlHLycOB055ZOh17frXE4out57byXUqXs/OMmCJ24bFJ7O9QqXxOun/L7+i
	 5ENEhZrnivAOrNR/j1nR45xrUhJIOTYR9lGo0Zu5NlEZ+bw71EfRIKj/PERONaM8MnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C92BE1F000C4;
	Fri,  1 Jan 2027 15:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818108;
	bh=EJs8K1uG6NWSZCRL412sFEQPlKsohRMSUhfaXp2FIwY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=d3qVaLXI6h7kJ2Pn7xCWx9SDzgdnS2ll5Y027aKPwj4sf8G+HljqgArUKZy9nkV2r
	 YNgd0nMody3u7GBwvoYh5WuNQF8nJj6kuzBXQyJQ6KERPfwz9MCtythuEl1agH623Y
	 MUKRIceoK/rdruoS8oH6ga3ZsERLsLN1zVvnk1xZeIddQYBPByZ/cTGTGJAL1Ol12x
	 6gH9EAi7xCsKnXOd8ih72n9289ypOXg3lmSdYlFPKdOAPC/jK6EdU1dqy6SHrcDSwk
	 PEc2hvyapVPzHcLOvWF0rG1eI1d1plnuF91zvQXGVkR38opDC6PrVWQLEmheLFwhSG
	 /3gwP1BbjR4ig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26749550CB;
	Fri,  1 Jan 2027 15:41:47 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Fri, 01 Jan 2027 23:41:45 +0800
Subject: [PATCH] riscv: dts: spacemit: k3: Fix the GPIO register range
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270101-spacemit-k3-gpio-reg-v1-1-cf20c53e24c0@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIADjJN2sC/x3MTQqAIBBA4avErBtQ+6OuEi3EJhsiE40IxLsnL
 b/FewkiBaYIU5Ug0MORL1cg6wrMrp0l5LUYlFCDkEJi9NrQyTceDVrPFway2HZakhHdqsYeSuo
 Dbfz+23nJ+QOFvkU5ZgAAAA==
X-Change-ID: 20270101-spacemit-k3-gpio-reg-45a1ec05d296
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Han Gao <rabenda.cn@gmail.com>, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798818105; l=1382;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=tEcHp7HFr1KXC2iClM46kalJvfeWBP1ElyJ+HHNv09Q=;
 b=2nsJAriAGmuXub3DrPHmiDgf/6LsQuhuqXWp26mje3EhdB6KZkeu3kIxbCeMT/71WBkhcuzrz
 1C6/s6h8vc0AhntxsackdclzhBWwOwQYGU5+RhS2+edZEt7Mm3MQeky
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: gaohan@iscas.ac.cn
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The GPIO controller occupies 0x800 bytes, but reg covers only 0x100 and
leaves out bank 3 at offset 0x100.

Fixes: 20b779268642 ("riscv: dts: spacemit: k3: add GPIO support")
Link: https://github.com/spacemit-com/docs-chip/blob/ac1d1b2c32f9aa82131684c261f76d834a5ca408/en/key_stone/k3/k3_docs/k3_usermanual/06_address_map.md#L96-L97
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
Boot-tested on K3 CoM260 IFX and Pico-ITX.

K1 fix: https://lore.kernel.org/r/20261219-fix-k1-gpio-reg-9addt5p1-v1-1-26595e1fa49a@gmail.com
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8cc28a77e0024ea24bcc536e6a3188..596530ade346a78a68c861a5c37e235f6a16fb68 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -910,7 +910,7 @@ i2c6: i2c@d4018800 {
 
 		gpio: gpio@d4019000 {
 			compatible = "spacemit,k3-gpio";
-			reg = <0x0 0xd4019000 0x0 0x100>;
+			reg = <0x0 0xd4019000 0x0 0x800>;
 			clocks = <&syscon_apbc CLK_APBC_GPIO>,
 				 <&syscon_apbc CLK_APBC_GPIO_BUS>;
 			clock-names = "core", "bus";

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-spacemit-k3-gpio-reg-45a1ec05d296

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
