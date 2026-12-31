Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741040;
	b=1/hOgB5JRO37vZXDl7ZMGjbNWnABMRzrHJtxG+ZxDYiBl1sIjcPy5TJB8YL2l+H5VvmE
	 BKvQsxcduExQ4l8F5Y63zfUC/lAGESqQc9PxnjZvhFZpytz7uVRwpgGd46we9lzg3Ure1
	 A+qEQjZLHbDIN6t79yh8B5xIQHodpIKwIPCVyKBzwLh+uJWrsXhJhnXZC8giit110FFKW
	 h3LPAJuSckF0rhdHeMlTOJbFsUrPiXGtFcsHM5NI41v7+WZl8WIEd0vSoeTdKMQMHON4V
	 F29aEAC7AHv2lOG60Fa03VNJgoB5pw/vZM9b0bU1yYwiWCHRpHCR4zFvBSFWvtdwhdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6Uv90ept190aLuX31KHr3oTwfAI2ItZLd2OGimFngMY=;
	b=B+W+TlOcRhoyBAhxOGyCQMCgZVqeTvSW+xOsHmD7GbQ1iV3VmvIwEeLUzJzo75fv8Wit
	 QvWT1NSO4Eei3G/TMzo7eX+sbKcCs5ktq7TqnYa1BgxJHYt7K2Fo7ouRGvjNQzF2/TSsL
	 ZMvGKOZSMB2tv5hvxS7z3Aih4vBOwFcV5Tur1oJ1m5Raj6NBwcy8zoalC2+0TsOyhv5r3
	 wmLxYB1u16UdS8DGqwJ01F8csjdylxsMrFxVEb0cBCmgPpfh9IPyb6+n1FR4n0aXNu0fS
	 ZOGGB4p/mn2CULH3mN6L3mLfuCKc1hbrsY6LE6TvrkalZtRgX+Byj1BjfrcHgcNyl+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZS19PNe7;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F90C606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 18:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F90C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZS19PNe7
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1cd844d8719so2087348c88.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798741038; x=1799345838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Uv90ept190aLuX31KHr3oTwfAI2ItZLd2OGimFngMY=;
        b=ZS19PNe7SQUZYRS6y64yzKDTJWkFuKB2PMV8BEAkO+JD8HQg5xvDw0H6E/6kgWKaJr
         aZWDX3P4nAtw3HNkYMXkeYogHEvkbnO15+LrNIOrmPhcCUPwfxtAUGAQkCw38f/7WSH4
         9ZpVV0vAGTTCcWXlZr44G0SOPUDAyFLpk3JDE0uLqSkgaYbOOIX22JZyiztrjU6j5n8a
         1qrtmbXFH3u0ECOphMqyZ8nliJG2vW+lANew9yRD/ENsxKSv7MnyhO9ezRca3yAuRn05
         s61fZOVHzVzVIZp7ZQsBRFmbclka96Mw3yXa+hTMCeD+E+2x0v0zOYKY68uQFeo/DTMT
         IP4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741038; x=1799345838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Uv90ept190aLuX31KHr3oTwfAI2ItZLd2OGimFngMY=;
        b=m1syj3f1ILNoyP2z4+2I10F77AUWHkaLWbabPIPXYgBJ2S2npL4N6+J6bYxdynUA3a
         tRMaowCxEtrx9SEM2IqWTzMIuXh/4hXY0kefhqpEC6SW+ROMoaoDvAB2zmtBq2JtXneu
         AS6oUswTYe4lga9NNxvWSIb61/Hc6G7s9DkZnzg+lh0V2e5cA4YVqUfHt2Xx6F/xdSP5
         o49fNm1Li5GGtEMdJYErtsWWKr/xRyeOBhbbOv7NhWeJfRgsGG2+GGNwyNXa7LXP/IdO
         VtjumXRXVleDDFfXQ03d/4/wIo8o0+P6avsK9YR7C3aBml2pZuZ/RfKDWJm0Aad2Xf8/
         2eMQ==
X-Gm-Message-State: AB4q+uFW+b8eql3orbkBOxURPpi1knNjKBSZ1ASHBhpYZ70G4NUx+3eM
	No51/dS32TBZjWh3GIXgsL8r0npTSG+Ae3zvVmsffn7yylkyo3cpKqja
