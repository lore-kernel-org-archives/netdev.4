Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243941;
	b=f0HVR9Cfc1XCKBAw5BaHAERucbPlxJyzqi3TNUkTlcxXr2mocepp6rT7K5TK/6/PpSZs
	 8syy1CtYu9/ABrcR07/nQO3/3kfnjUpYAHkd98ftFwXm4Bm0YwxPruQm751Fh6HHbwcOk
	 qTJ9w1sMQfm1Cm1NGjNj2G20qqOTa8AC+IaqZgIZCSajk+khZm7Jd6ycaj/41D6zh7Ib1
	 +QL4aByZbLAjmTVDZkizSX1E1WHSEO0W5/JAiwU6cT/bAJJy6w0UgioHVjBbfaZlXLj/r
	 c0eUiYprT3xyfOSTeZTjCkcXrBSf1klPlKwXdNVJAQxtK8zGIXugUU2+MsgGpXGikPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UG+6Kz36zst9nlSDRCP0Fbf6lLmQDKza9HiAtWkSXtE=;
	b=Oy4U6lsx3SRopK7BEePYBZUWY11K/gaJQqIpAay6rxjs0MjNWp9hjw53GxxHTD0eo0Uh
	 SV4c70oippuI5qKY4m76VY8K41TLTG8X4Kb7C2/7Cmwn2VMM6bhLn/xPFov5jQyANuIXR
	 Tw+kpGBPooJf5G7iHeHebtCMSnya7dZuUkFca+WCjQEftZm+tn0mXDLFR0QYPP99YVdQk
	 OOVAO/G87C5U2pMQFsxka6EShVBJZdmZ175JuSSt0rhgbmBspJ+9q2VPJQBbzkyvdFI2V
	 A4CmNaMSTrtRduLwZYnN7WmXEvFb/dIL9tTc8K3QCzuJMHX1bfAcTORFmWlRt9vUzyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aZNebqxT;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235E2606A32D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 235E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aZNebqxT
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso2387176f8f.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 02:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797243939; x=1797848739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UG+6Kz36zst9nlSDRCP0Fbf6lLmQDKza9HiAtWkSXtE=;
        b=aZNebqxTOIJ9nviB384dYefsVnv9FjkVakgg1phwOTqDaQfTcpswON0RDrF2eXG0UZ
         16VF/HKsuCujGGd88Q3/KfyTCKwcuNrRvZx9LBcCu+lJL5yx6h2f6QXCzdsrSRr8XuM5
         JeJD/eGNgdoc1uGYbGKqj61u8/0fX1y2fsQQK8/1kx+qbkTiWhKHxM6icof1FiTcl8Yt
         d5xgEr0mlKGSVWp0wNYkaCZAE51T8G6swf81w6qloeltkeq9u8YBWRAYPn2labP+nDvk
         PDqZXeIt8qieLfegOiCNY+K4nT+FFLBRzo1LCRrEaCRp+T/WPuDJVPrMy8r3p6AEu1Qr
         jI5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243939; x=1797848739;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG+6Kz36zst9nlSDRCP0Fbf6lLmQDKza9HiAtWkSXtE=;
        b=nSi+E6VrT1+q6cq5xw/0C/RVN/FST+ML+7ZF6Np/qFa6PV8sgAYU+skx667tzi+H9V
         eCdBPwok1GOakR7QAbE6y/tTbsepbIZmiSOIJMtj90NaDBdo65chrEDFKxmoFlHwIntL
         2IEJiD9c60VpdXBAjtMMw8Ce9jvBFAvHlfv4utBKh90J/h+j/v8/qzcLc4iuDGHhk5po
         VgzsqpH8i2XPuKxuOxihIjgQvr7XF+Pdmu5IYf2TnHe/EnwV3ZaCJo/++/9Im3SU9va1
         LbpqSpLvtYam6jLgeHFQxc+tzfezwVPNknOgRHsNixyfuq+laTMi4ActO+sQV8/KVWyB
         SsyQ==
X-Forwarded-Encrypted: i=1; AL+hErGH3z1b88G3trFlUcdBOmO1+h412xeYcVTrk54a5WeZqr0MBiPiNhvk3cXdsLgAfKqqXsD6SuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEohc5c2iX74x3ASO3u1V9O1xb/L/IxTT45a6HxVC9wFM/WUAsf
	hkh7er4xa+R8nzkDZEQOE8wiIU1gYN0TNV1lf+rvd8Og0At+dnezRJ0UNWiGFMxy7hY=
