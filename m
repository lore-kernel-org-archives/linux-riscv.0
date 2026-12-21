Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF60606A334
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 16:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xp7iQCAm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lOx94Eiq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+nZFLhIIakGpAgArH9RP+aN94xr7mBZwmzZh+eewzxo=; b=Xp7iQCAmLk/rHnA4bizQts9xYx
	BwnRFkCB83/l5ft5KgxA4RpNca8VQwHL2SuEYX4q72k1AZ7HtpFFdu00QBWwQbFMUubF2nRWSTWuv
	o3OtpzzRKeDDwDCeON7RWTnlmm4Kt+i5tU69ZqtZiLZECSPsPX/4hBMJErMka4hWWkLhaTa80xgWC
	d5RUd1rmFWiya0krajorKaB1A+ZmX34t+ihS77gAgL9t0UCAI5o7Pfv7CrnpIst9pSyDevLkd1Joy
	fTqexcqWFn/QlXQiBogWj9pR9r2pFnPFrQADGVZ1HjUIsOTuWxuxUayz0Z1M0qjrcpniSkDRd+ONQ
	j32TIhug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffpw-00000008Wu2-2khf;
	Mon, 21 Dec 2026 16:02:08 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffpu-00000008WtR-0gHY
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 16:02:07 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c55995a9ca3so585775366b.1
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 08:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868924; x=1798473724; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kn0Qu2d4cKN0L28LQTZFrRjvCPZwr0ZAfUPDouHbN+Q=;
        b=lOx94EiqkwkCOSUqVtg3o/p/aaWP8upSFTPkrbvUjGkBGjK7W6CgcZPv6xgSZbzeKu
         dEHM5IwUUzYUJUbI7/CXlBpwlRjL7a81Or8PJpITMVPrI5YnLxQnGRAMNvu1AEAyfQaI
         J6edja0gWwTVKLzYEtk90Jh8PfIyn5Q8cAZ0d41tEIAAgi5M5/+xyVlFryvGLo/yWmQH
         F7sPKPSt59pIfW5NFzsOkjRvAbIWh+oFIO7JM5sZbshP7CZhx72qVxc7jjqSoaPCcFrz
         QsnllcqLH0Juy946S31MrWm13Ym7DJ1SJVCpibaNTDw72HeeaDAIoL5K38zNu29RRqkF
         oRMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868924; x=1798473724;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kn0Qu2d4cKN0L28LQTZFrRjvCPZwr0ZAfUPDouHbN+Q=;
        b=dlUkTijLuBLcon5OgxFEMMKMc4Vbf72i04uJt576mvhlmLe/HdptQ+8/yB5M57uy7v
         NekNKrp6M97aXE5Zyc3Kq3aWJK0ipiDFOYjnRd4hR4W2q5yNZyFnCzpNOS7YxJl35spG
         2SeFFebkqILRq97XoyPumfpbIft+QDSPIGoLeHhtoip6TFtTyJB2draMk2axiA25fQB5
         ayPG5L0vRWyoTu20kZLEnW/euv9ebDG/fveL/rgcJTYgQVHWuiKyGaxhgzbMXg2mSJTI
         WkF6ZSZRViOO9MVVleT0CJ3I4kOoZW9iBChnkQFoFtODtE90apjBgFvV6LgyqRadluRV
         VvBg==
X-Forwarded-Encrypted: i=1; AL+hErGzhMcNHUGoBsBxJoeYqDhEeWSmrEOJxKMX3AneDXsOkS7dX+aBwMXJo6m3qdOa0k0nxZ+CyUFSct+SdA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGHUAgi8RWXeaLUczJVDGa04E1OYafzmJzDKJJJBTLo0vR9Fnjq
	CxPXmZxk4VcVPIRv21zJ6IY/CyHuzu7HFSUIzV5Z+MqwyF1WKapf0VX6
