Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606157;
	b=XbxsVhD+n3ugEFyXvpKpICVx7MiXk+qE/Z2/G38WkkYDPPcVdHwKjbxJFShXnOGgh4Kz
	 k5c7nV/DWRvbexPzKuH+j5PWE1Y+9q+/AdO7+uLU4elKlJ0UpxkdW+lMsEXRwgthPMNw+
	 SKbAzCyj2jrttETyUIPNQ0+JouYMLueQ8VyHAttIKK8yeHFNG3XrFPKJDTKysd91RcTKH
	 ACDGGW6kcrvLc7t8jjXc/BPU+Ozh+hgSM4DT/4dcdaSPaLJVAXgfH3uU9SjMpybjlU712
	 bKHII10fehDu2jVmp/WkSlJC1T7LTxhAzA/UHRINupYCRKipDQR0YJymKGs6TsVhbmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OFFgNEQjk6TjUhreJaK6UiUxNLjwoOdr7VAeGhCn17I=;
	b=0BhnfqsgiKARNU/kY+Spt1ZqSeIix/4OIpVJ62obmYy4v8P9+GuhKxRo74XbKy/pD/68
	 6yaxJhUmoIca0uhYJhTvheM+lJhmP+k5BKjd4Vk/fAQEyfzAcG34lEs0vr4OF/1cQgBz2
	 oW2C9TodHTiLHnggZhJ3AZDHJSkHoZK2f67m7oNxL3MDtmcSn0fmwsGJggGGI5vEYLNNn
	 Su72tQ0of22vnXaCGq9m5AMWxuECzzJqAjIHPm+157di+gz0YHtIW/cFz5445BIhwGsCl
	 IX3zEO0+yhBsBVBof5cIKqIIGRZlK0AQ+jn7lADuI82pWvF5qTrIFsV8qmlZsSC8bUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsgK8AX+;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5DE606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsgK8AX+
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1316903b3a.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606157; x=1798210957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OFFgNEQjk6TjUhreJaK6UiUxNLjwoOdr7VAeGhCn17I=;
        b=BsgK8AX+UzpBCzYX0EZhI8+wWLZhjBwh2C6VWqFr43pPo1OcLyFRHOpQiUjNNEcKf+
         hsinXd9/Ap/LbtSmkUijuojrue2+zIrxmbD5AojPll7ApxAmv884U/tAj1qh1qm4M1ll
         fWDj7uiHw5XAh7gBFMDiaqKbpzx7aPDUyEBn4wK1oKOhU9lk6qtFA3TYUQ9/fAdryYA0
         LMSFB5mSkhOAGrGZyeJZGfq0+kLDr9JFzJ/lgMvQ3bxDAwNsUzJ3lceFV8FQ/0T3h7gq
         xsuFgHZiJBscB4d1G/aBpySnyDN0T1YTSJhRsF+VYpdgqv7gKt17VFMyArqmlzRksQBi
         IUWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606157; x=1798210957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OFFgNEQjk6TjUhreJaK6UiUxNLjwoOdr7VAeGhCn17I=;
        b=wg5r4+NJknY/GWGXORvd/Nywf1DzqzNLrV4OEm3/6aT9tcwmDa/956ewr3qLcb+nJS
         H4dZKPYb9t9KQpDhFDlYfWYYBsqhzH12QSwlc05qRK6Q/CAbdEj+xB9S5vhX9UB0RB5K
         85nE1A35L/bTQyhcfdwLKUAJ6Rx3CtRINAGsYQPw1cLv/AAJ6y+aEXXk5+PJFDSv4397
         FguAk/GpRFgcFRST5GwOKuggcW2cHXZI+lnc/9zu704X/LAkPVG7hgy/8DqmWiNyvrkU
         RsDvzH49uxC6hdjtKcjzwCr9HrOcG14d1NWNGdbl9jcseFHvomh6BWZud/bpq4Qryfwx
         +TaA==
