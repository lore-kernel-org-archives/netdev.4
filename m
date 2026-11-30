Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007269;
	b=Z+M7ug4Uaorr4v3sN+PS8IVwMOQ9rfU3k3gjVvTt5voDl4mjR5yNTDsng8bLl94wmdQb
	 TjGhGb0FuxAvgpA0aTwgaMHLgLkWMpOHzh1mnji4MyVAUnb84WKU59yCBm71jsiiW/TIC
	 3/2VN8TujoE4mEO4VGmcwUrjJ0t31uGa7yR8L+XxqGK22/1144Gku82hhfIuoovcLQanl
	 XV57exu3fK8D7YpDpIgZp50+7I2xVLm7Khn1bjkB6H3yltlHDl98tUGm5gZNyFkHupN0F
	 v0x+hS+ljq2emeXU7oiZmJeI3arrk8bkitS+HPFZLyGCBD0eARnIgfQTikp4bNxmHdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007269;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6yuTvaoq2KXsXMyiY87JmxhfOogLd7FqgnHuSDicFIs=;
	b=uLiQGxCGECwcbqOQYsFkQqWFd8lNN2vNMNPHejsau0NCBD1vcICXvdKiwnt+ZZGqKPgP
	 w6Y0J37Xqj6AgA8TN8P6DwP/9UoGDYmGs834gr9oTNGvIgTaDOkR5K5B6kF8Q6kUS6gWb
	 m0MEhntbHc/eEQcOrO5PpmBddUEQLyZ7QxG7cpZNyBokoIQAHdjjxqJSgmPlZJjCqQfLH
	 wYHhwkNdsk3Jpm977SO2ytKgU4rkYnGBXUeTcaV3/qRZEuqXGGJKNG2IlUw7KfmmxlUmy
	 iDX8y0pPQBU8TXgN3MtIdRi5yZgx2v/KUGeKc7v9rWRaiUWZ/VnHZD9H42kr3Ewb7OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=s++iUbEV;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA43606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA43606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=s++iUbEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=6yuTvaoq2KXsXMyiY87JmxhfOogLd7FqgnHuSDicFIs=; b=s++iUbEVEZ0KnG2cOEriZdOKaK
	lItHjB60TeFTBHF3SPGhlCw5MoPcYWJrkUn7zs3h4XnQOhZX7wJtird4P5MLoeV7qNvs36HuY0hHp
	eRnV9tyNV7ZLnR7wZkeGTZSyB9HKyI5hQdF9QrBOd5/8hJanqIepkrNW47aWggfBwcR0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXrX3-002GUM-Nt; Mon, 30 Nov 2026 03:54:21 +0100
Date: Mon, 30 Nov 2026 03:54:21 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 08/14] net: phy: as21xxx: Handle IPC payload write
 errors
Message-ID: <9d904f29-c804-441f-a163-2d8e4c319a79@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-8-1bd2eae6ccbc@collabora.com>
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
In-Reply-To: <20261130-as21xxx-fixes-v1-8-1bd2eae6ccbc@collabora.com>

On Mon, Nov 30, 2026 at 02:55:15AM +0200, Cristian Ciocaltea wrote:
> aeon_ipc_send_msg() ignores the return value of phy_write_mmd() when
> filling the IPC data registers.  On an MDIO failure the command is still
> issued, and the firmware acts on stale or partial data left in the
> registers.
> 
> Check the result of each write and abort the transfer on error,
> propagating the error code to the caller.
> 
> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

MDIO transactions pretty much never fail, so this is
theoretical. net-next please.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
