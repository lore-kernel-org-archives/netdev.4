Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741758;
	b=tThvSLou1fbgJGeFYpgSCfji+ud8iiGLyRcjMYgMoZWeiKqA3tyKdkhHlgda2eXuUegn
	 YTo6YsuGb1oiW5LcFsAIgJX5HXbEctb5ekgIfmZX7FDjPLsXvDxkggeRjO1Q+DVs8qlca
	 4vX7UnknwOwlNqLiTRL3QxM7VaWH5ZaSDju9pFLozvainEMFGkZjadr9LEfGZWz5ygh8t
	 IewUNWTwViRRLsuNVA1HaI3mJ80fD7bzO2hBkjjyVg/O4bEy1wGeQpt/HTtWZuLJH79Ma
	 GjPnd3DDyhUYKL89xsO3xe2g6surp3yBdTysePXbB1ImH5JU6AWb5Z0WA716ZFlCMnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=i7BOpxOmq1O+bNYyQCVmbju95xH3dbIZx4QlePmKhwo=;
	b=Fmc/6KGdJcj1ELssVe4uAX78XOZGKHgWO9lXJZZjN8dIaygaFhPQJIpiDVjJv/OugFAc
	 NhFtGOvQPYi3RwinmziKp2Uw/3WdmJrmJAgmoC9YYmKRJzPSp2irPa4E//Pye3zSbt4QC
	 LVE+glA5pz9TRxZremuxs1Y51/TgRExr9OELe5FJtK7SWA7efquCu02l+5uyBwz/PR/z3
	 7jUon8OHbSMQUmXXFCvzbk7r6oIsrEwa1cOiHY2OYV0EJaFygiBtVkWXN0KqGI6hCob2N
	 mUWho8B2MwLBWjvv9DZll9nZQ855dxkfapWe4IxZ0RzzEJE9vMAwXMCfeZlk28NDFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prMDBQRf;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24217606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 04:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24217606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prMDBQRf
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so9953619eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797741757; x=1798346557; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i7BOpxOmq1O+bNYyQCVmbju95xH3dbIZx4QlePmKhwo=;
        b=prMDBQRf83eckBpglsvwBCVn5id9YL56KTmezUOqqxCd2ZhiPnmRa646LNoqsFrj6F
         av6LjhjkiUplYSvD/rYR+LNfzp85CHn9/cQqB33Vmj8PNBD/L+ygSeqxbuGx1Rucbpdr
         9eUNThoGXBePvXeB0tbBZrnL/1QcwCRkvHDUrXfl1UzAzO3NskzCpPG+bvKDsNJdFwo5
         JDd+TStNroSUsq7QsLz7ijYeXbtT1hRFbGdCrWWouCEvym9iIcIaBFSlrKZzsgYzpuHC
         7K/IomUzTK/kTjKFb5+vnLL2ZHwvPCaA0QYiSBluDWyddgP6K/6H4MLWC3QtrTks5Ka1
         pgrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741757; x=1798346557;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7BOpxOmq1O+bNYyQCVmbju95xH3dbIZx4QlePmKhwo=;
        b=08XTcTJt12qAqcRx36Vp39iqmKV7rMv1OFc2ggCsSuRJllg4S12FDp2jYIkTtyj++0
         e7Q+BFzaxc/iThcF1FQECCrHYhNsx+zbQMr3ybBUtwKmkW8Sn6t4G2/P7E/Q/yFJBKdO
         RA4b0ETpNkq1PI1sn0mF2gskt/BPN53W1EfzF4A7Avws4emlHa9fOTUHrGC7c0R51ug1
         67ie7cs5A/wmc0vYZrGSIb4+sqZt7bi9irKEWg0XAMgMGbqEoroJv0OroHt5rrzBdw9I
         QxpYYTMfDJsnxChhogiZR5Na5GuUkXFsSPSwDyqvs/3XuNivEeTzkO4XMSd21yfpCr0u
         pvTw==
X-Forwarded-Encrypted: i=1; AL+hErFtk1b3G7YlMPOBAbcuPJXDMrDa+mK5KQndpK61vdG//K7CETY97HNYy/1bCU/0QTjb7bIyk20=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2ZMb7BBXWhz6CrQM1HAEkWO08/eyS2fH4YJ/KetnE4ZF4913A
	4DYwe7+AE8I1iQYyfKRR0+EXPtF/LYfCgMb87QJrYcvc41wlRi3lB2SO
