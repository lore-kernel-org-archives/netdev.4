Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774068;
	b=4ccO6LVX45xPHOV+5JzGCEk0tJS/iyPUPGHIBmKfFrpYXnP4wc6mHkM7eL002vl7sKuY
	 L1PYZvcPMKQLq3TdN1TvJ6KFi8YREG0Qu0VEwFqiyPAl6LUpBqv/4xcDO1A9s9PgnbTn7
	 t3c2I2QZRlZCAIr32ewTd859WL++g9acFEvDj62V03QJoZkoQi4NatuwAkRYJIBxmpSgN
	 peb6QkmAQSVcDEVlknC9NzhC0auW4xojzkThE2CrvVxrRzHb3rKVfJIyNlrWpO0x9Jjam
	 gKtPuMSo7K6ZXZ1/fzxh2Xle7Zm/YDuumKtaHk6kg07Ghg+ijximzEcUaQVJJ5ld3iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fhu71KPJlHT8U2ir+y/QxuqryHKWbHPe6yFuytvRXvo=;
	b=yIHnv2Va8mEIZhUXBz7NxaDR74fVaInATjHC8YlwfIpgOJf7CBuAd6YHHmqkkeP4HWru
	 mk4FIUKj/Rhkau+17ZKX0dvowW/usY4XEH6eGsTDU0cwEthjiTF5bV+love+9mxS+lY4e
	 9/hmlXi9IfyATKeYcf8kg/r8Eol8LiXaRQYM9O9YoOX0mNkhSsi9NeBSSoT7+4DShJ56P
	 LQXFgr1Q98zU+rPG18t0ln3Y93VRP9hnumfmb1FTHCN57no2pGH1mf5Gl8wecB6RVQUbd
	 1cEBzcoz1L5XeoEGC5gdq7sjrpslpW6ELJ6rKAuL1Hcu6oxozeSrCGaimLDBVsww42Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz5XEXGO;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F603606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 13:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F603606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz5XEXGO
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso1867493a91.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774067; x=1798378867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fhu71KPJlHT8U2ir+y/QxuqryHKWbHPe6yFuytvRXvo=;
        b=Kz5XEXGO6JKyivQShKqE70Sh5KOw47s2YsoSnDP3pEqvcssGsYQqqKZ/7dMFti9InX
         UCmi6E+hz6AxEQnZje+g7WDhhjnK+ZniEbRL03ymQhBL02vrAo52yzSDHeN3IE8CZ+zf
         cuwHAsaY7gIlrHzTvK5weQ30VF+05vepIHlhXgvbJa0jbaxCBhiloSLGxHkuKl/XjVu1
         YCyOGwAuOcP3U4K/azXaFe53LudgFwgRV4WCaL+tEee+gPE/LoGMn0u7Fc5XTkc5IA0t
         v6ER5GZvH/OtN2XEtObbguokk+w5Dtr0bOd/DYUcqxY9t2mWcTjNdwX4LkTS4Hg3D1z/
         WEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774067; x=1798378867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fhu71KPJlHT8U2ir+y/QxuqryHKWbHPe6yFuytvRXvo=;
        b=UZzRmrlpnyzw6wOjAW4BZtVd/GNUr1XqIcAr6Bcvo70eE+PZ8XkwLZuuaTEzvVJslz
         V7EKZhDM9Z1mUAGDkW+b9O6lICYDfysxqOPJwkd2mFDTCi5Q8APPJoC9EJWIm4uzyz6S
         Ryc0KQ9P/bjQQSNjzXoeOP+10Pai77O9f698GwzcFgLyUF/1ojTO3Mz2mwZbbVvdmSJt
         VPnlxLWritip9VG8GW6T8OUbfk/CdGI97mU2BUAxE7kz/82oa1kJjSOeYLnTQkaO/kvl
         NUZtBJ5S18L7H/S02KZMMv/Gw3uKKQZ5GM+mK1xO/o8E0knfArd707BhQI2FkS+djYvQ
         E9Gw==
X-Forwarded-Encrypted: i=1; AL+hErGibWAwcCYoqyIbFqyrg7fWTVRyTbXkIqibAFdp0ND9/V4OHcWLW+wF6CKYK06itF9q+yJrjTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAuF8ROEcBdHyoJ0crnvryfrLIjvCsMWVNJHPVbnC8VcqJL17f
	njmDeErBh8k7i3APTXE2vXg5O7rTbcrFtsruUTgWfJr3JancZeE+D7k0bBKxqQ==
