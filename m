Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830003;
	b=aHEhKs9lp6VlgRvuU92nt/45l36giJt3QQ2ehG+H4/VLr0yID4mkAF9TIsh7T4VCY9kX
	 yupkpZtDY1AwETVt30GncjV6yyApFK2O0XQAZWb6NCxqP8rqFkLISw8GZT6CxqYTMY25U
	 M/qyJq8Lnr0gQRGyiQTB1nbahJi+kcb04EToJyTXClVEJIbHN1hEmE8K4N2oWRpzqgL0p
	 a+5+pbqGEH8KF+kvs9nqlARDCTr0WDt3NQfOXQP5Bky8V+xEinGmqAM52bXVU5tzUB9xn
	 +0YQUkoCSpxep6YXwp/roTHkoOMscba6rtXinoWmC35Ou0uivOBSeVw7jCk0cugMUBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6g1mFhzM2PBAsnYyOTOYy8dpTFO8U8mQrwyiB3h/DHU=;
	b=441NOnhQgDJYcTcC/OQgvnUqDMHQHOnkGvH4kAqCOnPjNksAUkGXPtYwgZ/4OnG4TjMC
	 g8DBZhNZ9xKH1syb0kYKPRyw2GiRX8XFQX0O8rW/i9H1iqRu+zOCaHuUyWHwd+ssjCbVf
	 54wZRhhwJfjpbrxLRnzIZLDvIzllTXLkqT8qXpihAMteDT4gqblc+8oYW9uV+ju2VTnRg
	 9v5ayRkcgkdqqBgFlEEzQUlAnKi0YdfmSbjWKa9n0dkZcOJVTtLhu1ygW5YsnlVIYHsEz
	 cJEuTOMoIHkgPQ/H0HSJQQycQzLY3oUT8u6Y4ehZY9G7LoKWulcSezHxrLhk+HdYZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j27SletF;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1663606A6B1
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1663606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j27SletF
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso718981b3a.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 07:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830000; x=1797434800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6g1mFhzM2PBAsnYyOTOYy8dpTFO8U8mQrwyiB3h/DHU=;
        b=j27SletFp/3xR/Oqv04O9cMc6w54wDluTEe4EZ8VdTF+CVxxuJBSPiGmc5aIuX+wxi
         OwT7N9g3X5WYJFpsPySh5dPlKeOeHz4Kw//eGcbFhlOKT5l8lh9WrGu/Lw6prGxu9Km/
         t5l/SzLLJ8qhpER3g5u0I7MU1Dy7G/FvgUwjLuD26qQm2GouQ673DeGE0cbRU9kTJxMV
         TrV8/orx/NOR3erFD8hYujoHTCuMCpXAQj+qBAgBWPh6NtBtC6uYmDSXjVM9eZ8P4ys4
         JvHNvlBOjLq3a4zW49i0AeY+goV3d0vzEGiXQSY/CM2l5AvZVaZaKnrDx1ObQjUa0S6Z
         qxHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830000; x=1797434800;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6g1mFhzM2PBAsnYyOTOYy8dpTFO8U8mQrwyiB3h/DHU=;
        b=ROWDKUPh3qUDwZnU7ucJOCsl9Jr2cZRfH3selh55QWHcZum2ZymwuX9Bdy2+6C3BqY
         GalcXYTd1MqJvmDp6NOs80Q3GrOUKX0wqZ6XoX1XcCJ0xh/rpPMDM+RRzsF9HIahIxAG
         U6umTG8AasQZLjR1jLO66UUl+/WjPSUnlYMZ+tNZ/qMbFPCQoEYU9PQ3J9+9JYoBIC2d
         yjdcqjItrcPhXjFOYzCddaMeksFqYEaQCDFj6I2G0yX+tCuwYDbaEtupfeYjmaxADR3T
         HpUfRqv3UdHCrY0GAVAFFNZkI+rKfgfRJyohxGMXvFWtglBzL4qQqPKQ9OAzlNeVeAKg
         py0Q==
X-Forwarded-Encrypted: i=1; AL+hErEcSTCo5hVaEBgIMLqAzkToQRLybyMX3Ckmt09ZJwwKWfaRDKJC4P4lCMu5vhvEwJK0wmbwgnY=@vger.kernel.org
X-Gm-Message-State: APuU4Z937yuUyidvhabI1iXTaqlPxMpfcWb73FuMGML48e4bPq4CjEms
	BS3rp5LxjH0sQvKCOVKvVlGHM6OQbsqMhhYL+EVA7dQeH+h3N2txcifw
