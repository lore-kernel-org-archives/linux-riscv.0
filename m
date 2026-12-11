Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA2A606A325
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 13:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w+rOQDza
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Message-Id:MIME-Version:Subject:Date
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FTo13DmEOyIwhTZ7k/LmOt/3p2bRipcBY9EOekWn3iI=; b=w+rOQDza6OvVLahGmn/lVIKfIe
	4IQ3VHZiUKKuzRWCb0KdIQ65Jq47sNVPndVBtCLTw8D3XzKjtmWqm24B94zPKRgKCFh3es1O83D8f
	f4ZotlCnzQ3VkxXi5vKOTJevy45ADMyTq55p0fzWzfULw7ngocmamsK7niN5/f7nakruvQTPFd+3T
	WlqWIZvpWjv2QgL8plQ3HE0yxbELFz4/nqERcXMY/bYk2vPNrFbQq8Z8xDiUfv9cSB+lENU9Fa3pO
	XQhYsFxXUICRFXYpGI852lVl4etj62qaFHh1lK7g0OoBqLemGyiKCrpLLlQ4H3r/ZAWKBYrVxUTBs
	ObtfIHyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0wH-00000000qDx-1ckb;
	Fri, 11 Dec 2026 13:45:33 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0wD-00000000qDS-3dLl
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 13:45:32 +0000
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowACXM7lf_htrnzIJAw--.46606S2;
	Fri, 11 Dec 2026 21:45:04 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Fri, 11 Dec 2026 21:44:55 +0800
Subject: [PATCH] perf symbols: skip local label names in RISC-V binaries
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-perf-rv-ignore-local-label-name-v1-1-f41cabe3c33b@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQrCMAyA4VcZORtYAhP1VcRD26UzUtuRziGMv
 btVj9/l/zeoYioVLt0GJqtWLbmBDh2Eu8uToI7NwD0fiYlwFotoK+qUiwmmElzC5LwkzO4peAr
 nkT0PQ+wJWmU2ifr+Ha63v+vLPyQs3yzs+wdo9zWNgwAAAA==
X-Change-ID: 20261211-perf-rv-ignore-local-label-name-8c9d2b255f01
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
X-Mailer: b4 0.15.0
X-CM-TRANSID: zQCowACXM7lf_htrnzIJAw--.46606S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tw4DZw1DJr1kXF1DZr48tFb_yoW8GrW7pr
	97CF4fGwn8XFyF9an0qF4rXFW7WrsxZrZ2kr1ay3yfCFn2vF1DXrZFqFnxWr1jvr4xZa10
	yFWjqryYgwn7AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9j14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s
	0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xII
	jxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr
	1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E8cxa
	n2IY04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4
	AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE
	17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMI
	IF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4l
	IxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvf
	C2KfnxnUUI43ZEXa7VUbGQ6JUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_054530_292244_78488D7B 
X-CRM114-Status: GOOD (  10.75  )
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
Cc: linux-perf-users@vger.kernel.org, linux-riscv@lists.infradead.org, Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kernel modules are partial linked object files, so many local label
names starting with ".L" are present in them, pointing to addresses
covered by other symbols (e.g. real function names).

This fixes kernel-space callgraphs with a GNU addr2line (which would
ignore local labels and report the correct function name) when code in
modules are involved.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 tools/perf/util/symbol-elf.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index 1e2716c6af457..e3405d54e6081 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -1650,10 +1650,12 @@ dso__load_sym_internal(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 				continue;
 		}
 
-		/* Reject RISCV ELF "mapping symbols" */
+		/* Reject RISCV ELF "mapping symbols" and local labels */
 		if (ehdr.e_machine == EM_RISCV) {
 			if (elf_name[0] == '$' && strchr("dx", elf_name[1]))
 				continue;
+			if (elf_name[0] == '.' && elf_name[1] == 'L')
+				continue;
 		}
 
 		/* Reject kernel mapping symbols for kernel DSOs only */

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-perf-rv-ignore-local-label-name-8c9d2b255f01

Best regards,
--  
Icenowy Zheng <zhengxingda@iscas.ac.cn>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
