Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28674606A32E
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 14:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FruQs6oD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0x9sLiW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xyl918FFO0YghKACDVnCtMqMx31EHEaTc/WR12d52TI=; b=FruQs6oDfxQA10VzC6y4aPZRO8
	HQ2Z1nL1yCGUAH0mxSx9NPTPN2qZM3PsjDNGpdibhQvWSoIPyMkmbs3hOl23ZGfjTWwAJv0pEQYLt
	2jWjC2l1M+TVLmXHXOouECFDgVAo/ftXOJJeubG5JWl2S/lDQuQnyr0It1yChTczOeOMr0ZS4nZ3T
	UkwOAErXmbYBiEUB6PJI4tsGQjb10mkdiS8e4xLaRueaK3gdlHrdHYFGCAzPlkYhykIKX/QaYOSN2
	O6OAE2XVkXhPkVHf6Smop8paxmzO3SOqBQ5lL2fUNweJmyJ3RoTezcK6pezBPx27UCSC3TJWhhpMl
	RStoBHlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg7r-000000029SD-3oOp;
	Sun, 29 Nov 2026 14:43:36 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg7p-000000029RL-3Aq0
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 14:43:35 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38644aedba1so15923339eec.0
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963412; x=1796568212; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=82JBmQGWkNqLfVOPZN9HYSTLoUh+g11sNZnNKTMRfmY=;
        b=O0x9sLiWyb9O7DYxX7Cb1S39OAKAQL/GWy+STwYec/Y9luePf1bTQAuDmRQccTkW4O
         LBPrpj5gOngp88BJkXjJhfvtv9jnnmUObGs/rzHQ/FEmAWrjc5GZlHTR/G38XKHd/esc
         XKR6FvSqPup/VQwHqt5Dupy+IuctmHqBSnbfiIcGv2ACs1DucjxmhkTdqJ6Bxa3GVRqw
         Cj6XRPju2XyE7lSWbwrGxN9huPktvRovWYEHkEYQGKEvBAKcLXroaidenQVuXiKQ8ws9
         x050afnITAbV5Ag1GzrdDSnadAWSne9zRdag0IQKUb1MguhksrALBteNaP65KhKIxWKd
         8l4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963412; x=1796568212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82JBmQGWkNqLfVOPZN9HYSTLoUh+g11sNZnNKTMRfmY=;
        b=sztXzq3dvJZEbtOTWgbOcg4GzMKf7rMI2w28WNAx1BZZMj357oZVgu83yUh8kw1U6U
         IxYUXt1y3L6aQI1nF/ItFUSjwa9wuVI3K//GwgafYOzZyLFlUukyy6OKkGb2K8mEUoK0
         dgDeeEEsZG26gzg/hapk0NL2SI7c2Rk9SOjYkri02a6b2le7YNtv76ZQlkQuZbKXqivY
         3MOJAAy/EexFm+wJZup6x+3gIFxOjeeoEEoZp2smUovNFugFYjEJyQsnybqRGLxJq0eQ
         2le0o1JQbLbdD+ybMMmJe8JlXWSXSpkvVhMjIY+Ykimmt1mAW4CNLzXQTOGm18LZSHgY
         xplw==
X-Forwarded-Encrypted: i=1; AL+hErFqi6+uAYUoG4ZVXqu1C6cjsgTRbnhLpRVXM2ZMPNjCRcpO8FAlF0Pr4kS1NuukoZQAXi1IAgqaqAwOVQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/7U6F0IW53NnOJ6u1LCbXTp1PHU4t+SIDlNnsHdoYWx8mqckZY
	aBEk/t/MytHDCjMGWTErZu7LvYKhUcpAR6sOG7mLKiE42mxssrQVKhzC
