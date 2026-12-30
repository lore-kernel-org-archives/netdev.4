Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594121;
	b=Nx5jltrsR1SfxTHb7dahyhKnOER26V3oeKwL36t+5TTk2aHDC5uthlorSJU7x09Or56E
	 91WDLvtoH2NGTfq8PZrYGNB/CE+95cHJoe5MItnvSncBEJTx3THRnLEqefklrQpFN0eZN
	 L3u+nKLix2VL1AnyE5+23/aMuT1P49s+CcA/tFjX+k6K1AkP71ewHxl9H1wiawzdvU7qS
	 I30jHZmmODKB+WZ6TnyOzGmA6EzbK+8GS34Eme0zsgGtsDXRmopkPLIYbda4UOM3srn3z
	 81agPofkYoWMsm0bvK2/ps3PNXjfvgFaiynDeMN5/zti8bqyqiHgH8dZfkS6sKFIP9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594121;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LN+ZCCGz/CGnxrT3bwi0/rVpep6WZV1duEYFhBNLrA8=;
	b=w27nBXbmaMXypssbORNAYYw4JTk+IPAGWhgGe6hrQqL36OV7KoFDGToYDBAZKnxDZGOD
	 iymSPPhgg/lcGx7y0vE4bdrU9xybjfrlOh85oVC2EYDMbF0I62OdNC0ChavKCF+ZekL71
	 mSw8qhBW07H2cJTluVgV6Sd0wWYLmShnsaBZKKJLxLu18jgXBtaAxJHmHWwiko2FdcUsj
	 O2NwjEwpDDJYREdNMzuXoUzmDc7AOA3cKRZQOP3+w2U12dFITZgfVOwufOpti4/71hTH1
	 9vhCfrHcYdYaINdOhqspOUWciLPf5r2Lo8fAgAeASXz6aFEkBMZ6kKSqE9psukVongA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCDt27i2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0D9606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCDt27i2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 805A81F000D9;
	Wed, 30 Dec 2026 01:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594120;
	bh=LN+ZCCGz/CGnxrT3bwi0/rVpep6WZV1duEYFhBNLrA8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eCDt27i2FJO61/+tHjvPwR0fFolH33oEpjHc1hblweaWQgKO3ulAJt8lVKTvya0iv
	 7ezx+RnFIRIR4pvLNGJDsk3s0K92v6mxT8oOJd+wb9j6XC3JqGwY41yu+e87J3UAS4
	 pw7VwYRjMgmpMt8kv+RCA1XQxB6LjRjz0+bDxzADzKFZ34XiliXBLemmjoSCjc4KvH
	 Aa7OquVZmzRKl9N3b+5fs4MuV9UjAeyn6orKBsHJDhWVC2leEHPdoXBD9mIhDrDp5g
	 XxPVtT2pWa1u0CJ0Ao1+fXHQH3iVpmxj8ZFulaW9NrJTH6penmlPshXzOl0oxXN6D7
	 arCoKw5oKFQBQ==
Date: Tue, 29 Dec 2026 17:28:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Abinash Ray <a-ray2@ti.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Roger Quadros <rogerq@kernel.org>,
 <netdev@vger.kernel.org>, <s-vadapalli@ti.com>, <srk@ti.com>,
 <danishanwar@ti.com>
Subject: Re: [PATCH net] net: ethernet: ti: am65-cpsw: fix double free in RX
 channel cleanup
Message-ID: <20261229172839.29df1e3b@kernel.org>
In-Reply-To: <20261221123929.2656673-1-a-ray2@ti.com>
References: <20261221123929.2656673-1-a-ray2@ti.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 18:09:28 +0530 Abinash Ray wrote:
> am65_cpsw_nuss_free_rx_chns() does not clear the desc_pool and rx_chn
> pointers after freeing them.
> 
> The RX channel is freed and set up again on suspend/resume and by
> "ethtool -L". If k3_udma_glue_request_rx_chn() fails during that setup,
> the error path calls am65_cpsw_nuss_free_rx_chns() again. As desc_pool
> still points to the old pool, the pool is freed twice.
> 
> Clear both pointers after freeing, so that calling the function again is
> safe.

First issue from Sashiko report (Medium) looks legit, please address
-- 
pw-bot: cr
