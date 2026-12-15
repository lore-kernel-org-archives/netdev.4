Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298530;
	b=Z3WhZ2K0cqVHcR/x0PwFjn7dExWS696o+vyb0wqFAOAJ4gcnMBHJ8b4HRCnVs/dAOh34
	 m1Ju9gqal2mALCfrIYcHN12c37UR46X4p/Oc/0wQ9K7px93EIoumLgH6te+Qj4RvbhpE4
	 g5VoplVotavkNqHUrHlWm/fWqL2W7kgFhWsGtm/9jeWKgJN1FNDPaD0a92MPn02pnQ/UR
	 cxvrzkaf62WeQbxgqxRrU5ZWjBeMBCBMq2T/2+BSyZsZgg4aQwGbj8r/v41jOXMW2ViuS
	 YVZ80zUoODZuIiKir2+rpODb9wSpZqGAyJUgCyCxlf+E138ZdxL6d1QKUjwWd0Irmcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=L4HDhx0+YYkJ8qdrh7g1FEqU7PZApD9vCyiSjaR7dkE=;
	b=zfdChtf8s1LzHxATqtm8ZSP2EcYTrtKH3BTd/5Wals0cDaOWIDSunGhjWLkz59rZqg1Z
	 YZzckkvY1GKKPwFYz7GlaNpzi/0GPTKIXtsXf87Q3PQ5tBmFmLRryPytT36mrrQCxketC
	 ulzZzau8kA1bQG/eKtb4qgNlhJWztGjWJTA6+2TJPIj5I0UErq/12MsMQt1LmNGwKO35v
	 blhyJYyvfGnK+/VAmy+am7YSz+iZhmPB+1vSbM2N0ssI05zBtLV0CV+navIrThxQIqVu6
	 fZWzjmJEpHsesYCkO1CAq22Rbxti4xQDms/ex1g30bz9ebI/XBV986AHICPG12RxrLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=no33dPFF;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC961606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC961606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=no33dPFF
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso43621285a.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 17:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797298529; x=1797903329; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L4HDhx0+YYkJ8qdrh7g1FEqU7PZApD9vCyiSjaR7dkE=;
        b=no33dPFFzI5tSEO5j0yCtAZd5uuSeYXYGvJOk8u7O5pkMhJKYUlPsD80KcmVrbVC16
         Whqf31lLSp1fKqNWck98t4583aYBfHeNugFTX70hLCCPT0BRN2MQW3ESLI35CslV/eEu
         FWze5Zqwsku3zXdExsSd+zUU5vAKxIqCNo8j0Mgp6HgzbrMvKeIqxp3CI+9KhQmuNcKy
         MoLnxRr2X3k1UV9zk5Qv88GkSgA00Sl3cUiSpkWxJuQC1NNrKsccayoHcielv5dIICCq
         Wn+9pCYwSAtm68RcHgeS/M0YUOEiqBjUD16v8Vc5x/v/2Pd5TlTN2tKEN9VNVRf+mdwW
         8o+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298529; x=1797903329;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4HDhx0+YYkJ8qdrh7g1FEqU7PZApD9vCyiSjaR7dkE=;
        b=Fq1oGjnWdXue0VdkqcYfx/XBKPwySzIV8cj4mwS4nLs1D5W5u9S6iXhbjUEjNx8kDP
         rpvnNDa7gNuf4VpC5kceeck1DMqNsnmhIrLyyWQx84BKMKS9UHF4olWcYkB0sIbgTkFH
         DCVwMMmuXvF4kankpLOE1obXPs8xQ6b85owkFpgFHoS6sv1x8MgjidS+maHFpv8rKpJ3
         KSmDl86N2S7CVXL3MjuHLmKWp/MrdsfgZHdeB/LOocEZz9iqXosYhpK0nu3OAJZ08C+F
         0ydh5Pkb5rQKo7ILoOBq6bz7Cyrn8Q9GZwjvHQOMfoYwS3SDr9wZ9dEppoZj35uvCqJx
         8XtA==
X-Forwarded-Encrypted: i=1; AL+hErHKwM7KL8zCPv7AHRdGCv+yBD9Jzq1sCbrChOD81CITJQJxMbLJRNllzRJITqndXmLAiQG3NOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MPuZ3Mv+0cSzwR3kLoN5tPoQ9OomcBRPw5qf81jlUqO1MfQ9u
	tDc7vjvWGL1cc8yTJTLF/18uh5zf781YW6WMTFhnA8De7VwCgZuazMPUwXferDqUJnj8D2Qn3Ic
	NbzGXft4SGw==
