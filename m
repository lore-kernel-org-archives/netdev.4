Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511077;
	b=xyHy0gAIr2C0vdt3LICiIZFTJC79KGsita7z/CndQ7jcxU6zkKeYpbi+eXmjX60zWi6Z
	 riw3Dx59+URBC9PJwnNCTpCiFptgPbPX3oahcBdFCDXPLPQgfATh0YQwgvs+0e9XUPLh8
	 n0262wJkoWH6xHmG01sEEZRfPoD8aPjro7bvIvx24ChlbwcyTZhF4TSQ98WRi2UFyOHcS
	 z7inn1h2CyQcBR4VAuguBk1Tjy4Hl/CWLhof9a0d6h5O2YeCHMxuVrtKGtaxHTLFg2rif
	 kMt/Bhpsf0N/hzrkZW9kuqNbIMPcXamrncqL66le2xFdBF0n8MICXtLX1SngcTruPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511077;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rTezZGTXQ0sQ5g/5eN387IjzbKiJQGL9k2Ndejs6Wlw=;
	b=pL7WpOOOEmSh0QwYQpHY3sN1cqQmpnbp7rmM4to73HE1KdlqXBvG11o9KZwme0P86fJc
	 9CGkREbQ4JFxzvY6KVwfIQgV4y8jeEAwwO95tgY+zfJVbwsDd/r2Kw4W6M/wcGtrZl7rr
	 fkiMwqgztY+9e4y8C+WD/ExKz15ULQDRUxlv4tjv6BunnZu0QAANMIymnmgZA6Hcc/uJj
	 ARfbuzo4a3Y+bmYUekqv6XkY4i1R9u1uEdyBCKFx2+rZUaRjASjxZW3ykTZ+8n7NmOgZI
	 voJ1Y3oIRyV5oRrlWZsUJUgAFKQ2vuwvXJatm2UUMh6ZI195MDkeKiyH4pkCE/lhqlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vnuY5oQh;
	arc=none smtp.remote-ip=95.215.58.89
