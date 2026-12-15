Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BED606A329
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 15:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eSGXww0M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNDKLEdk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NiWAX3Lm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r0GfLMWRvyOsw+K+KKdrFsODTW1hJAImcVa4SDWa90k=; b=eSGXww0MaRliypY13+sDSBVw8i
	rRwhj3FFg8e+r1ROLp+Dh6obCuxhtbMhhQdry3+sZ+db3rY+SjkOMPXLvjoCv7aonBRPvRHgXS/iB
	q2yOv9INLCGuhhHgQdwMgr3yarzoFmiJ7cAf7aJnzRbEhadwU/mhdHVQnKXqKt/5VWWb/gTdZxOG5
	whyf2korksbjTiLN1lqWvzQZ7uReR/Tog+SlIgBa/goDnOcdDhRrQDtVBkeUmuM/KaRGTc1gxOsWD
	JzMO8GzqgivPq0w9ikR9rl+s2gcKtKO8RfTLlb+aoNOsAX7i0M59QHna24fWtOXLy/vP/56B7cdWb
	z85th0hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUGz-0000000AzQV-42XQ;
	Tue, 15 Dec 2026 15:17:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUGw-0000000AzPX-29lk
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 15:17:00 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1pkH469230
	for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 15:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=; b=YNDKLEdk84OYqXLu
	IeKWR6WvwLEnDd5RuuCVdd82co/NktLliCLVt8+X8jBVpZS/MXJBnVuCuty0MBbJ
	zKPr4Hbd5NRMKyXXPgb7tcZ65pT5vuAcdyGi/FHRAKCGlE4FnQNTaKdWsJJmU1bi
	Lcy7lCep2Ouy4bYXL/qewZSePJTt/fGAqt7zI5Aifyz7OJAhZKxiJzpGZQhi9PQM
	awtIBhHpXAzIY7ivAI8ywOgsyerjLNYZWnw2z2U3q73GtAPVjRH2BBdj2wbVqX2n
	AVWQgj8fAUhrQ9zHykYmljtzGJ0+X76KyOc68AOi2dqqj4csucRIVwgEBnvNRD1P
	NpbpuQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt27q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 15:16:57 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso1057040a91.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 07:16:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347816; cv=none;
        d=google.com; s=arc-20260327;
        b=NfBxWVnNRDQ6om992Jz9K8sQLBoL5IbvNcPZ2HQpBuwBSTZWH3+0Bv0xjG8jv+Rkda
         veGxQRmc6czJPB2EibHL+JElZbVXqkeHtSVwVdmUZHq5/F+12PKlXZVIaVYrZORWY3SB
         pTd33TRv1LG46szST5oaLz4BACsyJ0SZ3S1wxDFEEYghCJ19iWM6mlSAb35T3WY+r7pW
         k/VuqN8KQPU4TuuL3vBCnL0J+auYuv1hJhYNKgdTmgBs76ZLdbLEeRaeGucgWjIOm3OH
         mNnKpq3MPIV+jhqQBokTLVlyFpXo6jn0wT28fNKBjc7xRwEyTzlrFJXir2oa3Teq4IiR
         ZkvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        fh=Twj5yl0/84obHQOzmo9c01lu9RwTe1q3tPTBBN4nLBE=;
        b=aUhRJR3JAUyvvtUpd3pgk5WZrdnRPCVdkLyLJ7aoi+u6WbiHzFMWmjtI9yu/LOY/HZ
         UQGYWYJDOpRzClsMgXpak0IdltRBYCXfSaG8WIfUCRXyvY4DOh8TGnMCypbBq25V97PO
         KDSP4fazwQ2MuCDrxs2idYM3hxHvq59XnKcieJ5dWdi4YLmnohgCNWGoEnfkQSHwrtA1
         Aw4OGju26d5M5DwJaVinusDavO6SIIjlnFdWwT/Gwy70dD53pLzlth6gSIvHQEcsnFvL
         6oWCaZx4hoaaS+3TMbweFwot9aoYlo9uXqKMktIf99AOWya/mgwx0HnwN/DLpBu4CuES
         tFvw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347816; x=1797952616; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        b=NiWAX3LmGkTYgi50Ui7bXsMUWxBR7BdK49PnbNbb0vWaihCqq86f4snJQzxRhsTbzC
         3gHdrAIhOLJBTjb0kEdbcwD9EmuDsyiS7SeZrnHpvIOgfJfC22AmdWpcuPhKYoQD9dmJ
         Skx74TPT42w0Det8Ln09SrhizfDu6Y3Evze3+WJpNih2YdSIU6uPlqo34EsNDKlNra/6
         YBWgIk0WN447NxwDT0nl+7NoAzwvCxKXoQUM8ZJzf/evZI2obDECQtCfMcal3nhdntOc
         nLd7p091Jh77HMyjTzWiHjmwGjUL1UpOq0yDMDU9jOh5fSRE7Vr2WClsVbGW4zgj3poJ
         Ia6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347816; x=1797952616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        b=CHPOINtICzEhX8z3UJwxQNAf2dRW+R7fSmiOZ8m/YfUFA1QRFlwYRzvA1OpgkI3/Pv
         Q9z7JxdpfYUViaI+5fRxNQlDCusasAYIxNNIOeJDMsP9UUvfvRdp70tY6leuAn43T9mM
         81S4MvKQJ1uhMxcWWtjJpSp2SH5Ip080cuka0e5W9PtZ7YP7MAgiHRtEk67tip+sLgmG
         GgAZ/DSQn1WeJlYSYdkIMYiHh47NP1mwzIqpkiCOmv3Du0+wHmr3M/CcUcTjE1+d7dAr
         Wk0lzH6RG+k7Q2RU5d1btu68HRQ3NUhU1B5H4v4r0OHtU17907Mcicl+WlU75kiNNqy7
         Xo6A==
