Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840175;
	b=CW0ilszCuzs5MsHyOW0JJzV9AWox+yr1MMLzkjaynDTOqahwDVldmdW9Cl+BDpyjpwAq
	 S+9iS593w3ZFbCbmY10opvNiPiU9DfBbOamL3c1p+UlumH53PwXsPhwYT82aFMIpvWDsl
	 fpo6k2oDaxec+ip74R4K1T2gMtfJbJDAOG//RWWOQbN9lB3LS9XN9/GIDwHTbmaLMXGTa
	 nlY58NpsgtwE8L8YpseZH0q/yQEzZw0udf8NykAwPrw66J8igYvBwNH+txrKXwT5zk3C6
	 HEZ5I3a3YMHY63eJDW+HfdIjawppOft6u77FJVVgEyvQeDir3eOrHJVXi1KsMeK+ZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:
	 X-Google-Original-Message-ID:Date:From:To:Cc:Subject:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LpqUemUrAYQRpLzD9x4s04KMn28HAK15KwQBAzzOzTs=;
	b=Jtepw9hOmCZuTE1XXaXDE8JyTktbEp4fbQbSo5wBuT+3TXYpaKevFpXXhLz47NpIhMcF
	 XEfeR45vKBknKGcvrlizC1LA+8EkDpFzjbhdpVDKasvhq/tKWgIdU53jonxHve8weNOQh
	 KMBhhhiPmqeT8SRvb7xfEEMXRYLG000KhOCSqOXLWTD3DvaNMh80qy3//PiA15J8fvC/q
	 gK8RUP4jwjQnDRRlY5+m5PeF1pFOddXFTsgeaOYwryvPMhnxUjXZBommWu3274FdHPRBM
	 atfQsD7QQdS9e4cix7lzUiNb0CSwIhOCoOm8e0KYRwm1bKdbPiISEzEIeVMm2AsTfXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGelWXZG;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77458606A33A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77458606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGelWXZG
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso2387320e87.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840173; x=1798444973; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LpqUemUrAYQRpLzD9x4s04KMn28HAK15KwQBAzzOzTs=;
        b=bGelWXZGuFpFGA99IL91SmFA+l6aHjY8c4rUtsShDogr26kT+79mKBIHZwuzbLnNrr
         Q0RNW/syIhVBofE4IE/Tl7A/9TOiNkWDv2fTCR9ot2HvlcW516hWTajl1Kmmb663P0ws
         U3MXVeY9iSy+Cdt7bJjDSj7yz80q0XZBEeNr0/YSlSbJ+1JVR08pNQAz2rScjo7aaa97
         wRwOihd2L8tvqTbGUimyZewzn+mX3IlL1MTXi0p2gyC1uYxdBvqshq9YaqYFo9apD8xV
         Gvgv4nSDEWqYk4PCPU5pjggYqhe6Bws2MtTbRRnVhEO/Rk/cCwJPtFGLuU/8Ho4u21dy
         /hdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840173; x=1798444973;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LpqUemUrAYQRpLzD9x4s04KMn28HAK15KwQBAzzOzTs=;
        b=A1tFTL0JrC+DwN1BSiyjdftmz2UDzClXrTwrTXnj/LUvcJvRzoPUMwNfoay5ryfcQ3
         BCxKhNskflhTbgqI7RkHpCsWQ9AZwaXB5qTHLWj8SYmnSbGDE/dvlytwGUx+/6MLhKDC
         4V/GuVW5Pf4BTorB6OmfmxhjpMX/2EXtYbn8jrEn4WBAf/AikmXGr/G4zMACenpc3oos
         Xn+PKEBSLXBVP+3GxCOBSykyD4my83F6gnfdGJ4huhCEj9y97g0S8nIeTYT84cX4KzPg
         VZX6nGJNbWGiAjk9LYmLq+EKCohgiTQcWhWLfRlJsVXuMXSym2jPkA6TyUQHpNd01oN/
         xx7w==
X-Gm-Message-State: AB4q+uGQg1ZdkKkw81+d0OOqqGT2UL0F0qlycCZvU5btQqtU7gt3w1V1
	YqXqnOCLWc1h7Lw5iCHYfiUTsXDh1eu4Dy311+1PlwaicmNugTz5nHqk
