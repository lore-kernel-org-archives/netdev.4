Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822637;
	b=AJFC9BLGBUImOSqcDHC+KqF+MsY9zzLhsKJMA+xOJ9QbSE9sTkRXQ8Br0caq3Cm2dAYx
	 MNRWANpFdu7M8CJxTeXh/DUwaGeYF+G4a6GUqV5QjVvZc2OzZw3dqueuMxZt8oLnVry9O
	 FgUEtTYCP1tpzHTBx4jmCtIe6kVB0fYn+NvJY+Dlzlf03p2Zszs4J0vfkEYSUZrjGyOqX
	 NbzpfQH3aX5uFnGcImKJks5dDdV3dym/l4kFXtfwBe9/ZZVGD1Kg/v38sGOFW4TncFu+J
	 umW2Ho1eNroTmTPOav7gi9g4XI3n8lRZmzacxntiqoFKmP2+b7BAb6NoFAHTX5Zehfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822637;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MzQznW0Bk+A1FSkKMAqk4Dsk+haFplAmwJw4fuO7lfo=;
	b=xwahkswE5o4yrP697Baso35CGqTGw770RN3j33xwA+UKBJPfnXBZxCR8HjxC6Z1WWOXq
	 miyDi2QSML5SzF+EFiYI3gNvXtUWzImtIhJzzlJp4Qs4NWwg60ZxGnoAW71FxFKVQzdzD
	 x4ov0fIesNKxNfMyhjoLDwh4t6G54NgeYGjxmaMxVSw69Jgs1wke61PnMvUoGaP17cRmX
	 gLppaKTGlVwkxZCRQc6g6KePL157aA7zx1wVCXurqp9nTzS39ny3mcVJFzOgBcKmuA2PZ
	 5wmpFW1oQmDSjEV2guVCWg4Qqnft9Q11zigc2rzET+eWI0OGqfOTDnS+d2EsK/lXDXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="ld/OOUZC";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F46F606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 16:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F46F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ld/OOUZC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=MzQznW0Bk+A1FSkKMAqk4Dsk+haFplAmwJw4fuO7lfo=; b=ld/OOUZCMaYo1EUGVeDhqksVLT
	2shpTMGqjWUIK3YBOdos/7kcxYMQd7wMC+zevCKUZ0MY85GKz8mX8qLJkc0zhwMKXabT9Wfzd9MEy
	+UE0wxEB6DXf8nSPrCaiI3SAhYsarGnIgcAUyXMO4822D45coe6qJ2YkiPpqwHN/g0Wc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjfwG-007rBs-PV; Fri, 01 Jan 2027 17:57:12 +0100
Date: Fri, 1 Jan 2027 17:57:12 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Victor Irzak <victor.irzak@zomp.com>
Cc: netdev@vger.kernel.org, linux@armlinux.org.uk, hkallweit1@gmail.com,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [RFC PATCH net-next 0/2] net: phylink: 1000base-X fallback for
 SFP modules
Message-ID: <de549145-c306-420a-9eb1-451ea64c9ebb@lunn.ch>
References: <20270101144259.2064618-1-victor.irzak@zomp.com>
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
In-Reply-To: <20270101144259.2064618-1-victor.irzak@zomp.com>

On Fri, Jan 01, 2027 at 09:42:57AM -0500, Victor Irzak wrote:
> An FS GPON-ONU-34-20BI GPON stick (Lantiq FALC ON) at 2500base-X stops
> linking after the host is warm rebooted while the stick stays powered.
> A single 1000base-X link with in-band negotiation gets it linking at
> 2500base-X again. The host vendor firmware (TP-Link Archer GE800,
> IPQ9574) does not show the problem, probably because it cycles the
> serdes through its interface modes while the link is down.
> 
> Patch 1 factors out the interface change from ksettings_set, patch 2
> uses it to pass such modules through 1000base-X when 2500base-X has no
> link.
> 
> RFC because net-next is closed, and to ask whether this belongs in
> phylink for any optical module that supports both interfaces, as here,
> or only for modules marked by an SFP quirk.

The module is clearly broken, so it should be a quirk.

I assume it is also possible to do it from user space. You can use
ethtool to call ksetting set to remove 2500BaseX, and then add it back
again? I need to look at the code to see how ugly it is.

	Andrew
