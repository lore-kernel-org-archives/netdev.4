Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162959;
	b=sSUDGv0lr8/LcHeA3kjWDlovf94ZHTnlOcOsmEqvZfwUqPKl5cyoYtokgDFqmuEhMAEq
	 YFrzWqRK9+cYB3L/JwU/DziQ+WaJRXj5ZLO0AavfKuBbZc2IAG5ylSseT7clS4S2XzKgw
	 ANSjy8qYuWbXhc8ohpIl9fEU09pdnqfG32om4GV6JNABcD/DHpCkAoYgMNqOMd0eexVnm
	 +5v3xNJN6HMDdjTIqeePrtCWHWZpcDwRi/W07zU0d1mfFLRnz0gMsqjCPHXiBlQnpZChJ
	 zdUPC6LIvDZuZ7evxVwvahtPUBKDxpsxT9cKYEvxRMdnnYXSai6mKlcmgdd6OQADdMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162959;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WMgixh9lc9NSqGPKKklsaU9lhneDq/w5NS0uRRvqMZ0=;
	b=e/j01v4pBOR/U6h5LWbUecvGRD+g4cOwQ5TJ3RImReYxmjZqhQUnl2nBlfNkax0IMO0k
	 ijuISIZI5425R6mRbmLgLRfOOe5RCm3JW7MF/O5LSIQ3uMIS03rv8UP0tqQd5n2y95cgV
	 x2GrAVhKmAmqzCEN+UHxao7qzfiYiTV0Qi/Fg540hlH/UXdCdE5vxUiSlCsYZZ7urbFny
	 3RTwV0zdSgkhknOwe43zHen8sMXWnZOIinKHTqaRDSqA0SW4iikejfhlXhs+IZEgVcqPz
	 4DoRuJSEp7A2xmiS5zUZbKtl0/Jc81Tp/Klby9rny43QyWo+hXrXlpq8W/SB3kJFWgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFU9+FNs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F36B606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFU9+FNs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009EF1F00936;
	Sun, 13 Dec 2026 11:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162959;
	bh=WMgixh9lc9NSqGPKKklsaU9lhneDq/w5NS0uRRvqMZ0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QFU9+FNsjLEV8z81/ORzqHNsDTWoZK2XecWCT1eJGZYYGGikt44iBtSblDZSSQv1c
	 eaq9l7sjF2gsuN5ZqcJCSuejrb59bkEmdFICdAK3/acZ6gTV8dzINpgVunEAB3mVaD
	 uc5MsutH/AcYz68oIFH544QdQ0GkUPlLckUfV19RORtpNJOt33IjYcZvfEfqzUOkl6
	 yAyzBVDGnT8aq2yMppNkIFpzZT6ruR/ikHnnWUFwRBfqY1cygTnrM1fN+41rYRFl0Q
	 zGzeQX1OgUkQm6JHNTQuKH0esEM5VxYRTnOMalSkPdbGNSAeSRHyFYHAX49EbnhsG2
	 AWh622iPTrJQA==
Subject:
 Re: [PATCH net] net: ns83820: drain RX tasklet and refill work on remove
From: netdev-bot+sashiko@kernel.org
To: chenglingfei@foxmail.com
Cc: andrew+netdev@lunn.ch, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 yuanfuxie@stu.pku.edu.cn
Date: Sun, 13 Dec 2026 11:55:58 +0000
Message-ID: <179716295846.3136.17754829172631899356@kernel.org>
In-Reply-To: <tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807@qq.com>
References: <tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807@qq.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch puts the refill-work/tasklet drain in the wrong place.
- [Low] The KASAN splat in the commit message shows the faulting work
  function as delayed_refill+0x70/0xc0 [ns83820_trigger], an out-of-tree…

--

net: ns83820: drain RX tasklet and refill work on remove

This patch adds tasklet_kill() for rx_tasklet and cancel_work_sync() for
tq_refill to ns83820_remove_one(), after unregister_netdev() and
free_irq(). The aim is to stop either one from running against unmapped
MMIO or a freed netdev. The commit message includes a KASAN splat from a
synthetic reproducer.

> Found by static analysis and validated with KASAN on Linux 7.4-rc6
> under QEMU using an emulated e1000 as a substitute device. A helper
> altered PCI/RX state and manually queued refill work with a delayed
> callback. The UAF occurred in three unpatched runs and was absent
> in the patched run with the same helper.

[ ... ]