X-Gm-Gg: AZFdTZfRWnyGObMrpnr6amLc86UAdIQ6LxAC3MO5nNhgTv0spItjYNXLzg3jEY1hB3P
	CNsM1g0lqA6RYZ6EHnO5eaomoIiHQoUF0I3gGNdABMtyhbf9e5s6jDQo/k44Oe4QKqFLlvcw81f
	q8M3DXLQj0PZJAn72NmC7Uh5oF5FCwnblpfbiqDMkFJL4xJvdEOP36NnVx0JSjpDCPtn7yRKu45
	ye+FQcwHbg5TKSFoosNI+SCwewzmHW4WW4EApyKuQ706DEZRxl2LuBZW3Wi18u5PjWD3NEZfW8o
	pFlzQBkwXcRpPHEoKMPdccXqNU0ELsSPl3RTewmLosXibF9RBYx7zgELHyroAOzzRjDRrFR8bLl
	bEFCKF5DrehtedjfWrrWOo99l+h49gc18PnMoFyogh3f09MbkvPjXRIbFiR0eXNGvx7yOvDFzIV
	kmu/dq06If41UY00QFakxX6To0aqauQaJZnQAmw29YP7afzyWpsV+eUzTJpNbpSXlC1wVXjByKi
	i6HcsN3mcMywLVVpooPFv3xBSStQ5GdjJeK5Y77mK3LTcn9ifdCUsCbK9/KCZ8XPEepPwhhpwYM
	CeSEDsH/vnI+Bbviv0k7oALFtSHO4dfrdU49hBGOtWmz/T5Ei+E=
X-Received: by 2002:a17:90b:280e:b0:3b9:59e3:55c4 with SMTP id 98e67ed59e1d1-3b9b3d5dc1bmr3167246a91.54.1797774067270;
        Sun, 20 Dec 2026 05:41:07 -0800 (PST)
Received: from thangnn-ASUS.. ([2a09:bac5:d435:e6::17:33e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm7843528a91.12.2026.12.20.05.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:06 -0800 (PST)
From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
To: syzbot+44c7cef8c6690ed380d8@syzkaller.appspotmail.com
Cc: jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [syzbot] [net?] BUG: workqueue lockup in devlink_release
Date: Sun, 20 Dec 2026 20:41:02 +0700
Message-ID: <20261220134102.20034-1-ngocthang2710.1999@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b246a4a.9b13f5d0.1928f2.0001.GAE@google.com>
References: <6b246a4a.9b13f5d0.1928f2.0001.GAE@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

#syz invalid

This is CPU starvation of the per-CPU kworker on CPU 1. It is not a
devlink bug. devlink_release() is simply the work item that happened
to be in flight when the watchdog fired.

The C reproducer is not a plain user of devlink. As root it:
  - disables RT throttling (sched_rt_runtime_us = -1),
  - sets the CPU 1 fair_server runtime to 0,
  - pins a SCHED_FIFO prio 99 busy loop to CPU 1. The loop starts
    when it sees a kworker in devlink_release in state R, and runs
    for 100s.
After that, no CFS task can run on CPU 1, so the kworker cannot finish.
The NMI backtrace in the report shows the same thing: CPU 1 is running
syz-executor118 in user space, and the kworker is preempted
(preempt_schedule_irq) right after the IRQ restore in
lockdep_unregister_key(). The worker is not stuck in devlink or lockdep.

The 12/15 crash without a reproducer looks the same. The programs set
SCHED_FIFO/SCHED_RR on their threads, a bridge loop floods softirq on
CPU 1 (~52000 "received packet ... own address" messages per 5s), and
the pool dump has many other work items stuck for 40-60s
(cfg80211_wiphy_work, cleanup_net, wb_workfn, reg_todo).

I ran the reproducer in QEMU (x86_64, 2 vCPUs, KASAN + lockdep) on
4f069ab1ec24:

  mode                                   lockups  devlink_release max
  as-is, workqueue.watchdog_thresh=140   0        61.3 s (31313 runs)
  as-is, workqueue.watchdog_thresh=30    1 (*)    41 s in flight
  same netdevsim churn on CPU 1,         0        164 ms (83148 runs)
  no RT spinner, no sched knobs

(*) "BUG: workqueue lockup - pool cpus=1 ... stuck for 41s!" with
devlink_release in flight at lockdep_unregister_key+0x187, the same
signature as this report. The repro then panics because it sets
panic_on_stall=1.

Without the RT spinner, devlink_release takes at most ~160ms under
KASAN and lockdep, and no lockup is reported. A cond_resched() or a
change in devlink or lockdep would not help: the worker is already
preempted. It never runs again because of the scheduling policy that
root chose.

Thanks,
Nguyen Ngoc Thang
