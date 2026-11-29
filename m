Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081AB606A327
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 10:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YCevtpO3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B0d6b/sR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WsNi4uW+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tcYn6p+BwgPg+ftQhfQxw8RWeHQnrMUTNLKP2yQPhCQ=; b=YCevtpO3XLOuAI3l3+Fob5WVdc
	kpAHP+9rIjPfBXpvbZ6ccNaCJv81uWGGJVecoQiKEQ7CVKjhxFuZDjneLGRJEH607JqmecsjC4A+W
	fpD6z+RCJhhr5AMPvNQfp2nJ9LcqbzMl0R1RFkqxeqKvAfTs1cA8aSOpDbLfDdNlDakCB0HIKyKlB
	oKWGJbKFc8GtFgEgjdgttl9tsSDT+2QUttuEktt0+cHfGBK/3CeEy0BralYWbDG2y2bJxZfxSDmab
	YuhBdOvR10XaSiS6SPCiuzOl6qWfcnFTYsEcru5jItXgi9TYZ16CZqBXlFYgr0NSFXd5xYJgsZSgu
	AOWxlCbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbhG-00000001nIM-2Mef;
	Sun, 29 Nov 2026 09:59:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbhD-00000001nH9-0iA3
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 09:59:49 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4JKLj2292423
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 09:59:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=; b=B0d6b/sRPPeNm3hk
	WSFr24GbY7JtIN53KZL7TvBkwPMkDFMjzG24NGI0KiFyyiBw5mVBJR1V+yygxnaw
	GSUWpOGROx24iLPxKw16rpF87y3F4eCiwjp/x/NDQntDr0ufES472bKRPV6s9EB4
	LEvtX1s6lvayPjQ4Oh1dyCaln96TVUdfHdj6uu0mYrsN9FTFIspRaa0uZrZrE4ci
	AixWHZIjQzotKPI8AhqMJmcjzEcMu0sMolulVgd40vmwAhvcdFOrRhNs62EPH13t
	0Fjxxae84PPtYJkgpSk9mfxlCNdHDusHdiqaBBgh3J5MNFqOo6Q3xX3C4ZEsOZOs
	aajquA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqejmnm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 09:59:46 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210ec7cb34so94710676d6.0
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 01:59:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946385; cv=none;
        d=google.com; s=arc-20260327;
        b=JLM6q69ZG5Qn1a6R+y7AZo0cD07csRLX82i04vWVIsZcT2YKoqS7XG3dNKj0886yyM
         knDnxd/6dKEF16Bry4hdEUgbeipRdkB42nDKh86XkzYERiEvv00v3zrsYSnUBquhrzZh
         TeE1MNjgX8VhCZ2Fl2MbvcMIP8wzbxkB6XfSsfEh8CaNli45c4VOPob77HJ4McXmZ76D
         lZ7QpOo2ihcOJNky6xoxeKd83bxYIvjuXwoZlAnTbdKalSw26qzLrNmSe2iJS9hjw6gz
         w5E9RdqqNjVyibFAPh715OQ4lgY4g5dx8h9sdSj/mtWyuaoYTF09ccuS9PgE92Qe5ldR
         rxbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
        fh=221o6kLrm3wDmH5YsZKkiF67k+obDnDQG2NVSWylsiY=;
        b=c3yfMM3n3BYpvx5z1tua4SMOHs0Z62CX3yMZ4XNRtHlbDx19Ej9pwvVWctQg1HYq/h
         ixAsmpKnOQRBqyN3YEDWO0hEy3vxFfaS0KujsE37t/jGcYopCGTBvCvvB3YbVSWMere0
         Z9jTXGUWHkK+/IVthbhI/brwKKsVYZk+MsPBMVi/UCNMopGltuiUG12TwtfvfsIFOahw
         ANfr+ANhV97rLf/R/Oyrhuyp4tnlLoLVqUmmVxx6s4mceJe5nfxnBQyA5PtUDrGydA1w
         3bej7Lz/fysoJwhlAljb5or8FXyTzxl+BgDZHD2cMseWTxrofmTiiDbwVPoItrLVD5Ji
         G3+g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795946385; x=1796551185; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
        b=WsNi4uW+HMYytc43NE9PKgGFBJGfX9QavAn8ZSbkewmwjaID+PzS9b4U1vHgd92t5t
         96uCR0sMTqONyoaDzfePyTouHNl5iNWsy442stCPChgb41NwIsbNDhlBWAr08dzrn6cm
         xeNfs4Bh+4aJAQVaa9HBEFyG4vjY9K2ZM6QrIVZ3OxZ5nsQu0zY+LwcqWu73odYZKxTn
         6aubTuRJxd7hTXFDOaZx5XZ5MG0+GXJpjObBovHiJqxYaT/Z5Oi4F63dOEvmnboaaves
         TtFbDCa63C9gKLPI4s9jio0Qsx26PmEhM2vufbaazeiT3zfXjDzTJX/C5RUnvVxFOvzV
         sS1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946385; x=1796551185;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
        b=KW8fZEA3HGs3yYBeiaSkW8T5YcTJ41q72NqLIZchIgCOJnzXfcMN52kZ5lUB9dHolv
         VOB7A5jD+KyKwH8K83Ab2K15I4GXtNTZ4seZyzOEx92N5CW3GdfXhg6hnmusORXiFfoB
         iLqxRpjG/yElQbHretMFLp6T8KysKPO4bVvhhXmgI/24qPTkdbePGMDJUw2agkmJwWnc
         s/T7iW2oFAl0jMm9fcC005xwwo72lKPXgYkAuZR9431u2m/VDoSiAiHn6BDWeC7nJUER
         vONzKi6JHF5nii0q/rYkLOaOJE/dAecHs2/07GpTb4H8z3Eko8JTolp1ivpU/HMAbxxZ
         BZEA==