X-Gm-Gg: AZFdTZctOJd5nzVg0VnRC7iYA5m6nzmwjvMNm3EVtpEeyF2sh/gL52e3rIZvMb5Y69Q
	PZtZmEuwQU1ZzQkucbVNwROXPv3RYUJybuCwE3QESYeVeALzWyWMWOJ08tyZTKsc5dYFPK5eEhN
	vuD+T7mPqS1WqgGtbg6gu9GupPkjrpUj522tZBAjYti4cD+B4XWs7Uxk1Cu9111qrsC2bPVkbHy
	9E8PieeVGMYi/nwkgFC53UmolSofdi4RJrVCLZxWVObRClIRt9eUCOVUYpB/nM5vSCdwrbvO2Gl
	fkkQGv350bDTHxp3Xwp3D0AtAJjVvKeqLjeqVDUMZ7DuuR8HouwMPiu/ynMS5oQ8FnfesDJ+WNZ
	1tNkQD/t3bMVRNxxilS0xScJTVcrwqGW59xjZ8KJ9Bw7xh3YbEKlGAdNvlh86DbQa8oa5gR1XW0
	YeP0zj7MBX1nNANLU2kqKa9ZbVj9vvzUchHfDa1PzJruX3Ni9BkAdzpCzYJ1kIAws35XQOywqk2
	3Tne6Pg3smQzxRCIo2c2G3xkyUHa98Dm7+pOyJwZ+wMIjPA4v7/IEc0UvCauN1y5Mvk9bBDjuKa
	2Tij18R2ITmDXmZ3mSQPHmMEbXlBDaFlWeHBYBym4ELGzgTWgQioDZ3BuJJ5DlggPMmO9ARHsp8
	DKLQ=
X-Received: by 2002:a17:907:72c5:b0:c25:afb6:2d91 with SMTP id a640c23a62f3a-c599c20066bmr460042366b.2.1797868921273;
        Mon, 21 Dec 2026 08:02:01 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b54sm175479166b.23.2026.12.21.08.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:02:00 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: rabenda.cn@gmail.com
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Mon, 21 Dec 2026 17:00:58 +0100
Message-ID: <20261221160058.4581-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221150303.1428296-1-rabenda.cn@gmail.com>
References: <20261221121140.36526-1-matjss3346@gmail.com> <20261221132715.34498-1-rabenda.cn@gmail.com> <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com> <20261221150303.1428296-1-rabenda.cn@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_080206_231286_7A8E2263 
X-CRM114-Status: GOOD (  17.67  )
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

On Mon, 21 Dec 2026 23:03:01 +0800 Han Gao <rabenda.cn@gmail.com> wrote:
> It would be best to prepare a minimal test case so that I can re-test it.

Here is one, without IPsec. The board sends UDP packets in which every
word is the number of the packet, and another machine looks for packets
with two different numbers in them. An AI assistant (Claude) wrote it.

On the SF21H8898 (4 cores), 200-byte packets, 6.18.68:

  processes  kernel               bad packets
  4          without the patch    57 of 6.9 million
  2          without the patch     5 of 6.9 million
  1          without the patch     0 of 4.2 million
  4          only th.sync.s added  0 of 7.0 million
  4          with the patch        0 of 9.2 million

It looks like this. The words of the older packet are the stale ones,
and the border between old and new is always at a multiple of 16 bytes:

  bad: words 0-36 of 50 are from packet 536945447, word 37 is from packet 536945480
  bad: words 0-12 of 50 are from packet 25711, word 13 is from packet 25710

So it needs several cores that send at once. On the A210 please keep it
on the C908 cores:

  other machine:  ./cmotest -r
  A210:           taskset -c 0-3 ./cmotest <IPv4 of the other machine> 60 200 4

The K230 has only one such core, so no bad packets there may not mean
much. And if the network card snoops the caches (dma-coherent), the test
can not show anything.

> K230: mimpid 0x50000
> A210: mimpid 0x100d000 (c908v)

Thanks. So all three differ, and the patch could be limited to 0x8a000
if Guo Ren can confirm that the other two do not need it.

Thanks,
Mateusz

--- cmotest.c ---
// SPDX-License-Identifier: GPL-2.0
/*
 * Does a network card send stale memory, because a cache clean was not
 * finished when the DMA started?
 *
 * Every 32-bit word of a packet holds the number of the packet. A packet with
 * different numbers in it was partly read from memory before the data of the
 * CPU got there, the older number is the stale one. There is no UDP checksum,
 * so that such packets are not lost on the way.
 *
 *   gcc -O2 -o cmotest cmotest.c
 *   other machine:      ./cmotest -r
 *   board under test:   ./cmotest <IPv4 of it> [seconds] [size] [processes]
 */
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#define PORT	5555
#define BATCH	64
#define MAXLEN	1472

