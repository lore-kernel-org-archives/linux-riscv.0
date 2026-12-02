Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EDA606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 06:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4WXW3xyz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=hzpqGQFQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CJOVPKtJuvIiNj9WEB9H4mQAiz4dWJBfSelfK/gkQnA=; b=4WXW3xyzsBQVSd3Gj+iQXlEFdk
	KqNoQevh/3h+lxpRPP41YbscdJmsYVSjGB3kMecUc2k9Kaq8tnGryqZCSjy6102j1gzX0S1A5wYpv
	1hoZuWvHbjBQw0gRlQzqoh2BAGgGyOlJMrdJK8+xXubOlDEZQ6iG0c4DVI/JAoFzy9C3mKG2BCb0N
	GrBoCmzymAWvm6iy86TH8+nLBWhnSsfB/atcLU+y+524W4BZ3lH3CIdvZUwKEUYZlIYrIHhz8Ot90
	fumP/Q6WPKJFqzalm5tzU7jpSKi0hDAXnV2X9diAYEPeRjS15/R8Y1WaTveF0rI0TX6CWO1cuU1++
	rntwkrLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdp1-0000000AORy-3LvV;
	Wed, 02 Dec 2026 06:28:07 +0000
Received: from smtpbgeu1.qq.com ([52.59.177.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdov-0000000AOMf-3cUe
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 06:28:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796192826;
	bh=AT8YbzANYLbHvkPq32Rte4SyePqJc3LvDJz3vZrEN5o=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=hzpqGQFQxj0H88Z1bmjYEEtgTwX8nPitz82C8I5wqTUn3EtrJUiojvR2YhrnZ5xAK
	 Tv9B3O9G5hGKI85mY0gM9IdV6PGlvH8AKh05Sk6OARV7jJGmp12Uj33l5jmrF+dxjJ
	 SJMnEz8qgUn+F9ET0C+JLZm6yIOWgsP9CKZP6Jpw=
X-QQ-mid: zesmtpgz7t1796192819t4ca0b601
X-QQ-Originating-IP: ljw6ASjfRgvtBnATKEyu+DQBRs2NZOz14hjISQLE/Ns=
Received: from [127.0.1.1] ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 14:26:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13635085942873492102
EX-QQ-RecipientCnt: 17
From: Peixin Xie <peixin.xie@linux.spacemit.com>
Date: Wed, 02 Dec 2026 14:26:36 +0800
Subject: [PATCH v2] riscv: cpu: Fix incorrect cached machine IDs on
 secondary harts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-riscv-marchid-fix-v2-1-df424036f330@linux.spacemit.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQ6CMBCEX8X07BK2aDGefA/DobaLrJGfdKHBE
 N7dgneP32Tmm0UJBSZR18OiAkUW7rsE+nhQrrHdk4B9YqVzbRDxAoHFRWhtcA17qHmGgmxhSu2
 RclJpNwRK8e68Vz+W6fEiN26irdGwjH347KcRt94/f0RAMN6UZe38+WTw9uZumjMZrKOWx8z1r
 arWdf0CkJLCdc0AAAA=
X-Change-ID: 20261118-riscv-marchid-fix-3ea3672d1e0e
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Guo Ren <guoren@kernel.org>, Conor Dooley <conor.dooley@microchip.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, spacemit@lists.linux.dev, 
 stable@vger.kernel.org, Troy Mitchell <troy@kernel.org>, 
 Peixin Xie <peixin.xie@linux.spacemit.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796192817; l=2271;
 i=peixin.xie@linux.spacemit.com; s=20260727; h=from:subject:message-id;
 bh=q2LdxfaH2ZD6MxKQ9IXdBNQpp4h50bdjb2KyPOd+Ui8=;
 b=1skyGy2z3Fd6rZtcqn9G7Wh9ZFNAhKUNP2HoNHMG98Iz4oUY0/KZszImMgHBcwfolbESv4Mts
 xoIBZjM8NFgBIkJd9kWJsikCmjeFfBkuwFomqwzLB836Z92Ny7Jwf2f
X-Developer-Key: i=peixin.xie@linux.spacemit.com; a=ed25519;
 pk=jczO0FmEQZBoClfXslkwCsHKDmSRchQ1hQr8W7yiiXg=
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MtZUceor8KoRvH/p40ckzBzIlOPcU4jWE5X4PtoCxPZea374t/v/a/LZ
	0Zgw5UwKqtLe7TU4WOqTMfbxlL1fWPlwdn0RvtaVKkHPdOekpNDILwizdcYHneACPT6FYc6
	HgLslmatQwjKKyDufTObZgfvY0OfTcFnwkadaqfaKXbhPc34SMkcX5iZmEMcSH3qWTum8Qh
	JbPMiE1B2FR5RoDUN/Ap6jD+v/nS5kPoaIE9b0kQClESOvYVRXxfa+k4QZIMbhHlLvBmyQn
	yxZzMsfQ/+Fc0EJIkNNoKOH6yY/Ya084qQGsh5hw/TcWVVlQ8ms/+1SiNEJrRpQ6TXMBSd5
	LENxtvjnSnyFWKYLRps9afJKUy3k5pbsk65+eaKRgBhzcV0eJXMzMOGb9drRcssQzDsiJqD
	mm9ZTT0xDCMEVHhR1iP4/aw6cjggmCUgjby3qk9P5zw4oIe4s9O94X5fL61Nxhebdck6fvr
	l+9FpCGrRgZ4trqPS2OL0gEfyROJBREwJXjkNzrSnbLkQL+7ShavYxcmK7s31ZyrOcM0NhP
	S1EtjiaqSPnaH4KVjNsk4GndOCbg6POaLraZMctHJeotg2NK7KVFYNOkYTU+JAtk994F0Gj
	EPfntJPENf3om0C67AzY9E2bsfJhKUCYcZtu13lYAFmhNwfxJN1i/nYYepfrtVWu9f3xRhw
	4ofvWAX42GB9T9MVSL3B8lw4jrA1QVnRUzQ4dK5QbtaDM3oSwhGx9U32sm6NRGez7EkVSon
	bNns8QZPBoya5N86cksevkoqyc2H6fCCdTwPH+U1YIlPu/7vBP625jxtuko/PlrXtTZs8Lv
	flTgZkwEFI7rOCaeaj9jrULYm58lhZKivqSJFf2cBo+kqKtEuO4j6+zcUbBuFyJWpfwQWAS
	wgxT10I+qnL3gMzmVac7Vh82ieHMoTX+1tC5aoUSWErGC9yBq+sRj4D+g7m1ElhXEWkkTbo
	Lz/555PUFqU0045Eq84trZrIYebNnHjwqHrocMeJPw9VQKFQ4m0PHzSdfemjh3c3vhBDNel
	5X9czPXALEv5DBXyuoJaoEv96g5w/2OMF9BslUtme8m80pNsAKGfhhYGNvGOn/H7VgKIm1k
	R9++F5V1ifwji3bE3/KqG8qMxCYPCEOrFiRvDsgybi+nFkA6Je9j73vzsSv9sSZS4dNHY5a
	nPB1
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_222802_464075_AD16E0A1 
X-CRM114-Status: UNSURE (   9.54  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During early ISA-string parsing, the boot hart stores its mvendorid
and marchid in riscv_cpuinfo. This happens before setup_per_cpu_areas(),
which copies the static per-CPU data to each CPU's allocated area.

When riscv_cpuinfo_starting() runs on the other harts, the copied IDs
are already nonzero, so it skips reading their own IDs. As a result,
secondary harts can retain the boot hart's IDs.

Read mvendorid and marchid unconditionally on each hart, as already
done for mimpid.

Fixes: e482eab4d1eb ("riscv: cpufeature: Fix thead vector hwcap removal")
Cc: stable@vger.kernel.org
Reviewed-by: Troy Mitchell <troy@kernel.org>
Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
Signed-off-by: Peixin Xie <peixin.xie@linux.spacemit.com>
---
Changes in v2:
- Collect Reviewed-by tags; no code changes.
- Link to v1: https://patch.msgid.link/20261118-riscv-marchid-fix-v1-1-6d677fcd5461@linux.spacemit.com
---
 arch/riscv/kernel/cpu.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
index af84b97af3a1..64c0c83eff76 100644
--- a/arch/riscv/kernel/cpu.c
+++ b/arch/riscv/kernel/cpu.c
@@ -197,16 +197,12 @@ static int riscv_cpuinfo_starting(unsigned int cpu)
 	struct riscv_cpuinfo *ci = this_cpu_ptr(&riscv_cpuinfo);
 
 #if IS_ENABLED(CONFIG_RISCV_SBI)
-	if (!ci->mvendorid)
-		ci->mvendorid = sbi_spec_is_0_1() ? 0 : sbi_get_mvendorid();
-	if (!ci->marchid)
-		ci->marchid = sbi_spec_is_0_1() ? 0 : sbi_get_marchid();
+	ci->mvendorid = sbi_spec_is_0_1() ? 0 : sbi_get_mvendorid();
+	ci->marchid = sbi_spec_is_0_1() ? 0 : sbi_get_marchid();
 	ci->mimpid = sbi_spec_is_0_1() ? 0 : sbi_get_mimpid();
 #elif IS_ENABLED(CONFIG_RISCV_M_MODE)
-	if (!ci->mvendorid)
-		ci->mvendorid = csr_read(CSR_MVENDORID);
-	if (!ci->marchid)
-		ci->marchid = csr_read(CSR_MARCHID);
+	ci->mvendorid = csr_read(CSR_MVENDORID);
+	ci->marchid = csr_read(CSR_MARCHID);
 	ci->mimpid = csr_read(CSR_MIMPID);
 #else
 	ci->mvendorid = 0;

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261118-riscv-marchid-fix-3ea3672d1e0e

Best regards,
--  
Peixin Xie <peixin.xie@linux.spacemit.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
