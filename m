Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D69606A321
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 16:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E/jkA9dg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5QXVipf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fDLw5ALk1Gf1jpHjBwMPIFAdFbTbyREw0ByCD2DBc8c=; b=E/jkA9dgC/xV6qIQczVdRMre5M
	E9+ioedSRCsebcXUae8Yady5x9dMNrkOnzslqV6PA/g5JgAVqYpfjtOnUUn+ucJ0irG+TuafVoWVI
	efEzJBLDtkrlwR6qc4glNE6BUg1BgiMLSrLAbaK3emwM88pBaZeYHHRovNnlUyenMaQu25waSaAVp
	VfvG8vI1OHApmiVEot/5Z9YSqsE5F2Wq9CcJak+3CaT0Lq+5Uc2JHZ7HKMNITTeXN8SEJVmLaChtT
	QNyCzHFBt92cFAcWysDgyfn/nbDFHUgwM/K3R1r7RH3VeYlyONS1PJwwh0XYnoWcpLpcShsa6tY5Y
	uE6WGgmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFM3-00000003mVC-0URx;
	Sun, 06 Dec 2026 16:44:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLq-00000003m0D-49i7
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BA4F615E5;
	Sun,  6 Dec 2026 16:44:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575477;
	b=g23PWvJM5TmhrLh9T82zaHilEeveeWQT57oGgAshUKY/dElTOhug3hT6gBITXByhXkn9
	 QgpyyUYNvGnMOquIHD+XRgTvWZ+7xAnzueCAo+OT3C6bLuG+RZSeX9++wfe1Mw+ueZyW4
	 QF8084xHTF7/vcSS8fc9RoJfECoaM0+ZiUOy/nqbOiaOjK11XymCUgFIm5wpRyoYiBpVb
	 31RjMUCXYs3UiVBg2iSHiYNRlcZKC39P/uGANdXTQahtzH3LbqgTOW/IE1IoUHhPJPbC4
	 5EddzwawmlKEbulk3eoyvNuu82c2ml+tWBJ75T7AxRBhsZs6trUOniTtLp5Fyvlz9FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575477;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jsmq98N4nITlfT85XBaGfHSMl2fZDX9GdNIEtkiQJV4=;
	b=KUzJCnqJeG6lowIypyevslsdb15zSCmhFCCzUAMKuzMGg/uo9MvH3pGAG0ieSgH2E/p6
	 I8jTYU3/vE819Ic4g486S/ffDadi61AwcT798zI4ZxQGcrxM/7vOvpmIxSUPmE0mDy0jS
	 a4VfI2JgHsKKhh12C5ZnYarTXWyuRKF6x50MGNhmugu/JHzLDFAbYUO4tlH6SGjyFtSfS
	 TRiDhVN6Zm+ahbgRAtDRkhs6EbVNm9uLN/yj+Gq0HUilOhGvIL7piREvme46mkW72+6eY
	 SoPsJM3b+IiEtq0gXbmqWRt1dvYoQbDYVbPRNUQOOxdUs+PAyhUVqfB5CMkPV/TTriA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C65B21F00A1D;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575477;
	bh=Jsmq98N4nITlfT85XBaGfHSMl2fZDX9GdNIEtkiQJV4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f5QXVipfaCzW+SjJe0EOjE+zTX6W4QuXktibgZZEV/D60d+s+jURmFE+R8SYxrnW7
	 2lLTTcn5yAM6m9ssniyvNoWgaaEFZAYVnlx5BiFjXytfdMgOvHgdGZAnd3H/W5sPaH
	 cm6CKkcEmXNodnpVlDICYWuGNlN19m5/oxjVJzr9wzir/d/0jbXj4uBbiez2l0dDaf
	 5RD4ha0FbuuhBi5sMWJrkPDDqAhKJNSKwGmC787Sq/D9PVJBguFE4SdqAvctQL+e9R
	 ZqZ4FgPssgJ/TZm0IP/va/YatoWZvsiAwlSHa6Zm814EbNTd70plSIv4tNNEZDDZBm
	 q7F1bwg43EGEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DEDC5080B;
	Sun,  6 Dec 2026 16:44:35 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 07 Dec 2026 00:44:22 +0800
Subject: [PATCH 3/4] dt-bindings: timer: thead,c900-aclint-mtimer: Add
 T-HEAD TH1520
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-th1520-aclint-v1-3-44c738580a61@iscas.ac.cn>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
In-Reply-To: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796575473; l=924;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=udZypikmOCvwGpNdgKatUL4AP4Cd2AkXMBp9ya7XAZU=;
 b=h4rG0NDMcowHyjCxkrtExbagxv4K3MkH5VwJAeDiDmbNDc3NLEdbXAELul4nlEVO4kGfrGOD5
 upGvbHfDBKJCzgkBUOUVPF1CDZf8hWjTZnjkH9QUk7vn/r2dmqERUmW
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The T-HEAD TH1520 CLINT uses the C900 ACLINT layout. Its MTIMER
compares are at offset 0x4000. Add a TH1520 compatible.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
index 082378b04d72..0502273c41ba 100644
--- a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
+++ b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
@@ -17,6 +17,7 @@ properties:
           - enum:
               - sophgo,sg2042-aclint-mtimer
               - sophgo,sg2044-aclint-mtimer
+              - thead,th1520-aclint-mtimer
           - const: thead,c900-aclint-mtimer
       - items:
           - enum:

-- 
2.55.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
