Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC580606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 01:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FT9piA51;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gaul.org header.i=@gaul.org header.a=rsa-sha256 header.s=google header.b=QbIrylGJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V8lqxNXfAgEQnZZz47uB6UknNXw7ulqm5h7MXFtlx2c=; b=FT9piA51wvzKvu1G3tB0J9FJx/
	m/IG1WfJGs9wAyoRiHrH52mwncY1igtVnwNrr/DXyw9+gSqOAA1+/A7+96+5ZHHjYrd2VTwDLSoX3
	thDkc1h3VbPPxtJWn4hQ9rGpNEA1u9Ph4BNo39gAj/vNLSotd4pAB4awpo0ZgrP/SusOSQQLgimai
	ckcRy5Ob/nvkp7Z9V9ynP/APv1FtaUooga1rHfmEv8syQURdv+LvpqdM9gCWviquxilffsatXwx5K
	n9+2O35QLUJ4Gwj7PJJkSw+m2uMu/u9Sn2oDDM1BcNU3sofjna3Mq+vvN+/60neI2JpxdxPDGfxzj
	VG5Vlp3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfSBk-000000072Ha-1IG9;
	Mon, 21 Dec 2026 01:27:44 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfSBh-000000072Ge-0i5z
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 01:27:43 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c55abbe80d3so589995466b.3
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 17:27:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797816459; cv=none;
        d=google.com; s=arc-20260327;
        b=eNw99NETAHO2J/JuGmWxmvtok890dtJQ9OpPY+BHeDgGF7nB2nrWV6z4CgjUnM9VM/
         xPZQLDplfpN7Ve+qNC0mDyGAOqKdK5Yv0RAY3rskd5wFQlenQOQRR9fFnzZBTgAKNa8X
         zbWdqEvSS5Tf8NowOwvx2oA6fOWLS5TP0F8F+4IHPTxMlQxpJ9JV7iTLTcI5bZTmkxdj
         iw4tk7BEjw3DRaFTl80BG/BdeOz1yzsvg3oriE3dbdsxnpWpaEoiPDEg01Jo0Xc/f9YM
         kwbyK0uE6C2/ZzNCiytRxZxjDVy30OIno40NM8Rg9BCO0oeL8AjYo6qxnXxKBJC5JYum
         n6zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=aGIM7DFgpTizjYmkcKBeJEAnUf2tbWMvNlz/p3MWIXU=;
        fh=pGAjPRZfQlxEOuZfJ3ihtOx1lvU2NDVdpO/1QxObwzU=;
        b=e6EpUB4Z2Rjpf+DQoXkT54eTN+7ULvr+rDtjuM7YTTVZgmLoEbsIFTSupODtfVy4I8
         1UDCC6x/s4qiOD7fCoj6ETAQOyXGhyTmgBmmuwCyRNCfKcEM8Hq1BqiO44v8P7iTQGOp
         4cNhrCLVOsJG7MKw7pHl0P9AUdelrMDgSxMkbESvSVmj1qSoMZWbyOZb/eSyR19ruCXh
         zMCD2uPZ5inGDcuUOA+sCOs7QISSUg5ZUX8mMencD2tmDFKCVgGNk5MGHP1H0yViea40
         xOTfAXpEik2KTuseoWgQjplktloqrJeUCAQzZz7dQZ6N6yTk+kdokrio2Tsb8I+5TVwp
         Q4NQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gaul.org; s=google; t=1797816459; x=1798421259; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aGIM7DFgpTizjYmkcKBeJEAnUf2tbWMvNlz/p3MWIXU=;
        b=QbIrylGJYgmNwmkj7kkx5rwLYfQTs75daBOfGUPwGQnSL05TRxN6yBpk6h+tS1qc+S
         1ls6n4NN2wJYK19Vm8ZxTl310p2JxB7WShWC3NyLJz07/iTY37qUql0GXHXT7oBL8nqF
         AemokmJW10s6P91uzgDwHq4Qbr2Ih+au2aAw4r1o/ugAwMMPKrEcZk0B99EQOWL/rQYR
         yR5ZlfHpAFxWoK7bUEd5OAEXwhhkbLJiBMMi1h/OZWf+aeJXCZtg8MRLUQszM6BZ0Al7
         9fGEvrToruIQW4ab5vvBljfEDa9N/2H72LKCwUclUD28NWnv07l5gyiOmxd4XttfC4/o
         Kz3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816459; x=1798421259;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aGIM7DFgpTizjYmkcKBeJEAnUf2tbWMvNlz/p3MWIXU=;
        b=bzpJM0GsC5LlZV4SbBK/xOHbQ5YJo5LLt7nig2VefF/rVh9YSJ6HutKH/g6QkxMsUS
         o3dNF9I5TIyU7BmktG4YYD9w8OGkjyV1SrSAcMuUuoiJSj9DLpd6Szv6eFyrEpZM1Ivx
         /yejWDMKG/z0kA0Zte7bFw0naRxUeX/V0jD9M/t244+mfQuFUk4A7naLqurJNfJJWCPd
         hB1hKgTYQOA+OYhzWFJnci9TQTiSTiRINAmv0eY28+zHQ5gJFgrQEhd0OlAqud3IsPOb
         FvPjZA+jJxcKCHuhwUUS6EZC2tqeUl1JPyj5+Y38PtMj+ecyB9wpIQUUTVhXL6IkDvYQ
         FXOQ==
