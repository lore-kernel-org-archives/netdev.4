Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794648;
	b=n4tCqY8RGfMi3QT1NJGY22MZ6M155pYU3eusot5h/7hKY7TkW2ktnfxCfWsUVzk/dIxI
	 iFpbNsKP1I5PGkBqxVWzF1YVS6ZX/Fs0RMSAHJYx3O7FamRyaB8jrp+7FSAR5kt5WaDm7
	 /b7N+QMdFOmosAydbbAMECeEU5ldnqQ+/dZX2qGDyYX0tx+xelEdKc9VWX2/EzA/67a0l
	 uJ2Iofb0LtfH0IyPyZMcgB8RyXU7aV3DqG8H/ZlQCy7zC9ELi2CJsuKz/qBarLKEm8AuT
	 /lthXTGMljursIBjYtG03HasdZfxjoG6VPH9SZUW8R+i5CCD7uLUoMuoy8dV8+ZkU2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794648;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9kFqKKw/bhZrK3sxpxuPWhSSxXLDAwBBaWfiBlLqkrk=;
	b=03SeRQvrHSg9yjecKLowFu39dSFSfepswpcNJbQbli1HUxMnu4XgRxizXLvTv730c5wL
	 25Mwwm1MgKPDtaEIKRY96wKbeXtjNzF1Ke43cHlBXEN4TZfzgzd5LIngIz3F+NeLbSrqK
	 LcUbMwKbsXX513ja6eOurPmR3SNRP1cRdUl7ydKvVjo1XeMFTBB8MY8ebvo0y+eDX/Hk6
	 rcOdvVuj4V+k/K+adteAe0oVpF3BicBXXNX2vGYSm9VYzIq1F6ya4gpDF7RNHxFLQxefD
	 qh9fK9Y3DvqFiGl3OMCLQwr/2Ljam/4LyKj4nnL7J++SiBvzXHPz10jAneP0LGyNljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXtFKymc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E749606A681
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXtFKymc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8241F000D9;
	Sun, 20 Dec 2026 19:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794647;
	bh=9kFqKKw/bhZrK3sxpxuPWhSSxXLDAwBBaWfiBlLqkrk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CXtFKymceu6zG9QqQjmgOfrq7pgcP8RD+SdM/7yl8SyN50UlqoC4nGp0KqF1JieL7
	 1hnFRDQEUjg5hcyHIYfJnoZAbprBcDDdP8IEr1dysK351lP/cIurPMoTEXMah/mFmT
	 SEXMhuSG7vHPHV3/O/8nPoNps65MU3ndxsMKyXhX2asyF6aeHNzmic9wre70AlngXz
	 WGD3Jy4wgPTQn5/LHQ34jSCPcgt4NSebJ3o2w1irTdMoyxruOupAtUTwxTDWZyLpIh
	 92NFRKeTbWqKftwM7H8bU6UwrHn/cVNhpR/uMR6OLHtE+Z0+uCejRjvY0C4MGOl0MR
	 Pj5J0F5Ekc1gA==
Subject: Re: [PATCH net 5/6] net: mctp: serial: recover from tx write errors
From: netdev-bot+sashiko@kernel.org
To: ndokutovich@gmail.com
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org,
 kuba@kernel.org
Date: Sun, 20 Dec 2026 19:24:07 +0000
Message-ID: <179779464715.3147.12187542671616129080@kernel.org>
In-Reply-To: <20261216183007.55-6-ndokutovich@gmail.com>
References: <20261216183007.55-6-ndokutovich@gmail.com>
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

- [Low] The commit message names the wrong symptom for the bug it fixes.

--

net: mctp: serial: recover from tx write errors

This patch changes mctp_serial_tx_work() so that STATE_ERR is handled the
same way as STATE_DONE. It increments tx_errors, clears
TTY_DO_WRITE_WAKEUP, resets txstate to STATE_IDLE and wakes the netdev
queue. It also adds an explicit STATE_IDLE case, so a write_wakeup that
arrives while the state is idle is ignored.

> mctp_serial_tx_work() only completes STATE_DONE. A negative tty write
> leaves STATE_ERR with TTY_DO_WRITE_WAKEUP still set and the netdev queue
> stopped. A later wakeup hits the invalid-state default, and reopening
> the link trips the WARN_ON(dev->txstate != STATE_IDLE) check in
> mctp_serial_tx().

[Severity: Low]
Is the last part of this description accurate? It doesn't look like the
WARN_ON in mctp_serial_tx() can be reached this way.

Before this patch, the STATE_ERR path in mctp_serial_tx_work() skipped the
completion block. That means netif_wake_queue() was never called, and the
stop done in mctp_serial_tx() stayed in place:

drivers/net/mctp/mctp-serial.c:mctp_serial_tx() {
    ...
	WARN_ON(dev->txstate != STATE_IDLE);
    ...
	spin_lock_irqsave(&dev->lock, flags);
	netif_stop_queue(dev->netdev);
    ...
}

The core transmit paths all check the stopped state before they call
ndo_start_xmit. That covers sch_direct_xmit(), the noqueue path in
__dev_queue_xmit(), and __dev_direct_xmit() for PACKET_QDISC_BYPASS. So
mctp_serial_tx() would not be called again on that netdev.

Nothing on the link down/up path clears the driver's XOFF state, and the
driver has no ndo_open to restart the queue. Reattaching the ldisc goes
through mctp_serial_open(), which allocates a new netdev with
txstate = STATE_IDLE, so the WARN_ON doesn't fire there either.

>From this, the user-visible symptom before the patch looks like a
permanent TX stall on the interface. "ip link set down/up" doesn't recover
it; only detaching and reattaching N_MCTP does.

The patch carries a Fixes: tag and is likely to go to stable. Could the
commit message describe the stalled queue instead of the WARN_ON? The code
change itself looks correct.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216183007.55-1-ndokutovich%40gmail.com
