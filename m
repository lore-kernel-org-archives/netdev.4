Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434331;
	b=sTtQyA2AldE22GXjuH9QI9P4e97R8koQgl+6/lF+nqs/gZW9ZGSPixll4LmGBvwwCtDW
	 ePJTjMwg25gxHdR6SBPoCGHN1AXL8z1gk7K9xwwgyQKSni9I6i//lyAi+OrzyA56gMeYx
	 AUjudzLwQijoGivnRMUJtc+Nr+5cDSW799A3iCqQOblyoEoFFtpYv7KkUqJ82N27OykZm
	 NnfRqXeWVkp9j0l+QYnDRzETV9mNUNMl28M9K7pLIAynATu0TEZpSF1T7qoNmAZwSYT3o
	 sEVy5B1v3k+FRiAlfaRzQJoJB6wzdI/is3Gocfc8iaY4UldCUsSeM0JQcxDLcU0/IEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
	b=krogTaoorSWZxoSWuJEy6upgh//hAoHrM6mUzaNzg+raFl0+7etHwPnwKTnmQk267tdp
	 gd42+GCx8+NG3HwxFjYOYzQ0+K+cjS5OQ/6ffktV5uxOg1S5bVkyJnV7fan0NAJhnPo40
	 G4QN3ugZcW0eP5WfxHSDd+CfVCAPD55o61h06yxLZ9s+32Cjrhi/UnoseJ688xFvyv7JC
	 RejJdy9hMXkdnNsKP3PZ8GE2THqC9/MkE2Vl16nL2Le7QVvsir3VyByyp9x13fHyCmkiY
	 Cttc60D66yNqa5If1qF4/2hetYIar21YauC3BP3WXV9z8t+o55AsLqORaP4V5M9ZiAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah9nnHFK;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F95606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F95606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah9nnHFK
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so952278a12.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434331; x=1798039131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=ah9nnHFKOgqJwkwyGHJv1i1v+R2IHhqoQu04xU24hS3tguBI7fF1178r6Hw8dI2+dv
         BQgfWJ8K6EAMp1dTA86JfywxR4MnAyC5HEzB6IR9L8LfWAUvlFLfXRQFTTOH0LuxnIzY
         RWsQl4J8ShgJyi+H+Yl9g5l74qW/Uo3QaIZom1ujWGcSf8NIQ/0MHDFK6jcxYO3B6L84
         voGmxcoQjNMDdDilOQr8/N/rgFLr6qaw0rDVaocOWZdsO8lIH+/2FAfFnXhwfLpgkK14
         5fjbsh+k9Ttxv+Aq7e1GfgnpniNEiy1EoT1txr7X2CUuWowesr+nVcQmpSnQHxNw63Hv
         ZO7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434331; x=1798039131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=rdDq3kAURbM/lcG74DBUh6z2wXCxyVks5cQGyXPIxYbQZyXNes3IusgZK50BJHCrar
         BpBVihfuqKfcR4G5YBRBWSlGbC9ADKRiZwZT4+pq28OF38Gy2OBgBWOC5PYYwPhht/JP
         6cDC6S2InCfZSbSKN2TlajN1vQK3pvCQ/L68Yj0xWTQ6zQFpL7H4NoOx9d/qufIoPt8y
         ++qi8Ju137lU2ZSej5aeVt2rMoSP9Z0Mve5KbrgFKir2v2TsfUzYs4Ffa3qpLjjhWvrc
         8hRqu6yCU/KM/opz/BG/QOW9/0flhfl3RXuQORJOPgtrOlkpZEdgjbqnJxpl6+5HyA6w
         5NlA==
X-Gm-Message-State: AB4q+uFFiJNzNPBsvenS6QpY8y4+4uMZTbJb7/vLZuvPP9jZEo600b7f
	lWxAZu7Mmmjsb+W9qV1Gz9iP1S4QAopZLOANRMhD9pu7OSUdeV3/SlOq