X-Gm-Message-State: AB4q+uF7M7E5heiag8mjSRlRXfUebTHRo6/T+KQFKuQ2D8SDrLgscdYW
	djlN0W0VQKbOQXYPfFupgRm0tnLdqjDkq0HDLOGJYCCkdLhbRCrdoxtvoV6wk9sn/DABrvbZEzQ
	FvipbHF3ZDXAeTGh7R85dmk4bQnn2XdS+iof2l9sR/80P/ikbpPKrizeCDA==
X-Gm-Gg: AZFdTZegb7wBP776Voazlrw3mSVhzGpfBXWkV5rG02RgFRwqObDKn4crTMOiitGB4w2
	OVdBY+PjMUT/2Ew3ASo4KHX806oJUsZKAJiwS/UNupSnTg4/U5Foq5A3i6a1FCeZ4dMqEnAqHDf
	UL5c3Trg6LL0fdSrSFKohZwT45wxi3rt5g//QKed2/Uf8F2+5rQ4Sq2NvB3KevNP3N4S6XgSftt
	Z/JvFwLJXvGxBBKaDxXv0tCwoVYSWvQb4hZ2m82as78/HVgRRoDJVjgGvuaXIItK2jrJIqMep6P
	MQhtNDiRgaBqKVpqW17DC2LnT0YuKZiN2nbZL7BpjTyDs+h+v+WHVclXQMclSDJVygJBIw4WgQ0
	fMNi+kK2InbjDUzkm7bKLtfXKqUQvdD1bA6NzuYpRrna+qApAMDwW2bZg0VXMLe0VWhAZ6ktYOp
	57kw5rCY4l2J24ajSBoJlY4t8A5H3OlTlFPKXHyeM57d88YJAfiOj5MFsTjMiU7qufqXDlsRrIg
	5IDLVc1uAf1VrDSASLeIzsrBV5+5NE3VGPyQCLQW/CgNvdnpA==
X-Received: by 2002:a17:907:7ba8:b0:c55:8a3a:6410 with SMTP id
 a640c23a62f3a-c599c55d44bmr325882066b.12.1797816458448; Sun, 20 Dec 2026
 17:27:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Andrew Gaul <gaul@gaul.org>
Date: Sun, 20 Dec 2026 17:27:26 -0800
X-Gm-Features: Aa3M54o9SiqcALDsDw53Qx4ii3bjOVFGmvsfLE7VAbhrDv1VNbXb5lWzo7kkTP4
Message-ID: <CAHLJwRn-i7-ekcgephTZWszzeKB-WQr7TSnbmvEzNGUFMCF21g@mail.gmail.com>
Subject: SpacemiT K1 (X60): two harts both succeed in one lr.d/sc.d compare-and-swap
To: linux-riscv@lists.infradead.org
Cc: spacemit@lists.linux.dev, Yixun Lan <dlan@kernel.org>
Content-Type: multipart/mixed; boundary="00000000000060e98206631ac353"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_172741_295230_29CA34ED 
X-CRM114-Status: GOOD (  18.04  )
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
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000060e98206631ac353
Content-Type: text/plain; charset="UTF-8"