X-Gm-Gg: AZFdTZex2EEgueUHUOagUn9UAS13wTqeWsOCz4k5g6NP6vNMAAsBj+I96zQr/M++7A4
	YeN4wZzT8cZ/pv8N2egBxZSQsfx1UIEXi1bo5Ku7fwQyevEyOlQ16cgNDyYXMabdB0T/HlMC1Cg
	kv13dQRHxuMBiB1ZlgFA9GKuXAVg8+mEbG89DFxh5wMSmwnaNM+4kE3+G9SFeCn5fdtORAmmEt0
	kdqxLHqfdXmF4bR6JGNKw+EvxjKoo1i5yPbDF58NhI2UVjY1U8sAHNci1WJIJ+mhcPkhsI9HsQO
	07Qrf/qmGBKPUut0vTvQ4AmBkzAvEQJrbII+pSUZoZ1tUwqYnOJ88HIOITktOwHe7SCOy3j3WRG
	0NAVg/K4UfZ9k/zVdWcOaNRNIHl56V9yq1WgbWb3jEr5DZgCidCVaIaR0lHrn8YlFRoXE0c/Fx4
	DThfPEIMbaFgHYqGqW7zWeM9FSf5u7U+5NCWju08bRU2vf3jec1yKClOg7OHjAeVnw1rO19gGdL
	wMqd1hMvHt18W8xeuP6ai5j08jxt3nocHAadwa1xnePG7KfrUiQ1fsEVswvNqBmkyzQ8AAvxpx7
	OizxUdqHvFnB06qUe+k4wL/vaQklYOiVhpM2Z3SbME44S6U8TQMGmJKq+4WGc3qpz6h/FajIH07
	P4Xmtmd622+Cok0J0WncE/oa3HhPSISXCz3H+VA==
X-Received: by 2002:a05:7300:72c5:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38a9a0b670dmr5344299eec.30.1797741757031;
        Sat, 19 Dec 2026 20:42:37 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm12943346c88.8.2026.12.19.20.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:42:35 -0800 (PST)
Date: Sat, 19 Dec 2026 20:42:32 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Hillf Danton <hdanton@sina.com>
Cc: syzbot <syzbot+96b008441cedac4f8fb4@syzkaller.appspotmail.com>, 
	edumazet@google.com, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>, 
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [net?] possible deadlock in tasklet_action_common (3)
Message-ID: <aydchExTWvf8cxX4@google.com>
References: <6b259cc5.630be696.1b3e02.005b.GAE@google.com>
 <20261219063504.613-1-hdanton@sina.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219063504.613-1-hdanton@sina.com>

