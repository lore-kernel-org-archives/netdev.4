Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471674;
	b=VG/FF87h8hZDLpgjJGY+SqVe2/P9ia4b+z1ZTCIADOt5M74ch/+6BoORjO9/DzRN+Lit
	 AtJ9KKmsZTFNj3pSkC4DNipB/z1TKR7qR1642L2cjElZY4Tc76J/wfwAOyvXMW+ukazjs
	 nO7F31e6M3NwHQx0aiUzx21sdY+vtrLaS7Bqz1AQ+8gCHmGFgvxOMQRN2CbMsbflBlhtd
	 MfBgw6w2+BJCouZiNOD/jEY18HnDt79E9ECblIXOCy9WFcMPPJTq0Lhj+OSpr4aOi9Rr4
	 BtXD1iDAJKDRzI+70+5jxvzGv2mwqLe+oqRJ9TquQ2uw2+CenW+EE3311HLgK+P8ZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bhJisXkYurWGn6ntuylHL6bDYzek3oxruFDZ733Q7j4=;
	b=KxHwNSKkk6W1sLblm0744q7ZmYv23jci3c7laiZRFSaTjxAtOWHIAbL6cYF3QQtkllQn
	 RZFppKe7bV5vCf/A2/ZiqlAThfgXD+5f3WiG6qUPO5Gtt5763W3x2LZnpWnsraDBCSwx9
	 wiTn8YteV6wR6Wrei/pgieIDF4ikB+2xikct09643A57tthuKv58WZbOYUp5pJpYUWznQ
	 3GzWWAkETaGU2PNXA4J9jHWTjRGHplyCD2Mam+VpL2Qmrrt0EdohIcUGfK9mIDWlBQ/8a
	 4Y6VJCWopyiEoyHr8islzkLS+19Jxz2TbJvPW/BVloHmm1mVN1LdN0U70IXcGiWNBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I5Zl3E88;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3F0606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I5Zl3E88
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so62979285a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797471673; x=1798076473; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhJisXkYurWGn6ntuylHL6bDYzek3oxruFDZ733Q7j4=;
        b=I5Zl3E88XVdH7yoZGPA7F/5TRZk77Vv+0+cVK79fU78KLRqPwsQAmot+FxYmzZD7og
         bbrtIrfLlrIHmc+O1jQobWsaMxhRo5knpbSTvO+ABsW1Zpg0+TiWSVb1YlrpTTcg3MGH
         F+6+Fdo3a5eTcpuNOHOJJvILou5NJNhZK6Atq6yOSuR7+J+keOn1cISgvg9C2DA6kOsA
         C3dJO/gggBBD0p+be7vogsditMFSAxBh+kXNNbIYqeStXQQfg1WhkLFz6o4ZTD33bcHN
         IIQNIWQZtffk4oNVLbRr3M2iooD4rNcIE3VC5ElbVSjZLsYaRI7WPN6Daiyrd8ZB/Eub
         mZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471673; x=1798076473;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bhJisXkYurWGn6ntuylHL6bDYzek3oxruFDZ733Q7j4=;
        b=zO0nrsv9JMLk5hpQxJDT5dr/b/J5jWllZnerMb/iKRzQ5JABo9NFOhQkvbQXqALCHG
         GnY/4oZqzM6UJBURCPbcdszXOrU92+h2rBamy92YGiNagtcIv3jnbvrTONq7bp8I2L0o
         4p1l7kf1O/eRiA8dhIMjEBXz/myeHUcEgwvINvLiRbJeUAUdlHqMH07YJfEe/PnDS4NY
         +x7IK58680RRTxUaMOKJUa08S+yqyZwD9L9asGPc3gQPXwBkZdCJ6Ei0M38oZhJ+cZ5R
         /DmTuW1WCGNUbhl9n0xlQ4yJ0qll+FvbGRthRQoFJpEDzdSMdeYdqih9vQGEf8Sp7yJJ
         YZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErED9Amt7HFeZmYaAHH+TLvmklJZKtQhxn/Vkke9mfGMAKR95pnqdvKy49pPOwXPhuBf12gNv6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBMENjUz14alM+lzpbBS8/6rr7uvxJxKHp0An/+WfG+r+WDng6
	Tx99o7Oz8vwc/QRfWpKIC1vd9QsXDeoTTV9ILMuDNcHIOsIkGV3Tp+Ig30+h7lYXpTZAZGZWp6h
	lOCq6GpIAuA==
X-Received: from qknwg5.prod.google.com ([2002:a05:620a:5685:b0:94a:d154:4a1c])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a218:b0:93f:1dbf:6cfc
 with SMTP id af79cd13be357-94f1162182cmr27830485a.36.1797471672979; Wed, 16
 Dec 2026 17:41:12 -0800 (PST)
Date: Wed, 16 Dec 2026 20:41:12 -0500
In-Reply-To: <20261211154449.32216-1-ansuelsmth@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211154449.32216-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217014112.628563-1-willemb@google.com>
Subject: Re: [PATCH net] net: phylink: do not request link replay when stopped
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 16:44:39 +0100, Christian Marangi wrote:
> phylink_replay_link_end() unconditionally sets force_major_config,
> even when the phylink instance is stopped.
>
> Since PHYLINK_DISABLE_STOPPED prevents resolve from being scheduled,
> the flag may remain set and be consumed by a subsequent resolve
> worker while phylink is still stopped, resulting in an unexpected
> major configuration.
>
> Do not request a forced major configuration when phylink is stopped.
> The initial configuration will be performed by phylink_start() when
> the instance is started again.
>
> Fixes: 96969b132bf1 ("net: phylink: introduce helpers for replaying link callbacks")
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>

This patch does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v2.

-- 
pw-bot: cr
