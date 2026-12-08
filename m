Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690702;
	b=qQELNXmN48zYitlYBLpKMAcySsXLDdWaI3jhaH5b/6xBU3o+93v3qP3+RSKab73Dietm
	 YFea7iMiFsHHplFeh5InWS8eUV9M0PLFiyZNy18VIVfWFaeObaY/JP/1+bTv9yEnwZPCc
	 tfG5jAnNMSE8DCU5eBqhL+uOa8sHpONN3uyyop1+inipBuYsOUdx1YZzEYQfIGYtiw2Xd
	 0U9yFYwGmphN/6BPJITIGFBRSvYLi3akrdwPopuVQ/PpuVmQ3bj6Q+MVKKq6zeT3zhqwB
	 D1qkwcETIOFz1U1lheXTHSkrZZXu3bwEJW4bWKsuBmZ05Q/NuDepaoph089lOEDWEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7CQtzruYgky8WDsqBQ4EQmDg+TiaSW5cPyibRcRQHnQ=;
	b=XxVAICnKlI/r34m7h1Orfxb3B6n8OA9pHjfCBynK0ib/VSnevZxbzJrQ6TUVIWT/UgVi
	 LXTrm4mMNrT+Naazj+0DHgJicIvpy29QioxL8wNcGOPW5F7hLEcYfTgUMcPzgb1G7Smcl
	 GNO+Kp0G3WlK+/bWy5uXG3ElEby+IO0oEcbqgd+IQK6teifTtHLEp4HsVAOnVQSNbI2VG
	 Aw/+n/3AWYTkjbnnV5WwUNemXu82ZgzLI7s1aK0Xb0OqrOGen6euAiOP5hN8RWe7u6hTh
	 59pndX07smQT8Ct7GIb2NBGXsNnXBZ9n7tZChxzSJJ5B+qg/fJErXhHQGThQTbks1VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnVR0FwN;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DF1606A33B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86DF1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnVR0FwN
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1528488a91.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690702; x=1797295502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7CQtzruYgky8WDsqBQ4EQmDg+TiaSW5cPyibRcRQHnQ=;
        b=hnVR0FwNqF1Kf0xJyuBbjzuLjPyEhGObtyUy+8NaMJKnA1+frQD7LyKDnulvert67Z
         3oQee+DOYVktN4HD4AJRX/a6szJPe2NCaKXgQbMFZOiQb4N+E7MQFCG8gczluvEXnCvS
         W4h9ohgHvWUFOHsvaeqhs+RhdJjKYmskWfdsXxmK+QRAv9MDEjvxwL/U+HA0aa3jTW7N
         f7bH8paf/Z95KW3TJcka1usdVWpPdXBTwrN325iLjPw1q437c+CeBn9gSNSKRne6n0sk
         tq4zNgLfKMOxcti+9oHfJJY4frtpj/nLsa8mIpt2VDWV6TCw5FgdIuLsyIiXI/IQIRtr
         k3gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690702; x=1797295502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7CQtzruYgky8WDsqBQ4EQmDg+TiaSW5cPyibRcRQHnQ=;
        b=ahVuur1rYONL+vqJiBLo/RJrBoUBiMaMlE3rEsBmNp4KFSSvEjm68MERxS3SSvRzTV
         /MK0P392465JvpVxi0/JGt5p3bo85t3vS8+aKF5z/fqTrf8aEpHlAZ+BdJMPWTzq+oy9
         4HY0HLU1/9b6MsccHYxIP8kQ+CiKXSVNDo4e3k8IGDO/He/RByzkuPm5HN9UeOAqBjH6
         bOoPjtd7dwr3NuEvDrS7UPXxX69sWN79YuLK2AMVjLEElr8jnbc6jqQBPWdM+jWxHinn
         2XYin7RklmhAjOh0jpVey2SfECkVRekLFYjh40WiXERhwfDZVPwTmmjMde/0nF0KucHm
         grQQ==
X-Gm-Message-State: AB4q+uF5+4ymDaCmm+3quObaQF3YsyFV0M1et+eVc1dkB96YSNIMo7Za
	9kjMaPFmYn4GpXI6lrr1NioB5lr1FjDtpxfHrXejA6cKNEntbG5NqswS
