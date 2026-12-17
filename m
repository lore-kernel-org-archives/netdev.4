Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470571;
	b=M9igQYg3CQnQuJ59DfBJ6E0Ztg1mnLZ8MWgYCXn1h1Q1ovM+HujfczzqVs1ga/HhROFQ
	 DSEi57oWJlPSAsjdM+JShMQO+y0t+syG9wYztnOCO8VrP4+JMlZNosnz+KWzPZD1xT4Bp
	 zQioOLbvzt6YXSSJG/pLH6VLUs2OjjG2+2HmiQw/MpJLgW2hYTaQAJty7chSFxOzjIAuE
	 K/+H2CPzgKXvcxqJMAoaHqL7F7joW+29q8+dRoifhoGYYCGiNrUaRE9qzokz3rDGb8pRV
	 vynTtCIbdQsZtUPu0r7XoNipc0ZMMq5TH/8+on5MmvoQzADMvvAzhuDS4oY1yixH1sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470571;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=E8eXlhDAmMr4p5zk1mL0R+OwGH2RTIKUjyH1XBCsIXM=;
	b=ty7QKxHM3VnjtkFjaw9lu4AWpaypRbLHDCXT8ma4U7Ev0rJqGLXsj9QWrySEVMQLhFuH
	 +wmsrvUzpLIkgc61IcktgS0fDD89kIarXBpTbutVO4zMs21T0smL96Ssp1c1MkDidyuwq
	 bBLPpy/G2fk6fQSei5wOWVXkm1HRWzX6EGPgPwC9qvGdDRfcbmnFeX6DhhFb3kG5CsHzk
	 Hqvag/GVZqIMf+yjcQAM80IfVFyrEdA5lccja0xgWXSRIqJqt8zNLwYAXos2vZwHk9k6Y
	 8DUWg2+hrHcgJ+77gxeB56dcitAqwf6lUEIB319KJFwejFsXNoDIW5fPXDIlUcduBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Lb1R5+Bs;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563FF606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 563FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Lb1R5+Bs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797470562;
	bh=E8eXlhDAmMr4p5zk1mL0R+OwGH2RTIKUjyH1XBCsIXM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Lb1R5+BsS9Apf6ycLLCBQR165w7TJ599V4PKqXZERK4j46akbFdwH3Oz5cILFWdGs
	 dFZ0YOjR734DP2mOrEh/OoQnDWKNA+fTCYcou2NCXIdKm9h6GGNi6h+MBl/9WPCvkP
	 rIX0PXVYrP3GcDzjmlR6TK/UdsGS2vBQ+DxD7ZVDBroxOv8QqxfXZNifP4y5+1Nfx/
	 a/dsRvvL8X80rFL2MWzNcMldVdPhg6M3SIG2opVymOVPmLneIKJeDYBeHhwAnjgsFa
	 uh82lMsN/L7kwkt+RUbhqlQUxJtYNe5ly8uYzZZEn8CiGF/Ng+eqtVso7BCtttnA2f
	 5YT4l2PZZuSzQ==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 0E9F261291;
	Thu, 17 Dec 2026 09:22:42 +0800 (AWST)
Message-ID: <52f801e9bb5984222f5487905933c287c7f6add4.camel@codeconstruct.com.au>
Subject: Re: [PATCH net 1/6] net: mctp: serial: terminate the KUnit test
 case array
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 09:22:41 +0800
In-Reply-To: <20261216183007.55-2-ndokutovich@gmail.com>
References: <20261216183007.55-1-ndokutovich@gmail.com>
	 <20261216183007.55-2-ndokutovich@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Nikolai,

> The mctp_serial_test_cases array lacks the empty sentinel entry that
> KUnit uses to find the end of a suite's test cases. With
> CONFIG_MCTP_SERIAL_TEST=3Dy and KUnit enabled, kunit_filter_suites() and
> kunit_debugfs_create_suite() read past the array:
>=20
> =C2=A0 BUG: KASAN: global-out-of-bounds in kunit_filter_suites+0xc4b/0xfd=
0
> =C2=A0 The buggy address belongs to the variable:
> =C2=A0 mctp_serial_test_cases+0x48/0x80
>=20
> Add the terminating empty entry.

All good, thanks.

Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>

Cheers,


Jeremy