X-Forwarded-Encrypted: i=1; AL+hErEj9snjnkAabqqAHyKJqJ+FBAKLOP6eocTD7GPty1SsPtpq+nX8NdBcCy8GDBZp5hU4rg0LUFPsmslUZw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHaxf7RVfcyfSkXnpDRcc1NQqdWtF3rP/9lWVGVA2p3R6Cx2h5Z
	5PQ1GLdOaKXiP1o8Ok0oI/wae/aPwoZPxHl2T7fSJLUn6DWoKuLrPy6TG43EY/8IT8pyXkcZo2s
	sl/by8zhPUH2uIof85tVAEP1IVbkTAf9DpEX1SUcOdatOr2fCzjqUO3hBoyHXTRLwFDIAQd2AqZ
	TYdPdoPtGot4Or4S5Y/XW1KEh4St1iDZDTlflZs0YIQQTNgA==
X-Gm-Gg: AZFdTZcd6KJsi4lhA8FZLJ6MMmQ6mtZMYNtSDxYSOO9c19QxtcVdlKj8Qp4XLjMtIvc
	/+WdqcvN1hn/ygFGlIspbwc2zpjHSP32u8VWrcxi1ZJTdbM0aW104s1Vm83vP/NHHuyioBSPncj
	amqTtlYwUvBZPWin7hlxbbfG/bl4dFN3c3dOjumMZUfD+o3IXO88f+j8r/2SDZiX7M0mSa
X-Received: by 2002:a17:90b:1c8a:b0:3ab:55de:e089 with SMTP id 98e67ed59e1d1-3b9319c7b52mr2003961a91.40.1797347816240;
        Tue, 15 Dec 2026 07:16:56 -0800 (PST)
X-Received: by 2002:a17:90b:1c8a:b0:3ab:55de:e089 with SMTP id
 98e67ed59e1d1-3b9319c7b52mr2003926a91.40.1797347815716; Tue, 15 Dec 2026
 07:16:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org> <20261214232106-GKB253862@kernel.org>
