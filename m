Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770515;
	b=m/9ub98QUE47DW9n2lZMiGzzOft1r8gKAAo4AJnTV+3J4d8GyMaAx4Zo9wi2tszD51jr
	 D6POER6JQvUVZDW9885SDR+nIVdqgvQtDd5HDOoJMVj62feSjtnBi61uHsW9JiNNv0Zr2
	 3mi+4o1JWw17ZTZ5fSFxqo+knL/p7T2YhgFq/MKzYiJpCEF0R/9FuF/uC7vh0OWqZQA3/
	 /vnb4BBfLmNNkTYCgaqo9RdrorEiPwCApj5fijxKSyB8mAKHr6zNG6uZELrshGFjfr7oQ
	 ApIxiwcvcFyET/fpxXy+HsK23UP7j/PArmcfeFHYPYKOMMChUajgRhPcTNlJq2HsWfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770515;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 CC:In-Reply-To:References:Date:Message-ID:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=oJyJHYo9VDA3wNSA/Ke/qjFkT7xLkEuVd+iQ+JWJNYA=;
	b=S9y3zuTPuOuXkLrRWDWCrxlk7N8CxfcHTNe10K1wkxbXFUKbeQVoD09uZPxJQOXHsWIV
	 5HBalFNtWytLnuYHPtuZ2QFBTAagR8dUa9mUEIlW8ZRgU9XiQUovPhYLB2tLu25axzz4r
	 NYs/ZFwh/YduK9HKpApexmLLX+FUc/VnRHFMT8Y5tDy8V8Kbz3kHrCiiBbkLPW822nZ0B
	 b91plWKWaWwV95VeJVFnyLkrfGG8sECqt8o9lVrqtsBEe5Zipp8qhosy9iZV/k0Mt/GBj
	 aAnUOryifsSZV1llLw4hHuuQLWJguIOPsHs1RTwBlKXKZECSkDv3zUZuOKdIkXbZqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pSHKDatw;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6815606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 12:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6815606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pSHKDatw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797770514; x=1829306514;
  h=mime-version:content-transfer-encoding:subject:from:to:
   cc:in-reply-to:references:date:message-id;
  bh=oJyJHYo9VDA3wNSA/Ke/qjFkT7xLkEuVd+iQ+JWJNYA=;
  b=pSHKDatwvMsjD02T8hRLYKZXmUM9fzoH6sGBqwfR1neYaDaKTRO4Gs5A
   8Pc+JQBRN+XrM2ji2QJylKo+EWku4dRNpM10YtRksGFWgd6PsfPNbdD1c
   JBQ9G9R49SalLszNrjXwaMOwVYFZdiFJeFArknkSrdmTzfXfpFF0pN7mc
   Q8PdSMnYiOmevC4ib0ySe3DvRZ+MS3kumiiYEi5swawdEPhbSJgbTvAPt
   AhTIdgmkCUg10Bg0v2642p2t1Q3vhqr5/sfRHaio1BgTcijRTc+H22iID
   IZc408ffH2ffaFUsuvkES16SC+yA7PJi6zg9mcX8RhF6fLQeqTt5D4FDO
   w==;
X-CSE-ConnectionGUID: fwD0GLv5SZqTk+XxJGD8xg==
X-CSE-MsgGUID: B8zwWMiaSsqmbFU7t3daUQ==
X-IronPort-AV: E=Sophos;i="6.29,116,1794873600"; 
   d="scan'208";a="37333278"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 12:41:52 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:28922]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id d1603066-421c-4755-a28e-9a87386b15fc; Sun, 20 Dec 2026 12:41:52 +0000 (UTC)
X-Farcaster-Flow-ID: d1603066-421c-4755-a28e-9a87386b15fc
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 12:41:51 +0000
Received: from dev-dsk-akiyano-1c-2138b29d.eu-west-1.amazon.com (172.19.83.6)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 12:41:48 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 net-next] MAINTAINERS: Add ENA maintainers mailing
 list and drop David Arinzon
From: Arthur Kiyanovski <akiyano@amazon.com>
To: Jakub Kicinski <kuba@kernel.org>
CC: Arthur Kiyanovski <akiyano@amazon.com>, <netdev@vger.kernel.org>, "Eric
 Dumazet" <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>, "David
 Woodhouse" <dwmw@amazon.com>, Zorik Machulsky <zorik@amazon.com>, "Alexander
 Matushevsky" <matua@amazon.com>, Saeed Bshara <saeedb@amazon.com>, "Matt
 Wilson" <msw@amazon.com>, Anthony Liguori <aliguori@amazon.com>, Nafea Bshara
	<nafea@amazon.com>, Evgeny Schmeilin <evgenys@amazon.com>, Netanel Belgazal
	<netanel@amazon.com>, Ali Saidi <alisaidi@amazon.com>, Benjamin Herrenschmidt
	<benh@amazon.com>, David Arinzon <darinzon@amazon.com>, Evgeny Ostrovsky
	<evostrov@amazon.com>, Ofir Tabachnik <ofirt@amazon.com>, Gilad Ben Yakov
	<giladben@amazon.com>, Yuval Sarna <ysarna@amazon.com>, Shai Brandes
	<shaibran@amazon.com>, <ena-linux-upstream-maintainers@amazon.com>
In-Reply-To: <20261218170545.76489e22@kernel.org>
References: <20261211010400.9335-1-akiyano@amazon.com>
 <20261218170545.76489e22@kernel.org>
Date: Sun, 20 Dec 2026 12:41:46 +0000
Message-ID: <179777050663.32622.5889878918950486108.b4-reply@b4>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On 2026-12-18 17:05 -0800, Jakub Kicinski wrote:
> On Fri, 11 Dec 2026 01:03:58 +0000 Arthur Kiyanovski wrote:
> > Add an ENA driver maintainers mailing list alias so patches reach the
> > current Amazon ENA Linux developers, not only the named maintainers.
> > 
> > Drop David Arinzon, who no longer maintains the driver.
> > 
> > Signed-off-by: Arthur Kiyanovski <akiyano@amazon.com>
> > ---
> >  MAINTAINERS | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 70be821a1bb3..b477ac33aea0 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -1038,7 +1038,7 @@ F:	drivers/thermal/thermal_mmio.c
> >  
> >  AMAZON ETHERNET DRIVERS
> >  M:	Arthur Kiyanovski <akiyano@amazon.com>
> > -M:	David Arinzon <darinzon@amazon.com>
> > +M:	ena-linux-upstream-maintainers@amazon.com
> >  L:	netdev@vger.kernel.org
> >  S:	Maintained
> >  F:	Documentation/networking/device_drivers/ethernet/amazon/ena.rst
> 
> not sure what the official rules are but could you make it an R:
> entry? Or even L: ? Our scripts which try to find inactive
> maintainers / approvers get confused by these M: <list> entries. 
> 

Ack.
Switched the list from M: to R: in v2.

Thanks,
Arthur

