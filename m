Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304483;
	b=ml7YsHH/mvAhZ7a08KIz+FMXKQ5FS+LNHV+82cfor74fvI3UZ0ByjCRDA1K2ML9eu1bC
	 /enq+nuRL4Ud8moNOs7T4JIvehID5ybI/ObBLMxHkZ+LHNJgKlkhU3BVa2KtENIReSIVm
	 fexdgqU9jAbZmA5hiBv5DqDBj5sxmj1V2e/HkjUxUuuG8g3DUoLaG74MsgsrOdWe7PUaF
	 QmB/HjE4G02Laew0VIU0ujT3RKTW30mYiMfwCcBPkrTydi4zAppPW3b158+Uwj/67xeaK
	 KyliYUCCAvdi3TBSdvmIE1k9y/SC1DQLdSCtarmzeCZCg85qe9fNgjxf+isTtqwwyDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304483;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=n0815M4vCYAuDoVs0ooeXl3iblmRmOgr7NZPzoOffE4=;
	b=j46cK8wIfgtRoM/AvErp5DmkugfLCKcIWnmf9fHlWHOy2wXxi+d59NS+i57hcFvUoAtu
	 XP3fhK20pu8zFcOAzxEHU7QuiUGxpdyq1p1HM4qPXG7CW0Uqfk2C/aeVP/CVVD6pHJcoZ
	 9/Km/lka62TiNSRDCl0I9pO++hYTB2+YhXmlaJuc6fLVNcOloJDruRoYyU46YVQ7hUe4i
	 Q4xnhvqBOJqPSIOznx/LkYmQMsFIxUl3WEJ79IwugCyKccMxgRaa9lJDxoAlKdlhvQ9Dp
	 zp46UzR2viqAnSzkycy6KOe0th0keXozipObcp7oKQ6EXJmDZLCsm9lm3G4EGj+hhIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=C1Y9PUrr;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746EA606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=C1Y9PUrr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797304472;
	bh=n0815M4vCYAuDoVs0ooeXl3iblmRmOgr7NZPzoOffE4=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To;
	b=C1Y9PUrrHNPsUux2c7Bye6DK/jhQD/feBq7w0rKrBRUIaYNb0bCQ2w5LY7GGpsyaU
	 OF/UAbiZDRsmEbFhEjQSdFF60vlaNCYGJhb3TuNMdGLnk4q/znTQrXkb6m/Mg5/nwU
	 ry/YFxLxAUj80ZJ7dCUzE70K2HaYImCWbfsbewaw=
