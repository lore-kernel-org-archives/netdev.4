Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476438;
	b=DM7R7bL7/BxgWRXwtRclkZe8pFBeJaW/T5oSmts528vEVmtNegvuDKQCrLiABEZoKWJr
	 +xILcYUJFRiEaEP0UDtp+7vECIOBlkQhNSQf/EaJyiZTtwaXAZC5Z0b8werP7sSWI9d87
	 gBdCaEUu2qPMaqIieY0F18DWgXbc8CaeCtffUp+uDUdWRsRpvrbHgpBoTsQfjq/FNEFEP
	 FfUWSzVEnyHjgHv36yGGpjhC/Q9F7H0yQrGyNJlLdPbQEQlo3tR78Rc1HTgV+7HB4QGVr
	 2TeP8/ngGN5T80j+QgdzSdsZGOZ8gc4dS74rK+ekQSBWJdhj8JdpGcM6kgh6RFvyazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rHZ6xd4XRaSO0HahlaJ+MKAuYHK130ZAswQcS0AT6VE=;
	b=QqXtPG0IbHa0c/N7ixi9IW29YvDX4vSjFpxwg9r725ZOP090ZVKlkMTRZOF0NxCeYKcH
	 u542QnQygP2c7gDugnlImCd2kImIh3KK++RC0a1UOQLoYufu5z0iaRLXFDGr4POCD0rMp
	 gLAuA1L+6RtvoBJe3CZeli00AGWt1uDJqBXYfDIJAEDSDTvvotiCpdY3RSDFMwx0UHVCp
	 Le9XmY3W12TQoPtfPxi0cSKvYlw8XsP+vcs0a3Bo2zs/S+/mkDETtGbkMe9KFud7CXWAr
	 DdQaa0H4odZqE5+Avfy2nv4SXJ645pTLXpJ8nXMa5E17CkJtQR/KLR+zF6esrOKdvuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K2xhuVUH;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C22C606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C22C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K2xhuVUH
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921d9a3a6edso3849826d6.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797476437; x=1798081237; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHZ6xd4XRaSO0HahlaJ+MKAuYHK130ZAswQcS0AT6VE=;
        b=K2xhuVUHu2OdQlahB/8+lMlwGMZxXP1MYveOKiZWwdjil4oQFi4MA/ClKN3oVl1zl9
         lRtYW172P4ZXfyWi4gz2eJbneNQSyJdR1xNTHNjugxSei5MvwjzMLUbfcfttBEz1puPe
         znKMEYrvXXGE7ZjBDmNvPPdvQn3NXR20sSpRiv4IahaGROxvaU4toPpDnY++YbuZLNZu
         3ZGar9k+DpBrZcy6lQuw5Pn/x6LQp0p2fzB92WVVIZASGOlghLJjvwW7jUcvicORfa3p
         HTW5JgBv4XA+/7ntSNVyzXPssZO5zXm2c1ygIsSYwCPJTYSsf25gqn0MqJ18suviDCg2
         mkLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476437; x=1798081237;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHZ6xd4XRaSO0HahlaJ+MKAuYHK130ZAswQcS0AT6VE=;
        b=ZYNfDJkw6SVJifE8bNgsjtYhoc0lMD9aqclqvZif2LiouZ/AJFy+EoSdJeB3Ew5lFv
         Y/ZhTnTYeLHx9VbYwlI/uIK5fD332ivdgtATpMEw/FD0JHCb4a0Lzo57DA69KYCpDeIf
         mPxEODVt5bBsK3vSD4DtuEIbpWwuERFIMx1t9Gh8M8XbFh3VpSYiIbLLE6PMPVLvyxNZ
         J+sobXLT+uCLx4N1wLqqvttrvGHuAlmKxfEC8A8yp6DwFhOjXPUDGW3j+bkHaywFPfeX
         +jv2iZF1pOZYRBMSqqH0cH4E3nx2l7r/pE3mpav2GP6nT60SiFHbJxR6HT765bNicE7c
         5CEA==
X-Gm-Message-State: AB4q+uHhjgnTtr1MFYj3n9VUb2g0bOGxj3w6k+yWUmKJyFVAQBB/PIts
	CfJH3aOPT2Ga5ivaW1H+VlET714YwY+MbPqhGwcY3gIQABH9I88DsHHzVbhiZfcBiw0oWi4s24K
	k2lf8XSaXcw==
X-Received: from qvoq14.prod.google.com ([2002:a0c:e9ce:0:b0:923:d2aa:6b3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5cec:0:b0:921:ddb3:ac07
 with SMTP id 6a1803df08f44-924533734e0mr9951026d6.38.1797476436535; Wed, 16
 Dec 2026 19:00:36 -0800 (PST)
Date: Wed, 16 Dec 2026 22:00:35 -0500
In-Reply-To: <20261209054927.969649-1-SarathBabuNaidu.Gaddam@amd.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209054927.969649-1-SarathBabuNaidu.Gaddam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217030035.754523-1-willemb@google.com>
Subject: Re: [PATCH net] net: amd-xgbe: wire up MII ioctl support via phylib
From: Willem de Bruijn <willemb@google.com>
To: Sarath Babu Naidu Gaddam <SarathBabuNaidu.Gaddam@amd.com>
Cc: netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	"David S . Miller" <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	linux-kernel@vger.kernel.org, prashanthkumar.k.r@amd.com, 
	Ajit Kumar <Ajit.Kumar@amd.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 09 Dec 2026 11:19:27 +0530, Sarath Babu Naidu Gaddam wrote:
> amd-xgbe does not implement ndo_eth_ioctl, so userspace tools that use
> the standard MII ioctls (SIOCGMIIPHY/SIOCGMIIREG/SIOCSMIIREG), such as
> mii-tool and phytool, fail with -EOPNOTSUPP:
>
>   # mii-tool -v enp226s0f3
>   SIOCGMIIPHY on 'enp226s0f3' failed: Operation not supported
>
> When an external PHY is used (xgbe-phy-v2.c), it is attached through
> phy_attach_direct(), which already sets netdev->phydev. Point
> ndo_eth_ioctl at phy_do_ioctl_running() so the MII ioctls are passed to
> that PHY through phy_mii_ioctl(). No new driver state is needed.
>
> Interfaces without a phylib-managed PHY, such as those using the
> internal PCS/PMA, have no phy_device attached, so the ioctls now fail
> with -ENODEV instead of -EOPNOTSUPP.
>
> Tested with mii-tool on an interface with an external PHY:
>
>   # mii-tool -v enp226s0f3
>   enp226s0f3: negotiated 100baseTx-FD, link ok
>     product info: vendor 00:0a:c2 or 00:50:43, model 29 rev 1
>     basic mode:   autonegotiation enabled
>     basic status: autonegotiation complete, link ok
>
> Signed-off-by: Ajit Kumar <Ajit.Kumar@amd.com>
> Signed-off-by: Sarath Babu Naidu Gaddam <SarathBabuNaidu.Gaddam@amd.com>

This patch targets the net tree without a Fixes: tag. Adding
ndo_eth_ioctl support is new functionality rather than a bug fix, so
please target net-next instead and resend as v2.

-- 
pw-bot: cr
