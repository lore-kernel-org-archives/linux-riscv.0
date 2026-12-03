Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194D0606A330
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 03:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=efkS5r3P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0reaSA8yRG+XG4cJgfWk6atvbpa0PQY7OCVH6yPp6mw=; b=efkS5r3PcRVjZgxVRoXy3WHkv6
	zaTB5ayOxl6MWXbbmQw/Mm0qYve8jiKQ+X7l3vve6EWGbH+so0990QdMi3KNdejV1maMpG5JljK/9
	2KN5LkvOQi8fO3lGDaoG02TvBdeef39w9d5mVXV+D6pMKOqzWh/5H296VkbegQJIIksNcUi9rddT9
	edsO7z7lkzRlv6iLYXViAzEzcRgVK/zW933hpRcOjHaHxucTn1vCKIve5LGV3CdtV0z85a6Qpwn8J
	KYQqBdoF9klkUTgxWxslcDbi7vUES/KJv1iBqW/SX721ANIQurXUUNrI3VBlg5uGlp7IwKOLNRgfs
	p5VHPaJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxmH-0000000DQdE-21xF;
	Thu, 03 Dec 2026 03:46:37 +0000
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxmD-0000000DQci-2X8t
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 03:46:36 +0000
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADHz5AP5hBr9r5FAg--.51738S2;
	Thu, 03 Dec 2026 11:46:24 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nutty Liu <liujingqi@lanxincomputing.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] riscv: pi: bound early CPU property strings
Date: Thu,  3 Dec 2026 11:46:22 +0800
Message-ID: <20261203034622.63719-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowADHz5AP5hBr9r5FAg--.51738S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFW5XF43WryDGw1fAw4kCrg_yoW5Xr1xpF
	WUWw4F934rtF4rKa9Ykw1fu34rXwsaq347trykC3WSvan8Zry5Zw4Sga4j9r13JFy8ua4Y
	yF4YvFyDKw4UA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkE14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_
	Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUgXo
	cUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_194635_182881_B902FF96 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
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

The early CPU walker compares status and mmu-type as strings and passes
the legacy ISA property to an unbounded string parser. Check for an
in-property terminator before those uses.

Only a missing status defaults to available. An empty or malformed
status does not enable the node. An unusable mmu-type keeps the existing
no-override result for the first available CPU; do not silently select a
later CPU instead.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Changes since v1:
Distinguish missing status from an empty or malformed value. Preserve the
first-available-CPU rule for mmu-type.
Review of v1: https://lore-kernel.gnuweeb.org/linux-riscv/36ac8dd9-aaea-ade9-cdd6-dcd470771633@kernel.org/

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 arch/riscv/kernel/pi/fdt_early.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/kernel/pi/fdt_early.c b/arch/riscv/kernel/pi/fdt_early.c
index a12ff8090f190331f555d9e22ce4d1b3e940bceb..6a853fc52a6f8cd5a800a04f8815fbfce4ab53b2 100644
--- a/arch/riscv/kernel/pi/fdt_early.c
+++ b/arch/riscv/kernel/pi/fdt_early.c
@@ -42,9 +42,9 @@ static bool fdt_device_is_available(const void *fdt, int node)
 
 	status = fdt_getprop(fdt, node, "status", &statlen);
 	if (!status)
-		return true;
+		return statlen == -FDT_ERR_NOTFOUND;
 
-	if (statlen > 0) {
+	if (statlen > 0 && memchr(status, '\0', statlen)) {
 		if (!strcmp(status, "okay") || !strcmp(status, "ok"))
 			return true;
 	}
@@ -145,7 +145,8 @@ static bool early_cpu_isa_ext_available(const void *fdt, int node, const char *e
 		return true;
 
 	prop = fdt_getprop(fdt, node, "riscv,isa", &len);
-	if (prop && isa_string_contains(prop, ext_name))
+	if (prop && len > 0 && memchr(prop, '\0', len) &&
+	    isa_string_contains(prop, ext_name))
 		return true;
 
 	return false;
@@ -197,7 +198,7 @@ u64 set_satp_mode_from_fdt(uintptr_t dtb_pa)
 {
 	const void *fdt = (const void *)dtb_pa;
 	const char *mmu_type;
-	int node, parent;
+	int node, parent, len;
 
 	parent = fdt_path_offset(fdt, "/cpus");
 	if (parent < 0)
@@ -210,8 +211,8 @@ u64 set_satp_mode_from_fdt(uintptr_t dtb_pa)
 		if (!fdt_device_is_available(fdt, node))
 			continue;
 
-		mmu_type = fdt_getprop(fdt, node, "mmu-type", NULL);
-		if (!mmu_type)
+		mmu_type = fdt_getprop(fdt, node, "mmu-type", &len);
+		if (!mmu_type || len <= 0 || !memchr(mmu_type, '\0', len))
 			break;
 
 		if (!strcmp(mmu_type, "riscv,sv39"))

base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