X-Forwarded-Encrypted: i=1; AL+hErHpcPCVyg9Evu4wEEB7Iw9WaAqd53fPGRY6fz118gZDoRMe6fJSATn8jWr6S0Zzm7XNwolLuzk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEutFZzumSTefGYdRDv470qoHo+BfRVyOPc+d5RoyUCDdzsEFb6
	s1gE4PrDhrsMKFC/lnI9gn4qUfgTZx52hLdVDUd1P0bCoWFPUCpmiDX2
X-Gm-Gg: AZFdTZdjvHDBp1xxwL4lkmESFedj8ZRi4juXq0+Bvg3fHPLrQbvOgxqriepyCGLosgM
	8RnqVFc25EjGafvnEE93ToltKrXjS1sqjuxsU5I0RleCeCTv5OxWbreUNGVSUyPZhuxjOoZ/gDp
	NdoX11mx8SUA+iqXaLh291BjDRAMFemW/oq4g8/VsMWVDQflHIdQt8AhB4Wpn7aDu4GdStHnQAo
	P4wf9v8NUMexdjy/SC6KkZDzF6WqU+eyGJhIimKZFX0RjMxM+fh7kyFFw7CpO4lgdgeV9qyr+BT
	l3hsWQSoAdetW/3aGLl7/vNoYrp6YlaivU71jpnAodPYAoj55K843OkLd/DohxQCLRBX4J2Q97E
	tc7N8F3o14lbTkC9AroHUarQjHCWXMZrlvqoCmRdqPhuz2awJRJ4Nu5L3VDJJJy6rxGjxLpMv9f
	zWjYNrnPASy6QH0Xf8C+Gzkobz6V86u4vBiSgUnQ+11nH3dFCL9Ky/hs1q8iO0qaHoeL9SFwxNx
	vmu+6moiwBuwWQQxU/HtHcM5ip3mGZrCoPoxKR+1fLLm2PJ7d63Nsqo35el0HMIvpmqRtdXsCvR
	CX6rIoqdyyBTfGPYA8FaWlli0V1TkDe8Am4fKQoqByTdZpJpD28mc8Rb15/ZCrY2+Lf6OzMLC7E
	knof3vA==
X-Received: by 2002:a17:90b:394b:b0:3b9:4813:a6ef with SMTP id 98e67ed59e1d1-3b96fad0f30mr4602192a91.6.1797606156425;
        Fri, 18 Dec 2026 07:02:36 -0800 (PST)
Received: from fedora ([2409:40f0:5436:ff65:eb5b:10a6:6adf:d827])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm10936696b3a.4.2026.12.18.07.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:02:36 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: Junlin Li <junlin_0118@163.com>
Cc: Prabhakar Reddy K <k.prabhakarr84@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Divya Koppera <divya.koppera@microchip.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: microchip_rds_ptp: remove matched rx_ts entry under rx_ts_lock
Date: Fri, 18 Dec 2026 20:30:31 +0530
Message-ID: <20261218150032.179957-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212105433.82915-1-junlin_0118@163.com>
References: <20261212105433.82915-1-junlin_0118@163.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>

Hi Junlin,

I reviewed and compile-tested this patch on linux-next (next-20261211)
with CONFIG_MICROCHIP_T1_PHY=y and CONFIG_MICROCHIP_PHY_RDS_PTP=y
(no Microchip PHY hardware available for runtime testing).

Verified:
- list_del(&rx_ts->list) runs under clock->rx_ts_lock and netif_rx(skb)
  / kfree(rx_ts_var) run after spin_unlock_irqrestore()
- Remaining rx_ts_list, rx_ts_lock, and netif_rx() sites in
  drivers/net/phy/microchip_rds_ptp.c (mchp_rds_ptp_match_skb(),
  mchp_rds_ptp_match_rx_ts(), mchp_rds_ptp_hwtstamp_set(),
  mchp_rds_ptp_probe()) have no other unlocked list_del() or locked
  netif_rx() calls
- Fixes: fa51199c5f34 hash and subject match upstream
- W=1 builds pass for drivers/net/phy/microchip_rds_ptp.o and
  drivers/net/phy/microchip_t1.o

Added Divya Koppera and Vadim Fedorenko to Cc.

Reviewed-by: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
