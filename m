Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817559;
	b=JPy/T9t9aWkI1nXiq26v7QmlnZXq2Dgh4Rf8QJMLwaK9T996xxiPcNuENrailJn9EkqI
	 qqLZ6FSiom84BeFwJ8dr4vHBQYM4vEECfJ4iywQyF8Y7kcr+rFSkPqdb/hfmVl/DkmNxE
	 uEO+Q3W9Fl7mDQRClgjqJwPNOQwQgheJuSsY6Zl1fRmlKJiN5Cuu7FV19Y+l/xG4kiD5e
	 ZQxJFTcWnY5ZR/ug+tjT4IMh/FZ3Z4G3G325iDF3QBzv6Djk6AXRbOH5cUs/NtSg1yyUi
	 ON5XvCb9TNHs8Vd0UNUf6stKWWxWAwdEyzESBYTyddZKXi1L1q9oB1idSK8xIaIUBXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817559;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:X-OQ-MSGID:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=hW/uilF2xNvCjHXotDmjhG0GozEreiyBdwTvSbGmeYo=;
	b=p2g3bUo1gHrwLfylW2DWU2mcHKcCLdfa+h4/N0SBTmCzPWc3geu4/OI9lPXMxPIPQC7w
	 1sgyVevPFMEL5eZv3yGb7ZDOJ/5gdP7I+SiC62alOHreOsQmD1kBv3J4J4L9RjX4yJHoH
	 GtThJnIc50n4YbEqmD6TqRi48rAg0lnMn5SDe9bNZOb9J8cAOBkiko9EykDP7pjHjtFyB
	 Eh9iz2f2lqPijMFtHHsMnw1MGtzh5vJ4skiCZ5uRLNBaq46Jq/BfveQ8vHKuDTneDgaeh
	 R+HD8Alt5G2/OmScOnAFmWtuJ5b7+0EaTN8tk1NIDh0e35p3cRic1toAjbxcZJqR3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2387A606A683;
	Fri,  1 Jan 2027 15:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2387A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798817546;
	bh=hW/uilF2xNvCjHXotDmjhG0GozEreiyBdwTvSbGmeYo=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To;
	b=i99L2FaxyRAOPdd2WhA0GmbwwAgB9XfnxXoZ5WoIGhIHnoxdGI/m+YJc9d9hfkVQ4
	 mUXgeXBxdoBdsZXj6XARhLLKjMIOFpnpDFtlqq7tyrSa2xG9r7xLFLNHYsnR6ig+26
	 7ki9/sl2q/eBOR5z9hHU1Rj9sG5OHT4npaf1eXpM=
