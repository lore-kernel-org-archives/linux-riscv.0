Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5707606A330
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 06:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AB7foIXI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=QlHyUSS5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m0ZV76lqMm/Gt/jCikX7HCEmDh5tayusFNHVXGVBkJM=; b=AB7foIXImHEAXhQT2TceDY/GRR
	RrQfXslrOCKEAS8itmwTPYeMYdALojO9DeHCWnZuTwO9bvI6EXXz6c12iP11eXARxA7tGZjZ1H9Pq
	d4mu+jWuDEUp8JoUrtNRFx66kDjTDeCfX5s9vCg4bEdrUAVYl8SeTGt4NGDhqaqd1Zfvp1iTWwAnp
	e4JvT2wQAPv6vC9u8uu2w6atBJChLCnVNLRwV++FJdjLmTwAEy5n41QS0e020jypOTUQMW62F71B0
	A0RtgW4mkuXswqWuH23TrEaHTSVmOhAMK6iZuvwMor3+cgdhHFaN9WcncbSVR4cw+jCYBKynzFodM
	PkMITnsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAwB-0000000AwLI-06nn;
	Wed, 09 Dec 2026 06:13:59 +0000
Received: from smtpbgeu1.qq.com ([52.59.177.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAvj-0000000AwEn-435z
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 06:13:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796795;
	bh=WX/rGPcAgudMwxFn96We2ERFqu6dTG3OI0+0qZDt+Tg=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=QlHyUSS5jp5jObhTSUkdCVZo8+FMBbAW5/AcZXXroJdFVMZJoamP+sM20vwqpS1+l
	 zUEASNlTVmki3Dbs0ZsTKpcsCzJKsaCFm0ZgIFpadvdAKHnZXdgSe48V544CAnddgo
	 7R5yRMCB5EiUA+9qf4j6WEhJNKC8+zqPE48R928w=
X-QQ-mid: zesmtpgz1t1796796793td8371774
X-QQ-Originating-IP: +Na4XA5k7ZrQ5lCj8642lf+RRHG0xI/y18IzNsB5uMA=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:13:10 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8162604158884591510
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Wed, 09 Dec 2026 06:12:49 +0000
Subject: [PATCH v6 5/5] MAINTAINERS: Add entry for SpacemiT timer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-spacemit-soc-timer-v6-5-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=896;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=JFB+ADNoy1EOzitKWB71dWZr9eVlaWb5pgrLhSxP8c0=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH+MOzRF2Zw1tvqzVa+hTnbL+4Kovhgxigd+ZSjJ1H
 RYFBNZ0lLIwiHExyIopsnQ/4NlW4BNlWyBQ6Aszh5UJZAgDF6cATOTLTYa/Et9i16Vxp9iwP2KZ
 dfqBME/o5nuVqso/MsS0Sr7eOSb4guEP5wHRoKumx1a9XKRvcKfM9ffKiDmcyuUuMsbrZycuU1P
 kAgA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: McfvTdNTSvcBHVYAeGPTaSw34nT2t1efx3Ypejo4shSw5o9I/GsQfdCh
	mBnO6RSAKWmjKcGic3EENAvCjxo+jxonwtWUI/twQTAwvaelNFpnKr9oBuHWBNxrlXW3sr1
	uDS0aYiE189nfASZhv2iH+J1Ag76aNimayIHjDb40LyPnb5DRpcPGP7a/NGbkS2q3F8HYw4
	4foXn/EhdgSKkZCCK/8tBF0yrFv0xNHvtbjZF4mvN6hxY3hNNccsSS5IHeq6UuG++mFnws6
	hCPXgUsJ7hMbXjvMEjo1phuD7+V2IzqFPebPEWV2gSrqWrpxuglxDVacqloB71DwI+cX9BB
	XofUZwIhUGDoew8NzxPltsYHQrKFQqcvvaUW/m7syPYVrb4QcUU02KX6w8Qg87SMGLQnrvp
	4Skmn3fpn4iB27+JiWyv+B0cmXiyNHhIq2CBAHHHr4trQ2s7fSs99rDsz070s3iBZj7fFZs
	nz9Agic1FW87OVw0cRzEN/fA06IlHHzrRcc6+1yStdHb7sUqGVuJxumBUwtYHW8WQjYwwvq
	G281ma6rdpnB20pTBOf1GT0zBR8DXF7rg1PugmJRIW1dhsgSOnvM9OzNhTSzqI5QpArsk6W
	1YROFYac0mDL4juNWoUhS7oQ24aZbFvoSSIniy6ZlBVI41CzBRVJqkyDmjTl7Y3DwzTND5/
	lC900C3xzC0hwAfV8n1DtuKGH0EPgEP6K8JyxTUSEhNk6cW3nd2EmGFkSqRGb0PX+eflb68
	SUq5OWmcNyeDEpMjdoKPWTLXo+bive1ANbCTlLR5Op0hLk7feP1YaU7Z3SSUH7AhgHdoA/s
	fLQfRL76LOLBrTuwHr65e4VKt34UxK91rUH2eS0ddFy6HqRXeNCcc+AtQgHqmRBrg7sxdgq
	XRXzhBlrUiblrTNqcPbFBwCooE7IPXNCJKSRMR3D9kvvS35LTqiZQ51uCEd+VgvOozrATaB
	9WYYStzybUkxPWC+UuYyAgGzACFZKLuSLEbac/A7dsAIIcyraG3hkyiIiUV1gQ5ypD9IORA
	Vj9xb9jnPeH/ixH6jcdHGGntt1/b/MN8N/EbkAtPQ+cRtJLV2DqmmRwyVNQgmmvAA6q+ihp
	f44iBV+ryPUnZbu5F+bCS2cAta8H1QRWXP1BsxYLyyxskWH/w/YC1zNj9r6xrLgIg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_221334_178765_77B2723B 
X-CRM114-Status: UNSURE (   7.53  )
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
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a maintainer entry for the SpacemiT K1/K3 timer binding and
clocksource driver.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..e607e9cb07a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26372,6 +26372,12 @@ S:	Maintained
 F:	drivers/reset/spacemit/
 F:	include/dt-bindings/reset/spacemit,k3-resets.h
 
+SPACEMIT TIMER DRIVER
+M:	Troy Mitchell <troy.mitchell@linux.spacemit.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
+F:	drivers/clocksource/timer-spacemit.c
+
 SPANISH DOCUMENTATION
 M:	Carlos Bilbao <carlos.bilbao@kernel.org>
 R:	Avadhut Naik <avadhut.naik@amd.com>

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
