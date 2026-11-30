Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007335;
	b=qlYFv2KDOo/EmiD5okACLoWNl4zzXwSbcvNklvPyV6owdGPpvuaWpfSPELWiWSE37u0o
	 NaFs1Nf9EWM9ReKV78CKXXB4ZPGMIY0ig7UDT6MVBoOthBTQpnQ8Amg9Uv44HYfcQagt8
	 zp1Smk4Nyx9fXxommorEsMPWWwT91cxGgR+8BAuJypQ+QBtNYMayrzqUYhnhPuLD6s3tB
	 By0TT14mi7Vqc/82cOKo3wNDxhKTjXvLRYBp1Zi+2E6mc2NHP0N8gUMSehBrhvJO4YLak
	 roBEtIkbCua34ObqpriVQb6hWdT7ti8fo2p/VW5jaemuS4XWJo/4QoNIDFTMvWygRBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007335;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=FtL58swYMqii8EMPy2iB8O6rgXrIudtRrMzrORB3eug=;
	b=14GvwTS9F6plpKzEYFKcO0tWvDLRn/qtHPtq2jorQi2YRCu28JUtufvQKdcPF9uU8LQu
	 VgyTm4zebPLN/DzOb1Vn+mfEfEY4C6XpaCdBbrVvYx8aK16o0zaYS6zmxZmsXBxwuCRg7
	 aDxI8mID8J3rsWS4Y6I9AEGg4JSVUhI952Vs2gssjKPtO0eAl4MvQz8g39Rhu08c8vlbY
	 L7onBDIKERvhqwn4dhgj3kLis5Jmw6DyUTPoww211ul464SuM2AZ8zoLbX5dOqV8P02/1
	 iW/GuYRXY3luqR3H+HUCuj6xif7g4NqZbfnE2R6UhRe6eNeyWi+J5dDUiQdW1fmRNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=u8QcFExF;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64907606A685
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64907606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=u8QcFExF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=FtL58swYMqii8EMPy2iB8O6rgXrIudtRrMzrORB3eug=; b=u8QcFExFnS7CHmWVpeQSvKELyc
	27xuyhrReSz8kxy6ujFS2IxDa9OVYdTq1LEOwgdcb4dttRKkfFKQFEB4lTQjc+0/gKFZ5FG1ljuUe
	0qDTrHgPe02hTgNJixkyeCCK3qbo1XW2mREO/U83iazqeWWpBBHRnY7iaxlJNyaYFynM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXrY4-002GVu-9a; Mon, 30 Nov 2026 03:55:24 +0100
Date: Mon, 30 Nov 2026 03:55:24 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net 09/14] net: phy: as21xxx: Reject odd IPC payload
 lengths
Message-ID: <af5350f6-c872-4fb6-8bbd-fee62061425b@lunn.ch>
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-9-1bd2eae6ccbc@collabora.com>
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
In-Reply-To: <20261130-as21xxx-fixes-v1-9-1bd2eae6ccbc@collabora.com>

On Mon, Nov 30, 2026 at 02:55:16AM +0200, Cristian Ciocaltea wrote:
> The IPC payload is transferred through 16-bit data registers, but
> aeon_ipc_send_msg() advertises data_len bytes to the firmware while
> writing only data_len / 2 registers.  For an odd length the last byte is
> silently dropped, and the firmware reads whatever was left in the next
> register.
> 
> Reject payload lengths that are not a multiple of the register width.

Are there currently can callers which get this wrong?

Seems like net-next.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
