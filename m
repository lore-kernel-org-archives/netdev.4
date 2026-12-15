Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300665;
	b=qC1xfcY4B81vFWLU8iukiPWzc66WPiWX/hdQRP8kuPURi/GD+AyRLn74czIRWbCKrwa/
	 dO58qTtlWXMNnJL+HJyXd4RiHNyAgTCjLPxA+8IrkNbGi/t6FDDDlONb38+MNdSkPDIjP
	 mINsWCf/RAdJAaOAv/t4cbB4YZ8yDffmJaKHJT/+l7sgTF68oLVOKH51f8ZUDtzuW/5Z2
	 tNEqDLzbYW+m2NAKruKC9a+lVCJItgg/JaRlAXgabNr4m3tfMGOV34auTDlFNMtZpFPfg
	 4SJjzIRFlMdt91RWP+28pKVmYilRT58rG5Vtp0FlcrRm2N5ycdaaqi+cFfWOckq1QtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300665;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=402abis1QlkKPRTBxhdkqP2K/P2uW1W5CkFQmFKtYBU=;
	b=FWXCz+4uN9n0btulD05V0Ze3eNmUKAkJDDtTygdZ4et1KG4UFZ+VDqcst4+74oDvpncg
	 pIP6ZFUBBuj702o2zGtWVEbno3zZ+pOMx4nZPPYWV3ljRofUgm1egW2fs8twpuYjafnZM
	 6OjPE9pcEapNri5fYA9awBsqlIMrozO+kaEGFyxpRpoKFSdHjKn4hdLHrHL5/L3MCCF0w
	 hwSCGwqzRw5yjkp3nnrI1oUxMb2WYrP4c1trk2NBe90mf0D+kHAjp5XjkrssSaA+yG6U+
	 WDJrQpTS/ufNJbvjpyw+WX1Vg3IOvF76sMU8jaa62Lzy+yzccVVkbr+cgo5uUw5f+Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP7Chyn1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14897606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP7Chyn1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD9B1F00936;
	Tue, 15 Dec 2026 02:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300664;
	bh=402abis1QlkKPRTBxhdkqP2K/P2uW1W5CkFQmFKtYBU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BP7Chyn1uYt3yhnCm6nwumAJmSoi639xsFwcHZgQ/xqbRkv8vm3EwroderKDAL58r
	 jE3udHv/QS52IsZNwBCtRY5zxDUwUX25/Ss65HATmeMk9llfmEVqVPH/XAlLAQIxDj
	 8gJ2/zD7kx/Qa8VLENKJY151XSLArXPtvJxnslO8lq5qKywzWb5VtsjwR+Hiwh5V14
	 sHC7XseGQkRKq/l8ax3TBcl7bdDSTZLxQnKjQhvLXErqiQMnDYeWgOGNueX8XhaZH/
	 XJto7r5jOepv4TQv9sU+4JwQNuhGD0eMuHMJeVtjqP0IwX+BN4W3U0W6O9I24y8oMv
	 zJzXNKGHpONSw==
Subject: Re: [PATCH net 2/3] net: airoha: autoremove offload provider device
 links on consumer unbind
From: netdev-bot+sashiko@kernel.org
To: yyh94306@gmail.com
Cc: lorenzo@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 netdev@vger.kernel.org
Date: Tue, 15 Dec 2026 02:11:03 +0000
Message-ID: <179730066361.3136.4055946653329831930@kernel.org>
In-Reply-To: <20261211014852.2956651-3-yyh94306@gmail.com>
References: <20261211014852.2956651-3-yyh94306@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes WARN_ON(DL_FLAG_AUTOREMOVE_CONSUMER) in
  device_links_driver_cleanup() reachable when a consumer calls…
- [Low] The commit carries two Fixes: tags (23290c7bc190 and
  f45fc18b6de0), so it is a candidate for net/stable.

Pre-existing issues:
- [High] airoha_npu_get() (airoha_npu.c:627) and airoha_ppe_get_dev()
  (airoha_ppe.c:1564) treat a non-NULL platform_get_drvdata(pdev) as…

--

net: airoha: autoremove offload provider device links on consumer unbind

This commit changes the device links created by airoha_npu_get() and
airoha_ppe_get_dev() from DL_FLAG_AUTOREMOVE_SUPPLIER to
DL_FLAG_AUTOREMOVE_CONSUMER. With the new flag, the driver core removes
the link when the consumer unbinds or fails to probe. With the old flag,
the link stayed until the supplier unbound.

> Using DL_FLAG_AUTOREMOVE_SUPPLIER
> keeps the managed consumer dependency alive after consumer probe
> failure or unbind until the supplier itself unbinds.

[Severity: Low]
This isn't a bug, but could the commit message say what goes wrong for
users with the old flag? The patch carries two Fixes: tags, but the
message only describes the mechanism.

With DL_FLAG_AUTOREMOVE_SUPPLIER there doesn't appear to be a leak:

- device_link_add() reuses the existing link when the consumer probes
  again.
- The link is dropped when the supplier unbinds.
- device_links_purge() frees it when either device is deleted.

Consumer re-probe isn't blocked either, since the link stays in
DL_STATE_AVAILABLE while the supplier is bound.

The visible difference seems narrow. A consumer that unbinds and rebinds
keeps the link, and the link becomes active again when the consumer binds.
A later supplier unbind then force-unbinds that consumer, even if it has
not used the provider since rebinding. One example is airoha_eth before
any flow offload goes through airoha_ppe_setup_tc_block_cb().

