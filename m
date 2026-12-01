Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123089;
	b=2htww1IkgfdeIHIdp6zBxaqZprLCsozY+M1ENz+kTUAG/Le7D7I+9LWze8ncIilP4mAA
	 KYQRtKN5PLfSZT2kfQjoRomBbz1s8oX3Ttq0qxZrpG2PIr3rvKDxlNyaiyjIE//KeQ5RG
	 LpjYxmAQRogIeGzauD4VslLp/MxGRJmKALiEsJFmUDB9F/OyvLU7uO0bz1LDxpjS3x/kz
	 YRtiaPxa40SQItpxttjDXFqEj20OMHquUHN/zkc9llJJPmfHFQZ1hxwgY9xjrdqHiiOB3
	 D+3ZR+bHYJUPR5So7VNoZ2ld9rLhbEASrK/+rrcPRgfSR4j2j06Ti0wuNMSlIJuZWRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123089;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lCgIXPtaFzng5/WgzhE02+j+MDsqx/LFS9y2Oa8YR2c=;
	b=uOf1oewAjleSqR72TTEXzx1KeB9iMeqc7SnkWc3qV+vJM5kYm7bZLxwNRx6QOfUhkPdz
	 jk8x1vBBtXQMrK/Ehw9KtGMXpdqQ8+KAdVSaQ9EI6M1gp9yV5lsX2yolrdS3W/bPIHRUu
	 T9JVtNWqEeqWKFVmxXlQM5naGySoKg7BbmJO79pGUWGFLFS3FRRu9W41fE1tXu1DAIL3h
	 TqqaYPd4YRUsiXXD8+hUq25xzECyf4k5wfLWMb8g0wIC5iB2vO0MJ7GxBhNbsLkIXoC0E
	 bx9eTb4Hemph4xrEPyyemGklp/QiKcQGjpaSBedUljH3om0q3Lk7SFhFuEDMZzHS2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wObgR6Nz;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9D1606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 11:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wObgR6Nz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796123089; x=1827659089;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1HRFKWjvNgb2gPYzS+i4GjDLpq2LTgwLUCOAWDFm/Ag=;
  b=wObgR6NzP5WPunqDWUBUsdnKd4AImPGGpvSF9GLsh1SY6hoG2o1ngWs5
   75llzz+Mbf/ECPiWrSm7ZOcprI2xOxknTjTESeUubhbOOOOHiik4VDS3o
   jEABRTMI4xxB6ZYEZD2CEX25zY/UvG2tnhlopCk46/v3ITUKFF5XyHVUL
   a6MBaPCMWuXCJRShSCY3GLUwQ1DTogTwXpb7GKofFQJHIlIpo3N7JW10f
   XTW82qtXIm5uu38jpTyB7YhNQt7q9mlX+N/SkCq9JFK+KfPuq9V72kdAj
   b4zvu/xaxVVph6zIBNvkvPIIjHxAShGju5qkoUSGvef0Llg9eViNIcWl9
   A==;
X-CSE-ConnectionGUID: 2MrySl2sSjuim635i2O1wQ==
X-CSE-MsgGUID: YaXXyBzUSX6hzaEB00FvEA==
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="234311246"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:04:47 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 1 Dec 2026 04:04:46 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Tue, 1 Dec 2026 04:04:45 -0700
Date: Tue, 1 Dec 2026 12:04:44 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Alexander Duyck <alexander.duyck@gmail.com>
CC: <netdev-bot+sashiko@kernel.org>, <netdev@vger.kernel.org>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>,
	<horms@kernel.org>, <kernel-team@meta.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>
Subject: Re: [net PATCH 2/3] fbnic: Do not report a FW coredump info error as
 a parse failure
Message-ID: <20261201110444.hi4ubazannscl7kd@DEN-DL-M70577>
References: <179555667294.7867.14016739586914876839.stgit@ahduyck-xeon-server.home.arpa>
 <179577269832.3135.7443187068447815834@kernel.org>
 <CAKgT0UfBW_XL_8cBJ5txwmD5Hv4Ubs=-qwwyxKwKwWPzuT-5XQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <CAKgT0UfBW_XL_8cBJ5txwmD5Hv4Ubs=-qwwyxKwKwWPzuT-5XQ@mail.gmail.com>

> > [Severity: Medium]
> >
> > This fixes the coredump info handler. Is the same problem still present in
> > fbnic_fw_parse_coredump_resp()? That handler came in with the same Fixes:
> > commit and runs in the same devlink health dump flow,
> > fbnic_fw_reporter_dump():
> >
> > fbnic_fw_parse_coredump_resp() {
> >     ...
> >         err = fta_get_sint(results, FBNIC_FW_COREDUMP_READ_ERROR);
> >         if (err)
> >                 goto msg_err;
> >     ...
> > msg_err:
> >         cmpl_data->result = err;
> >         complete(&cmpl_data->done);
> >         fbnic_fw_put_cmpl(cmpl_data);
> >
> >         return err;
> > }
> >
> > fbnic_fw_parse_qsfp_read_resp() does the same thing with
> > FBNIC_FW_QSFP_ERROR. It stores the error in cmpl_data->result, completes
> > the request, and then returns err.
> >
> > fbnic_tlv_msg_parse() returns the handler's value unchanged, and
> > fbnic_mbx_process_rx_msgs() then does this:
> >
> >                 err = fbnic_tlv_msg_parse(fbd, msg, fbnic_fw_tlv_parser);
> >                 if (err) {
> >                         dev_warn(fbd->dev, "Unable to process message: %d\n",
> >                                  err);
> >                         print_hex_dump(KERN_WARNING, "fbnic:",
> >                                        DUMP_PREFIX_OFFSET, 16, 2,
> >                                        msg, length, true);
> >                 }
> >
> > So when the firmware reports an error on a coredump read chunk or a QSFP
> > EEPROM read, the driver still logs the parse-failure warning and hex dump.
> > The callers already get the error through the completion. The later
> > patches in the series do not touch fbnic_fw.c, so both handlers are
> > unchanged at the end of the series.
> >
> > Both handlers also have real malformed-message paths: -EINVAL for an
> > offset, length, bank or page mismatch, and -ENODATA for missing data. A
> > blanket return 0 would hide useful warnings in those cases.
> >
> > Could these handlers follow the fbnic_fw_parse_tsene_read_resp() pattern
> > the commit message mentions? That handler keeps the firmware error in a
> > separate err_resp that only goes into the completion, and still returns
> > local validation errors:
> >
> >         err_resp = fta_get_sint(results, FBNIC_FW_TSENE_ERROR);
> >         if (err_resp)
> >                 goto msg_err;
> >     ...
> > msg_err:
> >         cmpl_data->result = err_resp ? : err;
> >         complete(&cmpl_data->done);
> >         fbnic_fw_put_cmpl(cmpl_data);
> >
> >         return err;
> >
> > >
> > >  /**
> 
> This is similar but isn't exactly the same issue. The problem with the
> coredump_info_resp was that if there wasn't a coredump present it was
> also being treated as an error which is the bigger issue being fixed.
> 
> I agree that an error response should be treated as not a parsing
> error, but that would likely be a better candidate for net-next rather
> than net since this is a much less common error so the priority is
> much lower, and the fix itself is more complex since there are parsing
> errors that are handled after the error response handling.

Seems reasonable.

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
