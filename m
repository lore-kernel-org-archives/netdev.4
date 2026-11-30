Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044173;
	b=HMi6B+d6qtPGPzRQKi+sR6GT6S5ZScR6DGbHr11XOTh0oAvzDq/weGK4mVPAWgk/nFhO
	 l5K0fcgXdKD+kgjLjIElOXkbe7jGxh0NYgpFItfcOD5tmsj8WQGr2qYpcSwh/AEhmIjcH
	 Wu2bohl1qSO9ndpL21tE79JOOXApajADfrJ9BTVk+OctNPdvdJtfUOH2LQ5hLAo30sC+R
	 1MfmgRneGHZ07QY/adv9i5VOica3Fe8wYriTsXGQ+9NmdyNAfaZ9SOAfmftp6i8zfsQMm
	 HgwTTSeTrvLRUbw4QxDiA1xqj7H8rh64Gkpvb9OZ4bwAp0rFkvjXIRfziG75oDPZFyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044173;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=F4DsciCnOSUbD2qr65LJgoHDJA/8yaXv0LqlREIqcek=;
	b=KIttA6kWGY9366nqCu+hvBdp0KBGzSkqHu1zKwFNFWGmKzZbwT+92BP80WZzX+8wrCIq
	 fNxdYCeTIQFGY42uppNDdyD4Q1eA9WvuOKzmPJujMa8BnSq0WxJhIZk7Au4gzrhUQnIFN
	 G8+pmA/YSyCrbCfprNVA8XuJxwJB8K0o8xKEglZV7sAANsy948T/P6va1p3Zx92tvog7o
	 SFEQEBpQgWKtxBbOt69n4scpqS1nJcYHni2eO5jgNVGWeV/j7x9WHdAbLhRqMZYgNfy2J
	 s6/rcn78nQTRGyo9/N2kVgjRU9sa8pyOySEYTdxLsgE5xN+nHeOOxQJuUSUtXWVd00g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=EhRwdRKQ;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DEC606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 13:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=EhRwdRKQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=F4DsciCnOSUbD2qr65LJgoHDJA/8yaXv0LqlREIqcek=; b=EhRwdRKQRWPyj9YzM7xCBqCYCP
	a38B/lh81U4WPlIiYxWbHIaRlI+lP9xYV19lw6NSLs3eo9VLUsKe2lnnrqje3xmzvOz8uxIHn6EP+
	OdshvTHgB+cU1zaNVARe4/pWVoYd+bIYgMcUiYezyY0P68lIQ6jz2gP9lpYWER1dmwIw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xY18B-002MtD-U7; Mon, 30 Nov 2026 14:09:19 +0100
Date: Mon, 30 Nov 2026 14:09:19 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Frank.sae" <frank.sae@motor-comm.com>
Cc: hkallweit1@gmail.com, linux@armlinux.org.uk, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, davem@davemloft.net,
	netdev@vger.kernel.org, lingyu.zou@motor-comm.com,
	xiaoyong.li@motor-comm.com, jie.han@motor-comm.com
Subject: Re: [PATCH net-next v6 1/1] net: phy: motorcomm: add YT8831 2.5G PHY
 basic support
Message-ID: <1ac2e59b-de4c-4c32-8e81-53d552945e02@lunn.ch>
References: <7a511164-b5f4-4aa4-83b6-075d83098ac3@lunn.ch>
 <20261130083253.3367566-1-frank.sae@motor-comm.com>
 <20261130083253.3367566-2-frank.sae@motor-comm.com>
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
In-Reply-To: <20261130083253.3367566-2-frank.sae@motor-comm.com>

On Mon, Nov 30, 2026 at 08:32:53AM +0000, Frank.sae wrote:
> Add a driver for the Motorcomm YT8831 2.5G Ethernet PHY. Verified the
> driver on BPI-R3 with MediaTek SoC.
> 
> YT8831 2.5G Ethernet PHY works in AUTO_BX2500_SGMII or FORCE_BX2500
> mode, supports 2.5G/1000M/100M/10M speeds.
> 
> Signed-off-by: Frank.sae <frank.sae@motor-comm.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