Received: from localhost ([2409:8a55:4e3c:b270:2c74:16b3:be90:1bd])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 816A64EF; Fri, 01 Jan 2027 23:32:22 +0800
X-QQ-mid: xmsmtpt1798817542tiflccc2q
Message-ID: <tencent_20A5085B924DFD05A76C571E20EFE1051F08@qq.com>
X-QQ-XMAILINFO: MJf32pulH481bUYxgWHCJL+JTTiAcvGK56AHZMYe/PIYC/alRqkX8hgJ5wFUUR
	 jZvmfdJ/jAJkzWIiqubMd6soK0pMSgoPIIrIoqZS2hoHuX6NYk0mUPbpR0wLGYPYZAc7uNcTILct
	 vLnHmcdSQw6yYoZP+crUT3Q6mkKSDKoQkLr2CkFJZJpfDo4NEDEw2gVL/l4QTtyd5SppVBQfYdcP
	 OskOZN6Ug2c107BzNddNPjK8W3h1IOYGaYN+xI3nQIwAsyMvt0fwMElV4WSaRW8CGc+Fha0eLbDX
	 5+3so4gJpqo7/cYyJqIiDejhTNBbr5637ajrpNqZMwSW0ypsTl8WHV7OdychCDHflw5+KzJQJRpa
	 2wWYEC3qhPJGI5Utr0HQ5LecUjd3IljzjJTtOf7YmqIxY1rbSTOdGaMj1qDpZcA3Tx4AqxqL6zje
	 xoWXZNJ8ATs0bLliY24NjXmOC4FInpQEOhm5RI6O5WeXw7TXPwqjAFJrFiJjuoovi8GQ8bjlbBU9
	 q8FDFB/z2jBu4Ybtnc/xQhCAd1uA/MhV644CYbk8wgj+EoNaSrdbMvxVWREl4ymHhSFA7YV2d2yj
	 IUHwE4RhyHG/QV8R1GkKRysb23KZkUZg8Ur3pClBBEDkU226cgVqb4O8UUsK2Yvm+ve3oAg8t6Ew
	 cQRsgmGjlRfU+uwY/GF751mwvEOuI5/psxWDuyn+X6etL2KX3E1Aahj/Qbs1cfAdjI49fxZ/oJjP
	 jL+ZDaKbt/1waAhpINMyXBnxMDQGPz+rBe1CaQzv247Zp4Dg5jXEuacQruDkEUr1/VvNt9liukfQ
	 EIHWuL/kK8AzpWBUmH49XXBcBRDnovVRTkr4ykRsaqYlcF56s/0KpcGf3/bFtPHoLL5IvuLIrAVG
	 KSr8D8o+L2+F2kE3bwKU+QT8BnFosNkG0BSZSUeMpbsCZRVBknKjiXZ14PjLhXk9ziOItB8kWogl
	 M3Ai0Sc5KGupuHUI1eik50tzVYMzQbQhjjp0b8PSv92ocGnuckTRQIQi7P2L3K99Lk7SWsCnpum9
	 kiSe0gbTUxzIoxLrLPAsib0npcZ56uPYV9nVbICt91WCEZ8PGWKKDsOXRlRRkat87195Vqc/sXIi
	 8XRnBJyn73vLVSQpjcNFVAPEOaW2vibZeEjfnQ
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 01 Jan 2027 23:32:22 +0800
X-OQ-MSGID: <DNZVLN2BLKEG.2I85DJF13LIPK@foxmail.com>
To: "Jakub Kicinski" <kuba@kernel.org>, "conleylee" <conleylee@foxmail.com>
Cc: "andrew+netdev" <andrew+netdev@lunn.ch>, "davem" <davem@davemloft.net>,
 "edumazet" <edumazet@kernel.org>, "pabeni" <pabeni@redhat.com>, "wens"
 <wens@kernel.org>, "jernej.skrabec" <jernej.skrabec@gmail.com>, "samuel"
 <samuel@sholland.org>, "robh" <robh@kernel.org>, "krzk+dt"
 <krzk+dt@kernel.org>, "conor+dt" <conor+dt@kernel.org>, "netdev"
 <netdev@vger.kernel.org>, "linux-arm-kernel"
 <linux-arm-kernel@lists.infradead.org>, "linux-sunxi"
 <linux-sunxi@lists.linux.dev>, "devicetree" <devicetree@vger.kernel.org>,
 "clabbe.montjoie" <clabbe.montjoie@gmail.com>
Subject: Re: [PATCH] net: sun4i-emac: add TX DMA support
From: "Conley Lee" <conleylee@foxmail.com>
X-Mailer: aerc 0.22.1
References: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
 <20261231110023.06772667@kernel.org>
In-Reply-To: <20261231110023.06772667@kernel.org>

On Fri Jan 1, 2027 at 3:00 AM CST, Jakub Kicinski wrote:
> On Tue, 29 Dec 2026 18:32:07 +0800 Conley Lee wrote:
>> Add TX DMA support to the Allwinner sun4i EMAC driver and enable the
>> RX/TX dedicated DMA channels in the sun4i-a10 device tree.
>
> net-next is closed. And this submission needs to be chopped up into=20
> multiple patches. Please do that and try again in ~a week.

Thanks Jakub. I'll split it up and resend as v2 once net-next reopens.
While reworking it I also found several bugs in the existing RX DMA=20
path, which I'll send to net first as a separate series.

