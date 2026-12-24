Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7BD606A692
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 11:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vey6Mxn3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUiZFQTe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Cc:To:From:
	Subject:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=X0WPSAxIoXGUhLZe0CwYwZYxr3NszzkFOlRAb34rwYw=; b=Vey6Mxn32QnoRYHfIHleW+GCXq
	OQ8LsIDDLfdVxG5GTGKeWNIvkzLPTpU1mshZpQ10JQM7+9pQK8+yHwumliLRkUULLSuOZBUVmZP6M
	+uCfW7YPq5TuzbsxNGEp2JzTg6OULgzLn9yO3rWpP7BzA9cGJkKHgkL5zaWNkHcMWe40pg+BbC5N9
	O+IGAqjvsBf5u1VYMfJc6ANelfCSpvzgByt8bzLD1GBEhDYKyKRDeLXbuT/pa/12xPUqsucKPu4uk
	qVslGwzzJdByxm91NlFHq2D/NAbMZXBdylAn75ET43NVxfHA1o5LBE/uQW4N3H9cwFzKNeAzjcjVQ
	77c226VA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh5n-0000000EzDk-1c2x;
	Thu, 24 Dec 2026 11:34:43 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh5l-0000000EzDL-25G4
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 11:34:42 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so995200a91.0
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 03:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112081; x=1798716881; darn=lists.infradead.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LC6TTooKlHi3nKT43E03mCPSyP8OE5OkCaivvfmv1U=;
        b=mUiZFQTeNn9UqnLy2sO01LFgBt6jrTARUK8RRD0aEi5CjEEPN/VhESAdNboTTuXBIz
         uRxMwXdwtPGklC8fQUQ2/8Xxh4WBUunzsrDVCpB7GdQNuV40YhVeqpPNxW1In5/F/8KU
         23n9sDodYCPdXPOb9fqEI+DI4BG+9BriT/KM30BApM3buQ0yf/2BoY6NDwlmskvBtwlD
         kfG1UfCNog2Ippo0orvYM87Y+SlcP5f8HoyNVuU0DLSMAL+Sr3oUA3L7NSOHmuz2NlQk
         x5Byl9fUa6uMznXuQOHjOnvmOg9irozP/Lv0l2Tnbxkr8vb/ilaiUt7Nq8HEf+k2OXpP
         zJTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112081; x=1798716881;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LC6TTooKlHi3nKT43E03mCPSyP8OE5OkCaivvfmv1U=;
        b=0+k1TI0hGWBrOsmfCQnFlmI3RGp+yrhJmyrURILS/xtNOiQ8/T6eSJo/ow+zemzClX
         7Rihkywo1ermuT9O3IfyfEsPethhDc3ln3BVhKhj9pJ1tDx5jz67aIqt99WCK/ZBTal2
         5WdfmWqy/hZbgVK/tmcmwuei8P/ihgSs4oUWDgaSY2sxUDu1/jq5M9F/cM+cV6L/S7A+
         vO86iziSM9m4yrCy/p/6KeDsZ0tCAv1GazeVcvUOUwk3PYdD5VBXLbhJsrvBHcWuGchm
         dMMJRlDy9WEYYPDpS+yQzDhP8I5E5kTSSS/5FgoA+laiaHyl+MGwObRnNtejVXGMFu2w
         VxNw==
X-Gm-Message-State: AB4q+uHC5X3yq3YFooFCAz5FDMFUXNnq5mBv9Je6IKmhoSel0DZH4CKg
	+SubKv6pFxunbJZBjZSV/k1+1kzCGX672KBijsLiNe3q4xQjHrFmvgh/
