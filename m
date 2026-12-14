Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=SQphRoI8aUgPs7aOpeAb3leKpasqXSPPDAT3pvD/mWxyK/uPVPuSfPHJkOymADO5WT69
	 njA5fcDPPND2CNr2oIAdbTxgaoJag9T2KV69r/6C5QlGTVVoG6GArEA3Z7M/lO7XHFOrG
	 4GNzarkH+RIQiRG3s/hNbE84OS53HO++J97Kvh9G9eAR5BK74qJIvL3RTJaHva5fteMr7
	 NRahOaSt84mew1GigqBtjcRI6jBs3nzvHwZZIGI5IzAdMF2+3RSX6Io9Av1W105DGT8A5
	 l5D97QNF3R/VkFkur8w4cVW4sEWzXHG0GN6EirYOXwHV7lwIs/dAOSe9QwPeTMiX3RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=24PTk77fyl9Z3BU4nvdIoIPL56s6fainafBsynTQKcw=;
	b=V0Kx/tkz/+INroZMQbamRfxdjZ978wyh7Z0qERKLVdPV4Ad+Kzu4WnEqVOVlfhyupKvX
	 vCve8DWjHvTukD0Ee9cCzTW0IQF/BltGiDtvfF0Ezbl+oM/46ep19uLR1XzhkIwCFaltU
	 46phiYHf9/9fCcRatU8SgOMG0fE6h50UrJCvXNrWvgiYetCaR7EKbtzfkymzg1HQWaKhF
	 UUlmBODIkLscWsrAwXSlQ20OU8WqCDhRbxNDVerxGZIDSFp/91VJ6s52Ob+doY+ZRmg+0
	 +bruJY3Db5SHM5fQGSozmGM4iGziRJ1tI4Lf8MucSTnWCkrBsimS9guMPA1PqL9aAFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTcWAHg4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D14606BF4E
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTcWAHg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5AF41F01809;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=24PTk77fyl9Z3BU4nvdIoIPL56s6fainafBsynTQKcw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dTcWAHg4Bko9Fpszsal2o/T54LFgrfU16KLOUUwRfF7wFdHa/agXK/NpJcgVpdK9M
	 BSFwKlIY0vDfhCYglNENEWod/nVOSlNZsATXKC73WYdvQrVY/ccUa3mE1MQsKThgJp
	 cy+pgiw4fPgPh+eSjAZb8gY+Lx31YvMQ86IsRj0eZG4bs+ZCwo3+wHHg1yjikQYSWR
	 MMnqBn0O7XEknCUwVJIvx1OiIieDOvkD6ARCbTc8tE14wRBxdmHdWtu9f0BKIBG0mb
	 nIIfe7KS98iDJst2Rls7jvg0lKRrOraL/plfJsDrTMNoDk+At+AB5scGm/k2PoekuL
	 yWYXbiomL4bOA==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: sukhdeeps@marvell.com, netdev@vger.kernel.org, pabeni@redhat.com, 
	davem@davemloft.net, richardcochran@gmail.com, andrew+netdev@lunn.ch, kuba@kernel.org, 
	edumazet@kernel.org
Subject: Re: [PATCH net] net: atlantic: initialize poll_sync before
 registering PTP clock
Message-ID: <20261214-quick-avocet-from-arcadia-2d209c@quoll>
References: <20261212073457.3132142-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212073457.3132142-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:34:56 +0800, Yuanfu Xie wrote:
> aq_ptp_init() publishes /dev/ptpN with ptp_clock_register() and only
> afterwards runs INIT_DELAYED_WORK() on aq_ptp->poll_sync.  aq_ptp is
> kzalloc'ed, so in between the two calls poll_sync is an all-zero
> delayed_work, and nothing serializes the two steps against the PTP
> chardev: ptp_clock_register() returns only after cdev_device_add() has
> made the device node usable, and the EXTTS enable path takes only the
> per-clock pincfg_mux.
> 
> An ioctl(PTP_EXTTS_REQUEST) issued in that window reaches
> aq_ptp_extts_pin_configure(), which calls cancel_delayed_work_sync()
> and schedule_delayed_work() on the zeroed work.  That trips the
> unconditional WARN_ON_ONCE() checks in __queue_delayed_work()
> (timer->function != delayed_work_timer_fn, !list_empty(&work->entry))
> and the WARN_ON(!work->func) in __flush_work(), plus, with
> CONFIG_DEBUG_OBJECTS_TIMERS=y, an ODEBUG assert_init warning on the
> uninitialized timer.  On kernels without debugobjects the queued timer
> is silently dropped by __mod_timer() (by inspection) because
> timer->function is NULL, so each ioctl in the window leaves a WARN with
> a stack trace from the driver's own ->enable callback:
> 
>   ODEBUG: assert_init not available (active state 0) object: ...
>   WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120, CPU#1: repro/103
>   Call Trace:
>    <TASK>
>    debug_object_assert_init+0x1c2/0x250
>    __timer_delete+0x6d/0x130
>    try_to_grab_pending+0x48/0x3f0
>    cancel_delayed_work_sync+0x19/0xa0
>    aq_ptp_gpio_feature_enable+0x46b/0x4e0 [atlantic]
>    </TASK>
> 
>   WARNING: kernel/workqueue.c:4409 at __flush_work+0x6be/0x6e0, CPU#1: repro/103
>   Call Trace:
>    <TASK>
>    cancel_delayed_work_sync+0x81/0xa0
>    aq_ptp_gpio_feature_enable+0x46b/0x4e0 [atlantic]
>    </TASK>
> 
>   WARNING: kernel/workqueue.c:2606 at __queue_delayed_work+0x1d8/0x1f0, CPU#1: repro/103
>   Call Trace:
>    <TASK>
>    queue_delayed_work_on+0x80/0x90
>    aq_ptp_gpio_feature_enable+0x4a4/0x4e0 [atlantic]
>    ptp_ioctl+0x8a7/0xef0
>    </TASK>
> 
>   WARNING: kernel/workqueue.c:2608 at __queue_delayed_work+0x1cf/0x1f0, CPU#1: repro/103
> 
> Move INIT_DELAYED_WORK() to before ptp_clock_register() so the work is
> fully initialized before the clock device is usable.  The sync1588 work
> can also run before aq_ptp->ptp_clock is assigned, and after
> aq_ptp_unregister() has cleared it (which the old order already
> allowed), so guard the ptp_clock_event() call in aq_ptp_check_sync1588()
> with a NULL check; the event is dropped instead of dereferencing a NULL
> clock.
> 
> Found by static analysis of the PTP setup ordering in this driver.
> 
> Fixes: 9c477032f7d0 ("net: aquantia: add support for PIN funcs")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/aquantia/atlantic/aq_ptp.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> Tested on a forensic kernel (Linux 7.3.0, x86_64, KASAN + LOCKDEP +
> CONFIG_DEBUG_OBJECTS_TIMERS=y) with an emulated PCI device bound to the
> unmodified atlantic module.  The registration window was widened to 3 s
> with an out-of-tree kprobe module to make the race deterministic; the
> natural window width was not measured.  With the unpatched module, an
> ioctl(PTP_EXTTS_REQUEST) issued inside the window produced the warnings
> above in 3/3 runs; the workqueue WARNs are unconditional and do not need
> the debug options.  In a separate run with this patch applied,
> aq_ptp_init() completed, the same in-window ioctl returned 0, and no
> workqueue or ODEBUG warning appeared.  No request was sent after
> initialization completed, so normal PTP operation after probe was not
> exercised.  On master only git am and checkpatch were run.
> A reproducer package is available on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




