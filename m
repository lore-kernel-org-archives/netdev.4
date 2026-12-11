Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018962;
	b=fel7z0i3kSR6yZB7UdaiDF0XJ08VKAXmEAeOMGfpLPbL45JhuI3MiVxPf6rL3mjzV4kF
	 XieKiuTbrLcK0GAfKHmagQCIuwWJ/3AC4YdLsLD+LoK4rU4DHqgQK35eCi6smQEWQtcql
	 cMjDbDAX171OsnT2oNBCQvGAlmcyp4tgBYItjrNDB7SPtaiLBa1fgsKYSX7YrDoV3hu9w
	 cVE+yTVXidrH/LK++WNJSzVIh/zuxEtl62nn8jCKIOqYwhRxIDfUR+fUF/c9HeySxhsHZ
	 nHLJLHhSu/ME1gSFk/QyjNxoDpnmYF7Z9i3ipNWm5NjUPI5jCoN1x7AquOYC8eGB3SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
	b=x/KiXfwGztd7c85XJU9ymuf98MjNCL8aKtO/tHwhhtEVuTgh2ABerZMx2o7GvPfY1+kF
	 jtaxUUJoX4rJuic2T+g3k4w05JLJ275mpk2n75uzqD/vhmydySdL9kE48zgFrecsXiIx3
	 gf5pQ11VUNhVWX4Zx3YDfDJtrttzvkbHbiJWoRhUPpSZm0k8CLwLh/xfHnBqSOYEQ/C9N
	 gU83kIrOSi8Fbt/PxFDrO9Mb/SmPr2uAe8Z30nLx55Mpu/ZE0IG3bmco4C8FCgqoMf8W+
	 VQXbBWIl5GtK3Q9u7Tg7aHHuwHwM8pwk8K0KNw2C41hC7Y/+y3gsAIeU9TY0+JycpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWM35zyW;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C118606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C118606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWM35zyW
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f47b6d9f93so9027575ad.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018962; x=1797623762; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
        b=FWM35zyWCoYBLlRIKEGu9tSfg9L1spTKfwYHAG4xX/wpyjc0OJd/blo+wPMl/2yEe+
         bD5SjCFhTRqlCQ30F5V3WQcKGfdQO8lcSEX9oaDLbncuKjIPzY4hht2GT4QNu7hEUWGj
         a+SzOH6zK0c19rD5uqlwqkVbHK3oNDEcuTJIfZf85MNdEclLXtQDQspfgAMPcKV51jEU
         zs3jHvaj9MBFMDdf2MpKFCgYRhYUVfMJJV4XNH21WbEfBCCOMMxK86NhSpGBqVEgZ3cb
         ihpkCjQUC8i0KasikdfmoxXsGO+5i5wxGwdBy9rMTZzWvpvheBSityMCrT6Dz7BOZQ0n
         GEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018962; x=1797623762;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
        b=LOIytYEbg/2uDtEZzbQ/1QX2jFP6MXHUkmH6Mh16VWZv83DBNG/6hr8Hk8Ih/ETIc5
         uiP+LBHk68VHQNibm+kmbThCCPCWonSwmLAwUzj/3wMxAkhF6MzYqMMFT90zRfIOhIBk
         P/ehkRxQwgi7QivMhD79cnYKY2o3qt8/vXgCizGN1U9Yaus9dwVQAemnP3TC/v8HTnN7
         g9tSPYm+jJT9J+UUvfvS6RyX2ZciMvq9ekMrbOTBR8UpoP3sUaefUhJz0np0OJ3OWhvv
         9lIWdazQ10DMTSCa589ypc3Z+MM8FQFoSRWYDE+McfoZ0PJu+MCCL6s/PkPNnTGUqPMM
         bBng==
X-Forwarded-Encrypted: i=1; AL+hErFPwvKkCqGnVDpEzh7u+GpufhOV+grHP4oD4Ma6pztpwXzlD41reAgzQky5vVSUFM+uCb9fEW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsNw+dyhmrUZ+pK+AqHOrMowhAzYClcVnrLQuu4fhLN7pn9z1m
	aylwui2qLB65YaPPGZ4icFEY8XBqOQiYhz0Tg3CmHBmSZ17spZWKkS4c3cmecrsnQQ==
