Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192223;
	b=2gd4Ordv6mTk3bc6JjqcaFfZoRNkYZ08nBNorBKuD8/GKKGxV7U1Q7jeC074j5PEylM2
	 mo+LElhZ5bAtMoqe4VCAC9A1nYdWXJAGrGnwj6Tr+mVMuGSIFpQnwGZ4FFC2iDtUo3W95
	 VMg5V2LlfKRV22+VBc3ycI8rtq4hztCkwNB/JhTLpcGv5ouG7u/56Krzm9aI6ao+MW04N
	 Cef9eXH9+b0bPE4Wy4tf7pTGE+GANo3ablX+PeHrXR2dPVOeuXim0DRacXmt7f5PcuXZc
	 d2g5PYQ4ZOXynorbJNg7B3LUup0cz5EiEh2sgEYNJxOcXe9GRyfdnDSqEiY9AZDWQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192223;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=J0FTtk8L5mDJuVprG7ol6GC1ol4rmu2RBAsjA0HUqjk=;
	b=lJrcplvu30e+Wj7hi4UkAyC4pkHLJYsZi2VyZGGEA1tDh2sqAITxMRJWsr8NE3tXO7rL
	 sV5lE/kJ7ruW2b8N+NCUKu6+OFQf0m5k42qVVWr8atqgeTDPoO8O9UrNLSg9Hz3rweqCE
	 dXTPYhu4HkATZlb6VryT3rjwPLxScVUKyQxg2TsOSRKcviburPyjKQJlxpuVDLxjuaDCd
	 pSjVpPbaTVFU8caO5Me0taUjBrYSuF3pPaWMTQwN5USi+c+l4i65glMDt+X2jpHvOEfCt
	 F2sKasOh6DZcE1m2iGtPEz2carJPCL43nsMxnkuq3VSl2donTBqfwEErGkaPQDQDADA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i0PyC9l/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93F6606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 20:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0PyC9l/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF571F00936;
	Sun, 13 Dec 2026 20:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192223;
	bh=J0FTtk8L5mDJuVprG7ol6GC1ol4rmu2RBAsjA0HUqjk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i0PyC9l/fOtE5bN43rTdNTBJ4pOffVUDuWECSUeK56DIi1prF4xzCjrZAWs8SweyV
	 rnaAMFZ3wHt93s/5wPWijsJk/rcuX8+jVdTiNFexPS7IonZdw9Zu72SSNyfRX128wG
	 YtEcH1H+wtPbVB4MkJ0CmHpYkn0r1UA3oblPRVVGkglm9EL4eBj361vNcFUMR4diLw
	 vTMLr3XIV/XSLsovJoL1gad0batMJdUyTbN1gqWmRd/YgL0ywxrsPk5ZOtYwZSxnns
	 ijEuo7aXyRAbnXnrCh0en39OC/c5i+sUaVB4ZkeGoZOGovBRJu8bAfjAQRExTSoDXO
	 nCJQW4mHavvSQ==
Subject: Re: [PATCH net 2/4] net: xilinx: axienet: Check device reset result
 in ndo_open
From: netdev-bot+sashiko@kernel.org
To: suraj.gupta2@amd.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 radhey.shyam.pandey@amd.com, michal.simek@amd.com, linux@armlinux.org.uk,
 linux-arm-kernel@lists.infradead.org, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, andybnac@gmail.com, git@amd.com
Date: Sun, 13 Dec 2026 20:03:42 +0000
Message-ID: <179719222222.3136.17094043639808019235@kernel.org>
In-Reply-To: <20261209174554.547951-3-suraj.gupta2@amd.com>
References: <20261209174554.547951-3-suraj.gupta2@amd.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message of "net: xilinx: axienet: Check device reset
  result in ndo_open" understates the bug it fixes.

--

net: xilinx: axienet: Check device reset result in ndo_open

This patch puts back the check of the axienet_device_reset() return value
in axienet_open(). That check was lost in commit 253761a0e61b. If the
reset fails, open now returns the error instead of continuing with
phylink connect and DMA setup.

> net: xilinx: axienet: Check device reset result in ndo_open
>
> axienet_open() stores the axienet_device_reset() return value in ret and
> then overwrites it with the phylink_fwnode_phy_connect() result without
> checking it. On the non-dmaengine path, a DMA reset timeout or a failed
> descriptor ring allocation goes unnoticed, and the device is brought up
> on a datapath that does not work.

[Severity: Low]
The code change looks correct. My question is about the commit message:
does "a datapath that does not work" understate what happens before this
patch on the non-dmaengine path?

When axienet_dma_bd_init() fails, its error path calls
axienet_dma_bd_release(), and that function sets the ring pointers to NULL:

axienet_dma_bd_release() {
    ...
	lp->tx_bd_v = NULL;
    ...
	lp->rx_bd_v = NULL;
}

When __axienet_device_reset() fails, axienet_dma_bd_init() never runs. The
rings are then still NULL, either from the zeroed priv data on first open
or because the previous axienet_stop() released them.

Before this patch, axienet_open() went on into axienet_init_legacy_dma(),
which enables NAPI and requests the IRQs, and phylink was started. Once
the link comes up, the first transmit dereferences the NULL ring:

axienet_start_xmit()
    cur_p = &lp->tx_bd_v[orig_tail_ptr];
    axienet_check_tx_bd_space()
        cur_p = &lp->tx_bd_v[(READ_ONCE(lp->tx_bd_tail) + num_frag) %
                             lp->tx_bd_num];
        if (cur_p->cntrl)

So it looks like the pre-patch result is a NULL pointer dereference oops,
not just a dead datapath. Could the commit message say so?

The message also names only two failure modes. Should it also mention
the PhyRstCmplt poll timeout in __axienet_device_reset()?

__axienet_device_reset() {
    ...
	ret = read_poll_timeout(axienet_ior, value,
				value & XAE_INT_PHYRSTCMPLT_MASK,
				DELAY_OF_ONE_MILLISEC, 50000, false, lp,
				XAE_IS_OFFSET);
	if (ret) {
		dev_err(lp->dev, "%s: timeout waiting for PhyRstCmplt\n", __func__);
		goto out;
	}
    ...
}

The statement that "axienet_device_reset() releases the rings itself when
their allocation fails, so there is nothing to unwind" looks accurate.

> diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> index 9b0897954dca0..e43bbfd2b0fb5 100644
> --- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> +++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> @@ -1740,6 +1740,10 @@ static int axienet_open(struct net_device *ndev)
>  	axienet_lock_mii(lp);
>  	ret = axienet_device_reset(ndev);
>  	axienet_unlock_mii(lp);
> +	if (ret) {
> +		dev_err(lp->dev, "axienet_device_reset() failed: %d\n", ret);
> +		return ret;
> +	}
>  
>  	ret = phylink_fwnode_phy_connect(lp->phylink, dev_fwnode(lp->dev), 0);
>  	if (ret) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209174554.547951-1-suraj.gupta2%40amd.com
