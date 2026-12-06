Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1D8606A321
	for <linux-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 10:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=svV3aUYQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6wKTYEj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ag0WaFbn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lspWPq0/mJlT3qCw0R1bMzz1zOPc1Rw5dd9QdypxSEo=; b=svV3aUYQSUMDa4GRwT9mTC6GqL
	30w7Hh5DRqj8wFIyU/+xjn9gZoEkw35uF/gqBHwXBRY4pittCJsrG14ly6Elk0+nlmGiDsdAijJPI
	Q8eXRN0ZYjwTjOlge9XFyXeLrh4XMgTjhJ6c3R7SDMbGuGzbN0iN/WyHeYwj0txDUXm4jISh0hYIk
	n8Pdy/MwdZX34t+xe9m0kpcsaiprt93XrN/0H629UC+cI1YCYVJ0/EWAVM9vgglc5xiinrcQxEGbz
	6r52B3QMM6u8lEy/YGYdBy9zS1sQIRJlSFkojHO0GAA4UOkUvWJr+QcXYTlGhSe5sKMzWzTfMFcLU
	GdKSuRhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa98R-00000003Sas-0mk3;
	Sun, 06 Dec 2026 10:06:23 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa98P-00000003Sa0-1m5F
	for linux-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 10:06:22 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aXm43690630
	for <linux-riscv@lists.infradead.org>; Sun, 6 Dec 2026 10:06:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=; b=R6wKTYEjzcnUtA+M
	UYlEbxrjHca7K2Bd3q0joFrx0lQM0I7kj2ICCGZuzzr4RxGdH0gVMhLe6z1QdGIv
	gvQYb4hsRH4loFeJ939oL4cwadBM9pB85nqd2tcR4cBEzhjBsNEumXUngeMrq7k8
	if8EHRoMqX5ybMtiSJxovjo4clOphsbszpi+HuYE0wiCGeSlNoD9T7YSx9afImsE
	1ARquHcF2Rn3Lbv52/R2K9j02ti8u5u+fSRvHzyqhFrcBvzEleyTOjQvlwRGq22B
	pENd/+vNqeCIZzJztiT+GlGBCyrjelHg8anNlr9WPtz78ktVDKIR3fMPueWGXu22
	ulpoug==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtka64-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 10:06:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so2749691eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 02:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551579; x=1797156379; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=;
        b=ag0WaFbnD+IhAR4829PJ2in5G7qJKFnL2PSLfT/tL2rKPToFtFSU0rCLW3GkUZ0Hlg
         JZyS/Y4qk8Q/Oq5bwcOCF4ft037m0uKpGoZX19q31d5JdsHGOm9CQY5O+0Z7qEaaMiQo
         znAkBH0xCRRLWXjWNpL4rKA69paZcuBRpyLCYPGCM3VD+5BNG8okt8e5Av+NcRFwhURv
         u9utAz8aa5kqu6ZtegWVUB6ljCkDewRux7qsG0c3g37WiJkbH6+2F7vCOAhWzmBl25Y+
         sUR+0JMxeZGkryQL8jyfdxMUV5FFBXKZh8XCGRT3ATjV2sK7/R/Um9kegTwqRC/qsPCI
         KiYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551579; x=1797156379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=;
        b=y9j4pgNKZ5Q1s59OI3yLdxJdZPbFS5wus+SfmscnIA9c4E0V9g+PqDAevBsftF/7QJ
         LDpmU8I2+0Ed+xqIiBRCWrieu/mXm47/m1pVv54J+MsTDJoPCfqNFQ9QJA7NRFQoBrYX
         dM8WaF2xoQxf+34+d7brTjqirNzqGCRzKV+pwzHw/TMoTAtEyiOVYL9KiR3UGOZjimUf
         QDsR1dJtBK+jKKfaqyEZ2SWEatQ1vsR9DESC0HfbELMNnxgAK2tCyxhOLM7WneLduaf+
         uw6dMFb8KCZt1/kdUAFYVXYMgoY8yInzeG3qYzWuIXVDnVmQU4sNyPd6XPFtdztuQYdr
         eJTA==
X-Forwarded-Encrypted: i=1; AL+hErG/O1lODkgR4Sr731QMHQWaP4YZghNpAXhhKdR4fVibTarM0d3p6vT4DoV8f3Pb0ztZ4FuFSvvjJryz4A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFJroa4bzHHfZp3zKiOX9FvRYRZvfPb0p0J+R/0uv0eB4r/Rbzh
	NR9jU0Zr11Ma8fSDQ5R3pFw0ZlltGWk0O3F3hVinX/MMqBgpiaoJw3Re9k81WUXKQVlwY4QC6zI
	5EiO50HiZTwHZWkPI6aPOXNL6VCD1izidgM7DCbhFXOcpQ0wdIZBUF99EYHAifezT6NJWO9o=
