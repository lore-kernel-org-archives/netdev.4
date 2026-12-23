Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049242;
	b=ehGCBSHWjPhbiHHDW7ek1ENmFvd7yNwRmcp2WLX/mnllKaDOQACNkOpzKiVer/weuCYA
	 DyUFlqdaL+dtahoZAPQZ5XP2AodWJE1DFhRsksV96T0hykPrgC0/O3EsSxzIE3BqNZ5yL
	 HC6GT9cPOTcWxJMM3+cmIqybIJmOIq/en8/vIEkmE3l7iv+GZiXlS7TTawfwwInkdjQV7
	 /VAmlZ5J+cmMf5nYfrLpyyH82M4KWGWWF5zC4Lf+Q+O5xfAq46vOA45VyXSHcSE8n/9fa
	 qbQACHMjn9Q3chjSFx9SaaxGu0DAdbIdGzysLpLTgwEnpoA5yVeH+0eERog3JzTmm7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MQqvRXZ53mFpHopbJt73j2uDdTeLzT9L4lbWvkp2p2E=;
	b=A0NkYzldpqDdzMsUIde5ZoaibiSaoalr8LzieXwKdExlWuFFZW1fl375mwaY3DotUteS
	 BcTSMBdgsE+Tf9WuENQYTtVFABTcaKLqCKzPoBmrRhlR5N/bmy4uI1l+w702SAsE+hW0e
	 CHphUmacPiadUiTBEIetdrZm3AzaMG1Taly419vmtTtS8IgFFXLI+dEJbd93ovrSAZRKv
	 HpzF+fjlTkFWTfq5o7eQqlqgkRQjQr6aiI69SF1diBesmgCYWaFXTWwRwintlVushXzf8
	 fR28Uk14mENU0QouDg/gT/8m4G4ymTPR6fO11hFqrJl28rul06R88fAMQupK0XJ32ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oH66NFuL;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6FA606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 18:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oH66NFuL
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f47a869962so9754065ad.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 10:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1798049241; x=1798654041; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQqvRXZ53mFpHopbJt73j2uDdTeLzT9L4lbWvkp2p2E=;
        b=oH66NFuLUt6i+TrkSks/8ThjQR1dVRQf6uyrgbX8cL0VNAqTNRhSmOBDizt6zHz0pG
         ZiYEKK7cXelcYXE26Xtu3RNlXeXSYnv6E7HHFdR57GN49lfr4Fjb+pYoC5xHgE5zoxbn
         M5PphOYUnjJmrX8wQQP0kz2/GLcWx+9ZreGTB5EGQeOZQIH+K1hP0WB+wYm482TWMrHU
         0Z8R0MCc2EsBn8jBxBx1CXBhQRJPkBXkYGuX51HKserCKbN7OBFkzLN1TjpGF9eH5Cw2
         BgmWZqzMtsOilhCX4+Ren7vomOFs22rMz7MttaQ8UTKGziZYhZilwlyZKeZ7CAvUDVGZ
         p7zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049241; x=1798654041;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MQqvRXZ53mFpHopbJt73j2uDdTeLzT9L4lbWvkp2p2E=;
        b=D5UC8aOGHyN85E7XlUZrXyHkWHr1AF2Drbzz+UHc/xPhLcP8jiEhxyQ3QUyfra7YOI
         KAkdQOiXYKtLhlBn8EykGYKue2mFSEFNQ5hPiMtcr+Rg0cnn/O1l0uCzib+Zwf6PsNfM
         1Ih9xX8Z3LL17ObHcfvlg9xUDLbftI4+gcubZ8KIWA3hA7tFodXvfOI5MEA2F8ZtgM81
         hysVt2tO63gk5M2FCKrBYjevNEk6sJsm9ro3thbAu7q5DGWuwzdxLrbJiML8vWxivL9L
         yXwDDdnNyjMOuQb0REs62gvte6YONCdWxqLbFrJl0RwC34DBnN7oz67DZ7Q4zLbWyLjA
         7LDw==
X-Forwarded-Encrypted: i=1; AL+hErHtmPvjXekkaF7RYPUD2dhwTprnIsvpawrVruno7oXzVdW4VWHmmpqbvLu4aqHcVNua/4gboS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZEd858rRa7bc5D4BNJg0/8PUjNlV4t8Q1dMRmVHVokENPefeV
	nLSB9NfGqR+G+0NEwUrVVKl/TXg+yfnHhqNBNxZEOk54DQ9HKIoEBbouBSQpQUXkUoo=
