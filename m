Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95C2606A33E
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 00:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CrW9FwiL;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=iRHV5LRT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:MIME-Version:Cc:To:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PpxsHRr/X5h9CuTf3i0RCqUUsEQxMqKjaM8yrK0isSM=; b=CrW9FwiLPqcsXgJFXZuvYHtLct
	DJ8F4AZvPiGBqn6Sf6NlEzAzPk3sAaLUDl27lmdHvimXqvbEf6hRpeHe8S7bKa3aTe4x31tkN3FCt
	Q8H1l0ExpCbtDrrL4jvQsC69IbVMiUgjgZLzk4V/Y3EJfVWJ1CFvc17DASOzGC+cE+/T2+0O5mcVh
	QgM+Qamn2o9IGluvaY1hxl9KzregfeKIM05A+2Wew/nKihmu+7ZvJeWDb015UnVJNXXGVo+1U6ucr
	PgxKE7L42ygyiWpzarMRm6dnzC817q7xGbe8r5x+mKKO5v1ZRDBTcLj3ioexlbPAoQHqSV1M6RS+7
	DTkcCgkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGyz-0000000GDmy-1L6b;
	Fri, 04 Dec 2026 00:17:01 +0000
Received: from out-1.mta1.migadu.com ([2001:41d0:203:375::1] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGys-0000000GDlP-15y6
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 00:16:55 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=gVHTuLfgoFmhXozEK79udTl5a49FGpx00ZidggXDYSw=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343411; v=1; x=1796948211;
 b=iRHV5LRT8Gfr2z7Du3PPOqB12WGrMFHXErmbVN39w95ZR2Bw5h8GVHRgBkyz2MX57w7IPXvF
 EwZ3wj5gIF/AND9BHEiZZ32mZIoCASFVx1kSI/ZigvhKI0TlfeUTx0q9zJIram2rhKCzTLG8S2G
 yGsWkqF0uCbXW0yBvXf+8wZrm6wRsidkX59SpngcTlrwYHbXWDQva4y+ilZUMckMCxMsmpPw5Fk
 HyBvMXierK4LK+Dmhsl/6ezA2cJTlqRIeYutNMFKibTAigky5LywmRPAwA+YaZ9Tl4plljTZTB0
 SO9h3XAZ/8VhqYD39c+Eps19g+NydXyG5hXbOOput7Ibw==
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 083ba1c7ab71828d;
	Fri, 04 Dec 2026 00:16:51 +0000
X-Mizu-Trace-ID: 083ba1c7ab71828d
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 00/11] clk: Set __counted_by counts before filling the
 arrays
X-Change-ID: 20261203-clk-onecell-count-order-90a91cb82afb
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 16:15:38 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_161654_451993_CA7F1E62 
X-CRM114-Status: UNSURE (   7.43  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ten clk drivers access an array annotated with __counted_by while its
count is still zero. CONFIG_UBSAN_BOUNDS reports those accesses, and
CONFIG_UBSAN_TRAP can stop the boot or the probe on them. In v7.4-rc5,
this affects Clang 20 and 21, where CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF
keeps the flex allocators from setting the count. Nine of the drivers
are also affected in older releases.

The bm1880 driver needs two patches, because its array is also one
element short. Patch 9 fixes the size, and patch 10 sets the count
earlier.

The Cadence Sierra PHY driver has the same late count, and its fix goes
to linux-phy. On next-20261202, patch 3 needs a three-way merge.

Functional tests ran under QEMU TCG on arm64, with RAM-backed registers
and with stubs for the lmk04832 SPI bus and the zynqmp firmware.
Mainline with Clang 20 and 21 drew reports before the series and none
after it. So did backports to v7.3 (GCC 15, Clang 22) and 6.18.y (GCC
15). The clps711x, mmp, sifive and jh7100 drivers ran outside their
platforms, and were also built for their own architectures. The sifive
driver also ran on QEMU's sifive_u. Not tested on hardware.

Code and text developed with LLM assistance.

---
Ben Cressey (11):
      clk: anlogic: Assign .num before accessing .hws
      clk: lmk04832: Assign .num before accessing .hws
      clk: mmp: audio: Assign .num before accessing .hws
      clk: sifive: prci: Assign .num before accessing .hws
      clk: visconti: Assign .num before accessing .hws
      clk: clocking-wizard: Assign .num before accessing .hws
      clk: clps711x: Assign .num before accessing .hws
      clk: starfive: jh7100: Assign .num_reg before accessing .reg
      clk: bm1880: Size .hws by the highest clock id
      clk: bm1880: Assign .num before accessing .hws
      clk: zynqmp: Assign .num before accessing .hws

 drivers/clk/anlogic/cru_dr1.c              |  4 ++--
 drivers/clk/clk-bm1880.c                   | 11 ++++-------
 drivers/clk/clk-clps711x.c                 |  2 +-
 drivers/clk/clk-lmk04832.c                 |  3 ++-
 drivers/clk/mmp/clk-audio.c                |  2 +-
 drivers/clk/sifive/sifive-prci.c           |  4 ++--
 drivers/clk/starfive/clk-starfive-jh7100.c |  1 +
 drivers/clk/visconti/clkc.c                |  2 +-
 drivers/clk/xilinx/clk-xlnx-clock-wizard.c |  2 +-
 drivers/clk/zynqmp/clkc.c                  |  2 +-
 10 files changed, 16 insertions(+), 17 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-clk-onecell-count-order-90a91cb82afb


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
