Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795936657;
	b=L1iAAtQUX7q+9/xcelWRICZdfzCkZN/SUKy8MkaMC2vsBrLv6sahKnSmmzNu8ciDi0oH
	 xvqorUfIUDFFjeVixTFfh2mOrLRZgBCNQ1cyqif8utNqvRB5zkompsDnF34p+pRaZDgj7
	 Y1XBSDyzPoyQgxVv89gTs9xI6SC5g793nMK3uKdhtsSBDKF40y9UMEnvDmtKzaQeETFzn
	 FdGfS8Nui2uBdRbtsrjZjQU4b6tg+KpuUIQ+/hZhrt+ncVy8LqGY4qixl275LocEW0yxQ
	 U9UO7Bvm5GcfihtoWPqsOa+l4bJIUQL98tGAnWdJdN8k+7m8eQZcR2UpjbC7NkKBuFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795936657;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XviO2xoZ9/v+cUX9+9bb3Wsx91K2SQwfVrm4pibCLKk=;
	b=kPkxVQ7vl87cPC4rIgb9L1h7c+SsWGUeDbLLBCBPxZ/iPlrVLNNlSpNveIene9u8BJMh
	 bkL1/THC1UG63X4zzV1kYpBqS/YrFrAdeA5kP834TWXgIzS3+OjusMeW+jMocdctWs5XC
	 b0b2zKFDVI3HXJjS6iBW8fLuAl1pRrzu0WeNT9izevY8CCmoN8B3UTGn9R8ldKgxdG87K
	 dc9dYB6IIUeIOAD1DHmhETX7nUH4/bjvLg917SfIYu5tVyqqamgb/DtwNJ/MyuKtcVVaI
	 sP4TpasaA+u/g0lrAXTx/7mkuIQrWjgc6wWwdZJpBJfuWvxMjiekgDYmKHdCEFWmtoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aHA5f+PX;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07D7606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07D7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aHA5f+PX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=XviO2xoZ9/v+cUX9+9bb3Wsx91K2SQwfVrm4pibCLKk=;
	b=aHA5f+PX2YDCgrew/LWOA/hXwOwpPFUrDaJqbhLfwAH+FAfbLL+leavt4c2DSG
	2S3eAJmG0oEWGde0Z4QHNT4ogXNU8bOXFZI0YPzSY0x/nDbxR5BVaxpl5eC5xty+
	goaxgUDPvqjwFv27GSr7jwJkEO3QZ6xkUpXWXDamDzfKI=
Message-ID: <c0834daa-176e-454b-8408-3818ead9c688@163.com>
Date: Sun, 29 Nov 2026 15:16:34 +0800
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
Subject: Re: [PATCH] net: phy: avoid synchronous module request in async probe
 context
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev-bot+sashiko@kernel.org, hkallweit1@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org
References: <20261124070753.25972-1-18255117159@163.com>
 <179559227928.3135.10596298102368144827@kernel.org>
 <0437f8be-41ca-4fb8-b775-ed02413ea16d@163.com>
 <24787f0c-e90e-45f1-a9f3-d0772fbafeaf@lunn.ch>
 <c1ee530d-21bc-4b50-881f-3be9b2654b9d@163.com>
 <04208d88-5611-4b08-b4a3-4030d75fa946@lunn.ch>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <04208d88-5611-4b08-b4a3-4030d75fa946@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3t79S0QtriumZLw--.18235S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFyrKw13Kr18ZrWDJF47Arb_yoWrJw1DpF
	Z8Xa9IvF4vqr4Ivws7Cw40vFyrta1rAr9xWr1kG34a9rZ09r1qvryxKrWjvr1DXws3Ka12
	qrnIyryrCa45AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U5gA7UUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6xMmyWsL0VNIdQAA3I



On 11/26/26 22:35, Andrew Lunn wrote:
>> For v3 I'm considering moving the check to __mdiobus_register() itself,
>> returning -EPROBE_DEFER before the scan when current_is_async() is true.
> 
> Maybe. This code is tricky. There are quiet a lot of comments
> explaining the issues, which the LLM quoted. You should look at the
> comments, and what the LLM said, and think about all the corner cases
> you can think of.
> 
>> __mdiobus_register() already returns -EPROBE_DEFER for the reset-GPIO
>> case, and the deferred-probe retry runs on a normal workqueue where
>> current_is_async() is false, so the synchronous request_module() is safe
>> again. Direct get_phy_device() callers would not be affected.
> 
> This does seem like it could work. However, i'm considering the risks.
> Are there MAC drivers which don't correctly handle EPROBE_DEFER from
> the mdiobus_register variants?
> 
> Such a change would solve it for all MAC drives which probe
> async. However, i think there is a less risky option:
> 
> 		.probe_type = PROBE_FORCE_SYNCHRONOUS,
> 
> for this one MAC driver.
> 
> That is also probably faster. The MAC driver has often done a lot of
> work setting stuff up before it calls mdiobus_register(), which it
> then needs to undo, and do again later. I assume
> PROBE_FORCE_SYNCHRONOUS will completely avoid that, the probe happens
> later in synchronous context, and avoids all this.
> 
> If we see more MAC drivers having this problem, we can then consider
> your general solution.
> 
>       Andrew


Hi Andrew,

I tested PROBE_FORCE_SYNCHRONOUS on the r8169 MAC driver (and reverted
Sky1 back to PROBE_PREFER_ASYNCHRONOUS). The WARN still fires.

The trace still starts at async_run_entry_fn and goes through:

   async_run_entry_fn
   __driver_attach_async_helper
   driver_probe_device
   __driver_probe_device
   really_probe
   platform_probe
   sky1_pcie_probe
   cdns_pcie_hpa_host_setup
   pci_host_probe
   pci_bus_add_devices
   pci_bus_add_device
   device_initial_probe
   __device_attach
   __device_attach_driver
   driver_probe_device
   really_probe
   pci_device_probe
   local_pci_probe
   rtl_init_one
   __devm_mdiobus_register
   __mdiobus_register
   mdiobus_scan
   get_phy_device
   phy_device_create
   phy_request_driver_module
   __request_module



diff patch:
diff --git a/drivers/net/ethernet/realtek/r8169_main.c 
b/drivers/net/ethernet/realtek/r8169_main.c
index f151ab681393..85746643afbb 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -7074,7 +7074,10 @@ static struct pci_driver rtl8169_pci_driver = {
  	.probe		= rtl_init_one,
  	.remove		= rtl_remove_one,
  	.shutdown	= rtl_shutdown,
-	.driver.pm	= pm_ptr(&rtl8169_pm_ops),
+	.driver		= {
+		.pm		= pm_ptr(&rtl8169_pm_ops),
+		.probe_type	= PROBE_FORCE_SYNCHRONOUS,
+	},
  };

  module_pci_driver(rtl8169_pci_driver);





So the r8169 probe still runs inside the async worker of the parent Sky1
controller. PROBE_FORCE_SYNCHRONOUS on the child PCI driver only prevents
scheduling a new async probe for it; it does not change the context when
the child is added during the parent's async probe.

Forcing the Sky1 controller probe synchronous is not an option on the PCI
side: those controllers use PROBE_PREFER_ASYNCHRONOUS specifically so
their multiple root complexes are enumerated in parallel, and serializing
them would hurt boot time and PCIe enumeration. So the fix needs to be in
the phylib/mdio path instead.

Could the phylib maintainers advise on the right way to avoid the
synchronous request_module() when the MDIO bus is scanned from async
context? I'm happy to implement and test whatever direction you suggest.

Best regards,
Hans



