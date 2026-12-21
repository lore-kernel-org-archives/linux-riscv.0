Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94680606A337
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IduEDUR1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoDVTXZc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kijopaXnYnLAM3d8XmODPPcy7t2WwwHQk9GxRfuuoEQ=; b=IduEDUR1m2lPguo3PmNVsaKgN3
	ktag8/9kHbforTbVlMFmC99OPxe5SosZHBLBCqqYDRpOjsRw4CwCDLKHpKFyymZACT+0uQ3uP0IVB
	2FW/qi+T8GX2f3HzvqMIDagO0L7JmSSjgbonZ87FYEouKz3zd71rmEmWbLcUAeluXLJ9Fmm8wG0TJ
	c4o0frr4gEDf/1mOKpNGDiDMl8/rexJ4UEraOzj19kIi0nZUEaPH2zlvM4cGgAn8kBJwEfcvI5q4j
	KeXsLMkG33yIQmqUG4OnqTsQ+7GXPduZR8gyEf6KBfgyzSk8VWiYt2FNS9epLEIhVr2Q7s/nJRJbP
	L1TfPgJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrQ-00000007Tyo-2uOz;
	Mon, 21 Dec 2026 08:35:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrP-00000007TxU-2fNi
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 08:35:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D10D447E8;
	Mon, 21 Dec 2026 08:35:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842111;
	b=Pnpm29b3sY9AUV+zmnTSo2wlkKTQBPzLnSwv2wshcQMN93JXKp6D4HyhS5kXXBs78L+m
	 tf2dD9wxG3nvHE+IGg+iqL0EcsHZ0EizpiGGJIoc70XhquumwqX9+3tsEhP/9pHY4c8UI
	 u1dd/CJsODUmVKOpuZxUW3nuRJmQ27TktH7guVXD2xZce642ntuOWLkAkZ7EBF6mufKIu
	 iLTwaRQaCiy8JqBGneU9ZyGSiKoXnGupd5N/lgVchmrtbXqwVPR6Qlx5AvubDQeSKcS6i
	 XK7XSGli2ZU0i13qWqmzSdi4oh22KFudIC8CWA+fK938sGOVOwQZCrTixUePrXiHuAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842111;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sLVuJvK/hYCvrM6nxQKyVSAHhjsKyuaJRolTSDVDZ6U=;
	b=Hu3irEA+B5iwHFPUH72ziVZGSzznBmbp6/arZkdtnIVO/dirGzbr3q0vbBdneUDdDYIX
	 RkaUW3vjElKJedupGFsDJRZa5M4ScFD2YMOemVbf1nUNvrOwTJlj+l9MN+WNzpBM9/6vd
	 o3Sj34Zoa2ccCtldzyc3w3uzCMCvBHXunI3gcx2QJC4NQbtCYo8KcEQvULRY9LCmc72rJ
	 wcEZprYT1Y4fPDuLXALZIYaDkKVZgw8A+2NFi3Sh+d0/0ZYTZ8PTiPbW+/ZTE47G7NAhF
	 qYm2gNG5CeV/lzYswlytvCLnI5G9I4yWjfBitP2AYUEb/EYlcOVCVsq9pvbuwkyw6NA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 430251F000DD;
	Mon, 21 Dec 2026 08:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842111;
	bh=sLVuJvK/hYCvrM6nxQKyVSAHhjsKyuaJRolTSDVDZ6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BoDVTXZcgS3S1cJAPrs9OoJQEEbq8DY1hmMxhBMIWPJ7cg0bXmDtGuJk6fxvol6IN
	 SnNP4g3rpP7ui6D8RGjYVSDboOPRpZbkDJByy6H3dVj0o/cFSwpCLfpuQYhw9vObdr
	 WwOZQH0ER5Y6PEv4B0VQFkkqZKNkkFNgNUJG2pGyhk9hxQ6tc/7h1LLziCv1vMlO9N
	 4WK/gypKvu0YDMRH19hoREQdn8QRIzJgRFRaNVlNUo+wHiNV0baciVIun5e8ykUvgd
	 Kyl7jL7hYW0/br3WYxLBMUqqelMjEZ4cIDM1PKbK8P+nFuDgGLgFgSaSFPflXAfE/h
	 tUwoDaOfyFpVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C73C1560F3;
	Mon, 21 Dec 2026 08:35:09 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:01 +0800
Subject: [PATCH v2 2/3] can: flexcan: document SpacemiT K3 hardware
 features
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-k3-flexcan-v2-2-1fbf9acd43e6@gmail.com>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
In-Reply-To: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
 Peng Shun <pengshun2007@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797842107; l=1422;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=Vba62CkUghSIWDOV3dJaPlnmBGZgkXcLX2zYqgJJAvA=;
 b=D0AWFw787kXZ0GyqJZdLGR7xnJNqiK9Oy8IdLLOlN3hz57KlqEpHKo9qxT1mMaQwj0Q+Z5oLf
 zKnil60/QxUBdqjKYNjz0SV7XpJ6nNq8fnQBr1JeWd1Hi8iP9+StcOJ
X-Developer-Key: i=pengshun2007@gmail.com; a=ed25519;
 pk=PcxB1P611n3ND8UiPiuKGNas9VBq2nchxephyca3YYk=
X-Endpoint-Received: by B4 Relay for pengshun2007@gmail.com/default with
 auth_id=1927
X-Original-From: Peng Shun <pengshun2007@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: pengshun2007@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Shun <pengshun2007@gmail.com>

The K3 user manual describes 128 message buffers with an 8-byte
payload, memory error detection and correction, and CAN FD support.

On a K3 BS01DCMA, CAN0 received 100 standard and 100 extended RTR
frames in internal loopback using an RX mailbox with SocketCAN
local echo disabled. Leave the warning and error-passive interrupt
fields unknown until the interrupt routing is confirmed.

Link: https://github.com/spacemit-com/docs-chip/blob/ac1d1b2c32f9aa82131684c261f76d834a5ca408/en/key_stone/k3/k3_docs/k3_usermanual/14_connectivity/can_fd.md
Signed-off-by: Peng Shun <pengshun2007@gmail.com>
---
 drivers/net/can/flexcan/flexcan.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/flexcan/flexcan.h b/drivers/net/can/flexcan/flexcan.h
index 36cf746f93b1..fa0c230704d6 100644
--- a/drivers/net/can/flexcan/flexcan.h
+++ b/drivers/net/can/flexcan/flexcan.h
@@ -33,6 +33,7 @@
  *  LS1021A FlexCAN2  03.00.04.00     no       yes        no       no       yes           no     64
  *  LX2160A FlexCAN3  03.00.23.00     no       yes        no      yes       yes          yes     64
  *    K1    ?         ?                ?       yes        no      yes       yes          yes    128
+ *    K3    ?         ?                ?         ?         ?      yes       yes          yes    128
  *
  * Some SOCs do not have the RX_WARN & TX_WARN interrupt line connected.
  */

-- 
2.56.1



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
