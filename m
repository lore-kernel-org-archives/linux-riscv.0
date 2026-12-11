Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A9C606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 11:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i4enAVJO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzMHNrH6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V130Ohb2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V+rKcppJArqdswqspPzxeF5Ql7TRnPUzEXLLsc145JY=; b=i4enAVJOHljR4McNGpjFbkB1iM
	1faIi71W1x1n7BCW/ehGKbSyhG1CItYalD0KbXWg78z1F08cNURnJTFmQy1JBVLIQ6KAVogx6McSR
	s9HC0JWoNmIyjEJIs+/yP5z+B9V4XFCQx4wJzXwmjUSFFqIlGTiqiJbC97+JV+72w1FybEZNBtVyn
	RIa7yr8Ytader3qarXCFCDa9RCl5tA9foLmA/yDUsnZ7bt/2Bnv+8IoP+M1lDbAnfGygFav7BxRYr
	2FImIDPQlJ1OmTRiCrhGYO7nSa1/exVKI5yFrEhN7RoIPlpNSc5y0yHd8cWhQjMUvM+dglXL7eWBE
	YZJPa4pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyO0-00000000W3U-0kAQ;
	Fri, 11 Dec 2026 11:02:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyNw-00000000W2d-3CVk
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 11:01:58 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5B41483862
	for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 11:01:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D2QFSrF4aHEbhjwhMnL3jfeeGPpr+iRrPtt88uzU8kA=; b=PzMHNrH6jD4ZAmRF
	EkOTqZsnbFNMKeBYxaxnJOfMVwa5Uu5u3qZ2J12PC6KRXq49SCRCXUbn6ZKTXk3d
	4i+EtCBi1iRAGhbr6w5ONMPYkhgxJJjWzjb2n2/UyGDjeTt067juQtIY8YkRVLGH
	WDo3edCOXjb54JJ/sLsFIweLQ6GvxRbllCoS9RxkWdJpavPWqd3eP/5r4FoXTvFq
	i2cI2VGAHTu388O2B525f7U3321XgrJw80Gnv6WefWJrHh3ViQIj7r2LwacZDki9
	WOBIAx+V3Lqzz8mTs3FruLj9jwo7QKRMthmoe4ABXQqBgRiUHliWf3n/im5tzu3L
	QslC4g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgyr5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 11:01:55 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so683100a91.1
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 03:01:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986915; cv=none;
        d=google.com; s=arc-20260327;
        b=KsVXQCvJyGsYRL+hibkc3fQvCJTdkfDcYQkqbO4mXcZxCd2iWb2BUTYlHOcqyzZVfR
         ALPBBfkYAQsZi6lW57cX+qJDhrUIVPszZM4tn3o18U2kR+w+iozxYNvDlxIlLIyuVZKG
         bF9aQtKJ+Kxch8kSQmoKdFFJLwyYh657JLJWYLxA3IwIbKOAtiOTrWaRqRwMs2VWc0yD
         LZLA1yWhPxeSbQdIBOI8X8dgmH6VwdQPnVfI7CriJFGKjvJZxBwEnkmTJzSZiY2E/i++
         Zrag3LAXDLvHnxNOQ59bNtDwXy79ygxgRXCmACUv2nNo0yh70TKAKnoka3odt8GlVXRP
         QrBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D2QFSrF4aHEbhjwhMnL3jfeeGPpr+iRrPtt88uzU8kA=;
        fh=TMJnOPnRf4K7sU182kOBJ8P8fP773qulvVcEILuKl2s=;
        b=mAYDnlER1bQU27Rzd5YjAtbm0mLJPETVMlfwyueHBXCk03cGdpus1+ZaZOhMjAsubz
         4V/4nKJW5mG6qVYi2JRWmBtmwPVbFlwdcP0d34m+XxNJ3ccTw7DK269z28l+E1cm7GuP
         fhI4QWj/oX826jOVJzQ4SzyFm1nXq14p1uOMukrY0ClvRoINpuByJWk8zrmsnDvs873x
         ofer9YKOrmppbYvSaSvyjn7aBnDFaBgkn43JIs4gcHwbSn7c4OHCyIAf1TBgHKbXb8CH
         rIbKbJic/cYPMAxvfK8sooX5htEcxIWsS6xiC4ZtoM6OKuxb6WM4ZBAqut6AzsBYtGv6
         R0fQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986915; x=1797591715; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D2QFSrF4aHEbhjwhMnL3jfeeGPpr+iRrPtt88uzU8kA=;
        b=V130Ohb2vLZXNT/qXjuNhiB6p2nUHhyyjJtGYXltb3mlkOL5j8EqBTBHLlzGsVxYOK
         DZUjFTOBsLYAFi4lGztyAT/+Ph4LTfSTNhYWUDfoZ0gC1Pn16VkLbHxOad93DXzO9SJj
         j3FPhTDW+jCDCL7PJK6vxj6OukVpKL5TjNMnjNbPouAmDVXIsPMBG0tkA0hXOKBCdYq7
         YWkog/J1lmBkC0H3xPgw3bwAKWiPrqmIkZhqqf7x0HAMl81cIAO6vAK4ywi/ZI7lWrlk
         u56kAN5S+lDiL8pgJPPFN34Ua5Wjjf9xpe8AtNFCL9Yw2njy3hB+P16wPvVvDF+yotta
         sQSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986915; x=1797591715;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2QFSrF4aHEbhjwhMnL3jfeeGPpr+iRrPtt88uzU8kA=;
        b=x2YxVb3sf3cFdPnXCovXGs4HLBg+9L2YvR+kiiIczJOaDqx/fg+OelSSwtSC+ORFRe
         5Sbf+Zakl9lQhD9MF+QdY906CSQKIDEzocXYrPhNXGPQwuXO/CP5ibQIvV2Z4YbJCbu9
         wDT0C8wF+cl2nhAX2QxYH+a8qnlLeTyWk5RiPUnvdtfJJBnHp/lfIhAD+ZFsyR7pxQxf
         6A2luHjia6SG2WlngqlphZXBvr8ueMPCy/+nE/lrHombYno3S6AOnWIajcJhfIfVFNiq
         bYUwUnS1T7tC0XiAi4DxkzXELxX7RZK0vZ2t9vu5URny+6jGkZxX8U8lB5KbKZsh0a7p
         cRwg==