static uint32_t buf[BATCH][MAXLEN / 4];
static struct iovec iov[BATCH];
static struct mmsghdr msg[BATCH];

static void die(const char *s)
{
	perror(s);
	exit(1);
}

static void receive(int s)
{
	struct sockaddr_in a = { .sin_family = AF_INET, .sin_port = htons(PORT) };
	unsigned long long good = 0, bad = 0;
	int size = 64 << 20;
	time_t last = time(NULL);

	if (setsockopt(s, SOL_SOCKET, SO_RCVBUFFORCE, &size, sizeof(size)))
		setsockopt(s, SOL_SOCKET, SO_RCVBUF, &size, sizeof(size));
	if (bind(s, (void *)&a, sizeof(a)))
		die("bind");
	for (;;) {
		int n = recvmmsg(s, msg, BATCH, MSG_WAITFORONE, NULL);

		if (n < 0)
			die("recvmmsg");
		for (int i = 0; i < n; i++) {
			int words = msg[i].msg_len / 4, first = 0;

			for (int w = 1; w < words; w++)
				if (buf[i][w] != buf[i][0]) {
					first = w;
					break;
				}
			if (!first) {
				good++;
				continue;
			}
			if (++bad <= 20)
				printf("bad: words 0-%d of %d are from packet %u, word %d is from packet %u\n",
				       first - 1, words, ntohl(buf[i][0]), first, ntohl(buf[i][first]));
		}
		if (time(NULL) >= last + 5) {
			last = time(NULL);
			printf("%llu packets, %llu bad\n", good + bad, bad);
			fflush(stdout);
		}
	}
}

int main(int argc, char **argv)
{
	int secs = argc > 2 ? atoi(argv[2]) : 60, len = argc > 3 ? atoi(argv[3]) : 200;
	int procs = argc > 4 ? atoi(argv[4]) : sysconf(_SC_NPROCESSORS_ONLN);
	int s, on = 1, id = 0;
	struct sockaddr_in to = { .sin_family = AF_INET, .sin_port = htons(PORT) };
	unsigned long long sent = 0;
	uint32_t seq;
	time_t end;

	if (argc < 2 || len < 8 || len > MAXLEN) {
		fprintf(stderr, "usage: %s -r | <IPv4> [seconds] [size] [processes]\n", argv[0]);
		return 1;
	}
	for (int i = 0; i < BATCH; i++) {
		iov[i].iov_base = buf[i];
		iov[i].iov_len = MAXLEN;
		msg[i].msg_hdr.msg_iov = &iov[i];
		msg[i].msg_hdr.msg_iovlen = 1;
	}
	if (!strcmp(argv[1], "-r")) {
		s = socket(AF_INET, SOCK_DGRAM, 0);
		if (s < 0)
			die("socket");
		receive(s);
	}

	while (id < procs - 1 && fork())
		id++;
	seq = (uint32_t)id << 28;
	s = socket(AF_INET, SOCK_DGRAM, 0);
	if (s < 0)
		die("socket");
	if (inet_pton(AF_INET, argv[1], &to.sin_addr) != 1 ||
	    connect(s, (void *)&to, sizeof(to)))
		die(argv[1]);
	if (setsockopt(s, SOL_SOCKET, SO_NO_CHECK, &on, sizeof(on)))
		die("SO_NO_CHECK");
	for (end = time(NULL) + secs; time(NULL) < end;) {
		int n;

		for (int i = 0; i < BATCH; i++, seq++) {
			iov[i].iov_len = len;
			for (int w = 0; w < len / 4; w++)
				buf[i][w] = htonl(seq);
		}
		n = sendmmsg(s, msg, BATCH, 0);
		if (n > 0)
			sent += n;
	}
	printf("%llu packets sent\n", sent);
	fflush(stdout);
	while (wait(NULL) > 0)
		;
	return 0;
}

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
