Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324630;
	b=JQd+vjgHYHnPac44ZaQ9FtoaYri/pahIjDM8znRkdKecTrs3Ufa3HCJaDMEWZRFp+mMe
	 cdyCz/uH6nnvndgClUXtqlYzNIuReEMVET2bvyi2F6Dk7S4l3UXhRYHvbB5kIlC+j8FyN
	 cn3ctOT5Ot4ioidv9LRCfuPaNkrmsoqzuxBR8AyYvs7fB2g+H4Dbg0opfFyGT4o6PI/oM
	 W+iYvvUh9DmyHCCBXT1+yfWfTUH0yXH0A0VtjbDTfJjJXgAuzwW/1Z3p031ZZHO6D2A0R
	 zF0afpGInaJBqSDkx6pA8nDf1NZ9BqA4Qsq4zyoeiVJfKHwA1k+CV6BMW3RftjDTb0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324630;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=A3gdV/pE6zUk0dARSD7j3FJQpSqM2OfjN4WidSz3AwU=;
	b=O8Sh0RLnehqEUyO5kqsqr024bv0ugck7BHBpUwBWgF0vnziPeFPBZtPUd13hGxyzM11C
	 g5PTX69xM6lBnOtwL/iex8+O5vCpmCl0iGforaba2SnY3bb/8PIx6CZ1IW3dJoBSDau9w
	 xZTSr5pmpYR/5A8ncyHmWhS1F+1L/M9bHSWjjvi8vSshw/7xFyf9wf/UT+QUqRdvXFjO+
	 XWYS5dl+ZlZfdqEywy6duDo92oHk7yb+N/HI0umP4dB6bVKINI6hClyrjYTLelAtvXaV+
	 3BBH+mLz9jXNJVod4Ne9xSGL0tiUQrpn7/yVKR6pGt2iaFA8kx4aQu8MQSuLXIG57/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=4PXNtQxn;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDEB606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=4PXNtQxn
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 15F42A003E;
	Tue, 15 Dec 2026 09:50:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797324628; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=A3gdV/pE6zUk0dARSD7j3FJQpSqM2OfjN4WidSz3AwU=;
	b=4PXNtQxnSCYGkgwztCGTaB/7V5tLPoT1Jf8hVt3SPLJXj4YK+SFgyfu6coUABVGSG7jEk9
	al5v7RuNsqah4SmDyrlcSmOwmOS3Zg3hYQhaHvQbsq6kS/SG/yotZ8H5vpj03dAkfbaj8h
	zuyuJm74zxcvfpftrZ/awGtVCL4O8Za4aM7U1kUmAi1+k/TQTuGjYkWoWU6HUvXw9/25uL
	Jyv8NHQElhXfmOpng5O/Gv6Mr9J5UuVhDKSWjehiZOTnN0jztKVJhxRlgTPLpiTzdgxkn+
	0QafIq7MLjl+L2527bDU3yTAX+8nMCQaD+wzTiEs9feyE+OhJg3a8jfvzzCAwA==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:50:26 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, Doug Berger <opendmb@gmail.com>, Broadcom
 internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Subject: Re: [PATCH net-next v5 1/2] net: bcmgenet: keep FCS forwarding when
 exiting Wake-on-LAN
In-Reply-To: <20261215001835.3649787-2-florian.fainelli@broadcom.com>
References: <20261215001835.3649787-1-florian.fainelli@broadcom.com>
 <20261215001835.3649787-2-florian.fainelli@broadcom.com>
Message-ID: <bcab24cb86f18fe8d2162f09e3aa80d3@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

HI Florian

On 15.12.2026 01:18, Florian Fainelli wrote:
> bcmgenet_wol_power_down_cfg() forces CMD_CRC_FWD on so that the
> UniMAC can match magic packets, and bcmgenet_wol_power_up_cfg()
> unconditionally turns it back off and clears priv->crc_fwd_en.
> 
> That is fine as long as the driver never forwards the FCS on its own,
> but a following change makes this depend on NETIF_F_RXFCS. On a
> successful WoL exit bcmgenet_resume() does not re-apply the features,
> so clearing the state here would silently drop the user's setting.
> 
> Derive priv->crc_fwd_en from dev->features when leaving WoL and only
> clear CMD_CRC_FWD when the FCS is not wanted. Since NETIF_F_RXFCS is
> not advertised yet, there is no functional change.
> 
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>

Unchanged since v1, the tag got lost in v4:

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

> [...]

Regards
Nicolai