X-Forwarded-Encrypted: i=1; AL+hErFryReOpTtZWKbmJQVrezaeBK3mtLUQvWk1B8tJE1Y0hJ0NYyHEIAkeygKKjr4Irpv+mZfIcYzBQoE3eA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9OiohavO0Ln+JU4Snl9tV5dM1VKZFvct8XE8LWmWBoujp9uodQ
	02RZn5GhWqH8YbJ7BIT8x8LMPidhuc5rveQMv/sL98aImQ6rOGlzhWZz/COx9KCOZ2tQ755K6Fb
	snu0IjVWem42UB2DQxjgqq1G9Edifl5xnaxPoAcNELiOJpGWr8kGv2QGBGAtlLhbul22YvvOVwK
	cQuRJw/F+VHXU7z65S7ERHkUQ9LhoV7NQF+h4Ofsq+3u6bqQ==
X-Gm-Gg: AZFdTZc1lXFwgRlZ1x0vr14Zr9gXdu4J/fPILTzr6H6tqzq1gvjhZ4IdwlW0UV9TvH+
	VguaYen8hsIXgiUxfxBH4hchScNDezeuPVO4AVJ7idkHKGAO0zlNfvmX5WOgeWp1IDsjXNPieTD
	cxbF0cYlwvCzqRXaGZjGNTJtzATiElt1kDoz1trD9TFnLd+bGaQRvNG5AwfQzHtC9c7ffO4yJmB
	b9O4xKIZHGsNEyx3w==
X-Received: by 2002:a05:6214:5d91:b0:921:9b01:489e with SMTP id 6a1803df08f44-9219b0148c4mr107007316d6.49.1795946385420;
        Sun, 29 Nov 2026 01:59:45 -0800 (PST)
X-Received: by 2002:a05:6214:5d91:b0:921:9b01:489e with SMTP id
 6a1803df08f44-9219b0148c4mr107007166d6.49.1795946385046; Sun, 29 Nov 2026
 01:59:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-6-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-6-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 15:29:34 +0530
X-Gm-Features: Aa3M54qPKfdvta5FjrhqB1dydEJc1xBmCshP5L8GEuja2xUh-lxiGTypLLpzEmY
Message-ID: <CAFR3w36dQ_qdPH-oj6z+E7zojK=51bWvoDQfHtocXuarhV1sTg@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] mailbox: convert RISC-V SBI MPXY to direct transmit
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
X-Proofpoint-GUID: JdRgQQeATi-G2N0g9HjKgAMgALZv1xAk
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0bf792 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=1WrXTrsCRSv6DQLbkZMA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: JdRgQQeATi-G2N0g9HjKgAMgALZv1xAk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX7NhfRNeKjkK/
 4UMUAa1nZmd4WQGj+TwbIMbNM3oRPy35XHSl8E52UCJ7XCv6losrt+W2iKywjbxT07GC81n60K8
 x7/TIj+diGX2d2yT0yPw+6y4wNH0a1IYpruIW2kkdGoJTkOEI+3p+Z9YQRbjiymIfHFVnZO+pIC
 cUXAGtGzherv9yuVtg6/hFIKBjvaZy0Z2cYGx8QMC/X7FPyknVgHWk8A96dhm5oFLe35NTo4nAG
 uWyeLc2l/40RMC3mO59XYQL7ZyYBdMxQpYfx+YNnBX72+UytnviNl9WCRAMsxYAOJJEppmjpczT
 kNZSchaPvLbIg7hn9o2EjuOpo2i/pPrlmTEw4num2vN9VXxB0lK0Id8hWSP6IeVzWEcan1J6oLH
 J+t8OMNtA5jezBJ9rYR2A/cn//F55J3fu3DrBIvD1acrcWvawaCdME6wv38hxDO0TYI587slCtG
 oDg4y4XTriwnnNBUqdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfXzG+/88VIY/Qg
 ja6kMd2ehXcemmdrNTwH6ZZ3wkglAo7tM5CgVBmaLmxjWevnWSb/Z3sMPvWuqtDCWMftaTi8fOi
 Q0XDKEmYSw94U6G0f1DtfUoPcZOJbjc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_015948_274434_7AC42A47 