X-Gm-Gg: AZFdTZeBX2DeVw41OL7YAjbMRufOAlEq8E7W+CfKejqt8JB/3P5/dMAUAti4ZXvV0nT
	GDaQ9oSH5xp9i9FRyNTRW1yWcqxJgPQL4P+toidSO5hhA++svYFXhrBeiykK/9KOqkSToK1eI2r
	tr8GbQhJ/SiRg/3Zf0w2Fp7+AoknA/O4A17kvaHONfJi6ogAIxudlCYy0otx0BcxMrTUr0K0syE
	69tHZ0CFaGrGQSI1HLJ4c4DUT0mNFXR1DDb7kip9TW0mS1E03GoPMHoKF/GsLw7WBkMAuEz6ght
	ezLqR6s3i8RyhZXBZ4XbBmBi21lYslcsFlOsgaIWymbMu9hneNLocnOB7NZIKTIX+Pq0c8cCXdH
	xRa92+Gx7ZAJOP8RTT3Qi7oeJwJKI1CI3PaZgUGoTRx5pPWS+U0W07lWUHpUY2Uf1uDJ1DSUmqf
	ry9YthfqLsBhVfihULzx7gajkPGzUkg/3dkdMxwY6bqgQ6L2TwPd5ofvXEdbHZxD8SsQdOBu8nr
	TyWmv/GIiAOjps17oPXgMHp/8mQN4Z9/x/LHdt9yUTaxExpDGvlh+rmCd3OW1mVOSTZKK04UkgZ
	XX8QTTY2IwRPMgj/7RP3mLuIXXjOGeEvm8jlQVvcbAU+vXO+8yxPxjpmfeENiKT556A3k+xERME
	PIk+jhiKW5Rin2N+vzlCGjn5gVyErNWYGw9DH7H89fJ2B5i86DybTXvEtp7Mu
X-Received: by 2002:a05:6512:3da2:b0:5c3:a802:4064 with SMTP id 2adb3069b0e04-5c57973d82dmr1303597e87.2.1797840173261;
        Mon, 21 Dec 2026 00:02:53 -0800 (PST)
Received: from Ansuel-XPS. (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm17444871f8f.15.2026.12.21.00.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:02:52 -0800 (PST)
Message-ID: <6b28dd2c.5604a738.1d6ea1.72ac@mx.google.com>
X-Google-Original-Message-ID: <ayjdK8TeVBlMIyy6@Ansuel-XPS.>
Date: Mon, 21 Dec 2026 09:02:51 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Alexey Golyshin <stas2z@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Yongzhao Chen <yongzhao.derek@gmail.com>
Subject: Re: [PATCH net] net: dsa: qca8k: fix NULL PHY dereference on
 fixed-link user ports
References: <20261221075319.1852612-1-stas2z@gmail.com>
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
In-Reply-To: <20261221075319.1852612-1-stas2z@gmail.com>

On Mon, Dec 21, 2026 at 10:53:19AM +0300, Alexey Golyshin wrote:
> While adding OpenWrt support for the Xiaomi MiWiFi Mesh D01, bringing
> up the PLC port triggered a NULL pointer dereference in
> phy_support_asym_pause(). Port 5 of the IPQ4019 switch connects to a
> QCA7550 over RGMII. To reproduce, describe port 5 as a user port
> named plc0 with a fixed-link subnode and run "ip link set plc0 up".
> No fault injection or driver instrumentation is needed.
> 
> dsa_user_open() passes dev->phydev to dsa_port_enable_rt(), which
> forwards it to qca8k_port_enable(). A fixed-link user port passes
> the dsa_is_user_port() check but has no attached PHY.
> 
> Remove the call to phy_support_asym_pause(). As Yongzhao Chen noted
> in the linked discussion, phylink_bringup_phy() already calls it
> when attaching a PHY.
> 
> Tested on the D01 with OpenWrt Linux 6.18.68. The fixed-link port
> came up at 1 Gbit/s full duplex and the QCA7550 replied to plctool.
> The PHY-backed WAN port also negotiated 1 Gbit/s full duplex. Its
> advertised pause modes and ethtool -a output matched the previous
> 6.18.67 build with a NULL check. Kernel selftests were not run.
> 
> Fixes: abb48f801396 ("net: dsa: qca8k: enable port flow control")
> Link: https://lore.kernel.org/netdev/20261022155904.1051-1-yongzhao.derek@gmail.com/
> Signed-off-by: Alexey Golyshin <stas2z@gmail.com>
> ---

Interesting configuration. Yes this is historical code and it's totally ok
to drop.

Probably it might be ideal to also flag this as autobackport.

Reviewed-by: Christian Marangi <ansuelsmth@gmail.com>

> OpenAI Codex helped trace the call path, prepare the patch and commit
> message, and run build and hardware checks. The D01 test used the
> same three-line deletion on OpenWrt. The upstream net version was
> cross-compiled for ARM but was not booted.
> 
>  drivers/net/dsa/qca/qca8k-common.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/net/dsa/qca/qca8k-common.c b/drivers/net/dsa/qca/qca8k-common.c
> index ab978cc83..b2ea48f56 100644
> --- a/drivers/net/dsa/qca/qca8k-common.c
> +++ b/drivers/net/dsa/qca/qca8k-common.c
> @@ -745,9 +745,6 @@ int qca8k_port_enable(struct dsa_switch *ds, int port,
>  	qca8k_port_set_status(priv, port, 1);
>  	priv->port_enabled_map |= BIT(port);
>  
> -	if (dsa_is_user_port(ds, port))
> -		phy_support_asym_pause(phy);
> -
>  	return 0;
>  }
>  

-- 
	Ansuel