Hello,

On a SpacemiT K1 board, two threads racing a compare-and-swap on the same
64-bit word can both succeed. I found this while debugging crashes in V8's
parallel garbage collector, and reduced it to the small program below. I have
only one K1 machine to test on, running a vendor kernel, so I cannot yet say
whether this is the core, the firmware or the kernel. I am posting in the hope
that someone with another K1 board or a mainline kernel can try it.

The test

Two threads walk the same array of 64-bit cells in order. Every cell starts
as 1. A thread that reads 1 tries to swap in its own id with lr.d/sc.d.
Exactly one thread can win each cell, so the two win counts must add up to
the number of cells. On the K1 they add up to more.

After each win the thread also writes to memory that only it uses: six sd to
an advancing buffer and one sh to a fixed word. The fault needs those stores.
This is the whole loop:

  1:  beqz a1, 9f
      ld   t0, 0(a0)        # plain load of the cell
      bne  t0, t5, 3f       # t5 = 1; cell already taken
  2:  lr.d t1, (a0)
      bne  t1, t0, 3f       # lost
      sc.d t2, a2, (a0)
      bnez t2, 2b
      addi t6, t6, 1        # won
      sd   t0, 0(a3)        # six stores to a private, advancing buffer
      ...
      sd   t0, 40(a3)
      addi a3, a3, 48
      sh   t6, 0(a4)        # one narrow store to a private, fixed word
  3:  addi a0, a0, 128      # next cell
      addi a1, a1, -1
      j    1b

Results

Double wins per 5,000,000 cells (100,000 cells, 50 rounds), one number per
run:

  K1, default (sh, six sd, cells 128 bytes apart)     6, 8, 6, 8, 24
  K1, buffers touched before the first round          4, 4, 4
  K1, sd in place of the sh                           0, 0, 0, 0, 0
  K1, sb in place of the sh (cells 64 bytes apart)    3, 10, 6
  K1, sw in place of the sh (cells 64 bytes apart)    5, 3, 5
  K1, sd in place of the sh (cells 64 bytes apart)    0, 0, 0
  K1, no buffer stores, sh only                       0, 0, 0
  K1, one buffer store                                0, 0, 1
  K1, cells 8 bytes apart                             0, 0, 0, 0
  K1, pinned to one core (taskset -c 0)               0, 0
  SpacemiT K3 (X100), default                         0, 0, 0, 0, 0

What this shows, as far as I can tell:

- A store narrower than 64 bits (sb, sh or sw) is required. With sd in its
  place I have never seen a failure.
- The 64-bit stores to the advancing buffer are required too. The narrow
  store alone does not reproduce.
- None of these stores touch shared memory. Each thread has its own buffer
  and its own fixed word, in separate allocations.
- Page faults are not required: it fails with all buffers touched in advance.
- Cells in separate cache lines fail most. Adjacent cells did not fail.

An earlier, longer C version that used only GCC's
__atomic_compare_exchange_n behaved the same way, so this does not depend on
the hand-written assembly. That version also ran clean on a StarFive
VisionFive 2 (U74); I have not run this exact program there.

Inside V8 I also saw a second symptom that I have not reproduced standalone:
after a failed compare-and-swap, a plain reload of the word returned the old
value rather than the value lr.d had just read. Earlier instrumented builds
showed a plain ld whose result was used by the next two instructions as the
old value, while the destination register held the new value a few
instructions later. My guess, which I have not confirmed, is that a load or
lr.d is being re-executed after another hart's store without re-executing
the instructions that already consumed its first result.

Possibly related kernel hang

