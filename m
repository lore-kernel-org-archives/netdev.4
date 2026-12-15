Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307207;
	b=zPwCcziLY1ZtWubppVYIvnSkuTiUoutiBj4v/u7R1MX6Vo04a7v92Z13wIkdAL1OazZ/
	 ym426rUOaZR7l4YhqdO+V9uwgAtpF3AKjxM97WAO2fJHrK06HrbQyd26KRHmDV/rsWNBt
	 Ah7c7USeeu9utlvhdXyfmT5ziWNq568seS6HNWlEoYrrt0KETWT9xM6v/ntHk0inA8KFY
	 6rlfkBGoVa2Wy8dd269PSuWlYqOR14wsBGvFHFUf0i4lEvzF/Y8c/kxCjXstzTxhEV4dg
	 8FG1F0QLFxNwk8c1Wxz57O+RPVtKLC6Gb3twjLnQyeA8G33adJqPCL1iEQbv6VLWlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rZGshyr1m3Ig04KB0Hp3G+UolTZaeufRmCuCM6FEjSA=;
	b=buevvEKuYl+bl7weVMQX3p2KS7Mzik5mZ9usgmxJSdE7/wfWm5HVHITXasN/xJxSyqMa
	 XBQfedqXZrdy4KOjqX0bRz+O/zlokKnKN8RhGIxZfbR8Sbmo1sj/4rrCtfTs42uLcKBFK
	 8Y+tOrn3A8nQdDwD8mtHmeq0aq62UUrO9RgcWajQIoE+yaJ1lgFij1yJsQGF6/tLxt0Lu
	 2+cq31yZXWEPURkAUGBA/IAzcMNst4/LDEQqHkC9eHr/19mmtVdeIQV7iUGDykLSl4XRq
	 bQC8+vhMZUTlnoPalxAP/5USbG0u1Aylno91zAevxwlIrj0otWI087I+osO924Rm3Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQFs04db;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F95606A338
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F95606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQFs04db
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386ab9ab619so417279eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307203; x=1797912003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZGshyr1m3Ig04KB0Hp3G+UolTZaeufRmCuCM6FEjSA=;
        b=KQFs04dbvSqobKDj0fjISR/DheDgOCOYULWxsuCiAgitv7zGXj4zWVyEeVOZcagq7p
         H+L9Y1SI3+6jWrCLaLGu9GBvugkP2gnjJj2GXl10IqTC+4/IXrvnZzO8tQovZiQyt7b1
         W69BusToE3/yJaajIVWg+ysDzYZy53w+cUs4gVXLzLWh/W1EKRFbcqmAUieCwZ+oB3O5
         44R+2igZQiqUb18cX15m16oBqP0fh4fk0GWKInbX83yTTYGdJGdVYZ+DOJsCdO6MIS3d
         m8YMYBXv0PjTcVEji7TKmYrt7EqA0y7pzLxEExxB7xpEUwpvgRlnwA1++gJYW+5YpX7l
         hciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307203; x=1797912003;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZGshyr1m3Ig04KB0Hp3G+UolTZaeufRmCuCM6FEjSA=;
        b=U2CVmij+vGIZGYPPjs7t8SzOK2hWoxbHSET6jwXBSjedVxdoCgDSE3lmU7D7Z1V/M+
         Xf0zUpQNPQ4wbpjk98YP0Vm7ByKZDStVDCzpvxvYddbSC9HANueDJi0Y8J54ttWdkAmx
         hL19L0tVXIjKBd/R133aycJPfGIIzv9By6Cr5EffO5bHB62VH1CzzmUrF+8SIaW56qp/
         TotBviwGUD7j9gcJ5GKokRD3lpjRjf/gDi/jeLWd9WfsBBotPeoRmi57dnBWFNjV/UQ1
         YJRhmUWtYSo/XMGZpJqJWm1yMUeb/WFVMWYl4eLeSyZ6AeTLq2+3k8+Zsx/f3DSo8bQH
         XVHA==
X-Gm-Message-State: AB4q+uH5q9YDA3CQPYbn82+Ai0UdcwNLqmW0zHKn11Kxmdfz88+1u5xh
	4OSbE9cskVAWNDAKhjItSn5EEHwn4rgC1IH7HmLCLDchfQ+5cqEA92TN
