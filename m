Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418392;
	b=K4M8FOI/16eCtei85MkIPZz6tIyOuAWIQpfe9OJOf3xOHEzc/8lLB9Qi0/RvVo2fxxZv
	 BMQefv5e8VqkOLKMdqcfhCvbfeIOKTLVE4VAMZ4ws8/07yygrFbKMhzYhA1L1mfVNbiWN
	 kaWyJXCOiSJCl906zMK+nAWV/jhzc0Tyo6ARBzn2o7BEoeRzgRTLZc4RVVZXrHeRg+q8g
	 4DYAA297kHuRNDlASrpJP82zV6pWk0MkdQpnXYHJeqfDuUzeoF9KWnKalgV+8jkSWWh7O
	 xbzQWkgLPv6EUM97MGTDj7Mxp/xB4RYTkc7tGjmvKyCVEGU5em/l80sLst1wnHVv9Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418392;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=efRCJ/ySpiZuQQI72h/9BKSYa3dhSlzlYO0RqfVl0Y4=;
	b=H8AcEgdbjhCUipswE0NIdHI34CvDpdRc0zpND/n+yONF577fVDu0NE7WV7tqlJUK4XY0
	 aF9eY+DCzuPKCz+s5pohZDiLooQa9BUHSQxaBnDpAI6EIupP5+XYzibAkaKgAd5ZYeYCt
	 g7Igxg46diCeNraVg7Aj3NIOuEReaQ6NP+UHOjSncKZn5Wpj0PEVtATIqTLLCbZ5tRdT0
	 +YEq44oisVlZO3amfAPxbq7YpTrh/wZvrBGifUpEQRScYbgktpcDjuWbKgoFVtOqBrGhI
	 goakix2tWbrxvgDwbBMZtavBvm6j4Mn6h8qQhq+LZyDyHn6gnSTCR3kgRXiju/A25xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMQQaYia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBA5606A33C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMQQaYia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4101F00936;
	Wed, 16 Dec 2026 10:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418392;
	bh=efRCJ/ySpiZuQQI72h/9BKSYa3dhSlzlYO0RqfVl0Y4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hMQQaYiaajWnJK4hR4vJMgON1scmM9dhhz6iUAZzRBOKPfve4TtWBn/Vfdw+LOW+9
	 c65MZNOiy5yM30uSHOsj9nYnI2//n9DI4W4lz6uErtB5/4Nml//B5pf2fgP5+34M50
	 pFZolhAFcyZa6W8ffGR7UOqNSDrcAnfyhXMdlEftvQUExSXP82eUKY1kws1JlJfFDS
	 6vxdKepYXQ98uviu0YZUhs7+7rkxD198hucvN3GDgz6dCM/13sUgkSju0JslnuhkTc
	 XKIeHobJY/DE0rBPP1AweFiumYAQpxiao/ObjSMrmr0LDAVjDJsCIPGJx+elMactl5
	 vm5CIeUdcV2VA==
Subject: Re: [PATCH net-next v2 8/8] selftests: tc-testing: cover failed
 changes that must not commit
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, vladimir.oltean@nxp.com,
 fejes@inf.elte.hu, shawnq1@163.com, victor@mojatatu.com
Date: Wed, 16 Dec 2026 10:53:10 +0000
Message-ID: <179741839089.3136.11295270890567064863@kernel.org>
In-Reply-To: <SER-FAOP.v2.r0.20261215052557-8@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557-8@mojatatu.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Test 85b3 in tools/testing/selftests/tc-testing/tc-
  tests/qdiscs/taprio.json can pass on an unpatched kernel, depending on…
- [Low] The commit message says 'Each case needs CAP_NET_ADMIN in a
  network namespace (unshare -Urn is enough)'.

--

selftests: tc-testing: cover failed changes that must not commit

This adds tdc cases for the fq, fq_pie, htb, fw and taprio change paths.
Each case sends a request the kernel must reject, then checks that the live
state was not changed by the failed request.