X-Gm-Gg: AZFdTZfbL0lhlfq7SeBVXs0gyjaHcnp8WeRc8XTWyHa8U45p/QAUZnfCikE4LuTARQ7
	A+6BjqIfdKi8YcZUC4pECIuXfcA5UfQ0cMxcQf167UAIv6+vJVR2vjjbEW961MbjPx7zTq6UQzs
	N2phsXw/4IhAT5FCqVYrqB1Ga35Ckidwr0K6sUFhJlkyE5pFGhUi+ac/Ja+kkP7xyq+Z4h7z7Nr
	e6RCS36gCIrBgkx9Xg3tZDv4v4Mypun8akmSDxsSIsIuCh/dTvkxMYMGzEwIicr54GH3/JCJBMv
	pv6X2ObdmGTAdMoFsanV0KBs3V/ZySJirza65VOejgsYmZVIZimUo4CEo3kQegQQAgWXsdu2C4w
	8sGzZXsizuEBNenmRY0lpw5RYup3kceV7As/NWKeJm8PnWb2Wpz7XFbOhtqXClRWpDFxRRUdrYn
	Kp6qsUOkRqcyM0mrheuHKxxisTceAOOvyec5G8QFrYOxT/zV7rZ4X7+jSkKDxMcuSqt3OX/wLIa
	+7KkvXbWCT4kscuhl0JFpE33HsDDr2zhOUzfxL+NeziivmLQyfF+jtvfvn0bDShVqe9HQ3iLV0g
	v8fCtpuReeVIJMOQNoyuW7MiAKivZkUXYdqgvJDz5PJYaphkh+4Rk9o=
X-Received: by 2002:a17:90b:1644:b0:3b3:cb22:72cc with SMTP id 98e67ed59e1d1-3b5e0637a23mr11129344a91.32.1796690701823;
        Mon, 07 Dec 2026 16:45:01 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm422333a91.0.2026.12.07.16.45.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:45:01 -0800 (PST)
Message-ID: <947f1a8c-5c36-4f1b-adf6-bcdec2c2b5b1@gmail.com>
Date: Mon, 7 Dec 2026 16:44:59 -0800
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
Subject: Re: [PATCH net v5 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261202224957.3043478-10-f.fainelli@gmail.com>
 <179634127950.3146.17178958985267882353@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179634127950.3146.17178958985267882353@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/3/26 15:41, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] au1000_resume() (drivers/net/ethernet/amd/au1000_eth.c) calls