X-Gm-Gg: AZFdTZcoKlUGoK9hFgaOftgOrg5JAz0sPP15opn4cqT8rRVqi+gzNOpT4aBZNRAbyIj
	7fsOO7dg2aOU91tBv3q8HznQONbbZtdhWE+iMYf8X3tBP572M7nXHB++oCC/lgKt4Yvo5DOyiCt
	onHcv5iwlRU737pVsxhUX15KVjGoqJRYAmx4ItdfGGpa8Fbp2uwjYkaDpKPt08PJm2lGNQUtHep
	famrE3C+WpE/SgJ/zTMFnsUGtJ2zkHqFTsI9kaZBvFQUGvVR5zEgCcwT/6BjCL6smleRSnwMIwZ
	70+I2nClvweVT9YrTtyuwWwIUH74eYOx3xATXFr6Mto8B0jCIqMjOZ2G3izfrddEEw8A8a6BVan
	naDd78YMVJ9LwGWIDAriwGvSkKBupOH+AMlTB1HzIJNsQCTXpQ8NKgWw139tF72cVv7BetXt1vi
	H81RC6Zw4kJTc8Yhnzh4aq4izyPZaqeGKR5nWvNL1ngR4k3fKQotdiJu2ZANOkSGQcbT+3GHv1T
	Am1EuDF46VaJCY9peO33hRATdTtFri4S2NZPmSGq61Dno03JbUw7TPf9U1d5dcAUHqxbjRFBcDq
	j2IaWn7GuFBBMSQtxCc4JlMdsK5h0U+/V22XU7phJi3Zczfp61v/eDn5KktI
X-Received: by 2002:a05:6a00:450c:b0:8e3:b266:c75c with SMTP id d2e1a72fcca58-8e5004a1d36mr3436354b3a.50.1796829999901;
        Wed, 09 Dec 2026 07:26:39 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::1205? ([2620:10d:c090:400::5:c753])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d0e45sm1916328b3a.12.2026.12.09.07.26.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:26:39 -0800 (PST)
Message-ID: <028548ac-a859-4a5f-9328-28dfba09a6c9@gmail.com>
Date: Wed, 9 Dec 2026 07:26:37 -0800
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
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: netpoll_basic: check
 traffic still flows after netpoll
To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>, Matthieu Baerts <matttbe@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261208192840.2808568-1-joe@dama.to>
 <20261208192840.2808568-3-joe@dama.to>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261208192840.2808568-3-joe@dama.to>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 11:28 AM, Joe Damato wrote:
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
>   .../selftests/drivers/net/netpoll_basic.py    | 39 +++++++++++++++++++
>   1 file changed, 39 insertions(+)
> 
> diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
> index 331cdf46edca..cebd5fba10d3 100755
> --- a/tools/testing/selftests/drivers/net/netpoll_basic.py
> +++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
> @@ -17,6 +17,7 @@
>   """
>   
>   import errno
> +import glob
>   import logging
>   import os
>   import random
> @@ -31,6 +32,7 @@ from lib.py import (
>       defer,
>       ethtool,
>       GenerateTraffic,
> +    ip,
>       ksft_exit,
>       ksft_pr,
>       ksft_run,
> @@ -62,6 +64,10 @@ MAPS: dict[str, int] = {}
>   BPF_THREAD: Optional[threading.Thread] = None
>   # Time bpftrace will be running in parallel.
>   BPFTRACE_TIMEOUT: int = 10
> +# Longer than the 5 s TX watchdog timeout most drivers use
> +TX_WATCHDOG_WAIT: int = 6
> +# Minimum packets received in 1 s once netpoll is idle
> +MIN_RX_PKTS: int = 1000
>   
>   
>   def ethtool_get_ringsize(interface_name: str) -> tuple[int, int]:
> @@ -330,6 +336,36 @@ def do_netpoll_flush(cfg: NetDrvEpEnv, ifname: str, target_name: str) -> None:
>           time.sleep(0.4)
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
> +def check_traffic_flows(ifname: str, tx_timeouts: int) -> None:
> +    """
> +    netpoll polls NAPI with a budget of 0. A driver that leaves its IRQ
> +    masked after such a poll stops receiving once netpoll is idle, and its
> +    TX queue times out.
> +    """
> +    time.sleep(TX_WATCHDOG_WAIT)
> +    start = rx_packet_count(ifname)
> +    time.sleep(1)
> +    rx_pkts = rx_packet_count(ifname) - start
> +    if rx_pkts < MIN_RX_PKTS:
> +        raise KsftFailEx(f"Received {rx_pkts} packets in 1 s after netpoll")
> +    if tx_timeout_count(ifname) != tx_timeouts:
> +        raise KsftFailEx("TX timeout after netpoll")
> +
> +
>   def configure_network(ifname: str) -> None:
>       """Configure ring size and queue numbers"""
>   
> @@ -364,7 +400,10 @@ def test_netpoll(cfg: NetDrvEpEnv) -> None:
>   
>       try:
>           traffic = GenerateTraffic(cfg)
> +        tx_timeouts = tx_timeout_count(ifname)
>           do_netpoll_flush_monitored(cfg, ifname, target_name)
> +        netcons_delete_target(target_name)
> +        check_traffic_flows(ifname, tx_timeouts)
>       finally:
>           if traffic:
>               traffic.stop()

Reviewed-by: Mohsin Bashir <hmohsin@meta.com>