X-Gm-Gg: AZFdTZcbiqyW/9xjxDYsNK0cHH+j/7uBcdFff7olJI9m4p0O+pw2H0eP+2ZXPpiee5h
	5nUK/d//mZUoZpLP9GflMobB7iDBGMEFdc872PcJKtHhD1xTiKjdM8xvrSpDenQWuIicgYRmdh5
	HAcJixkgiMFFNdGt9koEsHTVZHbgbJxQDciZsytyFcv8cPHFIAa8LIgz2zYT6OKdMPPfi+Uli5J
	VNYvSE+zjvG1VpBHIYmTY/8Zohaqomf9IhFvhCLSfRDj1PjniatxHg3rQfQDzQcbY6MruVoVRjE
	TNmTIv6SGlUr6t90x0agbTtn9Cbya+n5bu1f9yLmq3yT1HdnnuQpSfLDawoVADAvXYYxR0RRn5w
	VG2CO0vePEMnra9zw9uk39ARWiciDDBZDFrbpDleg7O1dScdfq3Y6upuQPajDtA==
X-Received: by 2002:a05:7301:4281:b0:386:d481:8174 with SMTP id 5a478bee46e88-387521d26f6mr7139314eec.36.1796551579117;
        Sun, 06 Dec 2026 02:06:19 -0800 (PST)
X-Received: by 2002:a05:7301:4281:b0:386:d481:8174 with SMTP id 5a478bee46e88-387521d26f6mr7139292eec.36.1796551578469;
        Sun, 06 Dec 2026 02:06:18 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:18 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 18:05:47 +0800
Subject: [PATCH 3/3] selftests: riscv: Check vector ptrace payload and
 header-only writes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-3-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=4438;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=inxRd0N7GcPFuuPRLRTW9SPT95xv6VQjGv//8BlbnXA=;
 b=7lHv9d3UgfsdfLRYCKAaYho2fuBcpST9fH4+exE2N7TrIPf7MNTZFlTpoht6tewF8WvoRLVn1
 EWoXKgUK2RlCDnuxIUpBbgf7Z5/3taeCmr65qZyrt8aPVlQTVtZzo3Z
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXwoAX0juTH+MF
 S3VLNgI17jz7P4TURSMfXBNm1axffvleusvtPRCkvGy+HARov9ZYoq+eKaRqOdbsL5bwDLUKuZn
 U2KGFfSkggY2dP4RjjV7Twq9k4r8jMIatVa4fra9J4Ge2chR+PfOJrYpjVipPae6MAnFYWCQZlt
 m2RP717q9XESluufjeKrSgis1WAtwrqn1oCs0iDCX76ydwXQKjKUI/MsS/t6RpCd5VPV89eHS15
 pQtyilXXRB2rWlQVbOjzEgn2WDJ03sjgqdq9e0YyS3mzBaz1lh0EjRReBMdVCe9eVe6tOSZI7TS
 u9goh0rEmieIGVJ15S5MLnbalX/ErOGejYYRBR1NKfdyqrtBiI64VNtNx8xqWmjjGNTrWUSrXeF
 +7Hx17elFAiQy6q8s3fhEpfExp3EAr5Oq0hMFM5AttbRCdtVqOGKEXG1iAfAqr0+3HbpXoR5NtV
 /C2zRafYFLGdssJL5/Q==
X-Proofpoint-GUID: qHiaeuUlT2CkxuPWpgEMgWSDrXbeSqcE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX9ZB57J5Bst+e
 W+UIe8UGO7QM9qOXAG7M/L47JU/CyxnVrUsNOuFbN82gxno1E4c4woacN4y9rwJ9n/dw14J+A8+
 sUtY4cugFuzhzvwgWk1kafJPBn7CLH4=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b15339c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=OuPxGcRxucrwOi9zvv8A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: qHiaeuUlT2CkxuPWpgEMgWSDrXbeSqcE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_020621_587362_BDB133AE 
X-CRM114-Status: GOOD (  16.16  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vstate_ptrace test checks only the first 32-bit element of v31
in the NT_RISCV_VECTOR payload and does not exercise header-only
writes.

Add a test to verify that patterns written to all 32 vector registers
remain intact after tracee resumes. Then invert the userspace payload
and verify that a header-only SETREGSET changes vl without altering the
registers.

Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 .../selftests/riscv/vector/validate_v_ptrace.c     | 115 +++++++++++++++++++++
 1 file changed, 115 insertions(+)

diff --git a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
index b1703094ff78..5eb493df801f 100644
--- a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
+++ b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
@@ -362,6 +362,121 @@ TEST(ptrace_v_syscall_clobbering)
 	}
 }
 
