Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589679;
	b=YUhrBiSQUPgevMI3D5RHqFQumVWyP4jcfgXACckByZ33OrQSw+qW/+LaOcLdV9bM9LtA
	 75aIdirdCAoyVgkA69c5GO9I6KRZqRuDwaOOqyjHP+zf3Ef8qjQ4xx92gS8n/Eu35ulnM
	 8XT7P9c+48cuP6qt51ikHRu55MUojIp6NMdj0ouzWOuYzFQ19BsSGANUfX2O0DLkMMWRU
	 Ci63adulxnz7jpyQXlxl9tpvVPHrEzuG0uA5DFz/P/jt+iFOJm8w5UjQO5MHD4+Em3mbc
	 xOZBXFHR/Wh2BzRHNheWFKosyuDiowDDrudz08WKjJJ1yO89MrNQr6agIrcdUjq9Hmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gb5EY9s/stdQGBlSrocWG/7OZfBlX3naQ1uRn4O3QK4=;
	b=nUySeS0rRbPaNp58ot5M7LeSgxn8VVjEe8hf5+HpB5iIODyrT5uVrS/iCjYKVVW/XxNF
	 m8gd14XMd8cjw59oZx8o1UHznSg6Wx6RI4kQqoOgIZEgckQRJupSH/46CzMVFYtH9dvVB
	 +ebMwVhPpioz2meCPzIcChbQ67TThBmbMBxDkTeMMD3XL0r5gKJDiwK0+1HAEzZ2wwJhL
	 6M26kXSRy9SIrESVrOiOtRlOayqtvHjJtmpKWJ0AGE1Nxnj2XrH2pOlKodPPDPvLqAAEB
	 Q1njykjSTT9oSCC8xpAKgNs9wgiRkaQTPftYcyOpFInQAyXVubJGxK+DZAnJ5Vbi39g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=gXYr+jDt;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1086B606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1086B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=gXYr+jDt
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-5876ee16bb9so3494049b6e.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1798589677; x=1799194477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gb5EY9s/stdQGBlSrocWG/7OZfBlX3naQ1uRn4O3QK4=;
        b=gXYr+jDthaQBVZwvg7l817pR727IHslsnxcF8w20YwkPuJGQQoXoxupk8R9oCFssAe
         UTxWYgPQAwLI+tWYip+5anVs85XV/RPxyu+nBeGO6yZt2GGndhB19VS3vSqkuR2xZfHd
         xfJxIj0YALd5lvMZQbvBhgxfth3yrv74lml7Vw47bimeAEzcckqnxg0wcuv4zvLEbKP5
         6jebPn0kYq8A8zCnXdRVNKXSSVFIDwWqWPV0GsMrBPKDM/YrZchgsO2uzcy6T64q4nlA
         h/HnHClqmpr49SMR7I6fy4vPxJe0SP3pOjp4LH+ltr9pqvSJcCAg7uSdkQu96/cXx8bU
         bE+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589677; x=1799194477;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gb5EY9s/stdQGBlSrocWG/7OZfBlX3naQ1uRn4O3QK4=;
        b=CEMZqZvPkOwQp2xJIlYa49w/LKLQn42+Cvl8OHa0yFGoTlviPE2K0tNUNUAslbVQsF
         XuWbM6p41AGuW9aqho1GWyJt/TMF1kuZE6iUx+5+swLmDDU7NlImFiEUkCormwnSJ8Re
         GQL2jymvhGJXg6x3Rph3Nhg2H7cFQWAn3z50tkjFgrGsZKexbWuSPSqSK9AgVOYE0WHZ
         fCYyi0CDymQfWU+9PokqiWxj8EYlB1uYBlC7IJ56WAzBUfGgDYZwxjSGxS17jbk827H/
         lyIdXVhNBvdiQ9nC23CW/+BrBeJQF0mZiVmOz5bZ8fiMG0PYuBYzPPrhLLlCErhoGMsH
         ymeg==
X-Gm-Message-State: AB4q+uGKOO8iAHK6nJpdHi4kj0egaPcZTvbyncMo381D6lyH+8STGJFU
	sbTDybz/hVhqv2lXlulS9kLXPBbQyaGx6zlz4mYYKm0vbpS28Gj/ttvgyy/7tDc8JtE=
