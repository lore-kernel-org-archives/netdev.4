Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102172;
	b=EO1Rk3wy5hMb4P9DpGg7ar89AvFUeDntXyGdbdHxLaKqkfTwqBXhNMYyelIkmrWl5sax
	 bD6rv0dysk/TkGNyQ3Zp/qxce1L3+XhxFxl9hBZNq8bwaxS7zuegQOjN+p6xzI3hLaL00
	 yQT5dGUMRpcPWuGpexQIaJQN+f7Vid+CzuDv+EuJ1F5ifSqbvk4a/jMVst1Tr7aIqgmNm
	 bRAmc5ACrduhY6TtC6KF2/XVPceDE08yibMkVLpY0CcrdrQ6FrCFrPgG5n10iAe+FMkxs
	 izi8UoYZvI2TAhEg0McL5QV5oAaB4UqjW0xu2Zp/O+AVEmVe3JIcGwyZ4xh2nswHwXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102172;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Iig7l2lKJy8q1GZLnEQ67P4m1k0N0l05ak3A4dLPIec=;
	b=4D2LB1oJSd0mAqi9kEgXswqaXn02TbCcIq0f+sb+SVoUmQNhG/D6xuoMwT2IeAtLM0hn
	 wA2E1jTqb0ynznjdxscN2NHtyH9ksE64kWcrndgQy0+uEVvz5Xq7csOyZ3lzIb3fNS4ho
	 4TCPVFy46DbUl6OTmmnJAAcw6CpW1FdCA/7w0RqCLJOM/rpDdoQf41ftVDFQt590bwcyz
	 SwoDdbQ0cQK4d+JeST5Jx97JSD3l46GNIYEYYbBhXKOLvOzppVbPALu+Ko/Gt9HmAthzq
	 94D4lI+IgnexpjUgZTgXlJpSAbpbBatXdhXNeb3X8okHeYhkROSbLDRUy+B1b7KvKKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IKUbxtru;
	arc=none smtp.remote-ip=95.215.58.201
