Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676360;
	b=06qbXnpTT5U5UkAaCyoLSQk71yRo0Q+nieRfJ8YN8vNSgteadBxqzghcpDhneyeerDWL
	 DALjUdZkbTobk279QNMjxnFAu0cKwyK5SNLZSvLQ24oyUCOBBS6y9Mh8a/EsfVM71V3+s
	 tP3WDAyPy4suG9n5bQDxXP+BpslUxJe7MPnq543GNznbC5Sc/WX4Hah0lBJIfr7o7stiA
	 k/FtsY1jygsPujjBjInSEbKr8gzkJXuvO0eaxcJUwVmmGviMmdi1CADkhCAYGL7jGG8Jt
	 J9xtK3BS0RVNd6f3gDUBvH9HzS+x+GOPhGX1amT27IvAwwrawYEUjCYvJj7oJaxrswA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0PyVu2obkyFQ76CF6UOcIZmUe8VyUnJe+d3ltTA35NU=;
	b=N8rMq2RnuOZju26kb94GvQ9CzR5xe0ciclL8as1jt7xrSacHET9lmxDdn+TfGzM1hAY/
	 iFsSsfLfLwagYB/xjGc3sRoXEIoh0vNnOrqqE0gRGDJ6XpvdZ2+7Vphq+KZry3gxGMk0g
	 bLxKOlHd9DGo8izZ9F/AlrFXKvN95lJUHOt8dGw+So5EPAdRuYDsiAZdmY1Byx7dnkGsH
	 yPxzzs5s+5AVAHaIz+NrffI7dhwOmlc0ry+5kXHW+HbbTAaLoxd/to6o5Oooyn6cXmIym
	 JFCua+00fXUmoahUHtdTjReQEatwSL20Wrl5ZVb+EGlpbtVrt6NyUgNaUTgbMd/tHvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOXGerjV;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B45606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B45606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOXGerjV
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so3967515eec.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798676359; x=1799281159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0PyVu2obkyFQ76CF6UOcIZmUe8VyUnJe+d3ltTA35NU=;
        b=TOXGerjVamVfr70CDke0qsfW9hpgzSG4YLvkfgABWr5IDpFzjXeRBTW4DJcs8JSg7B
         rGGid3HS9g06E+JFH6Tj2o2uFskr/5hrJPcLhGbbexH6/0VtkqKK89s7zyfoUNnCDT6W
         GgnxCGAt5F6Muj58ecUDi7y12jEivQHX5HTqyD/KdqZ6D2SGLn/a6lM0Wnhu/k2aHuvJ
         Zzjmt5iN7mS+LTl7V5oP05vUoi6K7495CHWy6h8Dn0vTSgFHdiRFNVEAPpz9ER/mPvzw
         XyKj8WX8mOg68guP8J+uYoBj3u46Yce0Eh0XWkldF261ak5Rpawn/rJJRBUeeazciMjw
         0Zsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676359; x=1799281159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0PyVu2obkyFQ76CF6UOcIZmUe8VyUnJe+d3ltTA35NU=;
        b=yofCoSrlZt2Pwmhthu00UG+pRVGgKx6uktaMLe7hRooAY45hbaa57u8b0xdc7URK0g
         0uuxolxHFOt66CVvgbJcr1Rx5IBdH1aCZAowskL7EpPEsCUOiOhuoS2GG4l0YWEdhZBL
         T8rXpU2TVkoTew2rTasMmPzUUSCkl6/wsQVhl6ddyqAogOx3s6VQvWSZJ1Yf50eASUyU
         ZqxwrYiWjNEjUDX2a/V0BlJPtxlMjoza416b+F0Rzz05Vo1r6Ku/YhTcHKlmObMApj+B
         bofuF5mQxJYawL9Bc7g1HSxAaA98aqiqyfIf5a0nEHHRjMymxCd59B4AG8RyucebM+9+
         +Wqg==
X-Gm-Message-State: AB4q+uGxM2Cn9ZAIHX4XIrlGgkbD3o736JnySS6yVjhsgu6Y7zED5lRi
	cIPyHWXoRTgtkxwNlxw9XmHpZap29RVECLidz9p4s7zX/KGW5Z8AziEE
