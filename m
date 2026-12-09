Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811044;
	b=Nu3e0Z6bbM8dHC20l5vy775ZvUNS4O/PujP9hmAG5Tw6cbtn/ZH6ZnGvQCwPWzewhRRO
	 DEPXO65WAI3t0Ym4Z6hD88rD4Rc43CqqCYXE7p0v+URl1Mu9+CiPv1VSOBe43jl74KdyG
	 8vbQDACanP3QEXEuSCYmsQWZUzle2tpVuRTg/F0XwJ8tcpMec8egD440+2CauApy+vwop
	 js60PH5t+v/NGrwYtx0QoqloV9GvF9Equo3fbdCpLaIx8EYDa/51evOOMU9o59nT5cROG
	 b0+xCdN4j3DFQ8D1ILYhOvdWYRW7Jmk6UJFPuU5ktyYS5glcNhJClSR+qp1Uw6R2VYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811044;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=b+Hoyke3YBLX0I0id6pwvtK5H/G/BTKbBRyTM3F5jVVFyAZhSBZbF2akMj/BcLO9c42U
	 wju0XU/MnwwEv8KV1dBE8rpAP9GrGBG6JCK1VeZANG+GuYlsRw4jQFaX3i6R5oneqzwP+
	 WklL4HhGgdH88UkAtJ5F98PL1OxYmQViuzz2iTxWzAJ0huEytRgbEdCReI9/995dO/k5S
	 xK8kMSj0J086+UKNaXoN8rHnOomLB3zLlM0FF6Twl+3iVv3Ke6t7aTclzrPvet24JKykl
	 Bk0d0pCa6hOC+PFR0KE0BMRq4t/hNIoq5OgBPwAdBTNakKs0AS3BP2SGB7y/cbTuymQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=ESTFC6Qp;
	arc=none smtp.remote-ip=54.240.8.126
Received: from a8-126.smtp-out.amazonses.com (a8-126.smtp-out.amazonses.com [54.240.8.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E98606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=ESTFC6Qp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811042;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=ESTFC6QpaZrIEhjaO3AWtnh9cHb2eiVXpQhuq4kd1Ctr8mHv8S/SfTOzvXrlHoRC
	FKmWZKHS8V8nBnz3RENrjTAJ45kAdxqLscHv/me/8deClh3jd63mdRGpWf3+HF0H8wa
	pa9UNThxrt0tsZGcRj1fbwjURcQhzon0wNG7GgGw=
From: Customer Billing <support@mslogicmx.net>
To: netdev@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8B?=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a48afae-5be8c1f1-a6ef-4257-b979-4382be878e88-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:10:42 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.126

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8B
