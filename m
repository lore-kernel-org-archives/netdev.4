Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969257;
	b=hgCG4+xpPTbiMhHNNm3+TA0nKlywrB8rAV8M4HUumknZgNkOfBKD1aATHMeID8ZqBWpm
	 BZiYBrG8BGD+OJvqLy+IleDmZjBXFrHTgV1jeHRJ1QY+TJbOVkOLR22dif3Y4LkIDx7l7
	 ZTWDqd+PyQApjdgquiLY9GurLwz8nMRyvwKwbug45FbmRSzo7Sa6cM7ylv5tzUOWO0ehe
	 tz3ldBzJ3d/4SdqhorNnLhIe2gfm8/ry/CWytxKLNRKiilKjNmbiD8O5kQH2NXUBpfYda
	 oTNtzWQHc6Udbblc4E56/Y278a3TlS2N0Yfimq7RAiA9I8+qoY5XxZrcSQm233uRcWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969257;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=BaCm1KTkxTCTXxx/QHaoyzZ29BGGWIhjENBoQ/JOtcM=;
	b=KaWe/Z7QSWEM0MUzC2oQ3c+q7OH37SfJ2QBxUC4eCU0tfyXZT4bflyN17u2x0eeya3x1
	 ZBugJL386AySEHyjEJEqbUEj4iAGOWvfOWeSYLVx/FRKFhLHLL6b5DudQs054Bv7lDd13
	 zecnubDPx/6nAMlapCSP5TjykR9i52aLg89SzMJxc0fXv5jjMcMK3D0o3GenRhHpke6Tr
	 tk4gS3rJedWb3WXAbW6MgOIHZ/0FqOaO7iRqAr0G3v/jkvE1GYe8eS3zQORcEcoofgEwx
	 eN7Q+0SqmW5BZ+VrLlSMikKzwmup7tIjJSj+MISUzKj0Yvzi7Moa8qQpfJ9xTljSgyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Jiupd4Gq;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A130D606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A130D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Jiupd4Gq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=BaCm1KTkxTCTXxx/QHaoyzZ29BGGWIhjENBoQ/JOtcM=; b=Jiupd4GqgVC++Ck8jfqxctTmHu
	NKdnLR2QnGeuOgBdOiNCdaQ9MSrsWRELiYo2IOPYGtcyUqM52dnWNDVw01R4Yo45jaODNXxWJOY/A
	fOCH1doa1FvFYm3nFDQdh5mwDhNO5hU6hdGUUnpR74bgIoILBmPwosjP9ZuOriZJJiOM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXhdt-002AV4-Td; Sun, 29 Nov 2026 17:20:45 +0100
Date: Sun, 29 Nov 2026 17:20:45 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Christian Marangi <ansuelsmth@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net-next] net: phylink: fix function name in
 phylink_replay_link_end() kernel-doc
Message-ID: <d4567fdc-1cb3-4236-b1ee-aea12a9782f6@lunn.ch>
References: <20261129160052.3424069-1-julius@bairaktaris.de>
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
In-Reply-To: <20261129160052.3424069-1-julius@bairaktaris.de>

On Sun, Nov 29, 2026 at 05:00:52PM +0100, Julius Bairaktaris wrote:
> The kernel-doc of phylink_replay_link_end() says that it must be called
> within the same rtnl_lock() critical section as a previous
> phylink_replay_link_start(). No such function exists. The helper that
> starts the replay is phylink_replay_link_begin(), and
> phylink_replay_link_end() warns when it is called without a prior
> phylink_replay_link_begin().
> 
> The wrong name came with commit 96969b132bf1 ("net: phylink: introduce
> helpers for replaying link callbacks").
> 
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