Received: from [198.18.0.1] ([58.206.201.31])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 39E1923C; Tue, 15 Dec 2026 11:14:30 +0800
X-QQ-mid: xmsmtpt1797304470tu0wlwjr8
Message-ID: <tencent_B1F33A3BA201D86B3C8671163FCB90396008@qq.com>
X-QQ-XMAILINFO: MfaQozQtRYi2O/lON8ACm/4z4F8ZcSrIPuMhnw61DMNw3zNjEsUmit3hA03GwF
	 +/dM/7EBiDwpzrKV7LJyYGoBg+dKFkZw4LpylTu++B3RR0wY7DJUPca0CsOetZTPX9Hb7Gl39B8Y
	 pJgcJVUm977kike5t5ftps+MXucIAq0HQz2QHy3CNnxWCrF1DqP1EYtfY5EOxvFd7r5Uo7OxCypj
	 4vH94swXCmDsrPuIIatNyzHsEqKRO4KIhI/xq+BVhcAPGE+GO9ZLd2JN5OPCK2vycL+MM0CAFd0V
	 c6n9izI5JU6YG4y4X+LhndfI1/mngAeVLm5OrwVSQMFuwBNqZLjz2muFlTqMzsQd8sc30Dx1V7oK
	 mKuoDJwybLAHpt1rwTipLk1U6LoeQjJOLHfbj8Dr36aLimBtd4E+fYJx+1rtB1SW3AVQQ3sQoOxF
	 tkVDK7b4n7kdgyznZDyVO9VS8x5yg/7yD41kh42Xef5sCt5IGX1DMjNQZltKZZEu2pGPUfrUGZqA
	 DwZYlzZCl07Q219Jj1GlFQEqePZDIPeBiFbpXWO2/vUlYhvdIQYsyI3dKV8hTIbGw3/cKYUbmcKF
	 KG6TGZqaovJwbYxsyMRo2OpLJqQ4XZwlt2DTl6cuQv8GrMMHynqOjtxefWrU7blb6fhBaZpVfd89
	 8qZ3Z0l5eKB7Qdvrzo+7dyHzwi3lIJ3ALNsIUacbvYGYgZlkZqZKIzCjUNY7NROwe4q9XKGaNpQ4
	 AP4373A+X/TEpICQeq7Byq0/ghm1+SKW3SUHKt/dk3CgP6mAnb8jTeAp/KXI+8d0N5uMvt9vRwTS
	 tMKrJP8ttTJnBUbtOjBxphhmX6SQ8vE6VsGXXqIiyeTfBty86R1G9cZ7oiz5gP9NwC2o50lcgK9j
	 ZLY3VWb8ZgFnJCXalKY7j1VuNZJ0Jdxulc8HsngFrHX7Xug2PEcG57loOplbi7rEQMSZEYS67qeD
	 x3vJCv/nuWeJE6rBXzmZR5e6YvLtWBfojod/oaabKSJmnmndjnTCA8ZprQe2zOLJT1R4QbKVE/VB
	 8JjBkErErX5uJX3WkZCMDRxJ6jjdPyRsEkYRgqdTkhas+TE+qaGNAqv45JOlAQF8aiL7lbY5aLJd
	 siIqV63qvZxZ4mfH0WC0/GzGjTBukP49rnPJejUxFJ28MCdQif30pDo0rktw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-OQ-MSGID: <c7ec78a7-1847-4a1e-affd-cafa2b75c50f@foxmail.com>
Date: Tue, 15 Dec 2026 11:14:29 +0800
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
From: Cheng Lingfei <chenglingfei@foxmail.com>
Subject: Re: [PATCH net] net: ns83820: drain RX tasklet and refill work on
 remove
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 yuanfuxie@stu.pku.edu.cn
References: <tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807@qq.com>
 <179716295846.3136.17754829172631899356@kernel.org>
In-Reply-To: <179716295846.3136.17754829172631899356@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/13/2026 7:55 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The patch puts the refill-work/tasklet drain in the wrong place.
> - [Low] The KASAN splat in the commit message shows the faulting work
>    function as delayed_refill+0x70/0xc0 [ns83820_trigger], an out-of-tree…
> 
> --
> 
> net: ns83820: drain RX tasklet and refill work on remove
> 
> This patch adds tasklet_kill() for rx_tasklet and cancel_work_sync() for
> tq_refill to ns83820_remove_one(), after unregister_netdev() and
> free_irq(). The aim is to stop either one from running against unmapped
> MMIO or a freed netdev. The commit message includes a KASAN splat from a
> synthetic reproducer.
> 
>> Found by static analysis and validated with KASAN on Linux 7.4-rc6
>> under QEMU using an emulated e1000 as a substitute device. A helper
>> altered PCI/RX state and manually queued refill work with a delayed
>> callback. The UAF occurred in three unpatched runs and was absent
>> in the patched run with the same helper.
> 
> [ ... ]
> 
>>       queue_refill+0x23/0x1c0 [ns83820]
>>       delayed_refill+0x70/0xc0 [ns83820_trigger]
>>       process_one_work+0xbd6/0x1040
> 
> [Severity: Low]
> 
> This isn't a bug in the code, but a question about the evidence in the
> changelog. The work function in this trace is delayed_refill() from the
> out-of-tree ns83820_trigger helper, which then calls queue_refill(). The
> test also bound the driver to an emulated e1000, not DP83820 hardware.
> 
> cancel_work_sync(&dev->tq_refill) can only wait for work queued on
> dev->tq_refill. Suppose the helper queued its own work item and called
> queue_refill() directly. The patch would not affect that work, so
> "absent in the patched run" would not show that the fix works. If the
> helper replaced the callback on dev->tq_refill instead, the result would
> hold.
> 
> The reproducer is private, so which work_struct did the helper use?
> 
> Reading the code, the in-tree race does look real. Could the changelog
> say the bug was found by inspection? It could then either drop the
> synthetic splat or label it as instrumentation output, so stable
> backporters don't read it as a reproduced in-tree use-after-free.
> 
>> diff --git a/drivers/net/ethernet/natsemi/ns83820.c b/drivers/net/ethernet/natsemi/ns83820.c
>> index cdbf82affa7be..6df157b4199dd 100644
>> --- a/drivers/net/ethernet/natsemi/ns83820.c
>> +++ b/drivers/net/ethernet/natsemi/ns83820.c
>> @@ -2209,6 +2209,8 @@ static void ns83820_remove_one(struct pci_dev *pci_dev)
>>   
>>   	unregister_netdev(ndev);
>>   	free_irq(dev->pci_dev->irq, ndev);
>> +	tasklet_kill(&dev->rx_tasklet);
>> +	cancel_work_sync(&dev->tq_refill);
>