X-Forwarded-Encrypted: i=1; AL+hErHkXBnMAB8ffbKRqoJVJS/zJCwVokoAhueCndoVs4Hp4fSa52oTSoV6EcyjM1jo3L935XOTNw+qRAXTLw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH1/49j7JrYD1YlPQVT+hyyZ2G4VmrBGvDfvwNisZHck9Dn3bOC
	lvFfiC+m0if5PMbVvBh9Zcfnx6G6I39HHRapJQ6fOs8d3f26yo5TLDnMiMLjg/BYIb/IRFVXK9s
	A20zy645JEWF/pi6xnngDvSWG/IZmsKGauZw8Ob8cU9bDyx2cHhWeaTr4d8diXssLfst2fIpIHR
	jcwWW5jPeNhx3Oo8qmcIVVgA1za8RuFwHSeTkN0oPab5gJGw==
X-Gm-Gg: AZFdTZcQSfX10pIqR45lhdC5Uq/i4p27XfUDT0vN6lghA1GwC9KiNHZTGFCXCOcLq2b
	vAbXXJqODeFrLJ9KRNAvSlSuW887F6omiADxlRdGCyTls356RxYfOgJT0Iirudb0CC+Ra3O89oo
	sC4HY0DaIzqvof8OZoAo5jFWWhpQTpE5q9Dzufh1xj44Klcyyap3r4ruVJIcoE/5+iJy23