>    phy_init_hw() and phy_resume() on the attached PHY before it checks…
> - [Low] net: au1000: missing discovery and runtime test context in
>    changelog
> 
> --
> 
> net: au1000: keep the MAC stopped until the PHY link is ready
> 
> This patch keeps au1000 MAC RX/TX disabled until phylib reports link up
> and stops the MAC on link-down. au1000_open() now resumes the PHY
> synchronously before MAC initialization. The patch also adds system
> sleep PM ops that manage PHY power from the MAC driver, and marks every
> PHY on the MDIO bus as mac_managed_pm.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ec28ed33bf698..5bfafe52020f6 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> 
> [ ... ]
> 
>> +static int au1000_resume(struct device *device)
>> +{
>> +	struct net_device *dev = dev_get_drvdata(device);
>> +	struct au1000_private *aup = netdev_priv(dev);
>> +	unsigned long flags;
>> +	int ret = 0;
>> +
>> +	rtnl_lock();
>> +	spin_lock_irqsave(&aup->lock, flags);
>> +	aup->old_link = 0;
>> +	aup->old_speed = 0;
>> +	aup->old_duplex = -1;
>> +	spin_unlock_irqrestore(&aup->lock, flags);
>> +
>> +	if (dev->phydev) {
>> +		ret = phy_init_hw(dev->phydev);
>> +		if (ret)
>> +			goto err_reset;
>> +		ret = phy_resume(dev->phydev);
>> +		if (ret)
>> +			goto err_reset;
>> +	}
>> +
>> +	if (!netif_running(dev)) {
>> +		/* PHY reinitialization may have enabled the MAC for MDIO. */
>> +		au1000_reset_mac(dev);
>> +		netif_device_attach(dev);
>> +		goto out;
>> +	}
> 
> [Severity: Low]
> The changelog explains the mechanism in detail, but it still doesn't
> say how these problems were found or which of them were seen on real
> hardware.
> 
> On v4 you replied that the open/close/open hang on MTX-1 was hit
> during hardware testing, and that the other issues were found by code
> inspection. Jakub asked for that to be recorded in the changelog when
> the series was reposted:
> 
> https://lore.kernel.org/r/20261121103844.2c27eba4@kernel.org
> 
> This patch now bundles several separate changes:
> 
>    - the link-down MAC stop in au1000_adjust_link()
>    - the phy_init_hw()/phy_resume() ordering before au1000_init() in
>      au1000_open()
>    - the new au1000_suspend()/au1000_resume() PM ops
>    - setting mac_managed_pm on every PHY on the bus for the address 31
>      alias
>    - the failed-resume recovery through au1000_close()
> 
>>From your v4 reply, only the reopen hang appears to have been
> reproduced. A reader of the v5 log can't tell that.
> 
> Could you add a short paragraph that says which changes fix the
> reproduced MTX-1 reopen hang and which ones come from inspection or
> review? Please also say whether the system sleep paths and the alias
> handling were exercised on MTX-1 at all. That would make it much
> easier to judge the Fixes: tag and the risk of backporting this to
> stable.
> 
> [Severity: Medium]
> Does this power up the PHY of a down interface again after every
> system resume?
> 
> Here is the sequence. First ifup, then ifdown. au1000_close() calls
> phy_stop(), and phylib suspends the PHY: genphy_suspend() sets
> BMCR_PDOWN and phydev->suspended becomes 1. On system suspend,
> au1000_suspend() takes the non-running branch. phy_suspend() returns
> early there because the PHY is already suspended.
> 
> On resume, phy_init_hw() and phy_resume() run before netif_running()
> is checked. On MTX-1 this reaches lan83c183_resume():
> 
> drivers/net/phy/smsc.c:lan83c183_resume() {
> 	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
> 	...
> 	if (ret)
> 		msleep(500);
> }
> 
> The !netif_running() branch then only resets the MAC and returns. The
> PHY stays powered, autonegotiates and shows link to the partner while
> the host interface is administratively down. phydev->state stays
> PHY_HALTED with suspended cleared until the next ifup/ifdown or system
> suspend. On MTX-1, each down interface also adds 500 ms to system
> resume.
> 
> Before this patch, phylib's MDIO bus PM handled the PHY.
> mdio_bus_phy_may_suspend() returns !phydev->suspended, which is false
> for a PHY that phy_stop() has already powered down. So
> mdio_bus_phy_resume() took the no_resume path and the close-time
> power-down survived sleep. That looks like the behaviour introduced by
> be9dad1f9f26, the commit this patch names in its Fixes: tag.
> 
> The commit message says:
> 
>      Reinitialize and resume the attached PHY even when the interface is
>      down across sleep, then reset the MAC again to gate the clock enabled
>      by MDIO.
> 
> It doesn't give a reason. au1000_open() now calls phy_init_hw() and
> phy_resume() itself, so is the resume needed here at all? It also
> seems to conflict with au1000_suspend(), which treats a non-running
> interface as one whose PHY should be suspended.
> 
> Could the !netif_running() branch call phy_suspend() after the PHY is
> reinitialized and before au1000_reset_mac()?
> 
> Two error paths appear to leave a similar gap. In au1000_open(), a
> phy_init_hw() or phy_resume() failure only resets the MAC, even if
> phy_init_hw() has already powered the PHY up:
> 
> err_reset:
> 	au1000_reset_mac(dev);
> 	free_irq(dev->irq, dev);
> 	return retval;
> 
> In au1000_close(), after a failed system resume the state is already
> PHY_HALTED, so phy_stop() is skipped:
> 
> 	if (dev->phydev && dev->phydev->state != PHY_HALTED)
> 		phy_stop(dev->phydev);
> 
> phy_init_hw() may have reset and powered up the PHY on that failed
> resume path. In both cases nothing puts the PHY back into power-down.
> Should these paths also call phy_suspend()?
> 

The down-interface resume issue is valid. au1000_resume() brings the PHY 
out of power-down before checking netif_running(). Resetting the MAC 
afterward leaves the PHY powered. I’ll move the check ahead of PHY 
initialization so a down interface stays suspended. au1000_open() 
already initializes and resumes the PHY on the next ifup.

I’ll also add best-effort PHY suspend to the open and system-resume 
error paths before the final MAC reset, while preserving the original 
error. A failed initialization or resume can leave the hardware and 
phylib’s suspended flag out of sync, so I’ll check that the cleanup 
reaches the PHY in those cases. The PHY_HALTED check prevents a second 
phy_stop() and does not establish that the PHY is powered down.

I’ll update the changelog to say that the open/close/open hang was 
reproduced on MTX-1 and that fixing it required both the LAN83C183 
power-down recovery delay in patch 8 and the synchronous PHY resume 
before MAC initialization in patch 9. The link-down stop, system-sleep 
sequencing, alias handling, and failed-resume recovery came from code 
inspection and review.

On MTX-1, I exercised the device PM callbacks with pm_test=devices and 
freeze with the interface up, down, and never opened after rebind. The 
down-interface check verified the MAC enable register, so it missed the 
PHY power state. Only address 31 bound to the SMSC driver on the board. 
The bound-alias and injected PHY failure cases were exercised in the 
host harness. Platform suspend-to-RAM was outside that test coverage.

pw-bot: cr
-- 
Florian
