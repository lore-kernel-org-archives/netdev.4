Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634978;
	b=UU+GiJCIG8dCRQmtrHB+i2JI58UqZr7Tpm5RADG9NHgyeuZTIKzOFy0c5OMcD1xo3INL
	 v9yAQOvRmMcS6ACNbk1h6B9CU+AE4mjwvVZulHXns7/icCwzYBdsxhYAb3bODg64v78oy
	 nXuA5ohoKu7lX1XCNEs63oG2pONU8qpImHqS9Inhb2nTo16aaikinH4a/fyMCVJtXNkk7
	 aGnPv4CsfIvf7X0zczlPlVpymfWxWAP9rKfUVo+mqPUH0PpBLHc4uuv3WfoTfhTpn1mZe
	 wcKqr1zYsKlGA80z1G/fPqzOrfT88ELv0Mk/4xS0vee2uCnNrqeSorsNnNk8BG0bnuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634978;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j6CauBImyvGuq8Wqy5jviTSrIrHIbdCYXhb+/bFCYyA=;
	b=X67Qtm0SrWBtwO2IOriYubpAM2ZVYbUPEL9Yh/LsoX7C0sSEgMmo4kyLQ8cTI7/inO2V
	 NE40V/TzFe180pYZDC18glcRgZ9RDC9czQwZ5wNRpzwCT2H6ZGv81/6+IB+/k7csPtZ6Z
	 atwy6dNWLOnzdLa1O9B7NdjHuWuotrB40Uns7ClyPU+wRtyafCXUjwym2u/LjY/dMV4Pb
	 OHCo6ZVZNbITYJCwyo7DW8cKRq961v3Ex8V63/JqHx16n01HiCZiLy/NA/dJuC2/VhsK3
	 hh4IyOOXaApXPhDrWX3OY3OjsAbNMTTBw01/i1gweOxEcgs0pdEA7PVZKdgrdJVb3+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z25j+m+I;
	arc=none smtp.remote-ip=95.215.58.139
Received: from mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B550606A337
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B550606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z25j+m+I
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=H7MUhyXPDFKWGVIu42Pl/P4zVPF3Ahq0pvKpz896VCY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634975; v=1; x=1797239775;
 b=Z25j+m+IhepgqC6S390ms0IhC11XsiXUfKF/wPWv0JYIZmxcQY7O6d4DL++3XbaEV2jA+yrA
 1MtQKONB7r+Mgt8UsEgEC9qwzk77oBoWt4eujFCIuMZRfPNtdUWmHfhHWX7uZVOnW2fG8+7P14B
 pBJyiB291l1OVc3R1iC8enzQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id e59a86d3b90e6eb9;
	Mon, 07 Dec 2026 09:16:15 +0000
X-Mizu-Trace-ID: e59a86d3b90e6eb9
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 17:16:04 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Radu Pirea <radu-nicolae.pirea@oss.nxp.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] macsec: reject lower device type changes
Message-ID: <axZ5VFTqZAvHoFmB@fedora>
References: <179643369147.1996725.4430652842052899369@skku.edu>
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
In-Reply-To: <179643369147.1996725.4430652842052899369@skku.edu>

On Sat, Dec 05, 2026 at 10:51:17AM +0900, Kyuwon Cho wrote:
> MACsec devices require Ethernet lower devices for their entire lifetime,
> but a stacked lower device can change its type after a MACsec device is
> attached. If the lower device gains a longer address,
> macsec_set_mac_address() passes its six-byte old_addr buffer to
> dev_uc_del(), whose lookup uses the lower device addr_len and reads beyond
> the stack buffer.
> 
> Commit b06d072ccc4b ("macsec: restrict to ethernet devices") established
> the Ethernet-only invariant at device creation without preventing later
> lower-device type changes. Commit 25a00d0cd691 ("net: macsec: revert the
> MAC address if mdo_upd_secy fails") added the six-byte saved address that
> makes a violation of the invariant visible as a stack out-of-bounds read.
> 
> Reject NETDEV_PRE_TYPE_CHANGE while MACsec devices are attached, as macvlan
> and ipvlan do for their lower devices.
> 
> Fixes: b06d072ccc4b ("macsec: restrict to ethernet devices")
> Fixes: 25a00d0cd691 ("net: macsec: revert the MAC address if mdo_upd_secy fails")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Add b06d072ccc4b as the origin of the lifetime Ethernet-only invariant
>   and retain 25a00d0cd691 for the visible stack-buffer symptom. This
>   addresses the Sashiko AI review:
>   https://lore.kernel.org/all/179642018292.3146.12819606039816109021@kernel.org/
> 
> v1: https://lore.kernel.org/all/179633073717.3973710.645966213375260560@skku.edu/
> 
> This issue was found by an LLM-guided test generator.
> A reproducer is available on request.
> 
> Reproduced on mainline fe6ff8d5d675 (v7.4-rc5, with KASAN); the
> patch was tested against net (90ae4042bd9f).
> 
>  drivers/net/macsec.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
> index 240ba0ae07d1..5dd6f18cd186 100644
> --- a/drivers/net/macsec.c
> +++ b/drivers/net/macsec.c
> @@ -4508,6 +4508,8 @@ static int macsec_notify(struct notifier_block *this, unsigned long event,
>  	rxd = macsec_data_rtnl(real_dev);
>  
>  	switch (event) {
> +	case NETDEV_PRE_TYPE_CHANGE:
> +		return NOTIFY_BAD;
>  	case NETDEV_DOWN:
>  	case NETDEV_UP:
>  	case NETDEV_CHANGE:
> -- 
> 2.43.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