In-Reply-To: <20261214232106-GKB253862@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:43 +0100
X-Gm-Features: Aa3M54rCvfgq4LL1HA2TFyVcJ4jUAJvIppJoxv8q_Du77-mXiSUJH0UiaCbDMoA
Message-ID: <CAPx+jO-snUguH6bU9d539UrTeZcD8W_BY3QwM-YXFzni2UN_Qw@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning logic
To: Yixun Lan <dlan@kernel.org>
X-Proofpoint-GUID: 2t_fYhPMHwY3m1R9GfsEPV6pkjkyUnTi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX4DyhRvI0yt2r
 F8sgASd6kjBWFItF0jtTc+F16ryeKEaa5/xoEf4zcTgCmv+fznT9QAQt5eh4lQeuQj0GRp7t24y
 ZKALiLI+SbhEcv4sBJkoOzlUF+7UuUo=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2159e9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=VLD3hoUBdOMVDrc5KCoA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX2gnf9vBMvVjl
 uus1R8O3sE/m8f4ysS6DJNdLZ6DFKngJyI/R6eNIcbyF93z72VH7h7jFoolVSEGucR6IM3giNr2
 sq3o9+K+PU/acD0ZFUM1ZHY/Zucyffg8pIzPh7RF5osv+zunyfjXGhgSbg8qiRQ6/74W0ahK6bn
 xyHveXmFiijHRyyvYqx4yW2nNrNWccVFc+6vyAgqUWY+Sent/CagsUQpGOvJF+FG181PmzhyOuA
 Ck1Rnnw//Rtho5HswG0WMymnhgTovFyncvnj/ceNREXjJVJYzjQHvzoYAr9NjKCQN8gJjO9wyK6
 QjgZzx0RqUlXkvf5HqjuSHecSqnwrDgZ757HVshOXM/Jy4Bh3UJpBNKHM9lRCoQPk7jrDqdO0QC
 Tqjb7AG+cGg3dLHCrthi5qFazUVb+5ByBd+dqvlfU3aaXsY/sjxajSoA6dsGqQEHQ+NOaMwXKGe
 RE/0I821NBENFYmuZ5g==
