Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891E1606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 03:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UWZnXiEM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fh+XCPWOouJoNhuUMkH+ND+rtEUJ7wd1Z324E1lAyjk=; b=UWZnXiEM/g31u4/tPnlJ/cDMdY
	RtPFEMHDZvUCadg+CCEj4zNmK12gy+hnZSmrz7/7lF+/CLZ8bGMe5wX7Hjyer5f0s8b8v7TdwprP+
	MHRgwgUarFTmSzZjt68iSXZ33K3Z+vZEbRn2ddbba8HbweD6GIMi58QtaNKLoMNwjB9ortTdt6dLA
	qG0EQ9CMCRQIscg6d70+OC48NQZh+Lns93QPfOPD2582Jiz6U+KtcVxDmFFnUfF4ijFMg57p4Uh9i
	n/z4NYr6WwRq0QMGlFfUMTBbHiYoIZLDHpqhcJmW6mbVM3y57wKR7k7kavUq/XYFRZ/EMLbX6nGsL
	j1FTOnFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxlC-0000000DQWQ-20JV;
	Thu, 03 Dec 2026 03:45:31 +0000
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxl7-0000000DQVg-13g5
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 03:45:29 +0000
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADH0pPO5RBrbbtFAg--.1807S2;
	Thu, 03 Dec 2026 11:45:19 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] riscv: pi: check the extent of early bootargs before copying
Date: Thu,  3 Dec 2026 11:45:17 +0800
Message-ID: <20261203034517.63221-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowADH0pPO5RBrbbtFAg--.1807S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJry3uFyUCFyxKFyfJrykuFg_yoW8ZrWfpr
	WUGws3Arn3JFyUG34xJF4Skay8WwsxKwnFy34q9FyxW3Wjqry7JwsYgr1j9r1Yqr48Ary5
	tFsF9a4F9r98AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkE14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_
	Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUSLv
	NUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_194528_011057_A36292CC 
X-CRM114-Status: GOOD (  11.18  )
X-Spam-Score: -4.2 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

strscpy() limits the size of the early command-line destination, not the
size of the FDT property. Check that bootargs contains a terminator
within its own extent before using it as a string.

For absent or malformed bootargs, leave the copied length at zero so
CONFIG_CMDLINE_FALLBACK still selects the built-in command line. Keep
the existing treatment of a valid but truncated command line.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Changes since v1:
Keep the property length separate from the copied length. A libfdt error
cannot become a destination offset or suppress fallback.
Previous version: https://lore.kernel.org/r/20260403143003.3-riscv-pi-bootargs-pengpeng@iscas.ac.cn

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 arch/riscv/kernel/pi/cmdline_early.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kernel/pi/cmdline_early.c b/arch/riscv/kernel/pi/cmdline_early.c
index 0afbe4077cb8ffba380e9b1862e711b6323468db..7fa2a9255ad5c524a95d908c69d63967db1e1c83 100644
--- a/arch/riscv/kernel/pi/cmdline_early.c
+++ b/arch/riscv/kernel/pi/cmdline_early.c
@@ -14,14 +14,15 @@ static char *get_early_cmdline(uintptr_t dtb_pa)
 {
 	const char *fdt_cmdline;
 	ssize_t fdt_cmdline_size = 0;
-	int chosen_node;
+	int chosen_node, len;
 
 	if (!IS_ENABLED(CONFIG_CMDLINE_FORCE)) {
 		chosen_node = fdt_path_offset((void *)dtb_pa, "/chosen");
 		if (chosen_node >= 0) {
 			fdt_cmdline = fdt_getprop((void *)dtb_pa, chosen_node,
-						  "bootargs", NULL);
-			if (fdt_cmdline) {
+						  "bootargs", &len);
+			if (fdt_cmdline && len > 0 &&
+			    memchr(fdt_cmdline, '\0', len)) {
 				fdt_cmdline_size = strscpy(early_cmdline, fdt_cmdline);
 				if (fdt_cmdline_size < 0)
 					return early_cmdline;

base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