X-Gm-Gg: AZFdTZezbAIqGD95NYLckM6Ewp16tC7qlNSOs66Ui/ATIrxYLcZHSC/fyMJQYZZsm/L
	8PUbLR+cyzXV+M5bxwu3DshijzAyvkwJuSJSHIZQMW04eE408nkPzAdJnFFffqBgdn2gaiyiPmP
	0dN1xXfyKM/M7DoJd9nctW/MSogfFL64z7d4t/EjLlFjJi1ntpKxI39x8iwz663hF+jNTfJ4hB7
	CyXzRtBivhjAMHuFpL5fnfwQKnLd2Yn78uh8+Z7EnEVqP36dB4dI4UHnjhNmjDsadGtdxpp6esD
	l9yzOS2rwtNN4MGmAGOxVdEeMh5i9SMk/VQjcuqsAUs14p6QqZrEemX053gqM+0ie0SBN3fzJGs
	bT1ROKIaevWC2+wD19okrJn05lqycsQc6Wvom5b+ZttiFI0LOwhX27Ux5Zinrgpa71Ir+diEP1i
	SDg5bigTkO6UPP7dPt2O2hmjhuBxRtG83io94arWRciPZV+/If7S+8Tp+LexcJMZQqQGD7wnD0p
	s/V4OEGAZAMguOHYv8dveLIOIMuI/bBuUjyM9Pq6WRFA8Vt+YAZSB/JNyHmLHhLayfzoG+6am7k
	vhyxK1OBCWAsw1iozRdN1j8j0MCkYNZhv5E68bgQTi+hu+i80VcrC1J4hbDmxj3zNI+bKuds60j
	PRVTK5qUY7A==
X-Received: by 2002:a17:903:3c2b:b0:2f0:45a7:5d10 with SMTP id d9443c01a7336-2f47b57c931mr38445285ad.8.1797018961223;
        Fri, 11 Dec 2026 11:56:01 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab4casm24831825ad.60.2026.12.11.11.55.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:56:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 11:55:59 -0800
Message-Id: <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
From: "David Matlack" <dmatlack@google.com>
To: <ackerleytng@google.com>, "Shuah Khan" <shuah@kernel.org>, "Kees Cook"
 <kees@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>, "Will Drewry"
 <wad@chromium.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar"
 <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Darren Hart"
 <dvhart@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Sean Christopherson" <seanjc@google.com>, "David
 Matlack" <dmatlack@google.com>, "Alex Williamson" <alex@shazbot.org>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Simon Horman" <horms@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "NeilBrown"
 <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo"
 <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>
Cc: <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-nfs@vger.kernel.org>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <thomas.weissschuh@linutronix.de>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <linux@weissschuh.net>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
X-Mailer: aerc 0.21.0
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>

On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
> Hi,
>
> In an earlier RFC [1], I proposed having the kselftest harness expose a
> global pointer to the current test's _metadata so KVM selftests could run
> fixture teardown when an assertion fails inside shared library code.
>
> In that discussion, Kees welcomed tracking _metadata globally to avoid
> having to pass it down into deep helper functions [2].
>
> Since the kselftest harness runs each test sequentially in its own forked
> process, there is at most one active _metadata per process. Tracking it i=
n
> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), an=
d
> SKIP() to work from any helper function or thread without needing _metada=
ta
> in scope.
>
> To allow clean fixture teardown on early exits from anywhere, this series
> also adds test_harness_exit() in kselftest.h, backed by a weak hook
> registered by kselftest_harness.h while a test is running. Tests that do
> not use the harness leave the hook unset and fall back directly to exit()=
.
> Because forked children should not tear down the parent test's fixture, t=
he
> harness also records the owning PID after fixture setup completes.

Could you clarify the motivating use-case for test_harness_exit()?

Since each TEST_F() runs in its own forked child process:

 - Process-local resources (memory, mmaps, fds, including KVM VMs and
   VFIO devices) are already cleaned up by the kernel on exit().

 - For host-wide / persistent state that survives child exit (like
   temporary files, netns/daemons, sysfs state, etc.),
   FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
   timeouts.

I also have two concerns with running FIXTURE_TEARDOWN() during library
asserts (TEST_ASSERT() and VFIO_ASSERT()):

 1. Multi-threading: Running FIXTURE_TEARDOWN() in-child while other
    threads are still active races with sibling threads accessing
    fixture state.

    For example, in vfio_pci_device_init_perf_test, worker pthreads
    share the same PID as the main thread (getpid() =3D=3D t->teardown_pid)=
,
    so a VFIO_ASSERT_*() failure in one worker runs FIXTURE_TEARDOWN()
    and frees self->iommu / self->thread_args out from under sibling
    threads.

 2. Cascading failures: Library assertions often fire mid-operation
    while state invariants are temporarily broken, so running
    FIXTURE_TEARDOWN() can trigger confusing secondary failures.

    For example, in vfio_pci_driver_test, if a VFIO_ASSERT_*() /
    VFIO_FAIL() fires inside vfio_pci_driver_memcpy_wait() or
    vfio_pci_driver_init(), FIXTURE_TEARDOWN() unconditionally calls
    vfio_pci_driver_remove(), which immediately trips
    VFIO_CHECK_DRIVER_OP() (driver->memcpy_in_progress is still true or
    driver->initialized is false) and prints a spurious second assertion
    failure instead of completing teardown.
