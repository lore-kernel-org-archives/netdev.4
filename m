Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945510;
	b=bNJnNAqTfxbCgf9+wCMBd+b0RqHVrJUHKXXSlZXhg9BDFPOESMs9Ph6sepkhVqutt6lr
	 n9Wetx7X1WO9cSDZ/q/GC0G0tTHrtP0CtcKrAAYmYXYJj5Gs+U61zWdbudJMEc81p30FJ
	 ungfn4Ea7W3hPJbqPQheConqKMxsxziR9xM8YWDYuwBFW8BVRiKTr0wZhcOhlHr7QeYo+
	 f3jO30aeNDm+ErEA+JlW2i25H06iDHCkTdWvruvMJwuwSrXnVEGVaXfI5dkcfILGPwIa4
	 ajPmUgKi0fJ6ex72t2puITelTNrNbEsDT7WyznR3zMVfTntBqbgo+yiATFh69fV7dbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fs/FaxkpcWnkRSdUj7jLS8IK2bVehHYELrcyHrXrLmY=;
	b=tp7UbAig3jezaWKhEQJ8Z7sDR6R7L7AadS3XffH5xJ1agJq6YAeB8Cz+NZ/SostQtYyn
	 bt0XDpFs4KX4hRmc1dfgsdnsXvR45Lfx01pqBTjk2HT6b/vTDnA7TKgkowOlLuoPz77CY
	 7wIrJPcVQHB5k8BCsZDRYWv1MmKLguB1G7iP4y0biiG5akyCmjmLdqrQrBbOHIb77he+U
	 BbxFLipjEzVbEofzhowb0uPlU31Ssr02KZzynUj/2TVBO37rA9Te/e/g3+J5ZRnn8WdNI
	 dbs9ADUL5cZEbBhqJKBu/iLI5gcb8+pO3rSFuA5I63nV21sW/eJHpuMiSXUDc07/5Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eS//yuIe";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7912E606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7912E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eS//yuIe
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso7519365e9.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945509; x=1798550309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fs/FaxkpcWnkRSdUj7jLS8IK2bVehHYELrcyHrXrLmY=;
        b=eS//yuIeZO/EvYTCXfeXr80bqImTvsoPyUKb5AewXiOwlTxL+FCWSu4kmsPt3lV4Pn
         XKnLWhEB8AJNuNYRu1P7TfSNFyWP7BVHVcx32pyxGdce0TbKNW8yPovRZEI4GslVGavD
         /20qsVE95tgw3yWs56Bp4hFxmzOSKQw7DBiAKivY0nHVsn1YLima+ItSVnLpWaCSEM0v
         lEKD+7e7CS5lwirzCOT2p/Cy3lGCEPrwFFShlfE9WJzQzO/lhlsAxqeqEKD2A5eyBC4C
         7kbH8w3vI33w33r4Jw9NU4LkJeEu2KvJ9vbTHLHD+mKiV2DaK5Oe7ixxPC3lHZHEosZs
         aOwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945509; x=1798550309;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fs/FaxkpcWnkRSdUj7jLS8IK2bVehHYELrcyHrXrLmY=;
        b=Pq3MzLDrRixGfQngink39yIWARiGE1pg+Vq6dl9BU55QORgqmdG3c6vIk8dECyX5vL
         BKqzV/yxs3L3oDf4U/w6ZmXzrYACZikRpkd/ja9rZqHmbJWTwGijIsy3XkoUKPV32N0k
         VgnBaxbqhg/pKwoLqyjysn1q1warr96t0DCd74ZsLjNXIp8tF3JEC+m6hV25kCxcNLMh
         eODWMy2HlaE67QqQxkLkwqSEee4QfKHeMgXk1PCabgnEkKN6pMYCY+CuzwwABlz8NuvK
         HqF0V0qotWegOvC0klCLn6EoTvuIpN8SzIIHveHixmNEdty6FF+b6lk2pM7D2Ne4PAXG
         upWA==