X-Gm-Gg: AZFdTZfxtUauX3YVK7v/ankJp6zaH8dP9VHzalJmLza4wT0MKFP0TPIu/3TMEA71rBe
	S2v+Lqunn0q6uXcMHUt240B9PakFcONFeIRcMVp+mJuaxGTcwEs/I7outTlDpKGe9TJ1E9H+NwU
	PfCWNb9ViDN7tA7ovT8B7DTNwgRqdQluTgeNKX+iobutKfg6Oci71RnHMd4eYNvnhN3eLb3Ok+C
	57uWB6z7Sy6w5K3bSIHm1Vk7PlwIn4xbrrdI1rPS8xw6VwMVZu9nIjoSGgQX1wfr2aDpbVDkE9Y
	IoRgQATGcQuqFc0z4Z9l3+RjbA3b8CTlOEFzpOT7BtV/ijJ2OjlVkyMSFSJ1CCo09ARwCU0VGlK
	aZap+NuShD2NPR/iXUZiGphyAQE+53cyWKCxviUVOYCYn2q5awkgxsjd0GC6xIAe/GE+YpMWIzL
	Li/DeerhZ+Zq7H9JwADyRpMg9mnDbOx1BD/rVmBR8eCaq7sH9q/pX2X8w1kLgQd2l3FQ/ciqrNj
	6ncNHEgn1JbU/QZttvcvDvahNPrnnfZ8TMXqgmcOgAxdOCbvc74MDpaECsxDdrAcJGWQ349pEFo
	zIsZ3uYDRDBn3Rja6w/7fZbP1QBVFIVfJyMXtQceNsVkxyO74yjTfyEzNUhSlbbCuJTQ4Cimyql
	sc3JI
X-Received: by 2002:a05:6a21:e101:b0:425:9228:aea0 with SMTP id adf61e73a8af0-4282fffedaamr2960239637.38.1797434330725;
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 3/4] net: ipvlan: Check netlink credentials for cross-netns lower devices
Date: Wed, 16 Dec 2026 23:18:15 +0800
Message-ID: <20261216151816.29692-4-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216151816.29692-1-samsun1006219@gmail.com>
References: <20261216151816.29692-1-samsun1006219@gmail.com>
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

ipvlan_nl_changelink() and ipvlan_link_new() check CAP_NET_ADMIN in the
lower device's netns with ns_capable(), which only tests the sender.  A
request sent on a socket opened by an unprivileged process in its own
user namespace can therefore change an ipvlan whose real lower device
lives in another netns.

Use rtnl_dev_link_net_capable() with the request skb so the socket
creator is checked as well for implicit-destination messages.

When the device and lower device are in the same netns, the helper
uses the existing upper rtnetlink authorization. This patch
depends on both preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 7cc9f7003a96 ("ipvlan: disallow userns cap_net_admin to change global mode/flags")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/ipvlan/ipvlan_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index 6197d431d71e..9691c5dae156 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -507,7 +507,7 @@ static int ipvlan_nl_changelink(const struct sk_buff *skb,
 
 	if (!data)
 		return 0;
-	if (!ns_capable(dev_net(ipvlan->phy_dev)->user_ns, CAP_NET_ADMIN))
+	if (!rtnl_dev_link_net_capable(skb, dev, dev_net(ipvlan->phy_dev)))
 		return -EPERM;
 
 	if (data[IFLA_IPVLAN_MODE]) {
@@ -613,7 +613,7 @@ int ipvlan_link_new(struct net_device *dev, struct rtnl_newlink_params *params,
 		struct ipvl_dev *tmp = netdev_priv(phy_dev);
 
 		phy_dev = tmp->phy_dev;
-		if (!ns_capable(dev_net(phy_dev)->user_ns, CAP_NET_ADMIN))
+		if (!rtnl_dev_link_net_capable(params->skb, dev, dev_net(phy_dev)))
 			return -EPERM;
 	} else if (!netif_is_ipvlan_port(phy_dev)) {
 		/* Exit early if the underlying link is invalid or busy */
