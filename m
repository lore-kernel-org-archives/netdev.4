Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122654;
	b=J44TkdafXcQ7aOt+SpeXIv2+AoUCrO8a68EzNaJbJccCdy3tufXyRjJCovsiBj8EqYf1
	 tYu6fF8Y688GdmuDhTOwGAR+lKAxO9Vfg+3ekV48NOYzEi4Gm9a9fUvjyYK9+7HUdt6mI
	 085ZOhWqKQFMOPGtc322iiP55p5wtuRV7RIAr7WAcUmOBxR4UEyXES+nLTplYkbSo7k8X
	 3wmcJbUXYtaklHUhXnESH7YN+umWr04xwmsRkIDt090SX/ArK2leKS2FOzppKi+o8rpEE
	 yN+6Cvr4nN6HfUyiiQs7JtdyRvojeqjG4exZQUNR4bujR/x1CWsHQqdYEnpFYg1aZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122654;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=8Gj1VYfRxKaXGbXNCYHTUSdCUrP8Oms0eOxNGW4x2Yk=;
	b=eEeZGbq7X8a9u2hIM7oUyN6bAeWIfj5z9dy98yXCGOlVvDzKbRRBoP7az5nZLXqHMgcL
	 yxGM3rpSRRTo4phCceyvVnp7HJRLgnW5GsAamn4OhxlopZMOWZ+Pr4BJRI8MAWrhxTsVb
	 9F7q+40dC8Z4mTDpHzI8YfkY9LcPZHNjpUw/G4mNly4P+A01LPthWr+WTQOjqLUbXpZfu
	 gVUrwGfqq8ay0ZHfp+FO6bimkSVuXXbgogzykMj3YS/WHdtHmbS+0PVBY6w6b/Oz4XBmQ
	 1gE1b9Ic8zKc/howi1O9XU+lNZpt2OMEcAQeIgvXVXmqfnX7zsgvj2jaUK2sfPHTMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=JzoAWQmx;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A007606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A007606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=JzoAWQmx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=8Gj1VYfRxKaXGbXNCYHTUSdCUrP8Oms0eOxNGW4x2Yk=; b=JzoAWQmxM54uuJpHpsdSi87suz
	5VBYDBECAEPvTq1P72fsM3bbC/q616LasGoMOZ7pzoXaKNECxKWuHv21uPJdnbp/+uvP41sWPacPr
	On07XhOw+kweoUQkVw6hD8kl8ZBnGwm/wFpBfXI9IbWdz59hXfCR2J8l65RsgEZyi/Iw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgjqC-006v2e-0r; Thu, 24 Dec 2026 15:30:48 +0100
Date: Thu, 24 Dec 2026 15:30:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Roi Levi <roeilev321_@outlook.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] ethernet: enc28j60: don't read/write ethernet FCS as
 skb data
Message-ID: <7a14943a-5781-41e5-b57d-73d3331d0f6d@lunn.ch>
References: <LV4PPF63A47B47AB88F09B6F905CE82DFC1DD26A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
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
Content-Disposition: inline
In-Reply-To: <LV4PPF63A47B47AB88F09B6F905CE82DFC1DD26A@LV4PPF63A47B47A.namprd05.prod.outlook.com>

On Thu, Dec 24, 2026 at 03:38:13PM +0200, Roi Levi wrote:
> enc28j60_hw_rx() prepares a packet for netif_rx(). To determine the length
> of the packet it reads the Receive Status Vector of the packet received by
> the hardware. After the packet length is read and saved in len, the path
> calls netdev_alloc_skb() to allocate len(gth) size of packet.
> 
> However, according to the data sheet, the length field inside the rsv
> includes the CRC/FCS fields of the packet. It doesn't need to be included
> as part of the packet length forwarded to the network stack.
> 
> enc28j60_mem_read() is called with skb_put(skb, len) which reads len size
> and puts the CRC as part of the data of the packet.
> 
> Note that I've put the subtraction of the len variable only after the
> various validations of the packet, as MAX_FRAMELEN is set to MAMXFLL which
> does include the CRC/FCS in its calculation.

Does the FCS cause any problems? Tools like tcpdump can look at it, if
its exists, validate it etc.

    Andrew
