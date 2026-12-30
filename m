Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658798;
	b=AwfJmbwSbFbtI777u6mQ5U6pFhI5VXNMz1f6PCHt9OYQBo+AjkPlEmYfw1KmneoiLJc2
	 sbHPb4Rv8ijb03tyHiXikaEEHPh9BhIlCRxK3rovzhtRhFnRIqwVOcVab5Ai+jrsTgi1V
	 KEG0/INxj+noY0e22VbQt9ZUyXdBJt+WISxiBgs+4K3Fi80/8+EAaUexjyjTxtV6qZG2F
	 ExOXcVbN90vuXB2zToFg82QYxCYw6mDHLAi8DnU/KUi6M/1fHo8vl2pe++KltGIXygB9h
	 T63ryaM3/Ncu2IGcqg6jY10s/ErTm4N6XbGuUaoIcUNQCOCJ8s/XsFp58B3SSVNHrOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658798;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Message-ID:To:Cc:
	 Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=HWVKC6PHqhe+CeTfn5GZmr0Oz7HojDOTHtwo2nM2Cp4=;
	b=cDrKx+SS5Go4QeHY8TjohWfssxg2hYSSggjae15eWauPu8zI6ca5jDyjvBa1wtyPfyJC
	 yaLj3CnBb9uBLIfX1ABg8LWAqdgF9R2VpYjqcWJpQpiMmn5QlSeK2ZP8Yz63iUlo5y+wY
	 fLty/q8nfl+WNuVv6F8w+5GCSBIyR6mAu4+HOLeMDPwxDRMQlgJf+6DgUuIUewjX8A+MU
	 1NTK6ybnfu67d5aictQW0Jt/qeKGw9bTheADbmqTbIhN0YR9+Tge7jdgrIYeORdEs2Hu3
	 4oc2kWdP26HCg1/WdSr1krm22F7BUDQ0lVdzI/J0JlPefVu93GMrAwpEjUPX/5GJEkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gm1Js9dK;
	arc=none smtp.remote-ip=62.149.158.147
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9560606A685
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9560606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gm1Js9dK
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id izJcxsOxvhnl0izJcxK2FM; Wed, 30 Dec 2026 20:26:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798658789; bh=HWVKC6PHqhe+CeTfn5GZmr0Oz7HojDOTHtwo2nM2Cp4=;
	h=From:Date:To:Subject:MIME-Version:Content-Type;
	b=gm1Js9dKwGwwUiqpiyZ2V7io0uEPemUAvZG5jvmi3s06VFvSRwlxnUxAffrAMyJbK
	 r4j2xpJxAr241x7RtM7N5LkEohzqr4FIjpiA9SF6KGG/18u7hBBNJxyHyyh3QRmI+A
	 1RUFL3hmpunIqwo+0pVTjZFLSGpwSI3jBJGW3z6rwo6MY9P9002CdckGZkMbfAGw8E
	 66tQOah2g1Q8/haUJcBruqOYUPO2M/IHn3oHN/CS5Q2w5MIFGjH2zAtbzZQmsQBuvz
	 oBckhgJKpxqvlEgllctMGJnbHGKkvWR7rhXAp4CqKkcyvylYOYCHRV1sq0l+EO+G+b
	 n+vM+vSBZ4Hkw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed, 30 Dec 2026 20:26:28 +0100
Message-ID: <179865878874.3228316.4896481326237558758@benettiengineering.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Detlev Casanova <detlev.casanova@collabora.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: phy: realtek: Reset after clock enable
In-Reply-To: <20250724-phy-realtek-clock-fix-v2-1-ae53e341afb7@kernel.org>
References: <20250724-phy-realtek-clock-fix-v2-1-ae53e341afb7@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfIkxkL+uZv3PWjw+XoyYLXSpci5VOWJ9oWlzZbpd7B+ihS7hrl5tZhoAhFuQaqfHYwoQ7kOFEt211oce94iBa8OzvZe+vjnSdSIXjsPSQnCxSqdpHmo2
 vf+qsn/kiSuttZrYVdpD4FxYpp+Fklxh5KMqCTpSWJMqXFHGIjXrtB7w1ulKv6g4jBDwDNCL2nagsU5+aHy+EAcAVzgx8Sfu9eEC5xQXVoQGCFdQcw0G/rxb
 5e+LWSdGCj9xrWmGL4YCtsmDQbmkFq9KDW2RxdYrqHSBPfnoYeDj7QSscT200KJjVZxupbsY17MrK7fVFdThe0UVT5tnySHKShWOPxUCVSq0fbVVd/isqCyT
 VnSdd/dRjAT6UD0Gvj4XgQ9cxKVFdRl4/Ge0mktE3RcpPVIQMOU7IFX7Z6pIid5plHIkf4ku9Ogu2le6gZnPcL+BEpChdYf1pnml6l0lNDVI2JU9174=

Hi Sebastian,

I hit the same problem on a Rongpin PRO-T507 (Allwinner T507), where the
RTL8211F also gets its 25 MHz clock from the SoC. The link drops within a
second. After a reset with the clock running it is stable at 1 Gbps.

I could not find a v3 of your patch, so I will send one, keeping you as
the author. It only resets the PHY if there is a clock, as Russell and
Florian asked, and only at probe.

Best regards
Giulio Benetti