We tested under QEMU/KASAN with an emulated e1000 as a substitute 
device. The helper queues the driver's own tq_refill work with a delayed 
wrapper calling the original queue_refill(). Unbinding the opened device
reproduced the UAF in 3/3 unpatched runs and 0/3 runs with the revised 
patch.

> [Severity: High]
> 
> Does this drain run too late? By this point unregister_netdev() has
> already called ndo_stop. ns83820_stop()->ns83820_cleanup_rx() has freed
> the RX skbs, and nothing drained tq_refill or rx_tasklet first.
> 
> The refill work can be queued before stop clears rx_info.up:
> 
> ns83820_rx_kick()
>      if (dev->rx_info.up && nr_rx_empty(dev) > NR_RX_DESC*3/4)
>          schedule_work(&dev->tq_refill);
> 
> The work may also already be running, for example blocked in a
> GFP_KERNEL allocation. queue_refill() only checks rx_info.up for the
> kick, not for the refill:
> 
> queue_refill()
>      rx_refill(ndev, GFP_KERNEL);
>      if (dev->rx_info.up)
>          kick_rx(ndev);
> 
> ns83820_cleanup_rx() clears rx_info.skbs[] without rx_info.lock and does
> not reset next_rx or next_empty. That keeps nr_rx_empty() above the
> threshold. rx_refill()->ns83820_add_rx_skb() can then store freshly
> dma_map_single()'d skbs in the cleared slots, and it writes their
> descriptors as device-owned.
> 
> On the remove path, the cancel_work_sync() added here only waits for
> that late work to finish. ns83820_remove_one() then frees the RX ring
> with dma_free_coherent() and frees the netdev with free_netdev().
> 
> Doesn't that leak the re-added skbs and their DMA mappings, and free a
> descriptor ring that is still marked device-owned?
> 
> The ifdown/ifup path is not covered by this patch either. This part
> predates the patch, but it is the same race of refill work outliving
> teardown. Stale skbs left in rx_info.skbs[] survive until the next
> ndo_open. There, ns83820_setup_rx() resets the indices and descriptors
> but not skbs[]:
> 
> ns83820_setup_rx()
>      dev->rx_info.next_rx = 0;
>      dev->rx_info.next_rx_desc = dev->rx_info.descs;
>      dev->rx_info.next_empty = 0;
>      ...
>      ret = rx_refill(ndev, GFP_KERNEL);
> 
> Could that rx_refill() then hit this check in ns83820_add_rx_skb()?
> 
>      BUG_ON(NULL != dev->rx_info.skbs[next_empty]);
> 
> Would it work better to call tasklet_kill(&dev->rx_tasklet) and
> cancel_work_sync(&dev->tq_refill) in ns83820_stop()? They would go after
> rx_info.up = 0 and synchronize_irq(), and before ns83820_cleanup_rx().
> ns83820_stop() runs under RTNL and queue_refill() doesn't take RTNL, so
> this shouldn't deadlock. It would also cover both ifdown and remove.
> 
> ns83820_remove_one() may still need a tasklet_kill() after free_irq(),
> because the shared IRQ handler can schedule the tasklet while the
> interface is down. With rx_info.up == 0, that tasklet can't requeue the
> refill work.
> 
> [ ... ]
> 

Agreed. I'll send v2 to fix these issues.

pw-bot: cr

