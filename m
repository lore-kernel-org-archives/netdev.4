Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663716;
	b=ULlQ9W9SB8xNOXcNa8XitWbD9qVvpzrDQNeQXNU/zaK3avxEgMDFkWt2lb0LAFqY7y63
	 W9+zF1NPDSX2cRpQFw7Pv19nHSlsBZNYEBHouR19riz5SMlCBsXC3bA8hTHtDe8ISDM6r
	 yLOdV0SVaRhbq44PTUjxbJWmKMpAC55lMpjiNP/kY71AwgKgbf7fckZwqxfmaCpp0IBs9
	 pfMNV3hgendbfy6lhu6WvweGGdrSSDJhqHlQcFFFskrZiNOdc6tjc7QK6W1WLr6jPC0lm
	 1TEabITZgHXaNW+Eo+83h227lHYHPoVU1BMz/NeKRynAZPkW28zAHho0o3kegkgyfpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
	b=euf1u2gjnqyACYYI89mTPepnv35lql3jMU5KKRWa94Sy4tp2flqbgXFa7SvQimu/hyJs
	 jVVjQjDjyUKFVvBD+nBj4zX10j9jHrFFmQplr9o22rPXDBWj9lVaIh7ceYJrc2r5BMr94
	 filP58vL2UaUV9O2yqrDlJrDlBW/je9X18DsxARLvqojsIBkwicUMivjOIllkM6XmrGGm
	 JQL7UNPQIV0O3/KCqNrXgVeNyuaBO4thLvp2qsr9OSBcY/b9M2CzhKVDFogmQXRvbfRq6
	 rY05eV7noL3JB/JjDVXsrPKUt6uBlYCxC0Z3tugIQGkBpbfGfXvmGoee7i7+W30p7hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="sb3l/uP/";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BB3606A6A9
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BB3606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=sb3l/uP/
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f05bc71e01so15876565ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663715; x=1798268515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=sb3l/uP/nPu0pxYVUNWsJV2VzIuNigSWhwAlQzh3gae2jy+i7qk2cXAHka2ZkYENJs
         Tz158rf5HyPjJLhFY5MdRvGT0tVmqWayQOwg74gqmJyhWHAP7Sl1nPlfFiRGlai12+VY
         XtKO5VP85PiPeQ4LU6J1JFGqiwIpXjbk2vTkxox2BbgqH4OTCqemlmF5ihSNlVpx9kPA
         FlR+nWPcYL1Y1AYjlRTBR+BHiAqcl2oPPbyR9gJIXJgJL5rtdD4nFB3AudQCUNeTt6jp
         mvpf2yvbSI7KaeoejgiZcM0ipXkNUojOTy30102MIgzF3/Y0moRWJgVNrx60ZlI/TbPk
         FpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663715; x=1798268515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=RvJ4I4hvDQo88RUiMST0K/sE9RqM3X/LuKQZk3LUAeK91y39tcOQ/ZqzHv/FRzVS0q
         Zc+C5nLeLmaLkBBxrVPSAASbe3mGzU+TzpUwnq2e0NH+NEyYZgh6Pr39u/7h1kk9erXE
         uakJ083OktqyjQaBZTRkc0lesmp/GNh2siNYKM+lbiG3Ao8UPB9jWET6EScSXMYkNWKQ
         W/1hFAA+9AQe1cgP/3cpQ9RDpyJQoqVJBS2fi4w92FetK2LrawJVXB/Vtq3DPb62716o
         gFAN/+lslzQlpKvR6i4yyza0rRZr4DaNJxWfVUmlg2pZ7mgu4QvhrGgszU3ioxVQBADd
         WYRA==
X-Gm-Message-State: AB4q+uF3vc4XzcxmoEeT4+ClC3Q2sg3sszsFP3+7zKgikD16zLZ01P+5
	eflkZWoSKTLuQSyaC+AW2BjUmFYfudNrjxcVt9YNG0BMn2mw+Umc49Kf9YAirgue344=
X-Gm-Gg: AZFdTZfPZKoj0pDEYi39g2qoj5wOunN4KEbQZBMwdAkyaXncM55S0Uc7vbqiGZgV9hC
	eYmfebTnoO8MdsCZe+mljcvSXf6Tuu9w/BbZP+nU6DZnXadNHT+yR85gswxeJif6NgKzb1Nba3F
	B2Co5vjVHHuTLnayMnndR+VTSY9D2MoBc/OlWfV1uqhUIRvTZjii+h1Lq1D9mC5PUzxsiiK5nvK
	dHsVzdDioT9ormO+l7y/ElJsE2MyqNCxioEL41KlgWDxFTnVJqJqi93khZhvOgXWQsRBs9MQp+P
	G3FdxIbCe8lZCP2QHKgkuuFK3G+gQoXoHdxjWVjck9D7miVTJ92Cvi+A7sjr/yhWG3FNm5CtuCk
	JfiBgrdZuEtFe2p7+UUeaR6UTE0p541frnj4OBoJAb1EwgnfpwV96BmYQEav+j47j5BcrPlzGiJ
	8Vy8MZAnNUoChN88L/DkqqskTHR/gfI+wbwLiF3xv4kdD7ZcUwLG5z0/h/oonYUa+hFd/BdI715
	WVh1FpF/vgcBuK1Z31obwTqmJfo2I0ZQmQMO09ThPinflJ68wOyQ4XrZD78mYlJE91l37EePVci
	u+GJLXniApzSV738zjNmfD01GpAYN79aOmIBsdK0FJQvdat2d0w/v1pO1F4qa+DqKlm8ZntqFBe
	jwdoDHrZjbDlJmihXeki3HzxOwFnv6ESezsI=
X-Received: by 2002:a17:902:c950:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f590d45354mr6738105ad.11.1797663715462;
        Fri, 18 Dec 2026 23:01:55 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:55 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 07/13] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
Date: Sat, 19 Dec 2026 07:01:41 +0000
Message-ID: <20261219070147.2228631-8-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_tx_buf_avail() reserves one sentinel slot, so an empty TX
ring has at most (tx_q_entries - 1) available descriptors. Both
ftgmac100_hard_start_xmit() and ftgmac100_tx_complete() require at
least TX_THRESHOLD (MAX_SKB_FRAGS + 1) available descriptors to keep
or wake the TX queue.

When CONFIG_MAX_SKB_FRAGS is configured to 31..45 (TX_THRESHOLD =
32..46), setting tx_pending to MIN_TX_QUEUE_ENTRIES (32) via ethtool -G
leaves TX_THRESHOLD >= tx_pending, so the first transmit stops the TX
queue and ftgmac100_tx_complete() can never wake it again.

Reject ering->tx_pending <= TX_THRESHOLD with -EINVAL in
ftgmac100_set_ringparam().

Fixes: 3948b05950fd ("net: introduce a config option to tweak MAX_SKB_FRAGS")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index dde3ebe055627..0801fade5ec29 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1194,6 +1194,7 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
 	    ering->rx_pending < MIN_RX_QUEUE_ENTRIES ||
 	    ering->tx_pending < MIN_TX_QUEUE_ENTRIES ||
+	    ering->tx_pending <= TX_THRESHOLD ||
 	    !is_power_of_2(ering->rx_pending) ||
 	    !is_power_of_2(ering->tx_pending))
 		return -EINVAL;
-- 
2.98.0.rc2.307.g244b56dba8-goog

