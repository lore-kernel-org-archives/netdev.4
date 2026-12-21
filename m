Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.239.133.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872935;
	b=w+FH2WGBmMxSH0qvS3xrr7NfWPELLiuVFtNF64O4fdDH/9vXXXNBdhJw/MO9jefTo7ha
	 gppKGLFpt2mHejeRtJ1lRkpMRGu2z4zVPB+nW5ZWxfJktHnZMLqdoATB8J2kNZiFR257f
	 yMz6AiXzgJ1ZHPsMl8L8aMgWsGN6j3/aUxjXrqlZ0yV3jIaO53Fp8DkIc/oeej26s7vnS
	 i7y6Ed5kKxIKkY8tR2tqULX1J6W7Lg89W1b8FaxogzdA99QIFGNMB8lYn+FRHS5X/w4to
	 nrf0xnNSOKFWA4rm7lAebcNackKOuqWui/g/H7zQA70oWNfLrXqLjNJVUIx9Pfi/JqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872935;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authenticated-Id;
	bh=vU4eiB4Zd3YKHHVGXeUFKY92ye8w3f17+crTXETzO/g=;
	b=Sgg+9Ts6yQJ6STV1lBRFJz8KA6CdrrHKCidxYwMNj7vooMcg5K0XQL9+QZmx4fwlsTGV
	 DZRd3d0oJbWufJhipfq5eRF6IoyohtuuReEVHX7xxakJP54OM3Fd82cK4A/MO37rLx00J
	 vhHJbhPA8vZjSP7TtN6r1euzn+KTdmyFp8aC+JizztElfdgxefkfUptayKe1WFYraZBmt
	 G4RtoKLc7WgVtQ8H0TUV2zrHofvpfL7rMG34ZR6OFpmWmNMWezXSv4A+T7Q5LN7+4uSrU
	 ma9AzzK91VIiO40FMfSaSL8+YGOExOHgOb1lAURJS8ZSetsfL71C3TItlrzf/GrmJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kubik.pl;
	spf=pass smtp.mailfrom=kubik.pl;
	arc=none smtp.remote-ip=213.239.133.35
Received: from mail-e702.seohost-mail.eu (mail-e702.seohost-mail.eu [213.239.133.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D185A606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D185A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kubik.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kubik.pl
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=[192.168.8.166])
	by h84.seohost.pl with esmtpa (Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xfgsV-0000000DfPX-3syD;
	Mon, 21 Dec 2026 18:08:51 +0100
Message-ID: <262fb633-b7e4-474c-b2d8-b17c9dde088e@kubik.pl>
Date: Mon, 21 Dec 2026 18:08:10 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Piotr Kubik <piotr@kubik.pl>
Subject: Re: [PATCH net-next] net: pse-pd: report searching for a PI that
 waits for a PD
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, o.rempel@pengutronix.de,
 kory.maincent@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel@makrotopia.org
References: <20261218161229.3766387-1-piotr@kubik.pl>
 <179782646332.3147.12397418360917550152@kernel.org>
Content-Language: en-US
In-Reply-To: <179782646332.3147.12397418360917550152@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: piotr@kubik.pl

> [Severity: Medium]
> Can this report "searching" for a tps23881 port that the chip has shut
> down after a fault?

Yes. After a thermal shutdown, an admin enabled tps23881 port reports
"searching" with this patch and "disabled" without it. Neither is the
otherFault that IEEE 802.3 asks for, and the core cannot tell that the
chip turned the port off: only the driver knows. The patch rewrites only
DISABLED, so a driver that returns OTHERFAULT for such a port keeps it.
I think the fix for this case belongs in tps23881, and I do not plan to
change the core check for it. The v2 notes describe the case.

> [Severity: Low]
> Should the patch carry a Fixes: tag, or say whether it targets net or
> net-next?

It targets net-next and is not meant for stable. The only in-tree driver
whose report changes is tps23881, which I could not test, and the case I
tested needs the si3474 interrupt series, which is not merged. So I do not
add a Fixes: tag.

> [Severity: Low]
> In this tree, is tps23881 the only driver whose reported status changes
> with this patch?

Yes. v2 names tps23881 in the notes and says that it was not tested. I
do not have tps23881 hardware.

> [Severity: Low]
> This isn't a bug, but the comment covers less than the condition below
> it.

v2 drops the comment, as Kory asked.

pw-bot: cr