X-CRM114-Status: GOOD (  13.75  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMTYsIDIwMjYgYXQgOTo1OeKAr0FNIEFudXAgUGF0ZWwgPGFudXAucGF0ZWxA
b3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBKYXNzaSBCcmFyIDxqYXNzaXNpbmdo
YnJhckBnbWFpbC5jb20+Cj4KPiBUaGUgTVBYWSBjb250cm9sbGVyIGNvbXBsZXRlcyBSUE1JIHJl
cXVlc3RzIHN5bmNocm9ub3VzbHkgaW4KPiB0aGUgY2FsbGVyJ3MgY29udGV4dCwgYW5kIHRoZSBS
UE1JIGNsaWVudHMgY3VycmVudGx5IHVzZSB0aGUKPiB0eF9ibG9jaz1mYWxzZSBwbHVzIGtub3dz
X3R4ZG9uZSByZXRyb2ZpdC4gIFRoYXQgcmV0cm9maXQgaXMKPiB0aWVkIHRvIHRoZSBzaW5nbGUg
YWN0aXZlX3JlcSBzbG90IGFuZCByZXBvcnRzIHRoZSB3cm9uZyByZXN1bHQKPiB3aGVuIHR3byBD
UFVzIHNlbmQgb24gdGhlIHNhbWUgY2hhbm5lbC4KPgo+IEFkdmVydGlzZSBNQk9YX0NIQU5fQ0FQ
X1NZTkNfQVRPTUlDIGZvciBSUE1JIE1QWFkgY2hhbm5lbHMsCj4gaW1wbGVtZW50IHNlbmRfZGF0
YV9zeW5jKCkgcmV0dXJuaW5nIG1zZy0+ZXJyb3IuIFN3aXRjaAo+IHJwbWlfbWJveF9zZW5kX21l
c3NhZ2UoKSB0byBtYm94X3NlbmRfbWVzc2FnZV9zeW5jKCkgYW5kCj4gZHJvcCB0aGUgbWJveF9j
bGllbnRfdHhkb25lKCkgc2lkZSBjaGFubmVsIGFuZCB0aGUgb2Jzb2xldGUKPiBjbGllbnQgZmxh
Z3MuCj4KPiBDby1kZXZlbG9wZWQtYnk6IEFudXAgUGF0ZWwgPGFudXAucGF0ZWxAb3NzLnF1YWxj
b21tLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBBbnVwIFBhdGVsIDxhbnVwLnBhdGVsQG9zcy5xdWFs
Y29tbS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogSmFzc2kgQnJhciA8amFzc2lzaW5naGJyYXJAZ21h
aWwuY29tPgo+IC0tLQo+ICBkcml2ZXJzL2Nsay9jbGstcnBtaS5jICAgICAgICAgICAgICAgICAg
ICAgICAgfCAgMyAtLQo+ICBkcml2ZXJzL2lycWNoaXAvaXJxLXJpc2N2LXJwbWktc3lzbXNpLmMg
ICAgICAgfCAgMyAtLQo+ICBkcml2ZXJzL21haWxib3gvcmlzY3Ytc2JpLW1weHktbWJveC5jICAg
ICAgICAgfCAyOSArKysrKysrKysrKysrKysrKy0tCj4gIC4uLi9wbWRvbWFpbi9yaXNjdi9yaXNj
di1ycG1pLWRldmljZS1wb3dlci5jICB8ICAzIC0tCj4gIGluY2x1ZGUvbGludXgvbWFpbGJveC9y
aXNjdi1ycG1pLW1lc3NhZ2UuaCAgICB8IDE3ICsrKystLS0tLS0tCj4gIDUgZmlsZXMgY2hhbmdl
ZCwgMzMgaW5zZXJ0aW9ucygrKSwgMjIgZGVsZXRpb25zKC0pCj4KCkxHVE0KClJldmlld2VkLWJ5
OiBSYWh1bCBQYXRoYWsgPHJhaHVsLnBhdGhha0Bvc3MucXVhbGNvbW0uY29tPgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