X-Gm-Message-State: AB4q+uE2giu27NNJRifgRokdsvYWcF7e96FQiv90j9odgbxyydADsWn1
	qICdx8O+Hwb3xfGVDoQ6g5bnVrbEwnCY4ddG8cbJScTNT9KQwjD7Rtco
X-Gm-Gg: AZFdTZfWfqwOc8+ziTFUODaNzGikXodoQLzQrFrS9G8ae48knwMAlMozubzcrpI0AyX
	0yABMXEX1aJMNEZCzUFMS1m8seFy269aToekYXvZCw789d/Iskufd6ufKWaRImj3TC75csGVtML
	3ievxRmMxAocDVGhX+yMHL9+oEWZwZ3NRAY5Y1KJMIxCZgaV78l2J63lkpaQFC4NdSHPLaophWn
	JkljxIUoae8uH6zp15y9hKv87kakA8LGgNwSKEJCmwED7WTKeR0iGTn1wZNqMvVRRVVmm/56C1A
	NWFIFYH6m4vASCNhTtYw0ItBI6UBrggPQ9FMIDZeEjS+ESYsDNVhag/OZzMeC8j+EEBJUjiI0vg
	MZo/5ejhWjPVCvMC6JttwTdNKVvEDVWYWk2JmWwwvNhj5oWSG7wiFcUNSL019R3JTYh6ZK4ScO6
	r0lysFFO03r2G9+uWSSWq61WnNE2FGBotHZstlx+LnW7I1H3SiQ+q4smWeJ+G7E1A8b3nGFWl3U
	syaBWMLGXmu+3aHzd/M5x883yWYYNB49jNEGS9GYWNvluDnMZsuw5o0UergchybX//3wH9FBAU+
	9a2YszIGP2zSuHJ/4/+ghp45QWU7AOmsrgzJdY6XCivlIKKov0nSCODYelOOutQCvNoIpdJewdT
	XFRb8do0EmhyZWIhGItU8EtK4x2QY4gK3
X-Received: by 2002:a05:600c:468e:b0:4bd:c852:6e2e with SMTP id 5b1f17b1804b1-4bdcf8ce5eamr41989645e9.21.1797945508747;
        Tue, 22 Dec 2026 05:18:28 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm288204645e9.14.2026.12.22.05.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:18:28 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Tariq Toukan <tariqt@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH net-next] net/mlx4_core: remove unneeded local variable err
Date: Tue, 22 Dec 2026 14:18:15 +0100
Message-ID: <20261222131815.49288-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Remove the unnecessary local variable 'err' in
mlx4_SET_MCAST_FLTR_wrapper() and mlx4_SET_VLAN_FLTR_wrapper() and
return 0 directly, matching mlx4_DUMP_ETH_STATS_wrapper().

Found by Coccinelle (returnvar.cocci).

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx4/port.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/port.c b/drivers/net/ethernet/mellanox/mlx4/port.c
index e3d0b13c1..d4e3cb906 100644
--- a/drivers/net/ethernet/mellanox/mlx4/port.c
+++ b/drivers/net/ethernet/mellanox/mlx4/port.c
@@ -1800,9 +1800,7 @@ int mlx4_SET_MCAST_FLTR_wrapper(struct mlx4_dev *dev, int slave,
 				struct mlx4_cmd_mailbox *outbox,
 				struct mlx4_cmd_info *cmd)
 {
-	int err = 0;
-
-	return err;
+	return 0;
 }
 
 int mlx4_SET_MCAST_FLTR(struct mlx4_dev *dev, u8 port,
@@ -1820,9 +1818,7 @@ int mlx4_SET_VLAN_FLTR_wrapper(struct mlx4_dev *dev, int slave,
 			       struct mlx4_cmd_mailbox *outbox,
 			       struct mlx4_cmd_info *cmd)
 {
-	int err = 0;
-
-	return err;
+	return 0;
 }
 
 int mlx4_DUMP_ETH_STATS_wrapper(struct mlx4_dev *dev, int slave,
-- 
2.53.0