>      queue_refill+0x23/0x1c0 [ns83820]
>      delayed_refill+0x70/0xc0 [ns83820_trigger]
>      process_one_work+0xbd6/0x1040

[Severity: Low]

This isn't a bug in the code, but a question about the evidence in the
changelog. The work function in this trace is delayed_refill() from the
out-of-tree ns83820_trigger helper, which then calls queue_refill(). The
test also bound the driver to an emulated e1000, not DP83820 hardware.

cancel_work_sync(&dev->tq_refill) can only wait for work queued on
dev->tq_refill. Suppose the helper queued its own work item and called
queue_refill() directly. The patch would not affect that work, so
"absent in the patched run" would not show that the fix works. If the
helper replaced the callback on dev->tq_refill instead, the result would
hold.

The reproducer is private, so which work_struct did the helper use?

Reading the code, the in-tree race does look real. Could the changelog
say the bug was found by inspection? It could then either drop the
synthetic splat or label it as instrumentation output, so stable
backporters don't read it as a reproduced in-tree use-after-free.

> diff --git a/drivers/net/ethernet/natsemi/ns83820.c b/drivers/net/ethernet/natsemi/ns83820.c
> index cdbf82affa7be..6df157b4199dd 100644
> --- a/drivers/net/ethernet/natsemi/ns83820.c
> +++ b/drivers/net/ethernet/natsemi/ns83820.c
> @@ -2209,6 +2209,8 @@ static void ns83820_remove_one(struct pci_dev *pci_dev)
>  
>  	unregister_netdev(ndev);
>  	free_irq(dev->pci_dev->irq, ndev);
> +	tasklet_kill(&dev->rx_tasklet);
> +	cancel_work_sync(&dev->tq_refill);

[Severity: High]

Does this drain run too late? By this point unregister_netdev() has
already called ndo_stop. ns83820_stop()->ns83820_cleanup_rx() has freed
the RX skbs, and nothing drained tq_refill or rx_tasklet first.

The refill work can be queued before stop clears rx_info.up:

ns83820_rx_kick()
    if (dev->rx_info.up && nr_rx_empty(dev) > NR_RX_DESC*3/4)
        schedule_work(&dev->tq_refill);

The work may also already be running, for example blocked in a
GFP_KERNEL allocation. queue_refill() only checks rx_info.up for the
kick, not for the refill:

queue_refill()
    rx_refill(ndev, GFP_KERNEL);
    if (dev->rx_info.up)
        kick_rx(ndev);

ns83820_cleanup_rx() clears rx_info.skbs[] without rx_info.lock and does
not reset next_rx or next_empty. That keeps nr_rx_empty() above the
threshold. rx_refill()->ns83820_add_rx_skb() can then store freshly
dma_map_single()'d skbs in the cleared slots, and it writes their
descriptors as device-owned.

On the remove path, the cancel_work_sync() added here only waits for
that late work to finish. ns83820_remove_one() then frees the RX ring
with dma_free_coherent() and frees the netdev with free_netdev().

Doesn't that leak the re-added skbs and their DMA mappings, and free a
descriptor ring that is still marked device-owned?

The ifdown/ifup path is not covered by this patch either. This part
predates the patch, but it is the same race of refill work outliving
teardown. Stale skbs left in rx_info.skbs[] survive until the next
ndo_open. There, ns83820_setup_rx() resets the indices and descriptors
but not skbs[]:

ns83820_setup_rx()
    dev->rx_info.next_rx = 0;
    dev->rx_info.next_rx_desc = dev->rx_info.descs;
    dev->rx_info.next_empty = 0;
    ...
    ret = rx_refill(ndev, GFP_KERNEL);

Could that rx_refill() then hit this check in ns83820_add_rx_skb()?

    BUG_ON(NULL != dev->rx_info.skbs[next_empty]);

Would it work better to call tasklet_kill(&dev->rx_tasklet) and
cancel_work_sync(&dev->tq_refill) in ns83820_stop()? They would go after
rx_info.up = 0 and synchronize_irq(), and before ns83820_cleanup_rx().
ns83820_stop() runs under RTNL and queue_refill() doesn't take RTNL, so
this shouldn't deadlock. It would also cover both ifdown and remove.

ns83820_remove_one() may still need a tasklet_kill() after free_irq(),
because the shared IRQ handler can schedule the tasklet while the
interface is down. With rx_info.up == 0, that tasklet can't requeue the
refill work.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_2CB61F7E483CB00A1D59D15D6C241E8A3807%40qq.com
