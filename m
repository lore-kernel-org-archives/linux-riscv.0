Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFFE606A32D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 02:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e7XsYD/P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7haaYQt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XeO64oQcA3ZsIGs8Xx71lhl/GF8JOZdv/32Yt4EWsZ0=; b=e7XsYD/PzipphckzirvdkkMvju
	Lj7JNE5HW9T0Lw2iMYo2+pf9NNDt/RntnDxMZkVgH0XXUB6r29PBR18sdsvEwG7IeljbiDfqRU0V6
	Qz9FbaN2wfL9jXe8+Eib5Tg83GAjPcPxSoGxegaQYjMvxmAVwyIVe7wip5uGcq/iWmGWZ47Gf0afs
	qNMFQuReqlqCRMfQOqvA955m+aejpWsMrzFWyAsPYpDDLe3xQVvDsc5SPeAFQVdTWzzs1XN2KqTo9
	N+yN86fHM6htJMuCbINW5JmYP1CFIGH5d7SZRUioABdKEKAicTm96vFz6aafMP5W1j5MyVn23QmdC
	pEFgSQOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWe-00000005zVx-2wqN;
	Mon, 14 Dec 2026 02:10:52 +0000
Received: from mail-oa1-x30.google.com ([2001:4860:4864:20::30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWP-00000005zNy-2yNe
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:39 +0000
Received: by mail-oa1-x30.google.com with SMTP id 586e51a60fabf-483d290f398so1240523fac.2
        for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 18:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214236; x=1797819036; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=z7haaYQtUs6Jwofm5qlKzC5CCQ4nGgjRqKfWYPoj+RM/OFwkZHN2+CpFmCzyeGjAi7
         0AzVj/oiXVigKZeldjSWyoDTYJ5hWoid8mT87ocigvYRolItAQL9smubB9rwNCiLXBWr
         WkZFORDAo/IyRIrI/lLBYL3+2jcC5dlPafeeSwXFiA0xrvBQ5JJyH4pQFbdoVRD2a0iG
         +TpFguB2ZgebVYCUPRGeYv1S+0ac0IPQuLm3fJxExMfYE4nUvaTyVUKYC3CoTikiO/tn
         EuRb5aO3Ve2Z5gdHqbUkxixqZmefvRxhTVIeGxNbCv+zOFeDCl+Izmu5sHxQzZV13932
         rwpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214236; x=1797819036;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=erqSJOiAuU5ylCGH6tVUYcoIJ2UTT0iujf5OWqyrwj2ykTSiyN1o85i/VOrTRoy/Ys
         FtIArZ6UxO0D9YZqTju2Ig1PHM02bX5R/434ykRppEpK440r7xhFOgaYmJF6bMozHdZs
         tEjfcMxjICPkRfkiK/cleIqxZltEab9Da4U3DjXBfdoSdFL0SUltMxSWnlLNpzcUhfrR
         phtTteHRduozRXzge1eJOjgCWlqU/ASrcFficKZZ+cr/L7+U9NgMhLgGKIqfzfVCTXpj
         QQTOjMuIIITDbthBpmHlFE9/xOlcIFPnneK7F4qK7PLTAZ6k5BGrXUz4jvBeYdtfDcoN
         rMuQ==
X-Forwarded-Encrypted: i=1; AL+hErHgDWuTjwm9DjoyN+lrHrpgZn9VwQaMMLp0TkjL60IxCKxBLzJ1tl/lprlu5cEI0TQAvejox2cTSFC3uw==@lists.infradead.org
X-Gm-Message-State: APuU4Z80HypZvf6ugvXQ199e3LaJztCiXvvKT/34IhnjInlgCM9EReGH
	NL+V5V1zJKam6xhWw/mr1TbjPg4RkVb2qnSJHF1coK/T9Vywgf0bN3Cc
X-Gm-Gg: AZFdTZdQfzmLCFkI0uKd4AsNeTj7dVaLQtdoH4yIbnjd1nRi1umz91ex6a0GCEI30sO
	q95MDnBzreeYuAShGRXBJ021NXHRK3n1K2Ch2ipKZ/GRjPQ8+i2v4pGLiemBDL1lHW5h0lY1LzA
	a5B1rmdyR26+d5wDF7bYDC6w8gYasTcCkfhOELZ9MpUSaYrV1RibAZ7Wg0h0o4hymkdHm6ZSIKW
	wur7el3exEyb4bdEFq/QZuQTOBfRsaehl28AlWD6CTXWF+c0k5/StdFCvlmDY2wIVowfMiDKGxn
	TL6XY+KHHPdf6PsZQ2W+jkZ/PAxllwUKHgaBgbCY9JvY2sUHHnK2enND06XW+pZAunmRK//jnTL
	3x+NembqcH/X6Dz5Iz9FHhGnEmNXBDz8/kRPhk9NOjWFmzsvPIUTnPvyGSKCoInfJf8JJeCWOwJ
	NWItxtRZQB40g6V6DnS9uL4aW8u7H3C8OSKAP2Qqph8xD6UQ0gZSrYWaZVngzQPZfXkl7Qkv3OS
	UVfv4F3Lq/32QGIZ1k5Za/Hnejfh3XCtYRRj5cJLvW7bv2ZGcMckJZLLYTPqaPGB6CPGbTbaTgY
	q0x6Y7ZPWVhaeq6Qn0TGlL9l83eVKerRjCeU8/cnfiITB+aDPNI4jooRXhfhYsqpWT6ISi/S+Hx
	MMgSC7VLGCGjpp/QUUZSJ6bZGpHZLHw==
X-Received: by 2002:a05:6870:1b84:b0:4ad:5e50:9ab3 with SMTP id 586e51a60fabf-4fe2aa24442mr6033594fac.21.1797214236471;
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5afad116sm4149385fac.10.2026.12.13.18.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: Re: [PATCH v3 0/9] mailbox: Fix locking, lifetime, refcount, and bounds bugs
Date: Sun, 13 Dec 2026 21:10:32 -0500
Message-ID: <20261214021032.2367687-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181037_837114_60B5E2B5 
X-CRM114-Status: UNSURE (   4.51  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to for-next branch, thanks.

[1/9] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
      commit: 9cdb12c0225d
[2/9] mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
      commit: 8fe25d747b31
[3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
      commit: d4f6c94319de
[5/9] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
      commit: fa59fd7d2997
[6/9] mailbox: sun6i-msgbox: Use devm for clock and controller registration
      commit: 88bdd31b74e7
[7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
      commit: 41cdea157165
[8/9] mailbox: arm_mhu_db: Initialise channel registers before controller registration
      commit: 0621adb3ae25
[9/9] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
      commit: 44e07978690b

Best regards,
Jassi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