On Sat, Dec 19, 2026 at 02:35:02PM +0800, Hillf Danton wrote:
> > Date: Fri, 18 Dec 2026 12:51:17 -0800	[thread overview]
> > Hello,
> > 
> > syzbot found the following issue on:
> > 
> > HEAD commit:    d74658b96e25 Merge tag 'drm-fixes-2026-12-16' of https://g..
> > git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
> > console output: https://syzkaller.appspot.com/x/log.txt?x=10b317d9580000
> > kernel config:  https://syzkaller.appspot.com/x/.config?x=60a43c1395495820
> > dashboard link: https://syzkaller.appspot.com/bug?extid=96b008441cedac4f8fb4
> > compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> > C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15644b6d580000
> > 
> > The issue was bisected by AI to:
> > 
> > commit 21664814b89e1268bc48e9f641b813746a7dbaae
> > Author: Eric Dumazet <edumazet@google.com>
> > Date:   Sun Nov 16 20:27:17 2025 +0000
> > 
> >     net: use napi_skb_cache even in process context
> > 
> > reasoning:      https://syzkaller.appspot.com/ai_job?id=3161a2bb-5612-4462-8ef4-b5ea819da3a6
> > 
> > AI-generated root cause summary:
> > On CONFIG_PREEMPT_RT kernels, spin_lock_irqsave() maps to an rt_spin_lock that
> > does not disable hardware interrupts, preemption, or bottom halves. When
> > input_inject_event() holds &dev->event_lock via spin_lock_irqsave() and calls
> > hidp_input_event() -> hidp_send_message() -> alloc_skb(..., GFP_ATOMIC),
> > __alloc_skb() checks `if (!in_hardirq() && !irqs_disabled())`
> > (net/core/skbuff.c:697), which unexpectedly evaluates to true on PREEMPT_RT and
> > invokes local_bh_disable() / local_bh_enable() around napi_skb_cache_get(false).
> > Because preemption and BH were not disabled by &dev->event_lock,
> > local_bh_enable() (__local_bh_enable_ip) runs __do_softirq() inline while
> > &dev->event_lock is held, acquiring tasklet_sync_callback.cb_lock in
> > tasklet_action_common() and creating a circular locking dependency (and real
> > deadlock) with kbd_bh -> input_inject_event(), which acquires those locks in the
> > opposite order.
> > 
> > full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=96b008441cedac4f8fb4
> > 
> > IMPORTANT: if you fix the issue, please add the following tag to the commit:
> > Reported-by: syzbot+96b008441cedac4f8fb4@syzkaller.appspotmail.com
> > 
> > The bisection result may be wrong.
> > If you agree with it, please also add:
> > Fixes: 21664814b89e ("net: use napi_skb_cache even in process context")
> > 
> > ======================================================
> > WARNING: possible circular locking dependency detected
> > syzkaller #0 Not tainted
> > ------------------------------------------------------
> > syz-executor289/6035 is trying to acquire lock:
> > ffff8880b8424460 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
> > ffff8880b8424460 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: tasklet_lock_callback kernel/softirq.c:934 [inline]
> > ffff8880b8424460 (tasklet_sync_callback.cb_lock){+...}-{3:3}, at: tasklet_action_common+0xc5/0x600 kernel/softirq.c:984
> > 
> > but task is already holding lock:
> > ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: spin_lock include/linux/spinlock_rt.h:45 [inline]
> > ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: class_spinlock_irqsave_constructor include/linux/spinlock.h:643 [inline]
> > ffff8880336b0270 (&dev->event_lock){+.+.}-{3:3}, at: input_inject_event+0xcb/0x320 drivers/input/input.c:419
> > 
> > which lock already depends on the new lock.
> > 
> > 
> > the existing dependency chain (in reverse order) is:
> > 
> > -> #1 (&dev->event_lock){+.+.}-{3:3}:
> >        rt_spin_lock+0x83/0x400 kernel/locking/spinlock_rt.c:56
> >        spin_lock include/linux/spinlock_rt.h:45 [inline]
> >        class_spinlock_irqsave_constructor include/linux/spinlock.h:643 [inline]
> >        input_inject_event+0xcb/0x320 drivers/input/input.c:419
> >        led_trigger_event+0x13b/0x220 drivers/leds/led-triggers.c:577
> >        kbd_propagate_led_state drivers/tty/vt/keyboard.c:1130 [inline]
> >        kbd_bh+0x1b4/0x2c0 drivers/tty/vt/keyboard.c:1309
> >        tasklet_action_common+0x31c/0x600 kernel/softirq.c:995
> >        handle_softirqs+0x1d4/0x6c0 kernel/softirq.c:669
> >        __do_softirq kernel/softirq.c:703 [inline]
> >        __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
> >        local_bh_enable include/linux/bottom_half.h:33 [inline]
> >        irq_forced_thread_fn+0xe9/0x120 kernel/irq/manage.c:1170
> >        irq_thread+0x460/0x6d0 kernel/irq/manage.c:1278
> >        kthread+0x38b/0x470 kernel/kthread.c:436
> >        ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
> >        ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
> > 
> > -> #0 (tasklet_sync_callback.cb_lock){+...}-{3:3}:
> >        check_prev_add kernel/locking/lockdep.c:3209 [inline]
> >        check_prevs_add kernel/locking/lockdep.c:3328 [inline]
> >        validate_chain kernel/locking/lockdep.c:3952 [inline]
> >        __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
> >        lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
> >        rt_spin_lock+0x83/0x400 kernel/locking/spinlock_rt.c:56
> >        spin_lock include/linux/spinlock_rt.h:45 [inline]
> >        tasklet_lock_callback kernel/softirq.c:934 [inline]
> >        tasklet_action_common+0xc5/0x600 kernel/softirq.c:984
> >        handle_softirqs+0x1d4/0x6c0 kernel/softirq.c:669
> >        __do_softirq kernel/softirq.c:703 [inline]
> >        __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
> >        local_bh_enable include/linux/bottom_half.h:33 [inline]
> >        __alloc_skb+0x1b1/0x7a0 net/core/skbuff.c:700
> >        alloc_skb include/linux/skbuff.h:1391 [inline]
> >        hidp_send_message+0xb5/0x230 net/bluetooth/hidp/core.c:108
> >        hidp_send_intr_message net/bluetooth/hidp/core.c:140 [inline]
> >        hidp_input_event+0x2a4/0x380 net/bluetooth/hidp/core.c:172
> >        input_event_dispose+0xad/0x700 drivers/input/input.c:322
> >        input_inject_event+0x216/0x320 drivers/input/input.c:424
> >        evdev_write+0x328/0x4c0 drivers/input/evdev.c:533
> >        vfs_write+0x29f/0xbb0 fs/read_write.c:665
> >        ksys_write+0x156/0x270 fs/read_write.c:719
> >        do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
> >        do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
> >        entry_SYSCALL_64_after_hwframe+0x77/0x7f
> > 
> > other info that might help us debug this:
> > 
> >  Possible unsafe locking scenario:
> > 
> >        CPU0                    CPU1
> >        ----                    ----
> >   lock(&dev->event_lock);
> >                                lock(tasklet_sync_callback.cb_lock);
> >                                lock(&dev->event_lock);
> >   lock(tasklet_sync_callback.cb_lock);
> > 
> >  *** DEADLOCK ***
> 
> A known issue [11]
> 
> [11] Subject: Re: [syzbot] [input?] possible deadlock in tasklet_action_common (2)
> https://lore.kernel.org/lkml/20260522073508.VfBubDl8@linutronix.de/
> 
> But Eric looks innocent if irq thread is preempted.
> 
> 	irq_thread
> 	lock(tasklet_sync_callback.cb_lock);
> 	
> 	preempted
> 		lock(&foo->lock);
> 		__do_softirq
> 		lock(tasklet_sync_callback.cb_lock);
> 
> 	lock(&foo->lock);

I have plans to convert the tasklet in keyboard.c to a work struct, but
I do not believe this is a priority really...

Thanks.

-- 
Dmitry