X-Gm-Gg: AZFdTZfN5tzHMg52Kov7TPdkitQc3cWbP/M2CKDPHHJkIbTgjtZtbl05a6kl8PJIXA/
	3YkhPXy6f/appEa6Vdqd0ZwzQtYgLluptz1eXZ+vioG4Z8Ka+sY8o+tvr/ihtbMbQkWla8468U9
	mSVtiv4r6VDU2cjW/T5tdK6idA3dkC0+ldsY++gn75zomgXBihVN/T7Z6FcHdhCKE09EZEJCu0A
	r2BcADw+bMsrgVp0PO5RYZsyUFDzTTfQGwVooKTxUfGIzH6b3CCf6K6mgqJcQ7vTHFapxYb4YX5
	bxE2gUQGdHoxomjMZkWadMAZWUzp0jQ1mInc0+nrXoWdjcMNbDuUPG/XsvKPMmOGSaMZwkeGMDi
	qwF5nH72sylIqI+uhAkf80Yg/We5W1y9M/+9wLeiLJGmBvU8qBcKvRGMXunEWK8CiP9DSPLPLut
	w23QClOHU/xLEw7E6fbDWA6sI5n9vmVA6M7dIeOPov7tdkdavgtshS9IDC1LBhjvyskDzZ+/pIL
	3BROrvG5vlFn7XS/v7ZmwzcnmbcyFSgaFNWK3woxEliMinuVWy40/v+JTvngnxgvn7wP1ONm597
	sa4AcUeFO4Xm/x+uYqj8yIcZe0+KibERoYPkNBXgvXnujPvDRAdZgWJW6upiyPZIqz5KP1o10no
	eruVmbwljA61SXuzGv795Ag==
X-Received: by 2002:a05:7022:798:b0:1c4:a969:1554 with SMTP id a92af1059eb24-1c9b7db106dmr41562793c88.30.1798741038112;
        Thu, 31 Dec 2026 10:17:18 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm109261188c88.1.2026.12.31.10.17.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 10:17:17 -0800 (PST)
Message-ID: <e58f6324-85cf-4503-9033-af5485f00b3f@gmail.com>
Date: Thu, 31 Dec 2026 10:17:15 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v8 11/12] net: au1000: stop the MAC before PHY suspend
 during system sleep
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-12-f.fainelli@gmail.com>
 <179818812310.179043.10206427865733259899@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818812310.179043.10206427865733259899@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:42 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] net: au1000: au1000_multicast_list() accesses gated MAC during