X-Gm-Gg: AZFdTZeVhBnN9Ry0k6acxR8ooZxC3lv1t4kTt8IzN3YfS91GyemyTgajeLDW3DDN57m
	J1iWS2cOiyDZEf16xXlKYcQdbM7Xlhlwx/riNnbYf7N2bDEnTc/d1qTVuL0/XHMaZvjepXZ9Vn/
	20m6k09B2wzcYvOrWRtM7YsOeXWyFCTG1f7kR36jt4DAfJMI7Y+umZ0gw2yaM0raNzjlkrUZGxC
	rF2EeT1Lq1q05nj+ecnqbB8IXTw54/Sg3pLl1uqJRTaOjja0meuqSHrM2WkX7Zec4YlE799Pnx7
	kNfysPfDlMSH1OcEmrYY1Cp7kouYvFcjuk2UooWJ0Oledu+zL7UWbl6eFKy4lfhkT8xA8Lv6pEn
	YcaraN5GT81Jr9kFw9QLu5xWIw7LLWoU4fzKGt+9UXBi+//vgcR/qrtT4v5JfKSNldjYXMQk8hO
	idqPJWG0qQfPXljSiouq97XR0MoyseCxJgBkxYonFrIKfc1xsozpkYUatiwLApayb2UziIGz5lG
	hmptc2oMNxdaQCgKWRK8j75UmYqy37BqM1UhHO9UZIkGbSO02lDevySAP8KMvlAbvx42gMaG7/Y
	VT2k1Er+VzAfL3W9YnfHCqFX1Xf51dKr8Sxw+jqRD7x70YwXMsM6H4BWxQ3kARj4z4anvVm7dCZ
	ETF8yNG7SZYck8bAvIuG5/A==
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr40242396eec.21.1798676359055;
        Wed, 30 Dec 2026 16:19:19 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm87035768eec.0.2026.12.30.16.19.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 16:19:18 -0800 (PST)
Message-ID: <b214c190-0e1f-4973-bd17-0ff399ad8f62@gmail.com>
Date: Wed, 30 Dec 2026 16:19:17 -0800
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
Subject: Re: [PATCH net v8 09/12] net: phy: add helpers for MAC-managed PHY
 power transitions
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-10-f.fainelli@gmail.com>
 <179818811987.179043.16673725066940286341@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818811987.179043.16673725066940286341@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:41 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 3 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] phy_init_hw_and_resume() (drivers/net/phy/phy_device.c:2176)
