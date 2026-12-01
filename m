Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152402;
	b=xPXupsgXPePUegNxrMmOMQhks3T0byI5ho79KkFbiLJLodhzSmVMfyJ+0RDEKVlRhPk7
	 iFPuzskcIWawgikLC8dN0cvVFajuR/QjXBBPepxkD0y2jLTFzNBxKXC+WUoxzV7itPzxL
	 pjYHhBIbDaEp53xUatUmlHr4XZu+n95meNUwcUwJtLGdcv3wyYgwcT9Kd9QhS2qqE+Dn5
	 FXSsRBe28SZDgUhYLuwePn6jziFHuGHfOP1ESjuvz4pEy4jIicsFxBFWXp73PhTUU97t4
	 98hGpMxgpwZ0oSrSVAJ5mXtnfGM0wg9q+77uskGQjgdsZyuB2ujfYkur22yZjoWWLVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152402;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aWwLgZNz1AL9+FMkHTRuh7ms2QsX2N8l+rLnOtPFXQ0=;
	b=PgkD5AbFzClH9zUJKURUPYqduUnBPKz6fQHPcZzJftMkxo6JUnas4oNA8XDxeCUtkzYt
	 g00PA/jBkzQOAqiv1zjmftGm8UhJOK405Iba4GFUk/4ZH1kEhi1xnci70RpqCWWVIrfL3
	 DWqlSbnK0KLcDXISCtg/GJF1bYby9IR+S9jB47tfSJvH7LRqulznsw/yeMY+HZPyAS3kC
	 pUsrF8kg8ZCwpm963Geld6ZQy8O01dek+vJbKq+4gsfujpigiGumrYtuceNQOm5N+HsHx
	 M4+WCmMa2xpLhwR/LGati8eY5qmDpvBMSvPMDP0ie1CDtPKJSBB7mwjdTsIBCXlauGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITAr0Q9a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D247F606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITAr0Q9a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152402;
	b=a3T4tVFCWc12hRusHZz6dis6T8vjYA5sPq3ax9J2D+AOAUFMDN/npuQipTc2mqtPOHe1
	 UJSwMtiPcyZA+coiQcpA0woTL2eCC4ZcSbrL9xfbbT/Wz24Ndli8yjkAnQZUKTeTdWmPM
	 rnbRI13pZ8ddSlraPoV/UzzlBifoP6CohFQRCQ3El5UZPNB+2/KLxqELYvBAhi4hAVeVK
	 rmekSAjhlrCTdaO/ltA4ZNQ4agjD4WyXDxwSgQyjRKChL92T5gdGBiJdsfKMI5RD7rKzJ
	 DBzszxHn7ZHwlbS2HmkcC7XEXwdNXF6cUQtIJORhdmgg4YBPlMOM51FK+W3MtjwKBCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152402;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aWwLgZNz1AL9+FMkHTRuh7ms2QsX2N8l+rLnOtPFXQ0=;
	b=xq6UyNmstGwwvOAOepb1IBF9A3QRwxVu2noy9um19y8Xn3I19A8wYI0DIlx0NbDl8PRR
	 rZgExNYBqYHgUoHb6UhSaNr8tSpS9YHjdDvfSxixBNAYC8F96GoatM43+FMziOOZwxo3u
	 DYBjbNaAcjPdJ6AtDm4B07gvGwNgYkm02SEC3KJiF1LcyNiq9VIXfdA9wGwCtDteOi6+4
	 tssMLJdAgm8PDKlKo9XLH0gAj+4iPcg+wZmFXLz6RnM68I6WgO1RBZcIfArcarK/hDt4g
	 Bb5+PfLhkMC27xTGqpBlZ4dcPBG+qv33cHiFc3mIm+rHI+FyfbeiDZItcIZ78iWatWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 989521F00919;
	Tue,  1 Dec 2026 19:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152402;
	bh=aWwLgZNz1AL9+FMkHTRuh7ms2QsX2N8l+rLnOtPFXQ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ITAr0Q9aTOXo8oE+TzvAMNywjpDh5WIMV1zxDRfzLZkV+/U5CbcdeELOQZfpZjDLs
	 NOL3M3li0K947JasMU5UuD39v9asHGSFWJFub+evPo6+rYKJnSVlvesWvAVtX1hBpH
	 iMiJwCKNOFORzGjU4q+6lK+h4i4jApwWrmUoOpUzbbNd4rJZs+ssP9GykYHkWLvuzR
	 7uLnvQOsl61SRnWXVEfnmSnh/fmnplX/gZPyu023mfh+GDgXBa1HPBDkL2dFu8dBFQ
	 6ry+TNOGZbvAKvaiLWlJDVUoyLfKRIoVGS5rzXFpRkuGhQtEfOOsHCk5vl3iCPQI8A
	 vVrez31kVpbeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 264764EF94;
	Tue,  1 Dec 2026 19:13:04 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:02 +0400
Subject: [PATCH net 3/3] net: ftmac100: release the memory region with
 release_mem_region()
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-net2-v1-3-53345764a1dc@mbzuai.ac.ae>
References: <20261201-s2p-net2-v1-0-53345764a1dc@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-net2-v1-0-53345764a1dc@mbzuai.ac.ae>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Chris Zankel <chris@zankel.net>, 
 Dominik Brodowski <linux@dominikbrodowski.net>, 
 Po-Yu Chuang <ratbert.chuang@gmail.com>
Cc: netdev@vger.kernel.org, Max Filippov <jcmvbkbc@gmail.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152382; l=1555;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=FeAeraYRJ5CSpzt/pXt8uX+tPLkxNjalRrfGetsqsKE=;
 b=UZkq3NJ7jlfd1XMaWBJ2/MtJUsEvwFNjmRDQy5zkKNMPIf4oWKqENL61KXd4DTN5iQrW8e8nf
 EafcG6ZjSE8BxVRfg8jhVTi2Xy7vYYIX8JHq6/KOkwAJKnapVeC4Trz
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ftmac100_probe() reserves the register area with request_mem_region(),
which allocates the struct resource it returns. The probe error path
and ftmac100_remove() hand that pointer to release_resource(), which
only unlinks the resource from the tree and does not free it. The
struct resource is leaked on every unbind and on every probe that
fails after the region was reserved.

Use release_mem_region(), which removes the region and frees the
struct resource.

Fixes: 8d77c036b57c ("net: add Faraday FTMAC100 10/100 Ethernet driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/net/ethernet/faraday/ftmac100.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftmac100.c b/drivers/net/ethernet/faraday/ftmac100.c
index 40ba001d4b3f..1c23029d9e17 100644
--- a/drivers/net/ethernet/faraday/ftmac100.c
+++ b/drivers/net/ethernet/faraday/ftmac100.c
@@ -1209,7 +1209,7 @@ static int ftmac100_probe(struct platform_device *pdev)
 err_register_netdev:
 	iounmap(priv->base);
 err_ioremap:
-	release_resource(priv->res);
+	release_mem_region(res->start, resource_size(res));
 err_req_mem:
 	netif_napi_del(&priv->napi);
 defer_get_mac:
@@ -1229,7 +1229,7 @@ static void ftmac100_remove(struct platform_device *pdev)
 	unregister_netdev(netdev);
 
 	iounmap(priv->base);
-	release_resource(priv->res);
+	release_mem_region(priv->res->start, resource_size(priv->res));
 
 	netif_napi_del(&priv->napi);
 	free_netdev(netdev);

-- 
Git-157)