X-Gm-Gg: AZFdTZetwFF2E6qizwIakgQuu5FjAJgiHTkUz21zrYyjqAmF1pdHk6KqTTSQg52LAPP
	5gj2B+8PSJ1+O0BSMn8hOp5lwzs34EAyQ+Vy0UYWVBrIn6SJb4QfnAM2cDK9hWb+zqecZX2dG31
	eq7INSop0VrG9FQN8YBXQl8IiwxT7fzaxSesYSPUG6XUabQOwUXIqR8grGli8bZTUAFqqQ1M8bc
	hmbQ/domEq3g+PfikVNrYvFGPSjKu6JYvmIBAIXAlHpRYusm+blg4uGZYf9ZXai1wjcOTXO4NwB
	BRb4DNUUu8U1QWA/6tGSq1MgaV8Y6+6y5jMyDF2ZuCHQ2DW6vjy9OqAPDr9kDVs04r5/tb1n3ls
	HNjRI3gjBEVjqnnYM9kGpps6En+F3uw7FVlnLK255SUkIns5w3MseFw5sB4cbqcyK08UVz4hFtC
	DCkfm6rhtz9Y7vU4SUxZNHY55SFbtRx22HVUenO2SIj+JXugpxOfh+FPzWO1VgIdXAtqpZH5zpD
	sLdQowIFGwxDme04Rw7Mz1jVYBXWRVmSNQN39f17qQk4ZMexDVmuZpsMjoaaVAbypbX5EyGJsXa
	L62GnywMin7cweGrqVDRXDNZUGU/bbw=
X-Received: by 2002:a05:7300:7316:b0:386:c5d3:7300 with SMTP id 5a478bee46e88-386c5d37603mr22967841eec.12.1795963412243;
        Sun, 29 Nov 2026 06:43:32 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:31 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
Date: Sun, 29 Nov 2026 22:42:47 +0800
Message-ID: <20261129144250.3212056-1-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_064333_822260_6E440B27 
X-CRM114-Status: GOOD (  12.52  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds read-only NVMEM access to bank 0 and bank 7 of the
SpacemiT K3 eFuse controller. These banks contain temperature calibration
parameters and other configuration data.

Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
across repeated reads and five unbind/rebind cycles. Reads from the other
banks returned zeros. With the separate K3 thermal series applied, all
seven temperature channels resumed reporting after each rebind.

Changes in v4:
- Restore the explanation for excluding the root key and SSK banks in
  the driver comment and commit message.
- Collect Tested-by tags for the driver and DTS, and Reviewed-by for
  the DTS.

v3: https://lore.kernel.org/all/20261122173810.2409146-1-duge1256@gmail.com/

Changes in v3:
- Use an exclusive, managed reset and assert it on detach or a subsequent
  probe failure.
- Use a 512-byte NVMEM space with bank 0 at 0x000 and bank 7 at 0x0e0;
  cover the other banks with keepouts.
- Update the binding and DT calibration cell offsets to 0x1c and 0xea.
- Clarify the shadow reload names and remove the incorrect reset comment.
- Drop Conor's Acked-by from the binding patch after changing the NVMEM
  address layout.

v2: https://lore.kernel.org/all/20261116075423.1519438-1-duge1256@gmail.com/

Changes in v2:
- Trigger a shadow reload before polling FUSE_READY; fail probe on timeout.
- Enable the clock only while accessing hardware and leave the shared
  reset deasserted on teardown.
- Explain why the root key and SSK registers are excluded.
- Use an aligned __le32 cache instead of put_unaligned_le32().
- Drop unnecessary Kconfig dependencies and the bootloader initialization
  requirement.
- Use devm_platform_ioremap_resource() and align the register definitions.
- Enable the eFuse node by default in k3.dtsi.
- Add Conor's Acked-by to the binding patch.

v1: https://lore.kernel.org/all/20261106060525.346873-1-duge1256@gmail.com/

Jiayu Du (3):
  dt-bindings: nvmem: Add SpacemiT K3 eFuse controller
  nvmem: Add read-only SpacemiT K3 eFuse support
  riscv: dts: spacemit: Add K3 eFuse and temperature trim cells

 .../bindings/nvmem/spacemit,k3-efuse.yaml     |  63 ++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  23 ++
 drivers/nvmem/Kconfig                         |  11 +
 drivers/nvmem/Makefile                        |   1 +
 drivers/nvmem/spacemit-k3-efuse.c             | 206 ++++++++++++++++++
 6 files changed, 310 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 create mode 100644 drivers/nvmem/spacemit-k3-efuse.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