One run of a variant of this program hung unkillably in the kernel. The main
thread was unmapping one thread's buffer while the other thread was still
taking page faults in an adjacent buffer. Both worker threads had exited by
the time of the hang, so the lock seems to be waiting on a holder that does
not exist:

  INFO: task gaul-s16-0-0-sh:2125650 blocked for more than 614 seconds.
        Not tainted 6.6.36-cfarm #1
  Call Trace:
   __schedule+0x306/0xa20
   schedule+0x48/0xd6
   schedule_preempt_disabled+0x16/0x28
   rwsem_down_write_slowpath+0x1e8/0x54a
   down_write+0x52/0x54
   __split_vma+0xde/0x30e
   do_vmi_align_munmap+0xa2/0x3c4
   do_vmi_munmap+0x98/0x116
   __vm_munmap+0x8a/0x126
   __riscv_sys_munmap+0x14/0x1c
   do_trap_ecall_u+0x11a/0x12c
   ret_from_exception+0x0/0x6e

This happened once. It may be the same fault hitting the kernel's own
lr/sc-based lock code, or an unrelated bug in this kernel; I cannot tell.

Machine

  Board:    Banana Pi BPI-F3 (device tree model "spacemit k1-x deb1 board"),
            cfarm95 in the GCC compile farm
  Kernel:   6.6.36-cfarm, vendor kernel from Bianbu 2.0rc6, built 2024-10-06
  Userland: Debian 13, gcc 14.2.0
  CPU:      8 x Spacemit(R) X60, mvendorid 0x710,
            marchid 0x8000000058000001, mimpid 0x1000000049772200
  isa:      rv64imafdcv_zicbom_zicboz_zicntr_zicond_zicsr_zifencei_
            zihintpause_zihpm_zfh_zfhmin_zca_zcd_zba_zbb_zbc_zbs_zkt_zve32f_
            zve32x_zve64d_zve64f_zve64x_zvfh_zvfhmin_zvkt_sscofpmf_sstc_
            svinval_svnapot_svpbmt

What I have not established

- Whether it happens on any other K1 board, or on a mainline kernel.
- Whether lr/sc is required. A double-won compare-and-swap is the only
  detector this program has.
- Whether it depends on which cores the two threads run on.

Questions

- Can anyone reproduce this on another K1 board, in particular with a
  mainline kernel?
- Is there a known X60 erratum, or a kernel or firmware setting, that this
  matches?

A longer write-up, including the V8 side, is at
https://claude.ai/artifact/9EoG3hiFL6cSTjcAH16nY1

Build and run:

  gcc -O2 -pthread -o scav15 scav15.c
  ./scav15

A correct machine prints "double wins=0". The cell spacing, the number of
buffer stores and the narrow store can be changed with -DSTRIDE=, -DNSD= and
-DNARROW=; "./scav15 100000 50 1" touches the buffers in advance.

Thanks,
Andrew Gaul

--00000000000060e98206631ac353
Content-Type: text/x-csrc; charset="US-ASCII"; name="scav15.c"
Content-Disposition: attachment; filename="scav15.c"
Content-Transfer-Encoding: base64
Content-ID: <f_mxwlerj80>
X-Attachment-Id: f_mxwlerj80

