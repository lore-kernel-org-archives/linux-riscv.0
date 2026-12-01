Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE438606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wGxDBOc2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aO0CUJxt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:In-Reply-To:References:Message-Id:
	MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WNc2HYy2gYl07HOzbZ9NOwVmFBC6ye18pfEAQfQ1TZY=; b=wGxDBOc2m3KmG8HnH5Kt2IPNQU
	sevEUcJ+tq6gN5Z7/yxTf2G2uX9uajskvKdZIftLEOV/TKQK8okCApQN9YFvcJ6LNAekJiMhGqRMQ
	jc2kkBWob54VxiaY+tfMh1/j2Rt2WV6MgQA7LNNK0TFgoYc9WZ+5mtXmKgh6u5kATxI+RXaj/KOj1
	KU5oYox1UsPpJicerHe3g+PDAwUyqEOpdhzaFQIINW8mG/fbuwcpbyMlKZsKhWBfI0ophEeeG8C8V
	hNvm7JIm4bUHmpZeYBBafC7+ITc/jS+24nq0Ju3juDjPJeFVKqZWnMMMdStuAlXpk4h32OHIRYtz6
	e0Xr9HZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWT-00000007T7S-0exJ;
	Tue, 01 Dec 2026 10:55:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLWR-00000007T6h-3Pcy
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:55:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 453BF61EC4;
	Tue,  1 Dec 2026 10:55:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37FB51F00897;
	Tue,  1 Dec 2026 10:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122543;
	bh=AU+2+aAKpCKAG2TjhVg9oZckgOB7m6UMAbvmrsviRm4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aO0CUJxtiRIo8FmP7FZh6Amu/13c3QCqJ8VuMR70UFzmmBI2Oiwo02Tp8fHJ0OFDR
	 vTzFJHo8OFKXmFYgxGs0n4JlIElSN7Al+Qoeizsc8ZsdDcYpxihwIwdgeyQd/Zvapj
	 bvF7yxZ4Wdn9YPvr/xnruJhQTOJS8+vL3lpcSuG+EnfT0E+IZj122Se1/TRuGLs46S
	 oxIDHgmtdmdNsfx3zT/6pinIffrHnEc063+v9YqwwuWa+DB+1ZzTfw7q4pTzTbnW9n
	 +kh03pQZRl2SJY9Wx3aXz0OOkL++nXZyFbSka+/iwq0KEwVSZMjTEr8cxCRRvz5Rev
	 FbY52fDS///sg==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 10:54:43 +0000
Subject: [PATCH RESEND v2 4/8] mmc: sdhci-of-k1: Improve power control
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-07-k3-sdhci-fix-v2-4-6645f4fe6eb1@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1065; i=dlan@kernel.org;
 h=from:subject:message-id; bh=bGtE5+romsUh+Sad1pDbHy6hMRGj3+ZqI7UY2fL/7Ew=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDqeKRy7NocFyRIbzovy0/JLZdLQArNtrreqQu
 5/OA134RZSJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6nihsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+11Rw//cTigX4PMzWeS9Zajl0Dzs919yE5NjAIjz6OQbZezr04atXqGjTkFR
 6tWjU8RmcNFGA2YGzDpnYzwaC/9HROEYx8KLuYUDbljzF1KmJytjs3hYCb+Kl2fVNsCM8odJiPy
 PPAzalGCPo1TeXXNkCIr6PRD3D2dxaG8MIFY2AbjiUFFvc+XXElQ1ntGzJyG116WAY1YIqkM0/v
 cWLH9q/HYObJ9424gysIo9ZF3vuDuhEXLkw2tErUonG3QecZNkvNa/EETcvnqo+EJnYqJn1rphz
 9ymkNzYsMXiZvW/XT4bnSTMh0Gt4C/DJ8XRoagsPi18H/Wot3hIzZJ8RRamddlnA3V4+Yp91lp6
 tFlh45RE5y/QOqpr7Fs8CNwiCjj5W1GLU1+hozSHCmS/o5gMGOb73XpA0zAH09fRWsNIYO50sUP
 lufiZlC3HS1RB1miZqcAeMynJPrBxUx3JbJY/O66g7E4VtPfV/WzJSzcSo63J8qWYn7t+YdllZG
 SMK3huKalXaBcbVPG71+lSus20BO0shnMbvMcPF9QMTwT86tHw3IKqIluco8Sb6E7EomiNMR6Oh
 W+LcVdZ7P2yDJPy5Two+YYXqt+BuC9Dt8/27eXLELnGvTjcZv+nY+HhUSGoK4MnWD/w+iiFHjLC
 hRhh32vjxrmmKJ9R8IeTaU9IiwlL8I=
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

From: Long Wan <long.wan@linux.spacemit.com>

The default sdhci_set_power() skips the SD bus voltage select field
entirely when a vmmc regulator is present, leaving SD Bus Power in off
state of the power control register. To fix this, configure the bus
voltage explicitly.

Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index f86f3636f5a9..5fb4692b58cd 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -497,6 +497,7 @@ static const struct sdhci_ops spacemit_sdhci_ops = {
 	.reset			= spacemit_sdhci_reset,
 	.set_bus_width		= sdhci_set_bus_width,
 	.set_clock		= spacemit_sdhci_set_clock,
+	.set_power		= sdhci_set_power_and_bus_voltage,
 	.set_uhs_signaling	= spacemit_sdhci_set_uhs_signaling,
 	.platform_execute_tuning = spacemit_sdhci_execute_tuning,
 };

-- 
2.56.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
