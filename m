Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257875;
	b=PmEMhLCAoaRyEXAMaPxk8ml/BkNeSbXBb+8hEFj2iCUsLwlLlzw5xV3JlNv/SOy8sMeH
	 Un185RlcdeWWgdcd2WoCdBgKLWE2LJ3+Kv48c8o44ycsrn2dhstmexdzUGmuXuNCKXD35
	 Rxvms6HHBZTxRy9u9+iLl6VCHVDSGyWWeuIlW6CelhA0VhPEh8PGnv1EA8HDSO0wSNJ91
	 Qqa+nqsixUnshLFIIHdZvffIH9EtAp8+B6dZGnRPi6HROXILjiKyDBPO3y//7FIDkKnbF
	 ntHTp5ccLio8bulqBjJkl6FTi7s+RliptttaZcUFjf+GfoSXM/1qMQUMEFJ0B5hsNRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257875;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8q4o6EXA4y6QBw61hPL735n0kCMRU/YQ2aCU5vm0uFo=;
	b=KNqD6JcyEoeMJETvVbwT4PZyfzyVyieBmC/xcx1k2Gx9im+HNrlxzq7lIrbyTUvZAuWw
	 OP64vt5cjIRAIOkBGn9XmbiWdZ8BakpEZWmS1lnbgrLh8hg4JDstyQxN98v+MtRd97hHM
	 SFIHvqIdoBxq13gXX6CBnwCU3ic8fPKtCk4hSlTR+SxgQtvX091839zwusKnl9DKWaj4G
	 LgBRJix8J81cX0wRrKkioQ+X6F5mOF4xHe0DRK44d3FwITDqc2uGhp235ncoSZcwkdAMM
	 kxIxe4GdMRkidYJywRvgiXo0ZFnMEoDgdKAn0GdY/lb9Nv/Mkif7zNTZWqaL+W52Htw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dI4EDgxl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EE6606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dI4EDgxl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43DE1F01563;
	Mon, 14 Dec 2026 14:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257874;
	bh=8q4o6EXA4y6QBw61hPL735n0kCMRU/YQ2aCU5vm0uFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dI4EDgxlkmSB/xIKmNgcltKV75gtuav6LACHwCLiTCCNorsmznpIzyQk2xQ9+Q84s
	 kmJsBjjrQtRaRNTKbTTglXDBy/kgp8CpDnuZ9+ewMUa/vNkcuQ+5IEWR27cW3Dn1D0
	 kb3F7pB1DewKt5pFw3kAJhX/VuHiomSw/aDg/tvwj0QNsBTR03/bsEfFmyAdpu+z6h
	 T3DBOzOR28Mp2b4PRIqX8n/VmXGjsuGXzkydVn6y1/A/EXvHzNWjxGMZ0OKnegrYTu
	 yOwGbhLHpn9QqK2iCl1PS5HM9aHxsj82nv9ZSGJDzco1rsdlY1OY4i5tuhqPXb27Dw
	 4mjtAwtmz5RwA==
From: Simon Horman <horms@kernel.org>
To: 2522445001@qq.com
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	danishanwar@ti.com,
	rogerq@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: ti: icssg-prueth: fix device node leak in prueth_netdev_init()
Date: Mon, 14 Dec 2026 14:17:35 +0000
Message-ID: <20261214141735.804600-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_CC61965B59BD6B3C2A8B8259BDE2F6511205@qq.com>
References: <tencent_CC61965B59BD6B3C2A8B8259BDE2F6511205@qq.com>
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

This is an AI-generated review of your patch. The human sending this
email says "Please split this patch into multiple patches; one patch
per problem fixed."
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_CC61965B59BD6B3C2A8B8259BDE2F6511205@qq.com?part=1
---
net: ti: icssg-prueth: fix device node leak in prueth_netdev_init()

This patch drops the OF node reference that of_parse_phandle() takes for
the PHY node in prueth_netdev_init(), in both the SR2.0 and SR1.0 ICSSG
drivers. In the fixed-link case it now takes a counted reference on
eth_node. emac->phy_node is released in prueth_netdev_exit() and on the
init error path.

> diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
> index 4a7d1a6f470b1..5149493a0bf7d 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_common.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
> @@ -1752,6 +1752,8 @@ void prueth_netdev_exit(struct prueth *prueth,
>  	if (of_phy_is_fixed_link(emac->phy_node))
>  		of_phy_deregister_fixed_link(emac->phy_node);
>  
> +	of_node_put(emac->phy_node);
> +
>  	netif_napi_del(&emac->napi_rx);
>  
>  	pruss_release_mem_region(prueth->pruss, &emac->dram);
> diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
> index c9659a3d40dc1..f483535ba130f 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
> @@ -1717,13 +1717,16 @@ static int prueth_netdev_init(struct prueth *prueth,
>  		ret = -ENODEV;
>  		goto free;
>  	} else if (of_phy_is_fixed_link(eth_node)) {
> +		of_node_put(emac->phy_node);
> +		emac->phy_node = NULL;
> +
>  		ret = of_phy_register_fixed_link(eth_node);
>  		if (ret) {
>  			dev_err_probe(prueth->dev, ret, "failed to register fixed-link phy\n");
>  			goto free;
>  		}
>  
> -		emac->phy_node = eth_node;
> +		emac->phy_node = of_node_get(eth_node);
>  	}
>  
>  	ret = of_get_phy_mode(eth_node, &emac->phy_if);

[ ... ]

> @@ -1791,6 +1794,9 @@ static int prueth_netdev_init(struct prueth *prueth,
>  	return 0;
>  
>  free:
> +	if (of_phy_is_fixed_link(emac->phy_node))
> +		of_phy_deregister_fixed_link(emac->phy_node);
> +	of_node_put(emac->phy_node);
>  	pruss_release_mem_region(prueth->pruss, &emac->dram);
>  free_ndev:
>  	emac->ndev = NULL;

[Severity: Low]
This isn't a bug, but could the commit message cover everything the patch
changes? The code itself looks correct. The subject and body only describe
dropping the reference from of_parse_phandle():

  prueth_netdev_init() looks up the PHY node by calling
  of_parse_phandle() but never drops the reference to the OF node.

The of_phy_deregister_fixed_link() call added under the free: label, here
and in icssg_prueth_sr1.c, fixes a different leak. It is a fixed PHY device
leak, not an OF node refcount leak.

Before this patch, of_phy_register_fixed_link(eth_node) could succeed and
then a later step in prueth_netdev_init() could fail. The failing steps are
an of_get_phy_mode() error, an unsupported phy_if, or RGMII/RGMII_RXID
without TX delay. In that case the free: path only released DRAM and freed
the netdev, so the fixed PHY device stayed registered on the fixed-MDIO
bus.

The patch also changes the fixed-link case from a borrowed eth_node pointer
to a counted reference taken with of_node_get(eth_node). The new
unconditional of_node_put() in prueth_netdev_exit() depends on that.
Backporting only the of_node_put() part would underflow the eth_node
refcount.

The patch is tagged for stable and has two Fixes: tags. Would it make
sense to split the fixed-link deregistration into its own patch? If not,
could the changelog describe both changes and how they depend on each
other?
-- 
pw-bot: changes-requested