Received: from out-89.mta1.migadu.com (out-89.mta1.migadu.com [95.215.58.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B515A606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B515A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vnuY5oQh
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=O3K0b3wGXt3xYbVDt0HqeH9OeMoeG/YlaZdBnZnC3EU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798511073; v=1; x=1799115873;
 b=vnuY5oQhw3edsodwVGGxoVUiYYpfv0+gyKF7gKpbtpuLpn+DMvVvxNd/Z3mNAN1i11521ulH
 s9hIKIf+5vhWrpxLPXZd7IlSjanenGoskahL28aG1X3tYngLiGE7V6rTbSnFCUTG4kbZBwjSoRB
 UZfApzR/7yAfwAGiu6P9czAI=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 89aa404193cd6c27;
	Tue, 29 Dec 2026 02:24:33 +0000
X-Mizu-Trace-ID: 89aa404193cd6c27
X-Migadu-Flow: FLOW_OUT
Message-ID: <c32c9b95-f303-428f-aefb-99a644036747@linux.dev>
Date: Tue, 29 Dec 2026 11:24:26 +0900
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
Subject: Re: [PATCH net v3 2/2] selftests: net: add CBS link change notifier
 test
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: victor@mojatatu.com, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org,
 linux-kselftest@vger.kernel.org,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org
References: <cover.1798346362.git.zhiqizhangg@gmail.com>
 <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <3c7c6d4b97652599d4a1012b14f006e31ae26724.1798346362.git.zhiqizhangg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/27 at 13:41 Zhiqi Zhang wrote:
> Add a CBS regression test that creates two software CBS qdiscs below
> a prio root on a TAP device, changes the advertised link speed, and
> measures the shaped throughput after NETDEV_UP and NETDEV_CHANGE.
> 
> Compare the notified rates against the rates after reapplying the same
> CBS parameters, which refreshes the cached port rate through the normal
> change path. Check that both refreshed rates are within 20% of the
> 50 Mbit/s idleslope, so a link speed change that never took effect
> cannot make the comparison pass at the old rate. Keep an unrelated CBS
> instance on a second TAP device to verify that notifier traversal skips
> other devices without changing their cached speed.
> 
> Register the standalone binary in TEST_GEN_PROGS so kselftest runs it.
> Skip only when prerequisites are missing. Probe qdisc availability
> through rtnetlink to distinguish missing kernel support from a failed
> test command; runtime errors and timeouts fail the test.
> 
> This covers the bug fixed by the previous patch, where only the newest
> CBS instance attached to a device was refreshed on link changes.
> 
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

> +static double measure(const char *dev, int tap, int band, const char *phase)
> +{
> +	struct sockaddr_ll addr = {
> +		.sll_family = AF_PACKET,
> +		.sll_protocol = htons(0x88b5),
> +	};
> +	struct sender tx = {};
> +	struct pollfd pfd = {.fd = tap, .events = POLLIN};
> +	unsigned char buffer[65536];
> +	uint64_t first = 0, last = 0;
> +	unsigned int priority = 0x10000 | band;
> +	pthread_t thread;
> +	double seconds, mbps;
> +	int n = 0;
> +	ssize_t len;
> +
> +	while (poll(&pfd, 1, 0) > 0)
> +		if (read(tap, buffer, sizeof(buffer)) < 0)
> +			fail("drain TAP");
> +	tx.fd = socket(AF_PACKET, SOCK_RAW, htons(0x88b5));
> +	if (tx.fd < 0)
> +		fail("socket");
> +	addr.sll_ifindex = if_nametoindex(dev);
> +	if (bind(tx.fd, (struct sockaddr *)&addr, sizeof(addr)))
> +		fail("bind");
> +	if (setsockopt(tx.fd, SOL_SOCKET, SO_PRIORITY, &priority, sizeof(priority)))
> +		fail("SO_PRIORITY");
> +	memset(tx.frame, band, sizeof(tx.frame));
> +	memcpy(tx.frame, "\x02\x00\x00\x00\x00\x02"
> +	       "\x02\x00\x00\x00\x00\x01\x88\xb5", 14);
> +	if (pthread_create(&thread, NULL, send_frames, &tx))
> +		fail("pthread_create");

nit: as Sashiko noted in v2, pthread_create() returns the error number
directly instead of setting errno, so fail() will print a stale errno
here.

> +static int run_scenario(bool change)
> +{
> +	double notified[2], refreshed[2], control_before, control_after;
> +	int tap, band, monitor = -1, control;
> +	const char *phase;
> +	struct utsname uts;
> +	bool pass, control_pass;
> +
> +	uname(&uts);
> +	ksft_print_msg("kernel=%s machine=%s event=%s\n",
> +		       uts.release, uts.machine,
> +		       change ? "NETDEV_CHANGE" : "NETDEV_UP");
> +	if (unshare(CLONE_NEWNET))
> +		fail("unshare");
> +	tap = open_tap(DEV);
> +	require_qdisc("prio");
> +	require_qdisc("cbs");
> +	CMD("ip", "link", "set", "dev", DEV, "txqueuelen", "1000");
> +	CMD("ethtool", "-s", DEV, "speed", "10", "duplex", "full", "autoneg", "off");
> +	/* The CHANGE case never changes IFF_UP once CBS instances exist. */
> +	if (change)
> +		CMD("ip", "link", "set", "dev", DEV, "up");
> +	CMD("tc", "qdisc", "add", "dev", DEV, "root", "handle", "1:",
> +	    "prio", "bands", "3");
> +	configure_cbs("add", 1);
> +	configure_cbs("add", 2);
> +	control = open_tap(CONTROL_DEV);
> +	CMD("ip", "link", "set", "dev", CONTROL_DEV, "txqueuelen", "1000");
> +	CMD("ethtool", "-s", CONTROL_DEV, "speed", "10",
> +	    "duplex", "full", "autoneg", "off");
> +	CMD("ip", "link", "set", "dev", CONTROL_DEV, "up");
> +	CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "root", "handle", "1:",
> +	    "prio", "bands", "3");
> +	CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "parent", "1:1",
> +	    "handle", "10:", "cbs", "idleslope", "5000",
> +	    "sendslope", "-5000", "hicredit", "750",
> +	    "locredit", "-750", "offload", "0");
> +	control_before = measure(CONTROL_DEV, control, 1, "unrelated_before");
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
> +	control_after = measure(CONTROL_DEV, control, 1, "unrelated_after");
> +	configure_cbs("change", 1);
> +	configure_cbs("change", 2);
> +	for (band = 1; band <= 2; band++)
> +		refreshed[band - 1] = measure(DEV, tap, band, "after_identical_tc_change");
> +	pass = true;
> +	for (band = 0; band < 2; band++) {
> +		/* Allow 20% scheduling jitter around the 50 Mbit/s idleslope. */
> +		bool rate_ok = refreshed[band] > 40 && refreshed[band] < 60;

This passed cleanly in my arm64 VM tests, though I agree with Sashiko's
v2 concern about timing jitter here: a 40..60 Mbit/s window over ~48 ms
(~400 hrtimer wakeups) looks tight for slow/debug CI runners (e.g.
KASAN/lockdep), especially without KSFT_MACHINE_SLOW handling. Since a
stuck 10 Mbit/s port_rate caps throughput below 9.1 Mbit/s, widening
the lower bound (e.g. > 20 Mbit/s) or handling KSFT_MACHINE_SLOW would
be safer for TEST_GEN_PROGS.

Otherwise looks good to me, thanks!