X-Gm-Gg: AZFdTZetrYoJpCGk3Z/VZd9XnKKOMPMoUjgVrAn9dgRUc9yNIK+z6l+gE34tC3XnzjC
	xSPHRXh4X401IUuCse1zRoP0BnnmU2TUX2GwogUM81smdu+oT1+MZd1WYQjKM8IAPZZHB9K1w9j
	dB7yftHNSw4/Al+PS52feN5etuoG0EIjHfFAz0teE6VlQmcly2qso16uo0+WELCHqZO0CD5yxiM
	Io2cTQv4vzVqLibi/Z7r3fs0BQA8tNknTJPLDKT3MJiAallIJ8amifiJMPU9bzks1hfoMBD0yWR
	DxQIM30NpCIf2i0ImFbVCvm+ILu8t4Ip97GYqMNI5ljYgM9BVURjHoLa5nCnTToektk1MZ7/HJX
	czefKviiTgytUlU9XTbjZi6VqnDvIA3vpAJrZEGxhdCjcp3S+8Z+Q1zzqrr5brXzV+QLV+mZWEP
	hNB6JhzOzKxEwdiEYuZnEXeLiUN64aNbH2JMbR0YWq0qbDK3lAjcWpt7/Ss98PcXchQoA/r0/rr
	Av/XhpsN25lPH1mXou0KOZtXbVMgqC77FKrr52NRnsAIyvkWU9EH3IntRiWcOiryRrqWG3rebrD
	9heaNGpEa0bNZCJ+OMS2vwzy/BzqMIK3F5AHyAkbbUhgWC/AMr/p9/XQjPuxzkw7Vo+2JvusbbG
	1vWo=
X-Received: by 2002:a05:693c:2295:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38a40ad8803mr1006643eec.19.1797307201982;
        Mon, 14 Dec 2026 20:00:01 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a6510esm1532153eec.24.2026.12.14.20.00.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:00:01 -0800 (PST)
Message-ID: <cd84bcc0-2f69-4607-bbea-a79d896cc0d4@gmail.com>
Date: Mon, 14 Dec 2026 20:00:01 -0800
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
Subject: Re: [PATCH net v6 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261208010448.2916600-10-f.fainelli@gmail.com>
 <179691880335.3148.188934591645161063@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179691880335.3148.188934591645161063@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/10/2026 8:06 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] Self-deadlock in au1000_suspend_failed_phy()
>    (drivers/net/ethernet/amd/au1000_eth.c:935-948).
> - [Medium] au1000_suspend() and au1000_resume() each sample
>    netif_running() in a separate rtnl_lock() section and assume it has…
> - [Low] net: au1000: direct mutation of internal phydev->suspended field
 > > --