>    is meant to bring a stopped PHY back up so the MAC can be set up…
> - [Medium] net: phy: phy_init_hw_and_resume() skips suspend after failed
>    soft_reset()
> - [Medium] net: phy: phy_init_hw_and_resume() can unbalance PHY clk on
>    init failure
> - [Low] Likely false positive.
> 
> --
> 
> net: phy: add helpers for MAC-managed PHY power transitions
> 
> This commit adds two helpers. phy_init_hw_and_resume() reinitializes and
> resumes a stopped PHY. phy_suspend_for_pm() works like phy_suspend() but
> returns success when phylib keeps the PHY awake for Wake-on-LAN. Both are
> meant for the Au1000 driver, which needs the PHY up before it enables the
> MAC and down before it gates the clock that supplies MDIO.
> 
>> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
>> index 06c5a8c8cc2a2..a6720ce358707 100644
>> --- a/drivers/net/phy/phy_device.c
>> +++ b/drivers/net/phy/phy_device.c
> 
> [ ... ]
> 
>> @@ -2141,6 +2163,44 @@ int phy_resume(struct phy_device *phydev)
>>   }
>>   EXPORT_SYMBOL(phy_resume);
>>   
>> +/**
>> + * phy_init_hw_and_resume - initialize and resume a stopped PHY
>> + * @phydev: PHY device to bring up
>> + *
>> + * The caller must serialize this with other power transitions and keep
>> + * the PHY state machine stopped. On failure, try to suspend the PHY again
>> + * before the caller removes access to the MDIO bus.
>> + *
>> + * Return: Zero on success or the original setup error.
>> + */
>> +int phy_init_hw_and_resume(struct phy_device *phydev)
>> +{
>> +	int ret, err;
>> +
>> +	ret = phy_init_hw(phydev);
>> +	if (!ret) {
>> +		mutex_lock(&phydev->lock);
>> +		ret = __phy_resume(phydev);
>> +		/* A failed resume may already have powered up the PHY. */
>> +		if (ret)
>> +			phydev->suspended = false;
>> +		mutex_unlock(&phydev->lock);
>> +	}
> 
> [Severity: Medium]
> The kernel-doc says the caller must keep the PHY state machine stopped.
> Can a caller with an interrupt-driven PHY actually guarantee that?

No, phy_stop() alone does not give that guarantee. An interrupt can 
queue work while the PHY is still in PHY_HALTED and the worker can 
suspend the PHY again. I reproduced that ordering in a host test using 
the v8 interrupt and state machine code.

Au1000 only attaches a PHY on its polling path. The static path that
can assign a PHY IRQ returns before phy_connect(). V9 checks for
PHY_POLL before preparing the PHY. This also excludes
PHY_MAC_INTERRUPT. The MAC IRQ is separate.

> 
> phy_stop() sets PHY_HALTED and calls phy_stop_machine(). It does not free
> or disable the PHY interrupt, and phydev->interrupts stays
> PHY_INTERRUPT_ENABLED. phy_init_hw() then re-arms the PHY side of the
> interrupt through drv->config_intr().
> 
> Suppose a PHY interrupt arrives after phy_init_hw_and_resume() returns but
> before the caller's phy_start(). The path would be:
> 
> phy_interrupt()
>    drv->handle_interrupt()       /* under phydev->lock */
>      phy_trigger_machine()
>        phy_queue_state_machine(phydev, 0)
> 
> Then, in the state machine work, with phydev->state == PHY_HALTED:
> 
> _phy_state_machine() returns PHY_STATE_WORK_SUSPEND
> _phy_state_machine_post_work()
>      if (state_work == PHY_STATE_WORK_SUSPEND)
>          phy_suspend(phydev);
> 
> This helper has just cleared phydev->suspended. Wouldn't this power the PHY
> down again right after the helper reported success? For a MAC whose MII
> clock comes from the PHY, that is the state this helper is supposed to
> avoid.
> 
> There is also a locking question. phy_init_hw() writes the
> phydev->suspended bitfield and runs the driver's config_intr and EEE
> register sequences without phydev->lock. handle_interrupt() and the state
> machine run under that lock. Can these race?
> 
> mdio_bus_phy_suspend() and mdio_bus_phy_resume() avoid this by setting
> phydev->irq_suspended, but both return early when mac_managed_pm is set.
> Should phy_init_hw_and_resume() gate the PHY IRQ in a similar way? If not,
> should the kernel-doc say that the helper is only safe for polled PHYs?
> 
> au1000_start(), added later in the series, uses PHY polling, so it is not
> affected today. This is still an exported API, though.
> 
> [ ... ]
> 
>> diff --git a/include/linux/phy.h b/include/linux/phy.h
>> index 21afc2082b174..64069320e8538 100644
>> --- a/include/linux/phy.h
>> +++ b/include/linux/phy.h
>> @@ -2190,7 +2190,9 @@ void phy_device_free(struct phy_device *phydev);
>>   void phy_device_remove(struct phy_device *phydev);
>>   int phy_get_c45_ids(struct phy_device *phydev);
>>   int phy_init_hw(struct phy_device *phydev);
>> +int phy_init_hw_and_resume(struct phy_device *phydev);
>>   int phy_suspend(struct phy_device *phydev);
>> +int phy_suspend_for_pm(struct phy_device *phydev);
> 
> [Severity: Low]
> This isn't a bug, but neither phy_init_hw_and_resume() nor
> phy_suspend_for_pm() has an in-tree caller in this patch. The callers
> arrive later in the series:
> 
> au1000_start() in "net: au1000: keep the MAC stopped until the PHY link
> is ready"
> 
> au1000_suspend() in "net: au1000: stop the MAC before PHY suspend during
> system sleep"
> 
> If the au1000 changes are meant for stable, would it help to note that
> they depend on this patch, so backporters pick it up as well?

Yes. The phylib patch is now 10/13 and names both users. The Au1000
open/close and system sleep patches, 11/13 and 12/13, also name their
prerequisites.

I tested v9 on the MTX-1 with the LAN83C183 in polling mode. The
regular kernel passed 15 reopen cycles and five device PM cycles.
With separate test instrumentation I injected -ETIMEDOUT after real
BMCR writes and -EIO from config_init() after resume. I checked both
ifup and device PM recovery. All five cases left BMCR_PDOWN set and
I could bring the interface back up without rebinding the driver.
After restoring the regular v9 kernel, I cycled eth0 and received
all 100 ping replies.

The clock and IRQ cases were host tests. The board tests used
pm_test=devices with freeze. I did not test suspend-to-RAM.

> 
>>   int phy_resume(struct phy_device *phydev);
>>   int __phy_resume(struct phy_device *phydev);
>>   int phy_loopback(struct phy_device *phydev, bool enable, int speed);
> 
> [ ... ]
> 
>> @@ -2141,6 +2163,44 @@ int phy_resume(struct phy_device *phydev)
>>   }
>>   EXPORT_SYMBOL(phy_resume);
>>   
>> +/**
>> + * phy_init_hw_and_resume - initialize and resume a stopped PHY
>> + * @phydev: PHY device to bring up
>> + *
>> + * The caller must serialize this with other power transitions and keep
>> + * the PHY state machine stopped. On failure, try to suspend the PHY again
>> + * before the caller removes access to the MDIO bus.
>> + *
>> + * Return: Zero on success or the original setup error.
>> + */
>> +int phy_init_hw_and_resume(struct phy_device *phydev)
>> +{
>> +	int ret, err;
>> +
>> +	ret = phy_init_hw(phydev);
>> +	if (!ret) {
>> +		mutex_lock(&phydev->lock);
>> +		ret = __phy_resume(phydev);
>> +		/* A failed resume may already have powered up the PHY. */
>> +		if (ret)
>> +			phydev->suspended = false;
>> +		mutex_unlock(&phydev->lock);
>> +	}
>> +
>> +	if (ret) {
>> +		/* On init failure, keep the suspend state left by reset.
>> +		 * Checking WoL can take phydev->lock.
>> +		 */
>> +		err = phy_suspend_for_pm(phydev);
>> +		if (err)
>> +			phydev_warn(phydev, "failed to suspend after setup error: %d\n",
>> +				    err);
>> +	}
>> +
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(phy_init_hw_and_resume);
>> +
>>   /**
>>    * phy_reset_after_clk_enable - perform a PHY reset if needed
>>    * @phydev: target phy_device struct
> 
> [Severity: Medium]
> Can this call drv->suspend() a second time without a resume in between,
> and unbalance a PHY clock?

Yes. I was relying on phydev->suspended after reset. Clearing that bit
says nothing about whether the driver has re-enabled its clock. With
the rtl821x suspend and resume callbacks and a simulated clock, I
reproduced the extra disable on a reset polling timeout and on a
config_intr() failure after reset.

I also found the converse on successful reopen. phy_start() calls
__phy_resume() unconditionally, so after an explicit resume the
driver could acquire a second clock reference.

> 
> The commit message says that honoring the suspend state left by
> phy_init_hw() avoids this. But phydev->suspended == 0 after a soft reset
> only means that the reset cleared BMCR_PDOWN. It does not mean that
> drv->resume() ran and re-enabled resources managed by the driver.
> 
> Take a suspended RTL8211F with an external clock (priv->clk),
> realtek,clkout-disable set and WoL disabled. rtl821x_suspend() has
> already called clk_disable_unprepare(priv->clk). Then:
> 
> phy_init_hw_and_resume()
>    phy_init_hw()
>      rtl8211f_config_init()
>        rtl8211f_config_clk_out()
>          genphy_soft_reset()
>            phydev->suspended = 0
>            phy_poll_reset()      /* fails */
>    /* __phy_resume() skipped, priv->clk is still disabled */
>    phy_suspend_for_pm()
>      phy_suspend_internal()
>        rtl8211f_suspend()
>          rtl821x_suspend()
>            genphy_suspend()
>            clk_disable_unprepare(priv->clk)      /* second disable */
> 
> An error from a later step in phy_init_hw(), such as
> rtl8211f_config_intr(), ends up in the same place. If genphy_suspend()
> succeeds, the clock is disabled and unprepared twice for one enable.
> That can trigger the clock framework underflow warnings, or drop a
> reference held by another user if the clock is shared.
> 
> The commit message also says that a successful soft reset clears the
> suspend state. genphy_soft_reset() clears it before phy_poll_reset(), so
> a failed reset can clear it too.
> 
> phydev->suspended seems to be standing in for two things here: whether
> the hardware is powered down, and whether drv->suspend() still needs a
> matching drv->resume(). Would it make sense to record the suspend state
> before calling phy_init_hw(), and on failure either run the resume
> callback before suspending again or only put the hardware back into
> power-down? Or should drivers like realtek track whether their clock is
> enabled?
> 
> [Severity: Medium]
> Can this leave the PHY powered up when drv->soft_reset() itself fails?

Yes. V9 resumes a suspended PHY before calling phy_init_hw(). This
restores the driver's resources before reset can change the hardware
or the cached suspend state. If initialization fails, Au1000 can
call phy_suspend_for_pm() outside the PHY lock and return the original
error. That works whether or not the failed reset cleared the flag.

If resume itself fails, the MAC leaves link management stopped and
propagates the error. Only the PHY driver knows which resources it
acquired.

For the LAN83C183, a timed-out write can still change BMCR_PDOWN.
The driver tries to restore power-down on a failed resume and allows
for the recovery delay on retry. It also checks for a late power-down
write during initialization.

After MAC setup, phy_start_resumed() starts link management without
calling the resume callback again. Its documentation spells out the
requirement to keep the state machine stopped, including preventing
IRQs from queuing work. Existing phy_start() callers are unchanged.
-- 
Florian