Received: from out-201.mta1.migadu.com (out-201.mta1.migadu.com [95.215.58.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03112606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03112606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IKUbxtru
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ix0yb5Q6n84aHxbLL+tkm5p6xLqpm8mk40cCOqOmIN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798102169; v=1; x=1798706969;
 b=IKUbxtrureozU3+sBxPwXwdNWHX/5dqTnu5dYC1QmVemZVBhXzCYH9wASr15tRMexVeJWnFC
 XrVGnFyQVTtcbY8CaL4sYUfS7zC6OIE01TLHG6CO5/xBQlWc0N0ZHsMkYHatigp2QIKfKoYMLPP
 KoXY4kvF/MKNqLeYyLp6WyeA=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b4498fa2c12570e6;
	Thu, 24 Dec 2026 08:49:29 +0000
X-Mizu-Trace-ID: b4498fa2c12570e6
X-Migadu-Flow: FLOW_OUT
Message-ID: <76b0cf92-6764-479c-8fd1-22973b79ba0a@linux.dev>
Date: Thu, 24 Dec 2026 17:49:22 +0900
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
Subject: Re: [PATCH net v2 2/2] selftests: net: add CBS link change notifier
 test
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: victor@mojatatu.com, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
 <cover.1798096720.git.zhiqizhangg@gmail.com>
 <1810d3d60b992729abf0821fc8163ca4552658ac.1798096720.git.zhiqizhangg@gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <1810d3d60b992729abf0821fc8163ca4552658ac.1798096720.git.zhiqizhangg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/24 at 16:29 Zhiqi Zhang wrote:
> Add a CBS regression test that creates two software CBS qdiscs below
> a prio root on a TAP device, changes the advertised link speed, and
> measures the shaped throughput after NETDEV_UP and NETDEV_CHANGE.
> 
> The test compares the notified rates against the rates after reapplying
> the same CBS parameters, which refreshes the cached port rate through the
> normal change path. It also keeps an unrelated CBS instance on a second
> TAP device to verify that notifier traversal skips other devices without
> changing their cached speed.
> 
> This covers the bug fixed by the previous patch, where only the newest
> CBS instance attached to a device was refreshed on link changes.
> 
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
> ---
>  tools/testing/selftests/net/Makefile       |   2 +
>  tools/testing/selftests/net/cbs_notifier.c | 414 +++++++++++++++++++++
>  tools/testing/selftests/net/config         |   1 +
>  3 files changed, 417 insertions(+)
>  create mode 100644 tools/testing/selftests/net/cbs_notifier.c
> 
> diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
> index 5c9bec88f8..ac2e712999 100644
> --- a/tools/testing/selftests/net/Makefile
> +++ b/tools/testing/selftests/net/Makefile
> @@ -150,6 +150,7 @@ TEST_PROGS_EXTENDED := \
>  
>  TEST_GEN_FILES := \
>  	bind_bhash \
> +	cbs_notifier \
>  	cmsg_sender \

This is a standalone test binary, not a helper invoked by a script.
Please move it to TEST_GEN_PROGS so kselftest / CI actually runs it,
and add cbs_notifier to tools/testing/selftests/net/.gitignore.

> +static int run_scenario(bool change, bool unrelated)

nit: this is only ever called with unrelated=true, so the parameter can
be dropped.

> +{
> +	double notified[2], refreshed[2], control_before = 0, control_after = 0;
> +	int tap, band, monitor = -1, control = -1;
> +	const char *phase;
> +	struct utsname uts;
> +	bool pass;
> +
> +	uname(&uts);
> +	ksft_print_msg("kernel=%s machine=%s event=%s unrelated=%d\n",
> +		       uts.release, uts.machine,
> +		       change ? "NETDEV_CHANGE" : "NETDEV_UP", unrelated);
> +	if (unshare(CLONE_NEWNET))
> +		fail("unshare");
> +	tap = open_tap(DEV);
> +	CMD("ip", "link", "set", "dev", DEV, "txqueuelen", "1000");
> +	CMD("ethtool", "-s", DEV, "speed", "10", "duplex", "full", "autoneg", "off");
> +	/* The CHANGE case never changes IFF_UP once CBS instances exist. */
> +	if (change)
> +		CMD("ip", "link", "set", "dev", DEV, "up");
> +	CMD("tc", "qdisc", "add", "dev", DEV, "root", "handle", "1:",
> +	    "prio", "bands", "3");
> +	configure_cbs("add", 1);
> +	configure_cbs("add", 2);
> +	if (unrelated) {
> +		control = open_tap(CONTROL_DEV);
> +		CMD("ip", "link", "set", "dev", CONTROL_DEV, "txqueuelen", "1000");
> +		CMD("ethtool", "-s", CONTROL_DEV, "speed", "10",
> +		    "duplex", "full", "autoneg", "off");
> +		CMD("ip", "link", "set", "dev", CONTROL_DEV, "up");
> +		CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "root", "handle", "1:",
> +		    "prio", "bands", "3");
> +		CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "parent", "1:1",
> +		    "handle", "10:", "cbs", "idleslope", "5000",
> +		    "sendslope", "-5000", "hicredit", "750",
> +		    "locredit", "-750", "offload", "0");
> +		control_before = measure(CONTROL_DEV, control, 1, "unrelated_before");
> +	}
> +	if (change) {
> +		monitor = link_monitor();
> +		set_carrier(tap, monitor, false);
> +	}
> +	CMD("ethtool", "-s", DEV, "speed", "100", "duplex", "full", "autoneg", "off");
> +	if (change) {
> +		set_carrier(tap, monitor, true);
> +		close(monitor);
> +	} else {
> +		CMD("ip", "link", "set", "dev", DEV, "up");
> +	}
> +	phase = change ? "after_NETDEV_CHANGE" : "after_NETDEV_UP";
> +	for (band = 1; band <= 2; band++)
> +		notified[band - 1] = measure(DEV, tap, band, phase);
> +	if (unrelated)
> +		control_after = measure(CONTROL_DEV, control, 1, "unrelated_after");
> +	configure_cbs("change", 1);
> +	configure_cbs("change", 2);
> +	for (band = 1; band <= 2; band++)
> +		refreshed[band - 1] = measure(DEV, tap, band, "after_identical_tc_change");
> +	pass = notified[0] > refreshed[0] * .6 &&
> +	       notified[1] > refreshed[1] * .6;

This only compares against the rate after an identical "tc change". If
the new link speed never takes effect, both stay at the old rate and the
test still passes. Please also check that the refreshed rate is close to
the 50Mbit/s idleslope.

> +	ksft_print_msg("%s: both CBS instances track the new link speed\n",
> +		       pass ? "PASS" : "FAIL");
> +	if (unrelated) {
> +		bool control_pass = control_after > control_before * .6 &&
> +				    control_after < control_before / .6;
> +
> +		ksft_print_msg("%s: unrelated CBS instance keeps its own link speed\n",
> +			       control_pass ? "PASS" : "FAIL");
> +		pass &= control_pass;
> +		close(control);
> +	}
> +	close(tap);
> +	return pass ? 0 : 1;
> +}
> +
> +static int run_case(bool change)
> +{
> +	int status;
> +	pid_t pid;
> +
> +	pid = fork();
> +	if (pid < 0)
> +		ksft_exit_fail_perror("fork");
> +	if (!pid)
> +		exit(run_scenario(change, true));
> +	if (waitpid(pid, &status, 0) != pid)
> +		ksft_exit_fail_perror("waitpid");
> +	if (!WIFEXITED(status))
> +		return KSFT_FAIL;
> +
> +	switch (WEXITSTATUS(status)) {
> +	case 0:
> +		return KSFT_PASS;
> +	case 1:
> +		return KSFT_FAIL;
> +	default:
> +		return KSFT_SKIP;
> +	}
> +}

fail(), failed ip/tc/ethtool commands, TAP timeouts, send/read errors
and the unexpected link-down case all exit(2), which this turns into
KSFT_SKIP instead of KSFT_FAIL. Only missing prerequisites (e.g.
sch_cbs or /dev/net/tun) should skip; runtime errors and timeouts
should fail the test.

Thanks!