X-Received: by 2002:a17:90b:4e87:b0:3a4:6f38:f2a2 with SMTP id 98e67ed59e1d1-3b8ba6ac7e1mr1842986a91.25.1796986914448;
        Fri, 11 Dec 2026 03:01:54 -0800 (PST)
X-Received: by 2002:a17:90b:4e87:b0:3a4:6f38:f2a2 with SMTP id
 98e67ed59e1d1-3b8ba6ac7e1mr1842948a91.25.1796986913939; Fri, 11 Dec 2026
 03:01:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAJh9TS+k9P7bpa5gW+XV_da6JvA6TOGFJEdmsEmAULNAiZTBaQ@mail.gmail.com>
 <CAJh9TSJWr8eLG=9_UjwdOqwUqfsCxaAJb8NUUJ9NKjnmPcLSPA@mail.gmail.com>
 <CAPx+jO9x304geo422e6PGNGPNsgSPAKcqUUyX244jOwy7fNw3w@mail.gmail.com>
 <CAJh9TSK0CJPWGFQYFcWmA4TqcZuDTdrmOduBzZHVgSQVomCZeg@mail.gmail.com>
 <CAPx+jO89BqvJuoYUddKvbgsuOeJEft5cFp8HnS=04-Y6uASi3g@mail.gmail.com> <CAJh9TSKsMf7FGkCvX9riuLWHo+uqLpg_1Z5aX5spE+euLz3USw@mail.gmail.com>
In-Reply-To: <CAJh9TSKsMf7FGkCvX9riuLWHo+uqLpg_1Z5aX5spE+euLz3USw@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:01:42 +0100
X-Gm-Features: Aa3M54qdEo0wb6wrnYzVKvu_y8TWUrnfNF_5kkk_8QxWxG6EL-4c-uvRoE0mPJ4
Message-ID: <CAPx+jO-FsSPYOWSjGC8q9ADmnPiW237m-UZpOjxd7nc13G9S5g@mail.gmail.com>
Subject: Re: RISC-V genpd race in OSI mode (genpd domain power_off vs firmware
 suspend call)
To: Jimmy Ho <jimmy.ho@sifive.com>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org,
        Anup Patel <anup@brainfault.org>, rafael@kernel.org,
        daniel.lezcano@linaro.org, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Nick Hu <nick.hu@sifive.com>, ulfh@kernel.org
X-Proofpoint-GUID: BTciqYi2JcnxqiaGFxOYlP_nWXvior1h
X-Proofpoint-ORIG-GUID: BTciqYi2JcnxqiaGFxOYlP_nWXvior1h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX61nPSlPMk/+I
 PxwphYmLSxEgUa/QgwDHto/IMah/WcpzKaFaHUXfwv8AUzKkDrl6CVJewvO0oJxDfuLFlzOl6Wz
 zWMV0BbOaCQHEiTxYLomgd08tlxKRgZH3LPn7BqoPsIETUw4QQ2SURAOQ0bdmGd8RLTiTII2MqP
 PVC0XAoD/kPogDetDV8FduwQm5KaewlapJkIjADaqTqFZEpZ9vKdmoUkxocm9MrpIJAHioqZrEc
 4j/dIr1jtD1wPaSkkr55NbjX8VQVewY20iZt/qrX6NKTE6hnAQBI4QzT2MxL2B/kycY0sAGUqo/
 b8TLOOetSL7Q49t6jwcUdiBig1Bx2aYYxlmwnxk0X37wQEQPlB7D5cs5qRs7Dbl93n44/IWOINS
 redqBKzPDSsC73Ute77DsAHAki3yRh9Li588SGAFVOhhbPsrJimdOyPiKrqjD5OKEJsTwtg5K7n
 VR+N/Ic9GeOUS2bLW1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX/hVHJfvv0fSG
 WycgYwYGQOBdm3n5hnz/gjcQBiRDGQZZChMqVHnVW/3YNxIyI6NZYbtAqNmuliGsEwSIeX5B4+T
 2omFAk0B2vElHGjjY8RWRfbepkvsbSk=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd823 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=pFyQfRViAAAA:8 a=nInmj4XLgnY5iREbJNEA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=oJz5jJLG1JtSoe7EL652:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_030157_040224_2EC24609 
