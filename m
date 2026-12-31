Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739747;
	b=lTJmniVdKPB6hPKBrBPB5l9+FgrJs6rMaukwc2lDQikDMfpeF13oaDwB2qV6hYsPcojo
	 C3A+9iO1PSINfxc9lMxQ4OZkbvzFxcH+2jm0VlHSNcvf/tSnfuwaBdq1n6L1jvO3lxcH4
	 eNgKn/B58t/zXjcTGiELxdjnI10gibXUZQnKv0fu8HA3zfdR01tx+C3wIyUyQSGpmgO/F
	 0GFOz0VeL2nhMUPfvtnTxgCCDv+XEo4xF8RPJ4nl3Dj/ARL71xfGIiX37OZsfsn8Mgp5U
	 vwa5xkn0DknNiWj0jdaUQ7MoUvRPth07bRiDIspFXvX2WOq7waWyrEknN1CKCyQp0Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uhNaE2jts1qbCwFzvJJ9MEVl2QreDndnnyb6oE/8/F4=;
	b=ZHoIuhIN4A9cD6C2KZ5rDdcFftXjUwoL2UF6rW6WHtXgXA6WXYJPIN+eRToZ4+N18YGH
	 rv24buoh08VSOxiYmp4uHBcNCenGc7a6BMSv/CoMrpy9XTl6Fsw4ujR4f2Xw34ArorLw/
	 OCZFXNDRd6oa3L7nCcJQmyO10qlb32yzUeFcLshmXYScsqpnuViHaclY/DWFeXDg+eRTS
	 dQ0w0qfwKpUtMKi1GXKT8arIgfBILqaR/67sKpfNnEkvga8TxPFjV/6U/JQsSCZXVtdPc
	 WG9YThWJ2BFlzBrbjxT3Ce5BxEsXcSygP8iiFb2GrlCkiAz4zf4MyvkHDFmLdJ5n+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nw5QI+/1";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5623A606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5623A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw5QI+/1
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so11086755e9.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739746; x=1799344546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uhNaE2jts1qbCwFzvJJ9MEVl2QreDndnnyb6oE/8/F4=;
        b=Nw5QI+/14d1D2aqfvFeED57XKLJCBKVparHg9dFAkTCE5x+Ebxbf59hhax/P/YZcjq
         ok9U0G2LxTKSg7ALOgwP5Okopy8VZ/Cwn24daXmhp16Z+tJmtjhy6hkao8ERw5ScGvQ6
         TdgplUSr4s2GGgD0vjjz1Ek55rpBPP23Vxtfy+ninNSkWYxiTn2L0J84c8LzL7E998LP
         uN3xPGpE0AJ1AH4So1NaVVzlmffiJ30U+5z5RVaoWys3gGX63Naer+q6M1rdGWt6y6R9
         9oNp2QyZhwer4aOAaifeF2reHHnfnu0UaO3vEzjI3oiWF5YpYyHeINtzazuk4f/xvJqC
         VZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739746; x=1799344546;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhNaE2jts1qbCwFzvJJ9MEVl2QreDndnnyb6oE/8/F4=;
        b=tn4u9W5PQjWg/+H5uHPNJaRPs7IiQi1OAdRgQUpW8J2pbl587sZMjELhEWpAD2Niiw
         SR4bnNJjAZs1ottJXOUwrjBa4nSCZuwN9AjZH7gUmhuw1KauHD+3pOgJ3rHrhq1AbSp1
         sZBt2xZYxxP653SS7evSqMwKaOMCF/7S+g/IQEEZ9nbOylI8fV9FzE8v4au01p06WjeN
         DRNEOZGU1CTuS0vDrpbHQHDwzphf+CuhokE57+z+Yppj5fMvI43+Hkmhyxy0nryu7I9j
         SenMU+RSxmZemhSV2UPYNChzyvwShxy1yfwnUJhIVX8QkyBVOT5UUM1r+yAqKXxwIiKQ
         BtGA==