mt7996 gets the provider again during probe anyway, so it sees nearly the
same behaviour with either flag.

Is that forced unbind the case this patch is meant to fix?

> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> index 41e3d0d195d6e..2aea420bcfba3 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -630,7 +630,7 @@ struct airoha_npu *airoha_npu_get(struct device *dev)
>  		goto error_module_put;
>  	}
>  
> -	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
> +	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {

[Severity: Medium]
Can this flag change trigger the WARN_ON() in
device_links_driver_cleanup()? That would happen when a consumer calls
airoha_npu_get() or airoha_ppe_get_dev() while the supplier is being
unbound.

In __device_release_driver() for the supplier, device_links_busy() sets
links.status to DL_DEV_UNBINDING. drvdata is only cleared later, in
device_unbind_cleanup():

__device_release_driver(supplier)
    device_links_busy()             <- DL_DEV_UNBINDING
    device_remove()
    device_unbind_cleanup()
        devres_release_all()
        dev_set_drvdata(dev, NULL)
    device_links_driver_cleanup()

In that window platform_get_drvdata(pdev) is still non-NULL, so both get
helpers go on to call device_link_add(). device_link_init_status() gives
the new link DL_STATE_SUPPLIER_UNBIND. device_links_driver_cleanup() then
runs:

	WARN_ON(device_link_test(link, DL_FLAG_AUTOREMOVE_CONSUMER));
	...
	if (link->status == DL_STATE_SUPPLIER_UNBIND &&
	    device_link_test(link, DL_FLAG_AUTOREMOVE_SUPPLIER))
		device_link_drop_managed(link);

	WRITE_ONCE(link->status, DL_STATE_DORMANT);

With DL_FLAG_AUTOREMOVE_SUPPLIER, this late link was dropped silently.
With DL_FLAG_AUTOREMOVE_CONSUMER, won't it hit the WARN_ON() instead?
The link would then stay behind as DORMANT until the consumer unbinds.

The NPU driver doesn't set suppress_bind_attrs, so a sysfs unbind is
possible. It can race with either of these paths:

  airoha_ppe_setup_tc_block_cb()->airoha_ppe_offload_setup()->
      airoha_npu_get()

  mt7996_pci_probe()->mt76_npu_init()->
      airoha_npu_get() or airoha_ppe_get_dev()

The race window itself is pre-existing (see below), but the warning is
new with this flag.

>  		dev_err(&pdev->dev,
>  			"failed to create device link to consumer %s\n",
>  			dev_name(dev));
> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
> index f5369c45766d2..43542ce73e95d 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c
> @@ -1565,7 +1565,7 @@ struct airoha_ppe_dev *airoha_ppe_get_dev(struct device *dev)
>  	if (!eth)
>  		goto error_module_put;
>  
> -	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
> +	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Is it
safe for airoha_npu_get() and airoha_ppe_get_dev() to take a non-NULL
platform_get_drvdata() as proof that the supplier is bound?

Both helpers read drvdata without holding the supplier's device_lock()
and before calling device_link_add(). Neither checks the state of the
link it gets back.

During supplier unbind: airoha-npu has no .remove callback, and its npu
is devm-allocated in airoha_npu_probe(). device_unbind_cleanup() frees
npu before it clears drvdata:

device_unbind_cleanup()
    devres_release_all(dev);        <- npu freed here
    ...
    dev_set_drvdata(dev, NULL);

A consumer that calls airoha_npu_get() in this window still gets npu
back. The new link is created in DL_STATE_SUPPLIER_UNBIND, so
device_link_add() doesn't return NULL and the consumer is never
force-unbound. The caller then uses the pointer:

airoha_ppe_setup_tc_block_cb()
  airoha_ppe_offload_setup()
    npu = airoha_ppe_npu_get(eth);
    err = npu->ops.ppe_init(npu);   <- call through freed npu?

mt76_npu_init() also stores npu in dev->mmio.npu and uses it later, and
airoha_npu_put() dereferences npu->dev. airoha-eth has the same problem
with eth and ppe, which are also devm-allocated.

There is also a window during supplier probe. airoha_probe() publishes
eth before the PPE is set up:

airoha_probe()
    platform_set_drvdata(pdev, eth);
    err = airoha_hw_init(pdev, eth);
      airoha_ppe_init()
        eth->ppe = ppe;

Suppose mt7996 probe calls airoha_ppe_get_dev() before eth->ppe is
assigned. dev is the first member of struct airoha_ppe, so &eth->ppe->dev
comes back as NULL. mt76 mostly NULL-checks ppe_dev, but the module and
device references taken by the get are leaked.

If airoha_npu_wlan_init_reserved_memory() then fails, mt76_npu_init()
takes this error path:

error_ppe_put:
	airoha_ppe_put_dev(ppe_dev);

Doesn't that dereference a NULL ppe_dev to read ppe_dev->priv?

Now suppose the get happens after eth->ppe is set, and airoha_probe()
fails later. device_links_no_driver() only moves the consumer link to
DORMANT, so mt76 keeps a ppe_dev that points into freed memory.

Would it be safer to add the link first and then confirm that the
supplier is bound, as drivers/net/pcs/pcs-xpcs-rk.c does? Checking the
supplier state under device_lock() would be another option.

>  		dev_err(&pdev->dev,
>  			"failed to create device link to consumer %s\n",
>  			dev_name(dev));

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211014852.2956651-1-yyh94306%40gmail.com
