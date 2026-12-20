Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755888;
	b=F7xTsfYJ3YPsj7fKeTjXY2Mn3TKDpDH2Su7fxeLytSMnoxpKsaSTGn3CUKsYz8qT7CbL
	 RzB78lJy6X13pAQojue3yVA/NrE/M7Yb6DPPXH2A97zs2VpkX6rOWNUoekzM70RPvO65v
	 wLmBc3UHdjAkK883De8eaG9JrmjjhethzqCAAm0zAp9BhHv7/ZVAHoGPglOFn79D97T4R
	 +0ykmru3Omt7DwjqwuhUqWJFOzH53B7YTxX/JZyVF80wakdGB2k/dZpIsPGO1jJFuhUou
	 eUu5Ad3vNUpFZVIcPVkgnuG2/rRMqnhJqzlBWVS0mALEBS/Fv5isEZwiPCZCwvH5SUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
	b=qeaHM7fihDtPkJpgfGSBu/GIWx7jSvrPQslY1nHNFVXNoaBslzm+pv+NzryCYU7sFtTp
	 j2Chzz6JrWBVpiCQvwIB6ZEfvd/p7TSnulEKvYtSs0nyQQNv9x+brEQXYJO2m6bU81Apk
	 Fkvh0lv30weCMX6gK2WWkq2UjUO3vsk0jb1ACoZxuZeBCQKCtQggTWjZ7YNC+dqQkE0DB
	 Gid89FRu9VIhBCtV2Ij80ZaDalAiKhOT83G8+fm8ILNMD4t6Gc6B063LdQjlxFr8VWBiw
	 XaPuKgfnAiaKLzkvlHOidanF5HTDz1p+gOLTvAoUQwKXx4VGQ5NOVmjiruBK0ZhDFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=dQzjR4P4;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047E860A262A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047E860A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=dQzjR4P4
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f53ed6a424so21409175ad.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755887; x=1798360687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=dQzjR4P4ZLqlb5RotXdVZx6BlQuX+S2a5zQ/RXaLSD6U+NUZZyrAkBLxNuMAOH7VCG
         q18DcsjiRh+bvdUIA4WTjBAR/FWl/NZj+4Yjlot6XD0cdSPCY9uAHtkXc0toyvT46Vkf
         MYSjmdze4P9uq2MrjIKbJYbfbWxg9c2cPv2YDoOSoRzQSFu+wEUjeR7khEzVy6yzWxW9
         oWSQ5x/RWm1vrO6eipDkwe7HFLoYKoWQdSF94Nep29WKpiS981nNmaoTC8JB1PUoSDWs
         hbCA0XaDetUGYrCq0UzCyV3BDMdxT2JynW0seU1VVrwY6RMY9JKCe5VHoFbvoB6BJ3fE
         HWaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755887; x=1798360687;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=MxLlHmKTZ3UbBBPBJkrEQkdhCxJUAkn/mNa6TYBSWBc1brFCJjLlQ58iZrXT6njBC1
         KDB3+GsQx1Fj1ir+kQNBU5SkraeTBvDfH0dL9oAG83t1o5OYfSVpbPgRQ5UWikzzeEi4
         0h3CEZadCHzwzLnjKUXxl3ZRMvkv7yJpvZN1loi2OMlZcX5t/ueuWZY6QMNTn7rJpXvs
         rqKufJjhoiH9zpISQz1Ca0sCuYJNdt5rnFXXhEh/EvOoLwz1opZ7n0E+0GpEA6B+vRiF
         IqfjhQGVeCNaU1ahBH53zSC/PlXrFMkh5Jya2ErI3mwk4dvY+pkXQx9skPmwdB60Yi+/
         SDSg==
X-Forwarded-Encrypted: i=1; AL+hErFK5nl8OGbmfk7mbV6BVCX9CAIrsakc4RHCo9hBQuZjxRVCrVrxkg7D1wMwEzdzHJJMpVou7xA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCCVuMLTgvMcCwPZLn6LPc3zy1IN9JIfjpeWDhZITn/I79aDkR
	xv2p6ICbo9CUy6oBArUNICptkvAlRO4TtBQqu4/YgZ6mkoDGg8eisjR60VIlF72o1vU=
X-Gm-Gg: AZFdTZd88M1rVnQJYZwGICoeBBeZFNeGCMBiD01KCj/juh9dCnINswm78mrChgZ7fZM
	59XUHrJYcVS7ohWZkuvrLZyFk9KoMVP4NaUzbCGhqw9t/QCgFce5lXk/gvtyZ13TbXmgUF8FaB+
	WiRgoovMimozp5lM9F/847sc1bW/muuormi34Bxmd9GHiLg9niYzh20O109TaEsirEpCHUe1VL2
	MxpoSmfatq7ch9kTxnD+y6SJuw5fR8Mq0KsPn27bAqrUZ+3WM7XqGyQsHmpIoNuV2NV50ptNwtv
	kGz6KwbFHErUSlMolWwt6tR4mSfLLfrAXyh9jrWcSBhOJvElcEAiiQbqBPRysqusccb8Jc6kwSV
	d+eQCW5NvAQdBRuUZnRRQvu24zHENIgP6ZeFnUsNke1H91uD219sjeOHH1cCaOCzuT96ID6A+fC
	EPkY05Av0VW738Jh7bWKSCEsfAibz8EWjgOj7jw5AEc1V2zTmG50FEfgqWZrWSr6VTkQTfZkoNe
	xwtCjVVjfoZxc638Y6rmwQydNvt92RXBaUtrn9XjsLOURsjKygEYsmhE1i2ssHCARkljZ9ZgLGR
	CdpckoesJqpU/uENcEG7SmLrIcvI2stXMP8Sxzrkdc0ZXCCs1c73owOFcvHqdcGGIN++Ky/6CMp
	8Azl2zpXi6Tz3MYgxAkM9heseN+8iF0CNfZc=
X-Received: by 2002:a17:902:ce8b:b0:2f5:8a21:742d with SMTP id d9443c01a7336-2f58d21f4c3mr34274215ad.64.1797755887500;
        Sun, 20 Dec 2026 00:38:07 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 07/11] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
Date: Sun, 20 Dec 2026 08:37:58 +0000
Message-ID: <20261220083800.1-8-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

