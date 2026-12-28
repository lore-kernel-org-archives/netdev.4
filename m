Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798476487;
	b=L2ns97eC9+7od+C+lxW/U5fK8vX8tgThwO1sz4cZNMb1nj0kxsxOuuWWmvh3r76SLKwE
	 o7Y39L2RWWcDCI3yQ/4KJRYnU/+GbF2cfWdnr/LFuvOTYU0QragDX5Rf1huBNRa5XGpfh
	 bGL0gBkHKpr5uC4trERDAMwuXG6sutW+AZV6/LLBJuFTmyH7x4Yr8ZbhmR9ydJLsBZ0Ix
	 uQcByJbP7cebCFSkyf7wXIvMeuVH3ZYSI2E9ue10m+k7M6R3S+pNUsvh8MsJJap4vmuCi
	 VtMOAt3SQ2qpU+RVopoezdSE+P80b9ySBtc0ldpenw+O8XF0xU51lfZcA+LzrlONndA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HUYIqQiB5FZ5owlmfTG3FLv8rpuv3xAcB4sBHUSzMpI=;
	b=Aa0KSQ6wnZfbv0xMJIN7KKVLDqCd0DsQvU2ma8T14K6blLJoVWtOLWitxbOvNqSH9PKe
	 pY6DUQiQpu78tb/01HS4yRlFedsC5ZrY8Ll0Fu0ECa/RO6BB/0axuhBpRGSmajRqlBa+f
	 USAZwC30zwUbBI7J+Uj8xV70gbZL8areleWJ2ZJOf1CPUp1p/CBa0BIBJUrnrUs43BgJp
	 xeRRbuVhg8aois/8y8cg2B+6kEihPa8ooOrPcKy0PLFMa+JNg/bYCsvAAWZizB8hIwjmw
	 V/Q2XqOdPzgPt8IddVNFYPiLg+kJcK2+KVhY/HFOYVGkqEHKAswz9WAiPHhL3T82ziQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=R1F3vIUC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E89606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E89606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=R1F3vIUC
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-682562fe257so1247490d50.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:48:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798476486; cv=none;
        d=google.com; s=arc-20260327;
        b=N6vjOSp+y4apxjdkHHnoRueHCqcRhYU3OTwGGMLawPPGEFiL145sj4mSYh+kiVfqjg
         MAl+WnnuaKf0vUwajKenoWQjwhKcW68fS92PpzMIN327jcuSO2k8tQzY1xdAMYjgFIBV
         iPFLgi92eZ1pepnOdqZZmcK8kD4FVuu8iyP9tsUxLs3OZ5ktt0oxhwNyMSelW9+VHZqB
         EcnsEBplLcjScDeOPpoL6biskfpIM0H+h+puLp5qkMkEmjQa8n0gldlYgmP6Hear+U3B
         hD4o0zES5ZM9uA0ll6nW2LGrRs9Fu72xv4YS8d9KcN+a5KV/QLBr9u02IDz8ivOSn/7E
         +4Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HUYIqQiB5FZ5owlmfTG3FLv8rpuv3xAcB4sBHUSzMpI=;
        fh=Apnvas0SxT7lb5cPtdjFpdHb0IfcWw/x0iV+EwRHPd0=;
        b=qLEdo4mHdZIKN0hK8GcwgsXzOsAgSNp2INsSLOEa4BVCwqLEPIF237ky/XFSytJtUJ
         rmheF6tX6kjnzODNBRZ/q1t4uNpny5qpz1ngZBHe3ZFDTP5BV2kh+moqSOSwhciy0ltP
         9rQbkQdl0dGJrHt5kfsbcIKi1DncjqBgBqerZcO/KzsTgs+TWrR5MXK1dfDGGNioRNEV
         tmRFLORyKI337iFejhvyk8xZOvX3D/k5FcPnpl/u2DK1CCBMdAahVr+wauFZ6amFquOO
         RheCy8HhXGH+SA//A6POHRZWh3mULfuLwV7X4PSaJkbC41U78u8AFRaUnTMc8bnCEho/
         qc/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798476486; x=1799081286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HUYIqQiB5FZ5owlmfTG3FLv8rpuv3xAcB4sBHUSzMpI=;
        b=R1F3vIUCVsDVkshQAi9ahBat1x6t7eZhxn22NKmN8oSg604XAS9xfwoxztpyvszStX
         zSqftI4Zjc4yty0tBABKpWpdo0ln28DVdU5aqyMtIQBftkjzt4dkFwvbg5GQdh1+epyH
         UeEmKnz07AuGQvHRavcKetQw/Vw1gXU0OewbM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476486; x=1799081286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HUYIqQiB5FZ5owlmfTG3FLv8rpuv3xAcB4sBHUSzMpI=;
        b=xgK8vt123i73Vf2wUfzGv7FaYHME9BD9KDE5ev0ZeNC5FmY4d4powOMTUWEiMojhbc
         a4aWz9/0YJ9cBxMMp8VBhHrrcO739RU8xGeHJpQXd8gqUcEDp4U4wLw+ckOMz5kg0GuX
         GqNcFWzN+6QZ0MV8bPiKMcQZ7s/dcjjFVplihB00QDg+Cvx4To3USVl3phn3dHBxbL7W
         1UXi244l+aT3fqLzInnJmmo2vB24X5LLLkZMPkNmnJIJqI0ldYdeDAluO/X0aLDu8Qc/
         IQ06Mnb2GaouIU4fkOuYBOpPWr07XPlSQI0XZfEM+hH+PNJK9fGKCKiUOB1wHZkRM2Gn
         WvUw==