X-Gm-Gg: AZFdTZdZTkcl1XPEKYffXWs70wYTvj5IZoPbvDUSAjjuy6yO9BODLRvgLlrbUgSAYeu
	GR+p2p3lSxd8Assf6BfrFNyNC3Bp+PjbjnoGUCn4294c0fe8+FEA+o3rYyOFNViyu9Yak8kjDNM
	lh++07+lP6woNJwr00OGH56eRNZN7cAMP9ESyIjSi9DsxIW4UhYD/PDhq2eYn7Ou75sN85OFukA
	uE3RYzriapYYXHICwMTdH5NH7Ez8r9OwuDPgB2d2L+NcjibfMu7AWJcRB77ge/cuSzweytgCw4m
	WNTFa4FjxhHaFWbcvuAPVtJDBV6dhx8a0stlR80gq8GO3BpSOIdQU+SfIPeLZhbxK0cvoZfmkP2
	/6hdfYquleWdwFpt/XE6aNGXqi8xF5PSuVsTwXnCgj/Wv0urmPY9INp/nC08TghFlXB/eNv8aWF
	+Vw+6nxjfQFxJF3yh2zYg+h2iGTc0YfoaL4xpB238uaWPo7E5XxHM79nN41R6MNmMqVAJ8jHcV5
	Aa/hLINsnBJ8LLQp1xfjPGHAgNm0DL8CvUCfT8tYIl4T2g1H2ZVDGnl+4id475VkHE0iPRM7yKD
	q4KJK6+8WFn1OWJ2X3WPa0+iXk+GDXzQ6gkx/hcDJonjL2iP0J4464aCsdc=
X-Received: by 2002:a05:6000:288c:b0:491:da8f:7276 with SMTP id ffacd0b85a97d-4e5588f29d4mr8507094f8f.26.1797243938266;
        Mon, 14 Dec 2026 02:25:38 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm9261402f8f.16.2026.12.14.02.25.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:25:37 -0800 (PST)
Message-ID: <f3c31a1f-b250-47a3-94c4-370bbb49277c@blackwall.org>
Date: Mon, 14 Dec 2026 12:25:36 +0200
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 2/3] net: bridge: switchdev: replay the whole
 MDB of a port
Content-Language: en-US, bg
To: admin@wizle.tech, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?UTF-8?Q?Jens_Emil_Schulz_=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
References: <20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech>
 <20261211-mdb-pair-v2-2-fff1f724b311@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261211-mdb-pair-v2-2-fff1f724b311@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> The replay of the MDB of a port that starts or stops offloading the
> bridge does not run while multicast snooping is disabled, and the replay
> of the deletions stops at the first one that fails. Disabling snooping
> deletes the port groups that are not permanent, but leaves the permanent
> ones and the host joins in switchdev, and a host leave later reaches all
> ports of the bridge. So a port that joins with snooping disabled misses
> additions, and a port that leaves keeps entries that its driver was
> given.
> 
> Replay the MDB also with snooping disabled. There is nothing to roll
> back on a deletion, so go on past the ones that fail.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   net/bridge/br_switchdev.c | 6 ++----
>   1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 908f11c98a36..b9f653173a02 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -715,9 +715,6 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>   
>   	br = netdev_priv(br_dev);
>   
> -	if (!br_opt_get(br, BROPT_MULTICAST_ENABLED))
> -		return 0;
> -
>   	if (adding)
>   		action = SWITCHDEV_PORT_OBJ_ADD;
>   	else
> @@ -767,7 +764,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>   		err = br_switchdev_mdb_replay_one(nb, dev,
>   						  SWITCHDEV_OBJ_PORT_MDB(obj),
>   						  action, ctx, extack);
> -		if (err == -EOPNOTSUPP)
> +		/* A deletion has nothing to roll back, so go on with the others */
> +		if (err == -EOPNOTSUPP || !adding)
>   			err = 0;
>   		if (err)
>   			goto out_free_mdb;
> 

Continuing after a failed DEL makes sense. With an injected failure
on the first of two callbacks, base attempted one DEL and v2
attempted both, but please split the teardown fix from ADD replay
with snooping disabled. On lan966x a port joining an already bridged
LAG can reinstall entries that disabling snooping cleared from hardware.
That can restrict traffic that should flood.

Checked also mlxsw, and it keeps the MAC lookup entry out of hardware while snooping is
disabled but replay still allocates a multicast ID for a new key and updates the
replication table. A failure there can now reject a port joining a bridged LAG
where base skipped MDB replay. Normal mlxsw detach already flushes MDB state
during vlan/fid teardown.

