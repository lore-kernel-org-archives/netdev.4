Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302793;
	b=ZEtKTezcR/4nbiQRX6eO99mskRAbWCwPR5p/tRRDOGOM8WWN7eGMaiAboAKWclZVYfrE
	 UyoUfoh1rjaBgEIkgZLKAM6su2JC4J8cOHqipapM2t2f3o8AsvHp91oyZ4rF5tHeR9rfs
	 qpWxDxSABBwUwvdIW0yricBYN1+msZ9TGCWOYt/RlbMQpxxQ7xp8ig2iWppfC+oMPKLqV
	 PZ2JdzVSvseIAW6qojps4F/pYKJbt9Qdg/iSRSG3VlAHHBj/dWN/S0vAzJXAYQh2tKJv/
	 fTXda+5YIHeHEGOGzsCarWR1oL/fzYSfgOmr0fTzoQaOAxkmSVKyCAK8eZZFKuO+DuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302793;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YuzvQGoxyqQtKt51ZCIV540leE4xoADkKO7Cn+L+3ps=;
	b=BtSQssVuamrYzfeGJuSG7851WLm8JeaffrGKysrCXIQPfHjRfqdLQp3VcfJFmn+AFdo2
	 3mPFBvG0gBsENhkfiipcg8B7GuGjkFnP9ZRLKoTuNnXivOVLMRDom5gEWEfIe6WwogGDh
	 wURrL/iCo1rEKuACW8mmgAM8UP0s2iPGXXXvTQBQD7NBU1X4qCXsMzNlX2QXh7iayTJM7
	 uqx+SxE4EZi8MZOGZUPjqIXgzy6Fr3o2D7OOsMS66RDZL4dqPCRNCDhHWojmot6i308Hp
	 tCW/+nz0ImYfh84Tp/i6mYWgCmsuAbM85UEyoqtjGTleryofuaY2rpQ2RDCeEArMLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=SwG3oU88;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CBF606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=SwG3oU88
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797302787;
	bh=YuzvQGoxyqQtKt51ZCIV540leE4xoADkKO7Cn+L+3ps=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SwG3oU88eOdMrU4l10qOWxCX2wCyzF1WViEgP59fXGfKRrIt9J8Orqm8ZxOdTJtmX
	 Fr3x5HIWqV/7qjyDqiP4guG5Hkgs4Ceoaf8KV37P59clk6Ba1VrptWscMsX3OwoteZ
	 vJfEOmC/FInJcwt/FdSVnWnhx+F0xpUWjjwezu+w=
Received: from [198.18.0.1] ([58.206.201.31])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id B9890E87; Tue, 15 Dec 2026 10:46:24 +0800
X-QQ-mid: xmsmtpt1797302784tqgpagqwc
Message-ID: <tencent_69F0BCC4A5FE8040A682C9E9A48A52609B0A@qq.com>
X-QQ-XMAILINFO: MlMz8eaiQGpM3JMhIKHZIHGYYlqZ6z0lqW+EaH6FaAh8by0CroPisS9cTRWX7J
	 FeASUpyCsxTwMr/NMIiRkCaFUZuTvW4OtMl4wFlJmWIw9Ax7ZyuALQrEl1g1+4Z89zz8/sJ6VxJW
	 Mg1DPq9Owb2a1QEjYkEbzaUgdoScUx7wClFSXRHQveXNyag3/ZYiunI+gHCae7U4Fb78U/NXN4Q6
	 Ry3vxVP5q6At44Q0sziohgPw6ExGjCyasJ1CqXCUKyRwsrHTuyVoY9ncBayIFTGWFdXT+Uc1ixar
	 CbKE2KCbegWd2pQfcEUeyyOwgxvcnLmNsg+aM4P8JcK3tNHADKwS8ha1ybDlrlZB8p/zsxNd2kkP
	 mm+3tOcoRDTXf7VsdcbXXOP7X7GEoe2L/18SwtCNc58gP/CAJC+nWBEa3UgkhSuinuEvztmbwVK2
	 6tpaZ8FPULakHSGUymhB/4fNkHmhjcHTGBxTOFl8lCquCYfNLQD4S736gijaRiYuxV1nzDFQqfKc
	 xK9pnoNnmyncQjrG/TpcFO3qpEJR1YzmzwL/Rvam1/ahVL5u2SOcwQSzfhAQvSda5AX6LrFV7qz8
	 qi6OJgnm4myzcsFwNv7Qwo60zFDbk996yenYs1Z6pW910Xg93Fi9htdKn6f087E2c3q7ifk5ff6W
	 2pOVrJOuqdUG05pH9APMIrGkWL56ZoR760ydWW+3tFiS0R/xMqz7K4vOKFMbPuhvexnBKTZ5oxeb
	 jQyYHNJ3FdBJGK+cpKbEqSmD6Utxb3e67gGMkh+IkUP6L2wL9zYNALQyJTW944L4ewLt/cKkQ2qc
	 A8LvU7OHgnV3z1M1DHA6Jy39eDgoBlUMeyi/vE5FHmrZ0XLzzaoDsG3j8UV1cw3fXJh93sqn50Vc
	 7uaQ296gUqTSCBbY/moEMYBUbseD9ETaZmEE4hDVU6YXzXf7hEgujIH0UQQWjIt1CWKlHDJ3+tnn
	 PAPQIAvYmlrlUEug8humjKNbNwfDtnbZDPO336LnDxulCNYcNgBqPWYc+2j11Erj1+KKNklZrlVQ
	 fXxmeeeHQ9IRbgWsaU1hqCg8C4Hb8cMD7aKRP9SB0hlIqHguX0
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-OQ-MSGID: <4b22bbbf-0325-40d1-8c92-774f875634f1@foxmail.com>
Date: Tue, 15 Dec 2026 10:46:23 +0800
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
Subject: Re: [PATCH net] net: ns83820: drain RX tasklet and refill work on
 remove
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 yuanfuxie@stu.pku.edu.cn
References: <tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807@qq.com>
 <179716295846.3136.17754829172631899356@kernel.org>
From: Cheng Lingfei <chenglingfei@foxmail.com>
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

The helper uses &dev->tq_refill. It replaces dev->tq_refill.func with a
delayed wrapper, then queues &dev->tq_refill. The wrapper invokes the
saved original queue_refill() with the same work pointer, so
cancel_work_sync(&dev->tq_refill) waits for that callback.

> 
> Reading the code, the in-tree race does look real. Could the changelog
> say the bug was found by inspection? It could then either drop the
> synthetic splat or label it as instrumentation output, so stable
> backporters don't read it as a reproduced in-tree use-after-free.
> 

The bug was found by code inspection. I've dropped the synthetic splat
from v2 and explicitly described the helper instrumentation.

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

-- 
Best regards,
Lingfei Cheng