X-Gm-Gg: AZFdTZem/oAnWiHl2tDWj98ebfzwMRngsvQog300UBdLd1VM9aSH9h2EBS9kCrzZSFp
	ZonjUm0NFu00Dsjoad4l6vtMiO4Md2Xd0f2YH6mh34szh+DLKlcqwCeQvP54IU9OaQD42+lIUaZ
	MCdGTab4xv3H+UVNNF8cf2HGsR4Ja8LlFTG1Hfg+G1H0rBvW2KpiWA8Rd9yPyeO1ivxh5pp3rUi
	cOkONDmbtgZOiYrZRwPN9m3RRSxx0ReV9KAiabglEVWkg0l5IpE102H7VlWNpfkUi8p39O/2Pyv
	6QRUn/RUSIlZRvgt1+3T2oACQUZ60C7+mvEW2S4VghGXXoniN2S+r4ph+PxgU3kSTPXn58QL3mP
	/8xVsiWQ5waguI609+gFyBdsnfQ8ATai/3vaXmvoGcMXLCBE83HZR5BNkQURx9H7NaEgGPxkDpe
	HbQno4vVMflnPgm6AJurR7uhFyxdhEjAiHS89WKMF9M4rMHZKco4r6a07bLIlxDE0CCMXwi+XV5
	fSprWsJ6JXQwPqbk1sXy85Qr4el+El6kqr526s2v86NS5RE8gdh777UkR+muzpBmYi4MdoCp51L
	4gvnI4AZtij/u+bMM9bMBNHd1b0Zwy+voDM86c1hrwmo3vjrNkKoty4Y9Rn4vVaF
X-Received: by 2002:a17:903:1d1:b0:2f7:5c3d:f409 with SMTP id d9443c01a7336-2f772370cdcmr61055995ad.49.1798049241425;
        Wed, 23 Dec 2026 10:07:21 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:4a::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm70326745ad.76.2026.12.23.10.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:07:20 -0800 (PST)
Date: Wed, 23 Dec 2026 10:07:20 -0800
From: Joe Damato <joe@dama.to>
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@google.com,
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
	willemb@google.com, kuniyu@google.com, ajit.khaparde@emulex.com
Subject: Re: [PATCH net 4/4] rtnetlink: check netif_device_present() for
 bridge SELF ops
Message-ID: <aywN2P4XpJJihKpU@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
	netdev@vger.kernel.org, edumazet@google.com, pabeni@redhat.com,
	andrew+netdev@lunn.ch, horms@kernel.org, willemb@google.com,
	kuniyu@google.com, ajit.khaparde@emulex.com
References: <20261222163753.84577-1-kuba@kernel.org>
 <20261222163753.84577-5-kuba@kernel.org>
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
In-Reply-To: <20261222163753.84577-5-kuba@kernel.org>

On Tue, Dec 22, 2026 at 08:37:53AM -0800, Jakub Kicinski wrote:
> Switching the mlx5 eswitch mode re-inits the registered uplink netdev.
> The netdev is detached while the driver frees and re-allocates its
> private state, but rtnl is not held the entire time, so bridge requests
> can call into the half-initialized device.
> 
> mlx5e_bridge_getlink() and mlx5e_bridge_setlink() dereference
> priv->mdev, which is NULL for part of the profile change. be2net's
> bridge ops can race with the MCC queue being freed after the device
> is detached for error recovery.
> 
> Skip detached devices in the dump and return -ENODEV from setlink
> and dellink.
> 
> Discovered by searching for instances of missing netif_device_present()
> checks, not able to trigger without kernel modifications.
> Window where priv->mdev is NULL is very short.
> Tested on CX7 HW: bridge link show run during eswitch mode changes
> now skips the device instead of calling into the driver.
> 
> Fixes: a77dcb8c8ff0 ("be2net: set and query VEB/VEPA mode of the PF interface")
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> ---
> CC: willemb@google.com
> CC: kuniyu@google.com
> CC: ajit.khaparde@emulex.com
> ---
>  net/core/rtnetlink.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
> index 9ce85498763f..f80345216719 100644
> --- a/net/core/rtnetlink.c
> +++ b/net/core/rtnetlink.c
> @@ -5657,7 +5657,7 @@ static int rtnl_bridge_getlink(struct sk_buff *skb, struct netlink_callback *cb)

[...]

> @@ -5791,6 +5791,8 @@ static int rtnl_bridge_setlink(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	if ((flags & BRIDGE_FLAGS_SELF)) {
>  		if (!dev->netdev_ops->ndo_bridge_setlink)
>  			err = -EOPNOTSUPP;
> +		else if (!netif_device_present(dev))
> +			err = -ENODEV;
>  		else
>  			err = dev->netdev_ops->ndo_bridge_setlink(dev, nlh,
>  								  flags,
> @@ -5866,6 +5868,8 @@ static int rtnl_bridge_dellink(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	if ((flags & BRIDGE_FLAGS_SELF)) {
>  		if (!dev->netdev_ops->ndo_bridge_dellink)
>  			err = -EOPNOTSUPP;
> +		else if (!netif_device_present(dev))
> +			err = -ENODEV;

the above two hunks got me wondering if there is a "rule" about whether
EOPNOTSUPP or ENODEV should be reported first (because i feel like an argument
could be made either way), but i guess it's context dependent. it seems like
net/core/dev.c usually (or maybe always?) follows the same pattern as above.

anyway the code looks right to me, so:

Reviewed-by: Joe Damato <joe@dama.to>