X-Proofpoint-ORIG-GUID: 2t_fYhPMHwY3m1R9GfsEPV6pkjkyUnTi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071659_110050_17601EF9 
X-CRM114-Status: GOOD (  21.14  )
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
Cc: Trevor Gamblin <tgamblin@baylibre.com>, linux-kernel@vger.kernel.org, Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org, Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, Vincent Legoll <legoll@online.fr>, Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgMTI6MjHigK9BTSBZaXh1biBMYW4gPGRsYW5Aa2VybmVs
Lm9yZz4gd3JvdGU6Cj4KPiBIaSBVbGYgSGFuc3NvbiwKPgo+IE9uIDEwOjU0IFR1ZSAwMSBEZWMg
ICAgICwgWWl4dW4gTGFuIHdyb3RlOgo+ID4gVGhpcyBzZXJpZXMgaW5jbHVkZXMgc29tZSBidWcg
Zml4ZXMgYW5kIGltcHJvdmVtZW50IHRvCj4gPiBTcGFjZW1pVCBTREhDSSBkcml2ZXIsIHdoaWNo
IHJlbGF0ZSB0byBwaW5jdHJsLCBQSFksCj4gPiBjbG9jaywgdHVuaW5nIGxvZ2ljLiBNb3N0IG9m
IHRoZW0gYXJlIHF1aXRlIGluZGVwZW5kZW50LAo+ID4gYnV0IHB1dCB0aGVtIHRvZ2V0aGVyIGhl
cmUgZm9yIHBlb3BsZSB0byBlYXN5IHJldmlldy4KPiA+Cj4KPiBDb3VsZCB5b3UgYWxzbyB0YWtl
IHBhdGNoIDEsIDIgZm9yIHY3LjUgY3ljbGU/IFRoZXkgYXJlIHF1aXRlCj4gaW5kZXBlbmRlbnQg
YW5kIHNob3VsZCBiZSByZWFsbHkgc2FmZSB0byBtZXJnZS4KClBhdGNoIDEtPjIgYXBwbGllZCBm
b3IgbmV4dCwgdGhhbmtzIQoKS2luZCByZWdhcmRzClVmZmUKCgo+Cj4gRHVlIHRvIEkgd2FzIHVu
YWJsZSB0byBmaW5kIGVub3VnaCB0aW1lIHRvIGl0ZXJhdGUgYW5kIHRlc3QsCj4gc28gcHJvYmFi
bHkgd2lsbCByZXNwaW4gb3RoZXIgcGF0Y2hlcyBsYXRlci4uCj4KPiA+IFJlYXNvbiBmb3IgdGhl
IFJFU0VORDoKPiA+ICBSZWJhc2luZyBvbiB0b3Agb2YgIkludHJvZHVjZSB0eCBkZWxheSBEVCBw
cm9wZXJ0eSIgWzFdLAo+ID4gaXQgd291bGQgbWFrZSBzYXNoaWtvIGJvdCBmYWlsIHRvIGFwcGx5
IFs4LzhdLCBzbyBkZWNvdXBsZQo+ID4gdGhlIGRlcGVuZGVuY3kgYW5kIHJlc2VuZCBiYXNlIG9u
IHRhZyB2Ny40LXJjMS4KPiA+Cj4gPgo+ID4gTGluazogaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5r
LzIwMjYxMTI1LTA3LWszLXNkaGNpLWR0cy12Mi0wLWEwNjk2NTliYTAyNUBrZXJuZWwub3JnIFsx
XQo+ID4gU2lnbmVkLW9mZi1ieTogWWl4dW4gTGFuIDxkbGFuQGtlcm5lbC5vcmc+Cj4gPiAtLS0K
PiA+IENoYW5nZXMgaW4gdjI6Cj4gPiAtIEZpeCBjbG9jayBkZWZlciBwcm9iZSBlcnJvcgo+ID4g
LSBGaXggcGluY3RybCBzdGF0ZSBjaGVjawo+ID4gLSBBZGQgbWFjcm8gZm9yIHR4X3R1bmluZyB3
aW5kb3cgbGltaXQKPiA+IC0gTGluayB0byB2MTogaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5rLzIw
MjYwOTAyLTA3LWszLXNkaGNpLWZpeC12MS0wLWIxNWM1ZDBmNjRmZEBrZXJuZWwub3JnCj4gPgo+
ID4gLS0tCj4gPiBMb25nIFdhbiAoNik6Cj4gPiAgICAgICBtbWM6IHNkaGNpLW9mLWsxOiBObyBw
aW5jdHJsIHN0YXRlIHN3aXRjaGluZwo+ID4gICAgICAgbW1jOiBzZGhjaS1vZi1rMTogSW1wcm92
ZSBwb3dlciBjb250cm9sCj4gPiAgICAgICBtbWM6IHNkaGNpLW9mLWsxOiBDb25maWd1cmUgUEhZ
IG1vZGUKPiA+ICAgICAgIG1tYzogc2RoY2ktb2YtazE6IFVzZSBmaW5lc3QgZGVsYXkgZ3JhbnVs
YXJpdHkgZm9yIFJYIHR1bmluZwo+ID4gICAgICAgbW1jOiBzZGhjaS1vZi1rMTogSW1wcm92ZSBS
WCB0dW5pbmcgd2luZG93Cj4gPiAgICAgICBtbWM6IHNkaGNpLW9mLWsxOiBJbXBsZW1lbnQgU0Qg
Y2xvY2sgZ2F0aW5nIGZvciB2b2x0YWdlIHN3aXRjaAo+ID4KPiA+IFlpeHVuIExhbiAoMik6Cj4g
PiAgICAgICBtbWM6IHNkaGNpLW9mLWsxOiBIYW5kbGUgY2xvY2sgcHJvYmUgZGVmZXJyYWwKPiA+
ICAgICAgIG1tYzogc2RoY2ktb2YtazE6IERyb3AgZHVwbGljYXRlZCB2b2x0YWdlIHNldHRpbmdz
Cj4gPgo+ID4gIGRyaXZlcnMvbW1jL2hvc3Qvc2RoY2ktb2YtazEuYyB8IDg0ICsrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA2NiBp
bnNlcnRpb25zKCspLCAxOCBkZWxldGlvbnMoLSkKPgo+IC0tCj4gWWl4dW4gTGFuIChkbGFuKQoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