> 
> net: au1000: keep the MAC stopped until the PHY link is ready
> 
> This patch keeps the au1000 MAC RX/TX disabled until phylib reports
> link-up. It also resumes the PHY synchronously in au1000_open() before the
> MAC is initialized. Finally, it adds system sleep callbacks that manage PHY
> power from the MAC driver, marks every PHY on the MDIO bus as MAC-managed,
> and adds recovery for failed PHY initialization or resume.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ec28ed33bf698..8e769e469fd1a 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> 
> [ ... ]
> 
>> @@ -916,8 +932,24 @@ static irqreturn_t au1000_interrupt(int irq, void *dev_id)
>>   	return IRQ_RETVAL(1);
>>   }
>>   
>> +static void au1000_suspend_failed_phy(struct net_device *dev)
>> +{
>> +	struct phy_device *phydev = dev->phydev;
>> +	int ret;
>> +
>> +	/* Initialization or resume may have powered up the PHY before failing. */
>> +	mutex_lock(&phydev->lock);
>> +	phydev->suspended = false;
>> +	ret = phy_suspend(phydev);
>> +	mutex_unlock(&phydev->lock);
> 
> [Severity: Low]
> This helper writes phydev->suspended directly from the MAC driver.
> As far as I can tell, no other Ethernet MAC driver does that. The
> field is only updated inside phylib, by phy_init_hw(), phy_suspend(),
> __phy_resume() and genphy_soft_reset().
> 
> Forcing the flag to false only to defeat the early return in
> phy_suspend() ties au1000 to phylib's internal suspend bookkeeping
> and to its locking rules. That coupling is also why the helper takes
> phydev->lock around phy_suspend() above. If phylib later changes how
> it tracks suspended, for example on a failed phy_init_hw() or
> __phy_resume(), this driver will silently go out of sync.
> 
> The rest of the series does not change this code.
> 
> A failed phy_init_hw() or phy_resume() can leave the PHY powered
> while phydev->suspended still says it is powered down. Isn't that a
> phylib problem that every MAC driver could hit? Would it be better to
> fix the bookkeeping in those phylib error paths, or add a phylib
> helper for this case, rather than open-coding it here?

Agreed. I've introduced phy_init_hw_and_resume() to handle PHY
initialization, resume and error recovery within phylib.

A failed reset or resume may have powered up the PHY while phylib
still considers it suspended. The helper invalidates the cached
suspend state under the PHY lock, releases the lock and then calls
phy_suspend(). This preserves the original setup error if the
subsequent attempt to power down the PHY also fails.

The MAC driver no longer modifies phydev->suspended directly.

> 
> [Severity: High]
> Can this deadlock on phydev->lock?

Yes. phy_suspend() can reach phy_ethtool_get_wol(), which acquires
phydev->lock again. This can happen even when WoL is disabled, since
the query itself takes the lock. The LAN83C183 on the MTX-1 does not
implement get_wol(), which explains why this escaped hardware testing.

> 
> Once suspended is cleared, phy_suspend() goes on to call phy_may_wakeup().
> If the PHY does not use driver-model wakeup, that path takes the same
> mutex again:
> 
> au1000_suspend_failed_phy()
>    mutex_lock(&phydev->lock)
>    phy_suspend()
>      phy_may_wakeup()
>        phy_drv_wol_enabled()
>          phy_ethtool_get_wol()
>              if (phydev->drv && phydev->drv->get_wol) {
>                  mutex_lock(&phydev->lock);
> 
> For example, the SMSC LAN874x entries in drivers/net/phy/smsc.c set
> .get_wol = lan874x_get_wol and never call device_set_wakeup_capable().
> The LAN83C183 driver used in the MTX-1 testing has no .get_wol, so this
> would not show up on that board.
> 
> This helper runs from the err_reset paths in au1000_open(), which holds
> RTNL via ndo_open, and in au1000_resume(), after rtnl_lock(). If
> phy_init_hw() or phy_resume() fails, the task would hang with RTNL held.
> In the resume case, system resume would also never complete.
> 
> The rest of the series does not change this code.
> 
> phylib calls phy_suspend() without holding phydev->lock, for example in
> _phy_state_machine_post_work(). Could this helper hold the lock only around
> the suspended bookkeeping and call phy_suspend() after unlocking?
> 
>> +	if (ret)
>> +		netdev_warn(dev, "failed to suspend PHY after setup error: %d\n",
>> +			    ret);
>> +}
> 
> [ ... ]
> 
>> @@ -969,9 +1018,91 @@ static int au1000_close(struct net_device *dev)
> 
> [ ... ]
> 
>> +static int au1000_suspend(struct device *device)
>> +{
>> +	struct net_device *dev = dev_get_drvdata(device);
>> +	struct au1000_private *aup = netdev_priv(dev);
>> +	unsigned long flags;
>> +	int ret = 0;
>> +
>> +	rtnl_lock();
>> +	if (netif_running(dev)) {
> 
> [ ... ]
> 
>> +	} else if (dev->phydev) {
>> +		ret = phy_suspend(dev->phydev);
>> +	}
>> +
>> +	/* The final PHY MDIO access may have enabled the MAC clock. */
>> +	au1000_reset_mac(dev);
>> +out:
>> +	rtnl_unlock();
>> +	return ret;
>> +}
>> +
>> +static int au1000_resume(struct device *device)
>> +{
>> +	struct net_device *dev = dev_get_drvdata(device);
>> +	struct au1000_private *aup = netdev_priv(dev);
>> +	unsigned long flags;
>> +	int ret = 0;
>> +
>> +	rtnl_lock();
>> +	if (!netif_running(dev)) {
>> +		/* Open will restore PHY configuration before starting the MAC. */
>> +		netif_device_attach(dev);
>> +		goto out;
>> +	}
> 
> [ ... ]
> 
>> +	au1000_init(dev);
>> +	enable_irq(dev->irq);
>> +	if (dev->phydev)
>> +		phy_start(dev->phydev);
> 
> [Severity: Medium]
> Can au1000_resume() safely assume that netif_running() still matches what
> au1000_suspend() saw?
> 
> The two callbacks take rtnl_lock() separately. When the interface is down,
> au1000_suspend() does not call netif_device_detach(), so
> __LINK_STATE_PRESENT stays set.
> 
> Something could open the interface while the system is asleep. That could
> be userspace with CONFIG_SUSPEND_FREEZER=n, or a non-freezable kernel
> context calling dev_open(). The netif_device_present() check in
> __dev_open() would not block the open. au1000_open() would then request
> the IRQ, run au1000_init() and leave the PHY in PHY_UP.
> 
> au1000_resume() would then take the running branch over a live interface:
> 
> au1000_resume()
>    phy_init_hw()    <- PHY soft reset under a running state machine
>    au1000_init()    <- MAC reset and ring re-init
>    enable_irq()     <- no matching disable_irq(), unbalanced enable WARN
>    phy_start()      <- state is not READY/HALTED, "called from state" WARN
> 
> The running branch copes with a close during sleep through the PHY_HALTED
> check and netif_device_attach() in au1000_close(). The down branch does
> not seem to have an equivalent guard.
> 
> Would detaching the netdev in the down branch as well, or recording which
> path au1000_suspend() took, close this window?

I've implemented both. RTNL serializes each PM callback individually
but does not protect the interval between them.

V7 detaches the netdev regardless of its administrative state and
records whether suspend disabled the IRQ. Resume only restarts the MAC
and PHY and enables the IRQ when that recorded state requires it.

A close during sleep frees the IRQ and cancels the pending restart
while keeping the netdev detached until resume. Recovery through
ifdown/ifup after a failed resume remains supported.

I reproduced the recursive locking and open/resume interleaving issues
in a host harness. All 27 PM regression cases pass with v7 under
ASan/UBSan.

On MTX-1, all 11 boot-smoke checks passed, including 15 down/up cycles
and device PM testing with the interface up, down and never opened.
A separate check confirmed that BMCR_PDOWN remained set across a
device PM cycle with the interface down.

The hardware PM tests used pm_test=devices with freeze. Actual
suspend-to-RAM and PHY error injection on hardware remain untested.

pw-bot: cr
-- 
Florian

