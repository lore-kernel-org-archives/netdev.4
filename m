Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584223;
	b=1I/mNZslJEsE9xiJ7HoDTUetwTibLK8369XF/qBS28BIzsi2BJQKzOI0J+WVJmg/PiGP
	 Oxxobyx+ptFgaZb8YJCirdVCRWPipKUJVAFKHEuDwPN+EZvEN4Rwcro9qxpWBcdqSDfNH
	 zNSOrT/rq9Z5FdRVLh90XGoWwE0xQRBf/+JsHeLJLLjpB7A25Dv4t1dAaHSQ1zxszbpil
	 6/hTdHxqPWfSzGKjJMvT1pZJAU0al8GD9GIv6Qosi6j5B9VKVCzZVsxlGGybhqqO836Gl
	 9nBB3CjJ4+ByWEI3kvzic2U63IcQU44649gFeqZCiCBWHDdGYfC/OlK440f5QhEJwkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yh0JvPrMJ2E1dRSEQuSFgJcTChclLLerZ6caEF9iQnU=;
	b=BcQTjTf1JtkmS/ptvSajPNVCG4H8zSgTs80/84bK3zOn4sB80YoDHSy15P23TqFzmQnt
	 5wyGEAFDDwz1Vc4K95W0Cjapz8NtPZhXYqRJP2oBbpxZeoVBLBbQgNePBy8ZTirGH2IGd
	 D4yYSL2fqybmDeIBTE3SLCrj6IxsylFk2OJ25Tgp7pmXVziVuGLzFTMk4LI2YKXWZ2dUP
	 SEiB7cJzKYiDhBLEismP/qt9HdGB5gZI8FL7ZO510xvG54T0L8uP87C+S0jr/yzl/X2n2
	 knAEm8PKLIR25ehtvJModXGHpnElNijyju/pc9yl3XVUSmQqnX6aLWP7SgCOiUygo/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FpgPG21U;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7548C60A262C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7548C60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FpgPG21U
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1548583a12.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584223; x=1798189023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yh0JvPrMJ2E1dRSEQuSFgJcTChclLLerZ6caEF9iQnU=;
        b=FpgPG21U3dzeTvW6SXGFUPyRnvYsSTduzEkgIsVRYSPNWgTySy5KcY1K2/Z9dynJ4Y
         h2v0jsoSN2UNefYdMdqXaeC8rJ/uYbDQ1M1XrGMwoQvt4cUfOdoVvy1AF14pEXdbO8Z2
         tZ3Id6thro2uhjd8xOGlMqk3RcsyaJtvy4UmcH0S7f/TJnq5XRKs8jx4rAVX056HhcYX
         0TGGsmFeRrUicwCKeJFf7zMEYiD3ZRkbnJuRvpt4LpfUV14RCizFzDStbCqE1aakucna
         XigdGZ8/ERMfkZAbzKKjFeEYsZhd7GOgnzpE7RfpZu81sKao3qEyivRwIZ65QbQVUzTn
         mjGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584223; x=1798189023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yh0JvPrMJ2E1dRSEQuSFgJcTChclLLerZ6caEF9iQnU=;
        b=zCHCXFJk1Ab5AycGvrcy5aZ7j2WS/rkNZ7224uwoHXqBiaMibzS+mRny14xqRT0QKS
         bor4gXOZk5X3x9ZKhyIam7KCJuhYBMHd1d9WKf/xSp7kNrmtHNkO/nLj0alL4zYFKWfj
         FAbPqaa693vb4i2ou7oKEyboW8vMR77H/R4/z6n3WPkpo+ahCz1Xek+8x7xRG8dWWKsg
         2bf6VYWK1q02k4l0bBS4LF/oWKF6/7yQ2Gwh7mh/XpVh4QFQ1ILBxM+ODIiGnte9VPdn
         Mb07Po2qVRtuNtG2ZBObU2GYywRrGz4guIE9ClshUzbTOSGjZ9Y4jCM0SKEWUaMNbb2t
         Vz/w==
X-Gm-Message-State: AB4q+uH9Ult6fQbs/UNSY0CgcKm7cK56o4Ym/nPo6gOUI6PJr+JXt9x3
	u2dp/rypTCBX8U8KVgZyGejYJANZ8uAXUlq1T6twPxJUOd8Sfs6C7kl9IDktG6hK1VIvg1DlYob
	akHziEiM=
X-Gm-Gg: AZFdTZfCPrFF4Bn4fozGObe9P8khNErrIeIcHqya/HOe0qbMVKjAJa0wk9BJOOnDvlZ
	WZGg2txAyribw1nb7smxs4uEFctU0qH48h4g/+OSc8olQ4LDLNoDVnW3GESGukutGbx9NRtutlr
	FGnKM5wreM2poWjp5JDJqUOEc6fkkaTMeTzY5K4y51FVDk2b0fFRMSM+7pNx+XDw/CxO9nQOGE+
	QIO8N79ZB2wfQEiLNJbFB6Hnch6OTjvd0RAprmyZ9D0YyNj9KAa0xuXhgO1iPNwYyok14fqZZ3M
	RtTubjLPEq+qa2qSqxqsPBVEkPygw1SagwXCaJOp4DRoxfbhgh3EHt/gwQIxtgBVNdFVRljCzRR
	BJ7+X0tMnmsM8XUPgdzjjpulv5PViq4yy1wYcqJvbOTWcKbbJmF2nD6iKpeZKAcnDgCYQIywz/U
	bRc1gbC2iqMn2ADD/QDyAL7nZfyf9eRNoAWtizz3bnPU4Fi2eTn0sorYORx+Asc5DEBwo4IyFrl
	Jo4vsZ5WuPZELiDU3CeK6vflBtaFdE/s17Q2EWqdI0KT3TcmfTJAxqlHE+KERJPKEP4ciruRKJ4
	zQKsWbZbuhxeUibu96bdDD5rbG0VbaciAwlBnE4eTcDw7b9fHPKre4daaDLZfBtnPZjs974jmOo
	BdVpgxq/QUJPIkTery5V5ZE+/FcmrRdyzafA+EF6hkF/8gyiX7DQLLLIgdQ==
X-Received: by 2002:a05:6300:218f:b0:42a:a6e:aa26 with SMTP id adf61e73a8af0-42b4220920amr1797897637.10.1797584222837;
        Fri, 18 Dec 2026 00:57:02 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:02 -0800 (PST)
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
Subject: [PATCH net 07/13] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
Date: Fri, 18 Dec 2026 08:56:50 +0000
Message-ID: <20261218085656.3904602-8-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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
2.98.0.rc1.299.g237ac43ce3-goog

