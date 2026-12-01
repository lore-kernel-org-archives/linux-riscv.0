Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21B5606A334
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WGeQT7dN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+D83418
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=60MNoVME8DZCGg1w4L9e3jWAMJKDEuP5uDGYyw2ZaW8=; b=WGeQT7dNQc9iawbe3QfFT12eq7
	EOEV0cnBlu/cfebzLL5rFV9qv45dBwX6o5M3WH///VE9ZzQlZrnPdTPDPvDbgpLr5FaRe+86VgaXi
	pnlAElDFy6yicud8TNIhlvVDVwiN29Isi+23ZlAccxTlZpkLwCdfKs42hcyXnUhi7xJegY1gewTEN
	VGq0bf54HdTeTmxscMZ95BILLMSoD8Sm/Dr13CxiFjudF7XMwdBO3+h/jhn8/qdwISDfwYH4dd2pV
	tFpLQaQHnVPvzUb2ErUwZc/nAI8yplIHIG4JZ+aDJq88eWgIJg7G6C4tZYmkIb5ztyuYxZkKnFtHu
	X+8oLMrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7X-00000006ytL-30Ma;
	Tue, 01 Dec 2026 08:21:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7U-00000006yro-3eGa
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 08:21:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 548956236C;
	Tue,  1 Dec 2026 08:21:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0461F000C1;
	Tue,  1 Dec 2026 08:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113307;
	bh=a3rXEsydWVsu8tEPqWhQpSe10GbUMD+fvm5lBkYiBRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=C+D83418GpMlAhBcg5Za3o6Ls4YLteMdB64+6oA3pCk/0CmZtID5Nz1EIn+6JQi6D
	 WPrtP88tp6BG/Blmc3yfvzK2Pl02xV28g/sKvBUg/OMrgM8wcD89BFNDRqqn47SSfU
	 Hx9kRyMggQmGmIB5RzPJPCgmnSHVsQhJjJw62Yk7juSu9K/OkEHRE5oln0fc6uh1VK
	 6I6E/kzxOPcJo3TkNQcwA5mVNByQ4OY+ZepvVaPAEK9tUYKPoS8uZH3EoKFH5J9aY0
	 q8p8SL1YKiueaRYzXOnFD82VtCJx9/ByBa2mZzfUnmbFGbxt/ROK5wyWjZI5HlOy6h
	 0znZm6Gc+utpA==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:54 +0000
Subject: [PATCH v2 2/8] mmc: sdhci-of-k1: Handle clock probe deferral
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-2-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=964; i=dlan@kernel.org;
 h=from:subject:message-id; bh=H/gEW1lCsC6YJYW2uhKW/M82355+3vn6gjHh2b27QtU=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoN4prrbuHIgEeGLHTtMhewe7UVrqTP0EgbAc
 98SBl+9H+KJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DeBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+3v8Q/+KEVlSmqo8D6r8CPSnN7PJ0uCQ/nsrg2YFwEZOAmf7t3nUxZ0BDVQu
 BsK1JJkc6ds49UjPtVuarNoi7LbgjvTnHf298GJNjw9MCSTmMtiyksT0hWS94LmshmIHwEARMtq
 7GuGTQS3gH/8rkg8xgc8iPSAPnmXcKzATrul+4jYs5Aq/eIZxV4FkqLyFTq6svXuZDiQzoJ+YZi
 yFv++veMwhuxQeYYLTyMYRnMvkZ+fzWO5ycpGIKWYVcICdBHHC63JyAh1fqOPgbJgDTHXWTtmyW
 Nm4orpeQZFGF6hzzcQpLS6g7IokyB9/V2iOOUrMPVRbe45gVBYVqx7DBnlr1mXHF+258NqyPP39
 ABbpKsCWCMvalJwcJ/8TXG0PvuuaR3FCvygBZ/V8awYETLD8hoOdoyKAqmMfTXQVy8lIka3c+El
 MuTCgfa4DKeEbuJMq+Jkmt5ubsB7mbxUCuTBswxMjow4AdThenyELwhtKZhqTGItuTSOMtRTOCd
 FcQ4uF4SfpjVZIl1zn2bVYyPabwD+WkGNVMTHxk69PQNvi+RiG5zq6LKUSaeRPOde25eFI4UI4/
 VdK9obzRGUioTLtveJcyRlSuBVzu/kH43x5mKxc3kl4QGLhjFKcoi8h5d2mhyFoGSFDXdDBpT3M
 4K2vgcu03LauOmfE12zXiK65ATgnwg=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Trevor Gamblin <tgamblin@baylibre.com>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org, Adrian Hunter <adrian.hunter@intel.com>, linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>, Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Yixun Lan <dlan@kernel.org>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Propagate the error code when clock subsystem isn't ready, so
it will fallback to proper probe deferral mechanism.

Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 010a871c7f25..3169f360399e 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -449,11 +449,11 @@ static inline int spacemit_sdhci_get_clocks(struct device *dev,
 
 	sdhst->clk_core = devm_clk_get_enabled(dev, "core");
 	if (IS_ERR(sdhst->clk_core))
-		return -EINVAL;
+		return PTR_ERR(sdhst->clk_core);
 
 	sdhst->clk_io = devm_clk_get_enabled(dev, "io");
 	if (IS_ERR(sdhst->clk_io))
-		return -EINVAL;
+		return PTR_ERR(sdhst->clk_io);
 
 	pltfm_host->clk = sdhst->clk_io;
 

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