>    au1000_close()
> - [Low] In au1000_probe()
>    (drivers/net/ethernet/amd/au1000_eth.c:1387-1388), the patch sets…
> - [Low] When the interface is up, au1000_suspend() now drops any error
>    from the PHY driver's suspend callback.
> 
> --
> 
> net: au1000: stop the MAC before PHY suspend during system sleep
> 
> This commit adds system sleep callbacks to the au1000 driver so the MAC
> is stopped before the PHY is suspended. Every PHY on the MAC's MDIO bus
> is marked as mac_managed_pm, and only the attached PHY is suspended and
> resumed. The pm_suspended and irq_suspended flags let close and open
> interact with the disabled IRQ during the sleep interval.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index 7131f606a52c9..6d20cbe1645f8 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> 
> [ ... ]
> 
>> @@ -1012,12 +1014,79 @@ static int au1000_close(struct net_device *dev)
> 
> [ ... ]
> 
>> +static int au1000_suspend(struct device *device)
>> +{
>> +	struct net_device *dev = dev_get_drvdata(device);
>> +	struct au1000_private *aup = netdev_priv(dev);
>> +	int ret = 0;
>> +
>> +	rtnl_lock();
>> +	if (netif_running(dev) && !aup->irq_suspended) {
>> +		netif_device_detach(dev);
>> +		/* Drain TX after the last IRQ that could wake the queue. */
>> +		disable_irq(dev->irq);
>> +		aup->irq_suspended = true;
>> +		netif_tx_disable(dev);
>> +		au1000_stop(dev);
> 
> [Severity: Medium]
> Can au1000_multicast_list() end up accessing the MAC registers while the
> MAC clock is gated here?

Yes. IFF_UP can still be set after the driver gates the clock on
close. This also happens when close reattaches the device after a
failed resume.

I've split the fix out as a separate patch since it also applies to
ordinary close. au1000_multicast_list() now checks mac_enabled under
aup->lock before touching the control or hash registers. On the next
open, au1000_init() programs the current filter before enabling RX.

I exercised both paths on MTX-1 with a test hook that added and
removed a multicast address inside ndo_stop(). Both callbacks ran
with IFF_UP set, the device present and the MAC clock off. The
interface reopened and passed traffic in each case.

> 
> When close runs after a failed resume, the MAC has already been reset
> and aup->mac_enabled is 0. This branch then calls netif_device_attach(),
> which marks the device present again. IFF_UP is still set at that point,
> because __dev_close_many() only clears it after ndo_stop() returns:
> 
> __dev_close_many() {
> 	...
> 	if (ops->ndo_stop)
> 		ops->ndo_stop(dev);
> 
> 	netif_rx_mode_cancel_retry(dev);
> 	netif_set_up(dev, false);
> 	...
> }
> 
> With CONFIG_PREEMPT=y another task can run in that window. An IPv6
> multicast join gets to the driver without holding rtnl_lock():
> 
> ipv6_sock_mc_join()
>    __ipv6_dev_mc_inc()
>      igmp6_group_added()
>        dev_mc_add()
>          __dev_set_rx_mode()
>            au1000_multicast_list()
> 
> __dev_set_rx_mode() checks IFF_UP and netif_device_present(), and both
> are true here. au1000_multicast_list() takes aup->lock but does not look
> at aup->mac_enabled. It reads aup->mac->control, may write
> multi_hash_high and multi_hash_low through au1000_rx_mode(), and writes
> control back, all with aup->enable at 0. On Alchemy that risks a bus
> error or a hang.
> 
> The normal close branch has the same window once au1000_stop() has gated
> the MAC, since the device stays present and IFF_UP is still set. That
> part is not new in this patch, but the re-attach after a failed resume
> adds a second way to get there.
> 
> Would it make sense for au1000_multicast_list() to return early under
> aup->lock when aup->mac_enabled is 0, similar to the check au1000_stop()
> already does before au1000_disable_rx_tx()? That should cover both close
> paths, provided the next open programs the RX filter again.
> 
> [Severity: Low]
> When the interface is up, is an error from the PHY driver's suspend
> callback lost here?

Yes. phy_stop() discards the return value from phy_suspend(). For
system sleep, v9 uses phy_stop_for_pm() on the attached polled PHY.
It drains the poll work before halting the PHY and returns the
suspend result. Keeping the PHY awake for WoL is still a success.
An error from the driver's suspend callback reaches the PM core.

The PM core won't call resume on a device whose suspend failed, so
au1000_suspend() tries to restart the interface before returning
the original error. I injected -ETIMEDOUT after the LAN83C183 had
accepted the power-down write. Suspend aborted and traffic resumed
without cycling the interface. When I also injected -EIO during
restart, an ifdown/ifup recovered it without rebinding the driver.

> 
> In this branch the only thing that powers the PHY down is:
> 
> au1000_stop()
>    phy_stop()
>      _phy_state_machine()          /* PHY_HALTED */
>      _phy_state_machine_post_work()
>        phy_suspend(phydev);
> 
> _phy_state_machine_post_work() returns void, so the return value of
> phy_suspend() is dropped. au1000_suspend() then sets pm_suspended and
> returns 0. For example, an -ETIMEDOUT from au1000_mdio_write() during
> genphy_suspend() would never reach the PM core.
> 
> Before this patch, mdio_bus_phy_suspend()->phy_suspend() returned that
> error for a running, non-WoL PHY. Setting mac_managed_pm in
> au1000_probe() turns that path off:
> 
> drivers/net/phy/phy_device.c:mdio_bus_phy_suspend() {
> 	...
> 	if (phydev->mac_managed_pm)
> 		return 0;
> 	...
> }
> 
> The down branch just below returns the error from phy_suspend_for_pm().
> That means a PHY suspend failure aborts system sleep when the interface
> is down. When it is up, the system goes to sleep with the PHY in an
> unknown power state.
> 
> Should the running branch report the failure as well?
> 
>> +	} else {
>> +		/* Down or still stopped after a failed resume. */
>> +		if (dev->phydev)
>> +			ret = phy_suspend_for_pm(dev->phydev);
>> +		au1000_reset_mac(dev);
>> +		if (ret)
>> +			goto out;
> 
> [ ... ]
> 
>> @@ -1313,6 +1383,10 @@ static int au1000_probe(struct platform_device *pdev)
>>   		goto err_mdiobus_reg;
>>   	}
>>   
>> +	/* Unattached PHYs, including aliases, must not access a gated MAC. */
>> +	mdiobus_for_each_phy(aup->mii_bus, phydev)
>> +		phydev->mac_managed_pm = true;
>> +
> 
> [Severity: Low]
> Does this leave PHYs that the MAC never attaches powered up during
> system sleep?

Yes, v8 took over PM for too many PHYs. Only the attached PHY now
gets mac_managed_pm. MTX-1 masks the spurious response at address 0
before scanning the bus. The PHY at address 31 is still found.
Other PHYs, including those left unattached by the static setup,
keep their normal MDIO bus PM callbacks.

You're right about the clock as well. MDIO access turns it back on.
The MDIO bus is now parented to the MAC, and the MAC's PM complete
callback gates the clock again if a later MDIO transaction enabled
it while the interface was stopped.

I tested a late MDIO read on MTX-1 with pm_test=devices and verified
that the clock was off afterwards. The independent PHY and static
configuration cases were host tests.
-- 
Florian