X-CRM114-Status: GOOD (  12.94  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTEsIDIwMjYgYXQgNDoyM+KAr0FNIEppbW15IEhvIDxqaW1teS5ob0BzaWZp
dmUuY29tPiB3cm90ZToKPgo+IEknbSBjb25mdXNlZCBhYm91dCAidGhlIEZXIGtub3dzIGFib3V0
IHRoaXMgYW5kIHNob3VsZCBwcmV2ZW50IHRoZSBpbml0aWFsCj4gY29yZSBmcm9tIGJlaW5nIHN1
c3BlbmRlZC4iCj4gQ2FuIHlvdSBnaXZlIG1lIGFuIGV4YW1wbGUgb2YgaG93IHRoZSBGVyBjYW4g
cHJldmVudCB0aGF0Pwo+IHN5c3RlbSBzdXNwZW5kIGlzIGlzc3VlZCBpbiBsaW51eCwgaG93IGNh
biBmdyBrbm93ICJjb3JlMSB3YWtldXAgLT4KPiBjb3JlMSBoYXJ0IHN1c3BlbmQgaXMgaGFwcGVu
IGFmdGVyICBjb3JlMCBpc3N1aW5nIHN5c3RlbSBzdXNwZW5kIgo+IGUuZy4KPiB0aGUgY2FzZSB3
aWxsIG5vdCBjYXVzZSByYWNlIGNvbmRpdGlvbiA6IGNvcmUwIGlzc3VlIHN5c3RlbSBzdXNwZW5k
IC0+Cj4gY29yZTEgd2FrZSB1cCAtPiBjb3JlMCBmdyBkZXRlY3QgY29yZTEgd2FrZXVwIGFuZCBy
ZWplY3QgY29yZTAgc3lzdGVtCj4gc3VzcGVuZAo+IHJhY2UgY29uZGl0aW9uIGNhc2U6ICBjb3Jl
MCBpc3N1ZSBzeXN0ZW0gc3VzcGVuZCAtPiBjb3JlMSB3YWtlIHVwIC0+Cj4gY29yZTEgaGFydCBz
dXNwZW5kIGFsdGhvdWdoIHN5c3RlbSBsZXZlbCBnZW5wZCByZW1haW5pbmcgb24gLT4gY29yZTAK
PiBmdyBkb24ndCBrbm93IHRoZXJlIGlzIGEgY29yZSB3YWtldXAgYW5kIHN1c3BlbmQgYWZ0ZXIg
Y29yZTAgaXNzdWUKPiBzeXN0ZW0gc3VzcGVuZAo+IEtpbmQgcmVnYXJkcwoKU29ycnksIGJ1dCBJ
IGRvbid0IGhhdmUgdGhlIGJhbmR3aWR0aCBhdCB0aGUgbW9tZW50IHRvIGV4cGxhaW4gdGhpcyBp
bgptb3JlIGRldGFpbC4KCkkgc3VnZ2VzdCB5b3UgaGF2ZSBhIGNsb3NlciBsb29rIGF0IHRoZSBp
bXBsZW1lbnRhdGlvbiBvZiBQU0NJIE9TSQptb2RlIHN1cHBvcnQgaW4gdGhlIEFybSBUcnVzdGVk
IEZpcm13YXJlIGNvZGUuIEl0IHNob3VsZCBoYXZlIHN1cHBvcnQKZm9yIHRoaXMgc2NlbmFyaW8s
IEkgYmVsaWV2ZS4KClsuLi5dCgpLaW5kIHJlZ2FyZHMKVWZmZQoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0Cmxp
bnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