X-Gm-Gg: AZFdTZcAyUn6fAVvlwunQCaCod5tcB9F3T5h8MMR7ifyxQVx+FqDzqrHuDtOal//zRi
	7Ku/OVfrD/zMB3QXdDiEOFrcbjA5tLR8kyai3w3Z6Ls6hIJ8M+ZhRPm7L6S0OKUHHaIEn8tnink
	95xWP5aIhwzOKQoB/Rh7yPdVIAAmZETGhxVpGrs71jRB6EZ41f3pPC0B741+bZG45b5bs2WWKOP
	9hgbeRekByWya7f7yT2+KrjKrfVdNVa5S+64zfVVrDYBUQneFLeXh9UuGsXvxNZT1xEs7NpfICJ
	9o8o4lPj0+7WPGe7ibzhVrnycqyu+lZkgfNcE7sJqRZ9g2TeG7H7ihIx5C8pr6qWuDeNAHo1+R1
	TDDIX2AXK8rqvPQch6e02EPlTgY4gsCPmsQegEsrut1i5GlrJEntAZnQ3VtXRh67QnyD9sQJk76
	+J8pMaDbL/9eU841ZVPsm772wt828w0Q7DZIakS10KzYpk9g0WfNTBrKSGV0EXBLEF6E00BL8Cs
	LFHyVi1+vwLs55YjuXlZ+2+Yj23cINdH3h6IiuTM1idZGtKcE24FL4xGrH9n6nATv29kCzy1TdG
	0f/YiKBcliYKHHQMl6rde1kMlaGGxKBoNh3iMmkwaBMQfzfneytsqzPFngSAhfw=
X-Received: by 2002:a17:90b:48:b0:3bb:ac6f:48bc with SMTP id 98e67ed59e1d1-3bbbae070c2mr6320855a91.0.1798112080617;
        Thu, 24 Dec 2026 03:34:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm26092905a91.10.2026.12.24.03.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:34:39 -0800 (PST)
Subject: [PATCH] i2c: microchip-corei2c: reset the controller after a transfer
 timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
 Daire McNamara <daire.mcnamara@microchip.com>,
 Andi Shyti <andi.shyti@kernel.org>
Cc: linux-riscv@lists.infradead.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:34:33 +0000
Message-ID: <179811207303.3892554.12145876467182055640@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_033441_541102_BCECC976 
X-CRM114-Status: GOOD (  15.61  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mchp_corei2c_xfer() sets CTRL_STA to start a transfer and then waits
for the ISR to complete it. If the wait times out, the function just
returns -ETIMEDOUT. No STOP is generated and the controller is not
reset, so it stays in the state of the aborted transfer.

The ISR ignores STATUS_BUS_ERROR (0x00) and STATUS_S_SCL_LOW_TIMEOUT
(0xD8) in its default case, so a bus error caused by noise or a slave
holding SCL low leads exactly to this timeout. The next transfer only
sets ENS1 and STA again on a controller that is still stuck, so it can
fail as well, and SCL/SDA may stay held low.

Reset the controller (clear and set ENS1) on timeout, which aborts the
transfer and releases the bus, as the driver already does at probe time.

Fixes: 64a6f1c4987e ("i2c: add support for microchip fpga i2c controllers")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - fee465150b45 ("i2c: aspeed: Reset the i2c controller when timeout
      occurs"): reset the controller on the transfer timeout path.
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): timeout path left SCL low and blocked the bus.
    - 98f2e9e6d6f9 ("i2c: iproc: reset bus after timeout if START_BUSY is
      stuck"): subsequent transfers failed after one timeout until reset.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-microchip-corei2c.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-microchip-corei2c.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-microchip-corei2c.c b/drivers/i2c/busses/i2c-microchip-corei2c.c
index e5fa28f20228..110b95a6aa2a 100644
--- a/drivers/i2c/busses/i2c-microchip-corei2c.c
+++ b/drivers/i2c/busses/i2c-microchip-corei2c.c
@@ -412,8 +412,15 @@ static int mchp_corei2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 
 	time_left = wait_for_completion_timeout(&idev->msg_complete,
 						idev->adapter.timeout);
-	if (!time_left)
+	if (!time_left) {
+		/*
+		 * The transfer is stuck, e.g. after a bus error or an SCL low
+		 * timeout. Reset the controller so that it releases the bus
+		 * and the next transfer starts from a clean state.
+		 */
+		mchp_corei2c_reset(idev);
 		return -ETIMEDOUT;
+	}
 
 	if (idev->msg_err)
 		return idev->msg_err;
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