Ly8gc2NhdjE1OiB0d28gaGFydHMgY2FuIGJvdGggd2luIG9uZSBMUi9TQyBjb21wYXJlLWFuZC1z
d2FwIChTcGFjZW1pVCBYNjApLgovLwovLyBUd28gdGhyZWFkcyB3YWxrIHRoZSBzYW1lIGFycmF5
IG9mIDY0LWJpdCBjZWxscyBpbiBvcmRlci4gRXZlcnkgY2VsbCBzdGFydHMKLy8gYXMgMS4gQSB0
aHJlYWQgdGhhdCByZWFkcyAxIHRyaWVzIHRvIHN3YXAgaW4gaXRzIG93biBpZCB3aXRoIGxyLmQv
c2MuZC4KLy8gRXhhY3RseSBvbmUgdGhyZWFkIGNhbiB3aW4gZWFjaCBjZWxsLCBzbyB0aGUgdHdv
IHdpbiBjb3VudHMgbXVzdCBhZGQgdXAgdG8KLy8gdGhlIG51bWJlciBvZiBjZWxscy4gT24gdGhl
IFg2MCB0aGV5IGFkZCB1cCB0byBtb3JlLgovLwovLyBBZnRlciBlYWNoIHdpbiB0aGUgdGhyZWFk
IGFsc28gd3JpdGVzIHRvIG1lbW9yeSBvbmx5IGl0IHVzZXM6IE5TRCA2NC1iaXQKLy8gc3RvcmVz
IHRvIGFuIGFkdmFuY2luZyBidWZmZXIgYW5kIG9uZSBuYXJyb3cgc3RvcmUgKE5BUlJPVykgdG8g
YSBmaXhlZCB3b3JkLgovLwovLyBidWlsZDogZ2NjIC1PMiAtcHRocmVhZCBbLURTVFJJREU9MTYg
LUROU0Q9NiAtRE5BUlJPVz1zaF0gLW8gc2NhdjE1IHNjYXYxNS5jCi8vIHVzYWdlOiBzY2F2MTUg
W25jZWxscyBbcm91bmRzIFtwcmVmYXVsdF1dXQovLyAgIHByZWZhdWx0IDE6IGFsbG9jYXRlIGFu
ZCB0b3VjaCB0aGUgcHJpdmF0ZSBidWZmZXJzIG9uY2UsIGJlZm9yZSB0aGUgZmlyc3QKLy8gICBy
b3VuZCwgc28gdGhlIG1lYXN1cmVkIGxvb3AgdGFrZXMgbm8gcGFnZSBmYXVsdHMuCiNkZWZpbmUg
X0dOVV9TT1VSQ0UKI2luY2x1ZGUgPHB0aHJlYWQuaD4KI2luY2x1ZGUgPHN0ZGF0b21pYy5oPgoj
aW5jbHVkZSA8c3RkaW50Lmg+CiNpbmNsdWRlIDxzdGRpby5oPgojaW5jbHVkZSA8c3RkbGliLmg+
CiNpbmNsdWRlIDxzdHJpbmcuaD4KI2luY2x1ZGUgPHN5cy9tbWFuLmg+CgojaWZuZGVmIFNUUklE
RQojZGVmaW5lIFNUUklERSAxNiAgLy8gNjQtYml0IHdvcmRzIGJldHdlZW4gY2VsbHMKI2VuZGlm
CiNpZm5kZWYgTlNECiNkZWZpbmUgTlNEIDYgIC8vIDY0LWJpdCBzdG9yZXMgdG8gdGhlIHByaXZh
dGUgYnVmZmVyIHBlciB3aW4KI2VuZGlmCiNpZm5kZWYgTkFSUk9XCiNkZWZpbmUgTkFSUk9XIHNo
ICAvLyBzYiwgc2gsIHN3LCBvciBzZCBhcyB0aGUgY29udHJvbAojZW5kaWYKI2RlZmluZSBTVFIy
KHgpICN4CiNkZWZpbmUgU1RSKHgpIFNUUjIoeCkKCi8vIGxvbmcgd29ya2VyKHVpbnQ2NF90KiBj
ZWxscywgbG9uZyBuLCB1aW50NjRfdCBpZCwgdWludDY0X3QqIGJ1Ziwgdm9pZCogcHJpdikKX19h
c21fXygKICAgICIudGV4dFxuIgogICAgIi5nbG9ibCB3b3JrZXJcbiIKICAgICIudHlwZSB3b3Jr
ZXIsIEBmdW5jdGlvblxuIgogICAgIndvcmtlcjpcbiIKICAgICIgIGxpICAgdDYsIDBcbiIgICAg
ICAgICAgICAgIC8vIHdpbnMKICAgICIgIGxpICAgdDUsIDFcbiIKICAgICIxOlxuIgogICAgIiAg
YmVxeiBhMSwgOWZcbiIKICAgICIgIGxkICAgdDAsIDAoYTApXG4iICAgICAgICAgIC8vIHBsYWlu
IGxvYWQgb2YgdGhlIGNlbGwKICAgICIgIGJuZSAgdDAsIHQ1LCAzZlxuIiAgICAgICAgIC8vIGFs
cmVhZHkgdGFrZW4KICAgICIyOlxuIgogICAgIiAgbHIuZCB0MSwgKGEwKVxuIgogICAgIiAgYm5l
ICB0MSwgdDAsIDNmXG4iICAgICAgICAgLy8gbG9zdAogICAgIiAgc2MuZCB0MiwgYTIsIChhMClc
biIKICAgICIgIGJuZXogdDIsIDJiXG4iCiAgICAiICBhZGRpIHQ2LCB0NiwgMVxuIiAgICAgICAg
ICAvLyB3b24KICAgICIgIC5zZXQgb2ZmLCAwXG4iCiAgICAiICAucmVwdCAiIFNUUihOU0QpICJc
biIKICAgICIgIHNkICAgdDAsIG9mZihhMylcbiIgICAgICAgIC8vIHByaXZhdGUsIGFkdmFuY2lu
ZwogICAgIiAgLnNldCBvZmYsIG9mZiArIDhcbiIKICAgICIgIC5lbmRyXG4iCiAgICAiICBhZGRp
IGEzLCBhMywgOCAqICIgU1RSKE5TRCkgIlxuIgogICAgIiAgIiBTVFIoTkFSUk9XKSAiIHQ2LCAw
KGE0KVxuIiAgLy8gcHJpdmF0ZSwgZml4ZWQgYWRkcmVzcwogICAgIjM6XG4iCiAgICAiICBhZGRp
IGEwLCBhMCwgOCAqICIgU1RSKFNUUklERSkgIlxuIgogICAgIiAgYWRkaSBhMSwgYTEsIC0xXG4i
CiAgICAiICBqICAgIDFiXG4iCiAgICAiOTpcbiIKICAgICIgIG12ICAgYTAsIHQ2XG4iCiAgICAi
ICByZXRcbiIKICAgICIuc2l6ZSB3b3JrZXIsIC4td29ya2VyXG4iKTsKbG9uZyB3b3JrZXIodWlu
dDY0X3QqIGNlbGxzLCBsb25nIG4sIHVpbnQ2NF90IGlkLCB1aW50NjRfdCogYnVmLCB2b2lkKiBw
cml2KTsKCnN0cnVjdCBhcmcgewogIHB0aHJlYWRfdCB0aHJlYWQ7CiAgdWludDY0X3QgKmNlbGxz
LCAqYnVmOwogIGxvbmcgbiwgd2luczsKICB1aW50NjRfdCBpZDsKfTsKCnN0YXRpYyBhdG9taWNf
aW50IGdvOwoKc3RhdGljIHZvaWQqIHJ1bih2b2lkKiBwKSB7CiAgc3RydWN0IGFyZyogYSA9IHA7
CiAgdm9pZCogcHJpdiA9IGFsaWduZWRfYWxsb2MoNjQsIDY0KTsKICB3aGlsZSAoIWF0b21pY19s
b2FkX2V4cGxpY2l0KCZnbywgbWVtb3J5X29yZGVyX2FjcXVpcmUpKSB7CiAgfQogIGEtPndpbnMg
PSB3b3JrZXIoYS0+Y2VsbHMsIGEtPm4sIGEtPmlkLCBhLT5idWYsIHByaXYpOwogIGZyZWUocHJp
dik7CiAgcmV0dXJuIE5VTEw7Cn0KCnN0YXRpYyB2b2lkKiBtYXAoc2l6ZV90IGJ5dGVzKSB7CiAg
cmV0dXJuIG1tYXAoTlVMTCwgYnl0ZXMsIFBST1RfUkVBRCB8IFBST1RfV1JJVEUsIE1BUF9QUklW
QVRFIHwgTUFQX0FOT05ZTU9VUywKICAgICAgICAgICAgICAtMSwgMCk7Cn0KCmludCBtYWluKGlu
dCBhcmdjLCBjaGFyKiogYXJndikgewogIGxvbmcgbiA9IGFyZ2MgPiAxID8gYXRvbChhcmd2WzFd
KSA6IDEwMDAwMDsKICBpbnQgcm91bmRzID0gYXJnYyA+IDIgPyBhdG9pKGFyZ3ZbMl0pIDogNTA7
CiAgaW50IHByZWZhdWx0ID0gYXJnYyA+IDMgPyBhdG9pKGFyZ3ZbM10pIDogMDsKICBzaXplX3Qg
Y2VsbF9ieXRlcyA9IChzaXplX3QpbiAqIFNUUklERSAqIDg7CiAgc2l6ZV90IGJ1Zl9ieXRlcyA9
IChzaXplX3QpbiAqIE5TRCAqIDggKyA0MDk2OwogIHVpbnQ2NF90KiBjZWxscyA9IG1hcChjZWxs
X2J5dGVzKTsKICBzdHJ1Y3QgYXJnIGFbMl07CiAgdWludDY0X3QqIGJ1ZnNbMl0gPSB7MCwgMH07
CiAgaWYgKHByZWZhdWx0KQogICAgZm9yIChpbnQgdCA9IDA7IHQgPCAyOyB0KyspIG1lbXNldChi
dWZzW3RdID0gbWFwKGJ1Zl9ieXRlcyksIDEsIGJ1Zl9ieXRlcyk7CiAgbG9uZyB3aW5zID0gMDsK
ICBmb3IgKGludCByID0gMDsgciA8IHJvdW5kczsgcisrKSB7CiAgICBmb3IgKGxvbmcgaSA9IDA7
IGkgPCBuOyBpKyspIGNlbGxzW2kgKiBTVFJJREVdID0gMTsKICAgIGZvciAoaW50IHQgPSAwOyB0
IDwgMjsgdCsrKSB7CiAgICAgIGFbdF0uY2VsbHMgPSBjZWxsczsKICAgICAgYVt0XS5uID0gbjsK
ICAgICAgYVt0XS5pZCA9IDB4MTAwICogKHQgKyAxKTsKICAgICAgYVt0XS5idWYgPSBwcmVmYXVs
dCA/IGJ1ZnNbdF0gOiBtYXAoYnVmX2J5dGVzKTsKICAgIH0KICAgIGF0b21pY19zdG9yZSgmZ28s
IDApOwogICAgZm9yIChpbnQgdCA9IDA7IHQgPCAyOyB0KyspIHB0aHJlYWRfY3JlYXRlKCZhW3Rd
LnRocmVhZCwgTlVMTCwgcnVuLCAmYVt0XSk7CiAgICBmb3IgKHZvbGF0aWxlIGludCBpID0gMDsg
aSA8IDIwMDAwMDA7IGkrKykgewogICAgfQogICAgYXRvbWljX3N0b3JlX2V4cGxpY2l0KCZnbywg
MSwgbWVtb3J5X29yZGVyX3JlbGVhc2UpOwogICAgZm9yIChpbnQgdCA9IDA7IHQgPCAyOyB0Kysp
IHsKICAgICAgcHRocmVhZF9qb2luKGFbdF0udGhyZWFkLCBOVUxMKTsKICAgICAgd2lucyArPSBh
W3RdLndpbnM7CiAgICAgIGlmICghcHJlZmF1bHQpIG11bm1hcChhW3RdLmJ1ZiwgYnVmX2J5dGVz
KTsKICAgIH0KICB9CiAgbG9uZyBjZWxsY291bnQgPSBuICogcm91bmRzOwogIHByaW50Zigic3Ry
aWRlPSVkIG5zZD0lZCBuYXJyb3c9JXMgcHJlZmF1bHQ9JWQ6IGNlbGxzPSVsZCB3aW5zPSVsZCAi
CiAgICAgICAgICJkb3VibGUgd2lucz0lbGRcbiIsIFNUUklERSwgTlNELCBTVFIoTkFSUk9XKSwg
cHJlZmF1bHQsIGNlbGxjb3VudCwKICAgICAgICAgd2lucywgd2lucyAtIGNlbGxjb3VudCk7CiAg
cmV0dXJuIHdpbnMgIT0gY2VsbGNvdW50Owp9Cg==
--00000000000060e98206631ac353
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--00000000000060e98206631ac353--