X-Received: from qvbkk24.prod.google.com ([2002:a05:6214:5098:b0:923:e3c9:120f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a018:b0:93c:6534:d04d
 with SMTP id af79cd13be357-94caea44c8dmr93703985a.35.1797298528329; Mon, 14
 Dec 2026 17:35:28 -0800 (PST)
Date: Mon, 14 Dec 2026 20:35:27 -0500
In-Reply-To: <20261210003539.3106602-3-joe@dama.to>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210003539.3106602-1-joe@dama.to> <20261210003539.3106602-3-joe@dama.to>
Message-ID: <willemb.17c680b4cfb57@google.com>
Subject: Re: [PATCH net-next v2 2/2] selftests: drv-net: netpoll_basic: check
 traffic still flows after netpoll
From: Willem de Bruijn <willemb@google.com>
To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>, Matthieu Baerts <matttbe@kernel.org>, 
	Mohsin Bashir <hmohsin@meta.com>, linux-kselftest@vger.kernel.org, 
	Joe Damato <joe@dama.to>
Content-Type: text/plain; charset="utf-8"

Joe Damato wrote:
> netpoll polls NAPI with a budget of 0, and a driver can leave its IRQ
> masked after such a poll (see commit 73f21c653f93 ("bnxt_en: Fix TX
> timeout during netpoll.")). Nothing polls the NAPI once netpoll is idle,
> so the device stops receiving and its TX queue times out.
> 
> After the netconsole messages are sent, delete the netconsole target,
> wait longer than the usual TX watchdog timeout, then check that the
> device still receives traffic and that no TX queue timed out.
> 
> Signed-off-by: Joe Damato <joe@dama.to>
> ---
>  .../selftests/drivers/net/netpoll_basic.py    | 46 ++++++++++++++++++-
>  1 file changed, 44 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
> index 331cdf46edca..f6bdb5453646 100755
> --- a/tools/testing/selftests/drivers/net/netpoll_basic.py
> +++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
> @@ -12,11 +12,14 @@
>   sending netpoll messages (via netconsole) to trigger the poll.
>  
>   In parallel, bpftrace is used to detect if netpoll_poll_dev() was called. If
> - so, the test passes, otherwise it will be skipped. This test is very dependent on
> - the driver and environment, given we are trying to trigger a tricky scenario.
> + it was not, the test reports XFAIL. If it was, the test checks that the
> + device still receives traffic and that no TX queue timed out once netpoll is
> + idle. This test is very dependent on the driver and environment, given we are
> + trying to trigger a tricky scenario.
>  """
>  
>  import errno
> +import glob
>  import logging
>  import os
>  import random
> @@ -31,6 +34,7 @@ from lib.py import (
>      defer,
>      ethtool,
>      GenerateTraffic,
> +    ip,
>      ksft_exit,
>      ksft_pr,
>      ksft_run,
> @@ -62,6 +66,10 @@ MAPS: dict[str, int] = {}
>  BPF_THREAD: Optional[threading.Thread] = None
>  # Time bpftrace will be running in parallel.
>  BPFTRACE_TIMEOUT: int = 10
> +# Longer than the 5 s TX watchdog timeout most drivers use
> +TX_WATCHDOG_WAIT: int = 6
> +# Minimum packets received once netpoll is idle
> +MIN_RX_PKTS: int = 1000
>  
>  
>  def ethtool_get_ringsize(interface_name: str) -> tuple[int, int]:
> @@ -330,6 +338,37 @@ def do_netpoll_flush(cfg: NetDrvEpEnv, ifname: str, target_name: str) -> None:
>          time.sleep(0.4)
>  
>  
> +def tx_timeout_count(ifname: str) -> int:
> +    """Sum the TX timeout counters of all TX queues"""
> +    count = 0
> +    for path in glob.glob(f"/sys/class/net/{ifname}/queues/tx-*/tx_timeout"):
> +        with open(path, "r", encoding="utf-8") as file:
> +            count += int(file.read())
> +    return count
> +
> +
> +def rx_packet_count(ifname: str) -> int:
> +    """Read the RX packet counter of the interface"""
> +    return ip(f"-s link show dev {ifname}", json=True)[0]["stats64"]["rx"]["packets"]
> +
> +
> +def check_traffic_flows(cfg: NetDrvEpEnv, ifname: str, tx_timeouts: int) -> None:
> +    """
> +    netpoll polls NAPI with a budget of 0. A driver that leaves its IRQ
> +    masked after such a poll stops receiving once netpoll is idle, and its
> +    TX queue times out.
> +    """
> +    time.sleep(TX_WATCHDOG_WAIT)

Does this add a multi-second wait on all runs of this test.

How much does that inflate running time of this test? It could be a high
price to pay in continuous testing, assuming the majority of NICs handle
this correctly and any broken device is quickly found and fixed.

> +    start = rx_packet_count(ifname)
> +    time.sleep(1)
> +    cfg.wait_hw_stats_settle()
> +    rx_pkts = rx_packet_count(ifname) - start
> +    if rx_pkts < MIN_RX_PKTS:
> +        raise KsftFailEx(f"Received {rx_pkts} packets after netpoll")
> +    if tx_timeout_count(ifname) != tx_timeouts:
> +        raise KsftFailEx("TX timeout after netpoll")
> +
> +
>  def configure_network(ifname: str) -> None:
>      """Configure ring size and queue numbers"""
>  
> @@ -364,7 +403,10 @@ def test_netpoll(cfg: NetDrvEpEnv) -> None:
>  
>      try:
>          traffic = GenerateTraffic(cfg)
> +        tx_timeouts = tx_timeout_count(ifname)
>          do_netpoll_flush_monitored(cfg, ifname, target_name)
> +        netcons_delete_target(target_name)
> +        check_traffic_flows(cfg, ifname, tx_timeouts)
>      finally:
>          if traffic:
>              traffic.stop()
> -- 
> 2.53.1-Meta
> 