X-Gm-Gg: AZFdTZe63DS77ymOd5IBRBNlYpIrgCkR9i/B4cGQ959j7/0BQe16aKpQ0g3o3mLlRHG
	XYFF+u8g6Qf+gd6gyEDoWk9JgW9PazoMgNKjcus6/9BGFCiY/3FXH990sl1ZwSURGms20kHopVU
	rvyNyIOKQm6jyzQnISnjbE55lt+al/UjwFAypSLxu9+KCv7jKgdEdvbAPMUp5KaKSefwSA5xJvZ
	uXHeA521thzSltsj+DEhEWi96+8SRAUaCDM0knywWhNMKTNBvOeldTk3IMyFN96YDREkXFyv4bo
	D+k6TRYv4CPSWU3lKEBpJynO+Sp2PG3NRBsetHNpQPaT6w1I2PiFABMQX/cxR2DhadvcW3wjtlb
	1gIuEwvggUor+ULBPldvAfKmcbAID2qPLBC054kf6cqVuPaNRjfzEZpKfbHi1RyLK5FljiigSdo
	KdA/p8rDu7xBpmvJ3hNITEjbyqJ05skucMByS3PoKYsC7zvgGzOMUQw54tSjESX0arQc2raFEh3
	Fkk2YAOIE+KWtnTCfBXpIU0d+0wPbsXskJxVvsgh2yIctN3bwdNQISUrgINy/YGnyD7q0gDZu9W
	djLxYsYV7/2yEn4UtE+cer6qYqLUuPQ+cPhQmwkXY+3+L/52Eh4dGPi54uoTXDMa9oUmote9hJG
	K+CvmuqTvhtuOdB36pSEefn8=
X-Received: by 2002:a05:6808:bce:b0:587:a8d9:c7d4 with SMTP id 5614622812f47-589a3ea4799mr17933637b6e.10.1798589676910;
        Tue, 29 Dec 2026 16:14:36 -0800 (PST)
Received: from irdv-jinli.dev.purestorage.com ([208.88.158.129])
        by smtp.googlemail.com with ESMTPSA id 5614622812f47-5855fce4002sm23552129b6e.0.2026.12.29.16.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:14:36 -0800 (PST)
From: Jingyi Li <jinli@everpuredata.com>
To: andrew@lunn.ch,
	olteanv@gmail.com
Cc: netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	davem@davemloft.net,
	klaus.kudielka@gmail.com,
	f.fainelli@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH net] net: dsa: mv88e6xxx: remove MDIO bus from list when unregistering
Date: Wed, 30 Dec 2026 00:14:34 +0000
Message-ID: <20261230001434.1608545-1-jinli@everpuredata.com>
X-Mailer: git-send-email 2.43.0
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

mv88e6xxx_mdios_unregister() frees each MDIO bus, and with it the
mv88e6xxx_mdio_bus that is its private data, but leaves its entry on
chip->mdios.

Since the buses are registered in mv88e6xxx_setup() and unregistered in
mv88e6xxx_teardown(), the stale entries matter for a DSA tree with more
than one mv88e6xxx switch. Unbinding one switch tears down every switch
in the tree, and the switches that stay bound are set up again when it
is bound again. A switch set up again that way adds its new bus to a
list that still holds the freed one, and its next teardown walks freed
memory:

  BUG: kernel NULL pointer dereference, address: 00000000000004f0
  RIP: 0010:mdiobus_unregister+0x5/0x80
  Call Trace:
   mv88e6xxx_mdios_unregister+0x36/0x70
   dsa_tree_teardown_switches+0x85/0xc0
   dsa_unregister_switch+0x74/0x180
   mv88e6xxx_remove+0x7a/0x190
   mdio_remove+0x1f/0x40
   device_release_driver_internal+0x162/0x210
   unbind_store+0x9c/0xb0

Seen on v6.18 with a board that has two 88E6190X switches in one DSA
tree, by unbinding switch A, binding it again, then unbinding switch B.
The code is unchanged in net.

Remove each bus from the list before freeing it, so that chip->mdios is
empty after teardown.

Fixes: 2cb0658d4f88 ("net: dsa: mv88e6xxx: move call to mv88e6xxx_mdios_register()")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Li <jinli@everpuredata.com>
---
 drivers/net/dsa/mv88e6xxx/chip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index 2af7ae7ecd46..e57a60e320ee 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -3928,6 +3928,7 @@ static void mv88e6xxx_mdios_unregister(struct mv88e6xxx_chip *chip)
 			mv88e6xxx_g2_irq_mdio_free(chip, bus);
 
 		mdiobus_unregister(bus);
+		list_del(&mdio_bus->list);
 		mdiobus_free(bus);
 	}
 }
-- 
2.43.0