X-Forwarded-Encrypted: i=1; AL+hErFylWJs/vt3v+BHKp0En9ZGAahGbVgPar6DJkcyYrH5ib0i+kdGQvjQjQrD1aZpg+965mhEEwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF341CYmWMv3B1euuQHGH2fFxqxAUcjCd2bWrfZhDOZ4bN/n6Va
	1AMzceOkNd7zKe1ucqfHK5WZSOAYgGGBk786aBGjdPRENR3fqbTq1tEF
X-Gm-Gg: AZFdTZejJwFRnIE1buN8VHbXTooa2KcVDgVMbbVZcrdOYNATG3nv3sXTTEiwZAsLIic
	oPtsbfJA9IFXR9Pe3jZc9G50ro448N7TuSKNGoP4RjjgS1kXHbCsfxXBPNKMJGxV8XbrZOa9pRj
	A8Sp4UW+xDMQ4X3U9I+/qeRz9wwH6kzrWTLN+4Nz+CRkMZ8wZih7HlmOct1Q2/UrPpXR010A01E
	9N61s86bCRPHGo5/Za+RwUVzfOfxhXLJ81LhYF3UA62pe5DPg9mWuNVgmts0pK4NgdkAHbZmJlr
	bC/P++AKgHD8AC7g/7wUjoDCF9mD9in4sbyiDdEwKkVKZpIK6Jn+biyZeOj+mUVwfX1pwguYYyD
	7801bgG89srNannv2BAzNiHJhe3hWdfYQ5QPQIKnOzxc+yA+CHLREDgk5sfP9wkmnPHjNhu25ZA
	4Nl3rE8Lxcv+M1Nqp/hh0hw0i2SztKFhdtvxAvL5pvUNOU/Tdk8XhXu8Rfg644fenYP7tDVx/li
	vuV8nyMz4jHO7Wn5Y7khbo924bd2Z5YcP+CRqCxUy5BKgvEL3dz8sKSCjHs4eVPTynA92d+L2pm
	TkNlBCOlRhgC4UUz1POz9tDIAvdoqgRDPxR2E8X5ZoL9vbte
X-Received: by 2002:a05:600c:4ecd:b0:4bd:c862:b807 with SMTP id 5b1f17b1804b1-4bdcf8ba12emr453850065e9.8.1798739745825;
        Thu, 31 Dec 2026 09:55:45 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm641499755e9.3.2026.12.31.09.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:55:45 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Mahesh Bandewar <maheshb@google.com>,
	netdev@vger.kernel.org,
	Matteo Croce <mcroce@redhat.com>
Subject: [PATCH net v2 2/2] ipvlan: free IPv6 packets when IPv6 is disabled
Date: Thu, 31 Dec 2026 20:51:00 +0300
Message-ID: <20261231175502.432864-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231175502.432864-1-omermetekaya0@gmail.com>
References: <20261231175502.432864-1-omermetekaya0@gmail.com>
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

With CONFIG_IPV6=n, ipvlan_process_v6_outbound() is a stub that returns
NET_XMIT_DROP without freeing the skb. The caller expects it to be
consumed, so every unicast IPv6 packet sent on an L3 or L3S mode device
is leaked. A user with CAP_NET_RAW in the netns of the device can send
such packets with AF_PACKET.

Free the skb, like the other paths of ipvlan_process_outbound() do.

Found by Sashiko. Compile tested only.

Fixes: 94333fac44d1 ("ipvlan: drop ipv6 dependency")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v2.

 drivers/net/ipvlan/ipvlan_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ipvlan/ipvlan_core.c b/drivers/net/ipvlan/ipvlan_core.c
index 685b101dc9..630d3f9487 100644
--- a/drivers/net/ipvlan/ipvlan_core.c
+++ b/drivers/net/ipvlan/ipvlan_core.c
@@ -532,6 +532,7 @@ static int ipvlan_process_v6_outbound(struct sk_buff *skb)
 #else
 static int ipvlan_process_v6_outbound(struct sk_buff *skb)
 {
+	kfree_skb(skb);
 	return NET_XMIT_DROP;
 }
 #endif
-- 
2.43.0