+TEST(ptrace_v_full_and_header_update)
+{
+	pid_t pid;
+
+	if (!is_vector_supported() && !is_xtheadvector_supported())
+		SKIP(return, "Vector not supported");
+
+	pid = fork();
+	ASSERT_LE(0, pid)
+		TH_LOG("fork: %m");
+
+	if (pid == 0) {
+		unsigned long vl;
+
+		ASSERT_EQ(0, ptrace(PTRACE_TRACEME, 0, NULL, NULL))
+			TH_LOG("PTRACE_TRACEME: %m");
+
+		if (is_xtheadvector_supported()) {
+			/* vsetvli t4, x0, e16, m2, d1 */
+			asm volatile (
+				".4byte		0b00000000010100000111111011010111\n"
+				"mv		%[new_vl], t4\n"
+				: [new_vl] "=r" (vl) : : "t4");
+		} else {
+			asm volatile (
+				".option push\n"
+				".option arch, +zve32x\n"
+				"vsetvli %[new_vl], x0, e16, m2, tu, mu\n"
+				".option pop\n"
+				: [new_vl] "=r"(vl) : : );
+		}
+
+		asm volatile (
+			".option push\n"
+			".option norvc\n"
+			"ebreak\n"
+			"nop\n"
+			"ebreak\n"
+			"nop\n"
+			"ebreak\n"
+			".option pop\n");
+	} else {
+		struct __riscv_v_regset_state *full_data;
+		struct __riscv_v_regset_state *read_data;
+		unsigned long vlenb = get_vr_len();
+		size_t regset_size;
+		size_t payload_size = vlenb * 32;
+		struct iovec iov;
+		int status;
+		size_t reg, byte;
+
+		/* Wait for the 1st ebreak. */
+		ASSERT_EQ(pid, waitpid(pid, &status, 0));
+		ASSERT_TRUE(WIFSTOPPED(status));
+		ASSERT_EQ(SIGTRAP, WSTOPSIG(status));
+
+		regset_size = sizeof(*full_data) + payload_size;
+		full_data = calloc(1, regset_size);
+		read_data = calloc(1, regset_size);
+		ASSERT_NE(NULL, full_data);
+		ASSERT_NE(NULL, read_data);
+
+		iov.iov_base = full_data;
+		iov.iov_len = sizeof(*full_data);
+
+		/* Preserve the tracee's vector configuration for the full write. */
+		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_RISCV_VECTOR, &iov));
+		ASSERT_EQ(sizeof(*full_data), iov.iov_len);
+
+		/* Use distinct patterns to detect register swaps. */
+		for (reg = 0; reg < 32; reg++)
+			for (byte = 0; byte < vlenb; byte++)
+				full_data->vreg[reg * vlenb + byte] =
+					(char)(reg + byte * 37 + (byte >> 8));
+
+		iov.iov_len = regset_size;
+		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov));
+
+		continue_to_next_ebreak(_metadata, pid);
+
+		iov.iov_base = read_data;
+		iov.iov_len = regset_size;
+		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_RISCV_VECTOR, &iov));
+
+		ASSERT_EQ(regset_size, iov.iov_len);
+		ASSERT_EQ(0, memcmp(full_data->vreg, read_data->vreg, payload_size))
+			TH_LOG("Full vector payload did not round-trip");
+
+		/*
+		 * Change vl to verify the header write takes effect. Invert the
+		 * payload beyond iov_len so an unintended copy is detectable.
+		 */
+		ASSERT_NE(1UL, read_data->vl);
+		read_data->vl = 1;
+		for (byte = 0; byte < payload_size; byte++)
+			read_data->vreg[byte] = (char)~(unsigned char)full_data->vreg[byte];
+		iov.iov_len = sizeof(*read_data);
+		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov));
+
+		continue_to_next_ebreak(_metadata, pid);
+
+		iov.iov_base = read_data;
+		iov.iov_len = regset_size;
+		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_RISCV_VECTOR, &iov));
+		ASSERT_EQ(regset_size, iov.iov_len);
+		EXPECT_EQ(1UL, read_data->vl);
+		EXPECT_EQ(0, memcmp(full_data->vreg, read_data->vreg, payload_size))
+			TH_LOG("Header-only write changed the vector payload");
+
+		free(full_data);
+		free(read_data);
+		ASSERT_EQ(0, kill(pid, SIGKILL));
+	}
+}
+
 FIXTURE(v_csr_invalid)
 {
 };

-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