X-Forwarded-Encrypted: i=1; AL+hErFshElMF5YixgLqFq3vwYaIRKuvIS87j8t/Uj6SlWkgoPYlCSaZEymWuSZp1ujfML8gK8klnA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWsziDNOrB9D4xp+ZM6xmErb7Ksgqrn7hr0KF9iZo5s3c6P9tj
	+Y0hki9Hbu/YJ1qOfzeqotoV5eVFFo5uxlBkOZYSjY4CpEmlKy24ExJnc71zz6f7J7Vi48jZMak
	7Vh+PmeBj6jF3zd1U5n0R4eTQWR7reaNu2FkFoHRp
X-Gm-Gg: AZFdTZcDSyAY7vx+0VbUwgC3WLwIk52Yh509LONasHveH5d8wbUYtDTYLsPIkPlXBW7
	IFdk+3seSs3iGqrZM6gpIBcS4j1X8JAWwNc1yI9h+tYxcodXZyIvrVFO9znfDniSYo4mg+bvCcK
	VlHhiXMv92OWRREQXc3CqO0G1JfGrehq74dkVejF+f8Z5VX3kME/ACLUXWtdFkzfOmMW9/4asry
	fk3cXTOzvgoV1I30NsW71o3o5IF0EUlepCmwLdov+nrIGjf6rslH0HMnEHtg5a1l2scJchOIJT2
	5d6l2wYZutpikJG8tO93t+VUkw1ejYHRP16ZSjrTiqV0htMQ/qi/ALLWCn77EK5EVUzV0VM5VgY
	BaW2cCqfM0TAcdrqCnLHYAUu64tyKTTCi6euCz/2Zf6m7EjroxeTy5QhbZ2/H8BaYDKWEqBNN
X-Received: by 2002:a53:d015:0:b0:67d:e75f:123e with SMTP id
 956f58d0204a3-6820eb92931mr6203186d50.62.1798476485644; Mon, 28 Dec 2026
 08:48:05 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1798346362.git.zhiqizhangg@gmail.com> <6219231d41ff15ff671e18e9304d75584ed981d6.1798346362.git.zhiqizhangg@gmail.com>
In-Reply-To: <6219231d41ff15ff671e18e9304d75584ed981d6.1798346362.git.zhiqizhangg@gmail.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 13:47:54 -0300
X-Gm-Features: Aa3M54q3DuvST1r8pYMjmvyujydn1hn5xFKXgrNlIeCoj9vW8SZRlOPszeuu5yg
Message-ID: <CA+NMeC91nWzgyRK7v04XTC7kSW5K9HE5uX2AL68TqJHajw-maA@mail.gmail.com>
Subject: Re: [PATCH net v3 1/2] net/sched: cbs: update all instances on link changes
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org, 
	xuanqiang.luo@linux.dev, jhs@mojatatu.com, jiri@resnulli.us, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 1:41=E2=80=AFAM Zhiqi Zhang <zhiqizhangg@gmail.com>=
 wrote:
>
> cbs_dev_notifier() stops at the first CBS instance attached to the
> notified device. Since new instances are added at the head of cbs_list,
> only the most recently created instance refreshes its port_rate on
> NETDEV_UP or NETDEV_CHANGE. Older instances continue to calculate
> credits and packet transmission times using the previous link speed.
>
> Found by manual source inspection. Reproduce with two software CBS
> children under a prio root on a TAP device: cache a 10 Mbit/s link speed,
> change the advertised speed to 100 Mbit/s, then bring the device up or
> toggle its carrier. With a 50 Mbit/s idleslope, the older instance shapes
> at about 8.6 Mbit/s until identical CBS parameters are reapplied.
>
> The CBS instance list is updated by cbs_init() and cbs_destroy(), and
> traversed by cbs_dev_notifier(), while RTNL is held. Drop cbs_list_lock,
> mirroring the taprio list handling, and walk the list once under RTNL.
> Query the port rate lazily when the first matching instance is found,
> then store that same rate in every CBS instance attached to the notified
> device.
>
> Match the device through the CBS qdisc in q->watchdog.qdisc. The child
> qdisc can be noop_qdisc if cbs_graft() fails to allocate its default
> replacement; using the child's device would skip that CBS instance.
> Sashiko's automated review identified this allocation-failure case by
> source inspection.
>
> Keep cbs_set_port_rate() as the helper that stores the rate for an
> individual instance, and add cbs_get_port_rate() for the notifier path
> that needs to reuse one link-speed query across several instances.
>
> The regression selftest in the next patch fails both NETDEV_UP and
> NETDEV_CHANGE cases on the unpatched net base and passes both with this
> fix in arm64 QEMU. Both instances then shape at about 50 Mbit/s, while
> the unrelated-device control stays near 5 Mbit/s. The original regression
> was reproduced without kernel instrumentation or error injection.
>
> A separate failslab run forces the default-child allocation in cbs_graft(=
)
> to fail and verifies the noop child through rtnetlink. With that child in
> place during the notification, restoring only a FIFO child afterwards
> leaves both tests passing. Reverting only the notifier device lookup to
> the child makes both tests fail.
>
> Fixes: e0a7683d30e9 ("net/sched: cbs: fix port_rate miscalculation")
> Link: https://lore.kernel.org/netdev/179809838966.179043.3670436986782052=
813@kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
> Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