Link: https://sashiko.dev/#/patchset/SER-FAOP.v1.r1.20261210035509-8@mojatatu.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v1.r1.20261210035509-8@mojatatu.com

> Each case needs CAP_NET_ADMIN in a network namespace (unshare -Urn is
> enough); no traffic is required.

[Severity: Low]
Does this hold for the new taprio case 85b3?

Its setup writes to /sys/bus/netdevsim/new_device and its teardown writes
to /sys/bus/netdevsim/del_device. drivers/net/netdevsim/bus.c declares
these with:

    static BUS_ATTR_WO(new_device);

That makes them write-only files owned by root in the initial namespace.
Root inside an unprivileged user namespace created with unshare -Urn cannot
write them. So 85b3 would fail in setup instead of reproducing the bug. The
case also needs CONFIG_NETDEVSIM.

The other four cases only use the nsPlugin-provided $DEV1 and $DUMMY
devices, and the claim seems to hold for them.

Could the message mention the netdevsim requirement for the taprio case?

> diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
> index cd19d05925e40..a30e158802c7b 100644
> --- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
> +++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/taprio.json
> @@ -328,5 +328,28 @@

[ ... ]

> +        "setup": [
> +            "echo \"1 1 8\" > /sys/bus/netdevsim/new_device",
> +            "$TC qdisc add dev $ETH root handle 1: taprio num_tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 queues 1@0 1@1 1@2 base-time 1000000000 sched-entry S 01 300000 clockid CLOCK_TAI"
> +        ],
> +        "cmdUnderTest": "$TC qdisc change dev $ETH root handle 1: taprio max-sdu 0 111 0",
> +        "expExitCode": "2",
> +        "verifyCmd": "sh -c '$TC qdisc change dev $ETH root handle 1: taprio sched-entry S 01 300000 clockid CLOCK_TAI && $TC qdisc show dev $ETH'",
> +        "matchPattern": "tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2.*max-sdu 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0\nfp E E E E E E E E E E E E E E E E",

[Severity: Medium]
Can this case pass on an unpatched kernel, depending on timing?

On a running software taprio, taprio_change() only publishes the new
schedule as the admin schedule and arms the hrtimer:

    admin = rcu_replace_pointer(q->admin_sched, new_admin, lockdep_rtnl_is_held());

The admin schedule becomes oper later, from advance_sched():

    if (should_change_schedules(admin, oper, end_time)) {
        switch_schedules(q, &admin, &oper);

taprio_dump() emits the per-TC entries only from the oper schedule:

    if (oper && taprio_dump_tc_entries(skb, q, oper))

and taprio_dump_tc_entries() prints sched->max_sdu[tc], which belongs to
that schedule.

On an unpatched kernel, the rejected "max-sdu 0 111 0" change leaves
q->max_sdu[1] set to 111. The change in verifyCmd then builds a new admin
schedule with max_sdu[1] set to 111. If tc qdisc show runs before the
hrtimer switches schedules, the dump still shows the old oper schedule's
all-zero max-sdu, and matchPattern matches. The test would then pass, and
the claim in the commit message that the cases "fail on an unpatched
kernel" would only hold some of the time.

Tests 39b4 and e8a1 in the same file call
./scripts/taprio_wait_for_admin.sh before verifying. That script carries
this comment:

    # The taprio architecture changes the admin schedule from a hrtimer and not
    # from process context, so we need to wait in order to make sure that any
    # schedule change actually took place.

Should verifyCmd run ./scripts/taprio_wait_for_admin.sh $TC $ETH between
the change and the show? Since that script uses jq, the case would also
need "dependsOn": "echo '' | jq", as 39b4 and e8a1 have.

> +        "matchCount": "1",
> +        "teardown": [
> +            "echo \"1\" > /sys/bus/netdevsim/del_device"
> +        ]
>      }
>  ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v2.r0.20261215052557%40mojatatu.com
