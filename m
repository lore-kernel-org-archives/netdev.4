Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681862;
	b=oqRl3H00YymzZTRclT+/H6VQTEsRfMAAo6v4SB858JW7Z/tTdzKo+lHyCAU1IQw5DJLl
	 ptr6jZ7f3qio7Yf0pWPUTm0XVwdMwZZV0H19KKM0hGBVuzep/qWK8rnkeLU7TPqjV/gJD
	 vdq33MuSd0ZrZ5a5EJluPhMAAyl0Lg0Q1+p92s58FJ+je0tpRw+T59EtvUwg5iT7rD3Vh
	 PNqeU7DhrRmQACt+UG5yY0XQVYfWUsrKU6ATuGQP8xG5vlsMdCIWSBS5ZG/YLT0RuX1Qy
	 GBGbdvggBNE2wSQt9wMWPGJq3AtE4mcd2+lwuVMuoFPvJGU2c8VmfvOZ5KeqjlXOzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681862;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hltXg1M5y9uaVpkJ6Aq6eAgNsgUThKuOkQtLU7xzH1Y=;
	b=BY4rDm4WgXJgFPoPr6ccNs1eV/9dO4tJZsd2EJTJWPRRCA7G17NSwwMeGcFAKCJqPQHa
	 sgzzDPsu++7xyyYxSdsAhWgUxs16BaJ4gF7LgkASLwxBoMBtxqT44i9s8b0c5Om3Bfvp7
	 OJ2z+jjO7tOo2mp3Fd+ZEEjZdVzyelQIq8GeSnAfBfytsBiDmj5Kub4VSIr54rELazPNK
	 BxXK0I9teQnhMUDdlnaFkQmMb0TykBQnhxMpIhJl2BsX6JpJZmLSoJUR5vRvOOolpNVbR
	 4AMgvThONt/bs9UR5B3BihZp3nxPZDgmWwCCLfCh2Yt6wmDo9ccnFQZycJ8LfhtYtrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqzeHjX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73A1606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 12:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqzeHjX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86E01F000DC
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 12:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681861;
	bh=hltXg1M5y9uaVpkJ6Aq6eAgNsgUThKuOkQtLU7xzH1Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WqzeHjX1UqwihwnK/2cMj5KTS3TH1W0CgIa/OXpXC7YF8CcdZDlPgartQ9J2QJc1B
	 nJ3BV2FYLs3RpkjHmbNz7hzuuqbWUIv+/8YbvpGAtZxuBrrHCy46JnQqE2oilb25Sr
	 Ezpx+y4fv4CaCfSS9yW7k8WtQeCEewKQtjnVhI86h7qNqUFCiF/cvqZD2Se1PslZE6
	 xpYsn0XK36gS6Dj6sx9ySU/1bP59NFBcXQWqPWL77GG6KGSe96Ut9pGpDjPQtCSPho
	 WhjKg8iFhVEBcQPmdZZsqQkx5OXBEZ80N7h5zi6+/YKD2THnkb8zJQS6WHngu4mDmc
	 SFTq6/k6oFXnw==
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so1719661eaf.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:04:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTQiAkdbNSJpzgbkPo2ee38JvsEkeYnjkN7vH5kAMoMtXDkXxgWoPAf9C7rRTVWLC7ZUI2dv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF06c2z90/hEHKSXPpYmj8/KWLLyZpttrzJpUUGROtZlMHTiEeR
	M+NfUjjUAa1e5t6jWl3f4VB0XJcckDzvDs5FdYk5oqrUD3bM/jJgXy4mW8eBUGgDhrFVXwhAZsD
	rugJ37cTASK1F4lcMgGcgCovBsqvFz3U=
X-Received: by 2002:a05:6820:615:b0:71c:86cd:d830 with SMTP id
 006d021491bc7-72ec6a34b32mr728811eaf.27.1797681860781; Sat, 19 Dec 2026
 04:04:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030745.2198852-1-kuniyu@google.com> <20261209030745.2198852-9-kuniyu@google.com>
In-Reply-To: <20261209030745.2198852-9-kuniyu@google.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Sat, 19 Dec 2026 13:04:09 +0100
X-Gmail-Original-Message-ID: <CAL4WiirJ5+zPD5=E4LhxL1eJphBxoGm4Dc3LB+KnBz8Snajvag@mail.gmail.com>
X-Gm-Features: Aa3M54pCtDikdHb4C6WzRTg62OUFnjQ6UEeCz8wFbQrQeCN-0rt7PFl6jdVoHLQ
Message-ID: <CAL4WiirJ5+zPD5=E4LhxL1eJphBxoGm4Dc3LB+KnBz8Snajvag@mail.gmail.com>
Subject: Re: [PATCH v3 net-next 08/10] tcp: Introduce Generic PLB.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 9 d=C3=A9c. 2026 =C3=A0 04:07, Kuniyuki Iwashima <kuniyu@google.com=
> a =C3=A9crit :
>
> Currently, PLB (Protective Load Balancing) relies on ECN signals
> and is only hooked into DCTCP.  However, ECN is often unavailable
> in cloud VM and virtualised network environments, and widely deployed
> congestion control algorithms such as CUBIC and BBR cannot benefit
> from PLB.
>
> This commit introduces Generic PLB, a congestion-control-agnostic
> PLB mechanism triggered by a combination of packet loss and low
> delivery rate.
>
> Generic PLB adds one per-netns sysctl knob:
>
>   net.ipv4.tcp_plb_loss_rehash_prob (default: 128, range: 0 - 255)
>
> Every 5th loss recovery (Fast Recovery or TLP loss recovery),
> tcp_plb_check_rehash_loss() computes a rehash probability in
> [0, 255] from rate_prob and floor, and rehashes the flow via
> tcp_plb_rehash() if a random number in [0, 254] is smaller than
> the probability:
>
>   prob =3D max(rate_prob, floor)
>   if (get_random_u32_below(255) < prob)
>       tcp_plb_rehash(sk);
>
> 1. Rehash probability based on delivery rate regression (rate_prob)
>
>    rate_prob is a repath probability calculation that reflects
>    how much the current delivery rate (cur_rate) has regressed
>    relative to tp->plb_max_rate, the highest delivery rate recorded
>    in tcp_rate_gen():
>
>      deficit =3D (plb_max_rate - cur_rate) / plb_max_rate
>      rate_prob =3D min(255, 4 * base_prob * deficit^2)
>
>    Squaring deficit suppresses noise churn under small jitter
>    while quickly evacuating severely degraded paths.
>
>    To filter burst noise and avoid 64-bit division on the ACK
>    fast path, tcp_rate_gen() updates tp->plb_max_rate when a
>    sample exceeds tp->plb_max_rate by more than 1/8, applying
>    1/8 upward EWMA after the first sample.
>
> 2. Rehash probability floor (floor):
>
>    rate_prob cannot trigger when a flow initially lands on a bad
>    path and has not yet observed a healthy rate.  Thus, floor is
>    used to explore alternative paths.
>
>    For the first two rehashes (tp->plb_rehash < 2), floor is set
>    to base_prob >> 1 (25% at default 128).  The cumulative
>    rehash probability across n evaluations is:
>
>      1 - (1 - p)^n
>
>    With tcp_plb_loss_rehash_prob =3D 128, a flow rehashes by the
>    20th loss recovery (n =3D 4) with ~68% probability:
>
>      1 - (1 - 0.25)^4 =3D 0.6836
>
>    Once the flow has rehashed twice (tp->plb_rehash >=3D 2), it
>    likely already knows a healthy tp->plb_max_rate, where a 25%
>    floor is too high and causes unnecessary churn.  Thus, floor
>    is lowered to base_prob >> 3 (6.25%) thereafter.
>
> 3. Stale-hop peak rate decay (tp->plb_stale_hops):
>
>    After repathing, keeping tp->plb_max_rate at a stale high value
>    can inflate rehashes if all paths share lower bandwidth.
>    Conversely, decaying tp->plb_max_rate on every single hop erodes
>    good-path memory during short exploration on asymmetric ECMP.
>
>    Therefore, tp->plb_stale_hops counts consecutive rehashes
>    without recovery within ~15% of the peak (deficit < 38).
>    Once two consecutive rehashes stay >=3D ~15% below tp->plb_max_rate,
>    each subsequent stale rehash decays tp->plb_max_rate by 1/8
>    (to 7/8) so the flow adapts to the new paths.
>
> Generic PLB does not require network-side ECN deployment, so enabling
> it by default allows general TCP workloads (such as CUBIC/BBR in cloud
> VMs) to benefit automatically, just like RTO-triggered rehashing
> (net.core.txrehash=3D1).

I do not think the comparison with RTO rehash holds.

An RTO rehash happens on a flow that is already stalled, so changing
the flow label has little to lose. Here we change it on flows that are
making progress and only see ordinary losses.

With the default of 128, the floor alone gives 25% per evaluation for
the first two rehashes, so ~68% of flows with 20 loss recoveries have
changed their flow label at least once, regardless of delivery rate.
After that it is 6.25% per evaluation, forever: about one rehash every
80 loss recoveries on a flow with no rate regression at all.

Most hosts on the Internet have a single path, so they get no benefit
from this. The cost is carried by the remote side: anything hashing on
the flow label (stateless L4 load balancers, anycast ECMP) can map the
flow to a different backend mid-connection. That operator can not set
net.core.txrehash or SO_TXREHASH on the client. The absence of reports
with RTO-only rehash does not tell us much about a trigger that fires
orders of magnitude more often.

I would make this opt-in (default 0) for now.

>
> Below are benchmark results with the script below [0] across a 4-way
> IPv6 ECMP router topology (r0..r3, net.ipv6.fib_multipath_hash_policy
> =3D 0) under three failure and weight-mismatch scenarios:
>
> a. Single-link degradation with 3% random packet loss (base RTT 4 ms;
>    r0..r2: 4 Gbps healthy, r3: 800 Mbps with 3% loss; 20 flows paced
>    at 440 Mbps =3D 8.8 Gbps total demand; mean of 3 runs):
>
>    Scenario                      Total(M)  Min(M)  Jain    Flows(r0..r3) =
   Retrans
>    ----------------------------  --------  ------  ------  --------------=
-  -------
>    20x CUBIC (PLB OFF)            7699.77   16.10  0.8925  5.7/5.3/6.7/2.=
7     1088
>    20x CUBIC (Generic-PLB ON)     8578.08  313.25  0.9917  6.3/7.0/6.3/0.=
3      390
>    20x BBR (PLB OFF)              8116.67  228.09  0.9704  4.7/6.0/6.3/3.=
0    18552
>    20x BBR (Generic-PLB ON)       8643.48  424.69  0.9997  8.0/5.3/6.7/0.=
0      908
>    20x DCTCP (PLB OFF)            7160.94   27.71  0.8308  4.7/5.3/6.0/4.=
0     1951
>    20x DCTCP (Both PLB ON)        8700.88  415.98  0.9998  6.3/6.7/7.0/0.=
3      303
>    10x CUBIC + 10x BBR (OFF)      7333.90    8.02  0.8873  6.0/5.0/5.0/4.=
0    16615
>    10x CUBIC + 10x BBR (ON)       8563.66  364.49  0.9980  6.0/8.0/5.7/1.=
0     2816
>    10x CUBIC + 10x DCTCP (OFF)    7036.39   24.59  0.8314  5.7/6.3/4.3/3.=
7     2023
>    10x CUBIC + 10x DCTCP (ON)     8380.88  172.64  0.9745  5.7/6.7/7.0/0.=
7      656
>
>    Generic PLB evacuates flows from the lossy path r3, recovering
>    per-flow minimum goodput and reducing retransmissions by 64% - 95%.
>
> b. Spine switch failure / ECMP hash-collapse (base RTT 4 ms; 8 switches
>    in 4 pairs of 2.8 Gbps; one switch in pair r3 fails so r3 has
>    1.4 Gbps capacity and half buffer with 0% random loss while still
>    receiving 1/4 of ECMP hashes; 56 flows paced at 160 Mbps =3D 8.96 Gbps
>    demand, 96% of surviving capacity; mean of 3 runs):
>
>    Scenario                      Total(M)  Min(M)  Jain    Flows(r0..r3) =
       Retrans
>    ----------------------------  --------  ------  ------  --------------=
-----  -------
>    56x CUBIC (PLB OFF)            7894.50   80.31  0.9584  14.0/14.3/12.3=
/12.3     5148
>    56x CUBIC (Generic-PLB ON)     8604.32  143.26  0.9994  16.7/15.7/15.7=
/7.7      4041
>    56x BBR (PLB OFF)              8576.75  146.80  0.9997  16.0/15.3/16.0=
/7.3     27681
>    56x BBR (Generic-PLB ON)       8641.33  149.46  0.9998  15.3/16.3/16.3=
/7.7     14884
>    56x DCTCP (PLB OFF)            7982.80   95.07  0.9642  14.7/14.7/15.0=
/11.7     6083
>    56x DCTCP (Both PLB ON)        8632.26  144.06  0.9995  15.7/16.0/16.0=
/8.3      3502
>    28x CUBIC + 28x BBR (OFF)      8149.27   94.77  0.9811  15.3/16.0/13.7=
/9.7      8480
>    28x CUBIC + 28x BBR (ON)       8585.09  140.94  0.9993  16.7/15.0/15.7=
/7.3      5143
>    28x CUBIC + 28x DCTCP (OFF)    7826.17   78.05  0.9643  11.7/18.0/14.0=
/12.3     6329
>    28x CUBIC + 28x DCTCP (ON)     8623.33  147.09  0.9996  15.7/16.0/15.3=
/8.7      3857
>
>    Generic PLB spreads flows in proportion to path capacity (converging
>    towards the ideal 16/16/16/8 flow distribution across [2.8G, 2.8G,
>    2.8G, 1.4G]), recovering minimum flow goodput and cutting
>    retransmissions by 22% - 46%.
>
> c. Inverted WCMP weight mismatch (2 ms return delay, HTB + bfifo with
>    TSO/GSO/GRO enabled; 64 flows across r0..r3 with weights
>    [1, 1, 2, 2] vs capacities [3.2G, 3.2G, 1.6G, 1.6G] for M=3D4, and
>    [1, 1, 3, 3] vs [3.6G, 3.6G, 1.2G, 1.2G] for M=3D9, where
>    M =3D (w_b / c_b) / (w_a / c_a) is the worst-to-best ratio of WCMP
>    weight fraction w_i =3D weight_i / sum(weight) to capacity fraction
>    c_i =3D cap_i / sum(cap); CUBIC unpaced, BBR unpaced for M=3D4 and
>    paced at 120 Mbps for M=3D9; mean of 5 runs):
>
>    Scenario                      Total(M)  Min(M)  Jain    Share(r0..r3 %=
)      Retrans
>    ----------------------------  --------  ------  ------  --------------=
-----  -------
>    64x CUBIC M=3D4 (PLB OFF)        9049.36   57.59  0.6479  34.6/33.4/16=
.3/15.7    30246
>    64x CUBIC M=3D4 (Generic-PLB)    9053.84   66.40  0.8984  34.5/33.5/16=
.3/15.7    29921
>    64x BBR M=3D4 (PLB OFF)          9036.99   43.09  0.7037  34.8/33.5/16=
.2/15.5  1072387
>    64x BBR M=3D4 (Generic-PLB)      9046.21   56.38  0.8062  34.7/33.5/16=
.2/15.5  1106217
>    64x CUBIC M=3D9 (PLB OFF)        9054.20   36.43  0.4541  38.7/37.4/12=
.2/11.8    24724
>    64x CUBIC M=3D9 (Generic-PLB)    9053.08   40.46  0.7532  38.7/37.5/12=
.2/11.7    28021
>    64x BBR M=3D9 120M (PLB OFF)     4908.21   26.49  0.8216  25.9/29.5/22=
.8/21.8   104658
>    64x BBR M=3D9 120M (Generic-PLB) 5748.63   31.60  0.8796  33.2/29.5/19=
.2/18.1     8310
>
>    Under extreme M=3D4 and M=3D9 weight inversions, Generic PLB migrates
>    excess flows off the overloaded r2/r3 paths towards the underutilised
>    r0/r1 paths, improving per-flow Jain's index across both CUBIC and
>    BBR (0.45 -> 0.75 on unpaced CUBIC M=3D9) and raising aggregate BBR
>    goodput by +17.1% while cutting retransmissions by 92.1% on M=3D9.
>
> Link: https://gist.github.com/q2ven/c04b56477dea4d1a58f5eadc4b07f9e0 #[0]
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
> v3:
>   * Clear plb_stale_hops in tcp_rate_gen()
>   * Mention SO_TXREHASH in doc
>
> v2:
>   * Increment plb_stale_hops and decay max_rate only when cur_rate degrad=
es
>   * Add more detailed explanation in doc
> ---
>  Documentation/networking/ip-sysctl.rst        | 31 +++++++-
>  .../net_cachelines/netns_ipv4_sysctl.rst      |  1 +
>  .../networking/net_cachelines/tcp_sock.rst    |  3 +
>  include/linux/tcp.h                           |  5 ++
>  include/net/netns/ipv4.h                      |  3 +-
>  include/net/tcp.h                             |  1 +
>  net/core/net_namespace.c                      |  2 +
>  net/ipv4/sysctl_net_ipv4.c                    |  7 ++
>  net/ipv4/tcp.c                                |  4 +
>  net/ipv4/tcp_input.c                          | 17 +++++
>  net/ipv4/tcp_ipv4.c                           |  1 +
>  net/ipv4/tcp_plb.c                            | 74 ++++++++++++++++++-
>  12 files changed, 142 insertions(+), 7 deletions(-)
>
> diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/netwo=
rking/ip-sysctl.rst
> index 17e0d1ea08d8..acac6ddf2a63 100644
> --- a/Documentation/networking/ip-sysctl.rst
> +++ b/Documentation/networking/ip-sysctl.rst
> @@ -1360,8 +1360,8 @@ tcp_child_ehash_entries - INTEGER
>
>  tcp_plb_enabled - BOOLEAN
>         If enabled and the underlying congestion control (e.g. DCTCP) sup=
ports
> -       and enables PLB feature, TCP PLB (Protective Load Balancing) is
> -       enabled. PLB is described in the following paper:
> +       ECN-based PLB feature, TCP PLB (Protective Load Balancing) is ena=
bled.
> +       PLB is described in the following paper:
>         https://doi.org/10.1145/3544216.3544226. Based on PLB parameters,
>         upon sensing sustained congestion, TCP triggers a change in
>         flow label field for outgoing IPv6 packets. A change in flow labe=
l
> @@ -1437,6 +1437,33 @@ tcp_plb_cong_thresh - INTEGER
>
>         Default: 128
>
> +tcp_plb_loss_rehash_prob - INTEGER
> +       Base probability for Generic PLB repathing, mapped from [0, 1]
> +       to [0, 255].  Setting this to 0 disables Generic PLB.
> +
> +       Unlike tcp_plb_enabled which relies on ECN signals, Generic PLB
> +       is congestion-control-agnostic and evaluates repathing on every
> +       5th loss recovery (Fast Recovery or TLP loss recovery), reset
> +       upon PLB or RTO rehash.
> +
> +       The repath probability scales quadratically with delivery rate
> +       regression relative to the flow's peak delivery rate (matching
> +       the base probability at a 50% rate drop), bounded below by an
> +       exploratory floor (1/2 of the base probability for the first
> +       two rehashes and 1/8 thereafter).  Larger values make repathing
> +       more aggressive.
> +
> +       As with tcp_plb_enabled, repathing changes the socket txhash
> +       (affecting the IPv6 Flow Label or encapsulated outer headers)
> +       and is currently a no-op for plain IPv4 headers.  Repathing
> +       requires txhash rethinking to be enabled on the socket
> +       (controlled by net.core.txrehash, enabled by default, and the
> +       SO_TXREHASH socket option).
> +
> +       Possible Values: 0 - 255
> +
> +       Default: 128
> +
>  tcp_pingpong_thresh - INTEGER
>         The number of estimated data replies sent for estimated incoming =
data
>         requests that must happen before TCP considers that a connection =
is a
> diff --git a/Documentation/networking/net_cachelines/netns_ipv4_sysctl.rs=
t b/Documentation/networking/net_cachelines/netns_ipv4_sysctl.rst
> index 2833ce6cba1d..99cccfbb5444 100644
> --- a/Documentation/networking/net_cachelines/netns_ipv4_sysctl.rst
> +++ b/Documentation/networking/net_cachelines/netns_ipv4_sysctl.rst
> @@ -136,6 +136,7 @@ u32                             tcp_challenge_count
>  u8                              sysctl_tcp_plb_enabled
>  u8                              sysctl_tcp_plb_idle_rehash_rounds
>  u8                              sysctl_tcp_plb_rehash_rounds
> +u8                              sysctl_tcp_plb_loss_rehash_prob         =
                         read_mostly         tcp_rate_gen
>  u8                              sysctl_tcp_plb_suspend_rto_sec
>  int                             sysctl_tcp_plb_cong_thresh
>  int                             sysctl_udp_wmem_min
> diff --git a/Documentation/networking/net_cachelines/tcp_sock.rst b/Docum=
entation/networking/net_cachelines/tcp_sock.rst
> index 6eb058478665..43fcfd0356c0 100644
> --- a/Documentation/networking/net_cachelines/tcp_sock.rst
> +++ b/Documentation/networking/net_cachelines/tcp_sock.rst
> @@ -159,11 +159,14 @@ u8                            bpf_sock_ops_cb_flags
>  u8:1                          bpf_chg_cc_inprogress
>  u16                           timeout_rehash
>  u8                            plb_consec_cong_rounds
> +u8                            plb_loss_recoveries
> +u8                            plb_stale_hops
>  u32                           plb_pause_until
>  u32                           rcv_ooopack
>  u32                           rcv_rtt_last_tsecr
>  struct                        rcv_rtt_est                               =
  read_write          tcp_rcv_space_adjust,tcp_rcv_established
>  struct                        rcvq_space                                =
  read_write          tcp_rcv_space_adjust
> +u64                           plb_max_rate                              =
  read_write          tcp_rate_gen
>  struct                        mtu_probe
>  u32                           plb_rehash
>  u32                           mtu_info
> diff --git a/include/linux/tcp.h b/include/linux/tcp.h
> index 3f275ac8e512..cde9c1b34f16 100644
> --- a/include/linux/tcp.h
> +++ b/include/linux/tcp.h
> @@ -379,6 +379,9 @@ struct tcp_sock {
>                 u32     seq;
>                 u64     time;
>         } rcvq_space;
> +       u64     plb_max_rate;   /* PLB est. recent max rate
> +                                * ((MSS packets / us) << 20)
> +                                */
>         __cacheline_group_end(tcp_sock_write_rx);
>         /* End of Hot Path */
>
> @@ -508,6 +511,8 @@ struct tcp_sock {
>
>         /* State for PLB (Protective Load Balancing) for a single TCP con=
nection. */
>         u8      plb_consec_cong_rounds; /* consecutive congested rounds *=
/
> +       u8      plb_loss_recoveries;    /* loss recoveries since last PLB=
 check */
> +       u8      plb_stale_hops;         /* consecutive degraded rehashes =
*/
>         u32     plb_pause_until; /* jiffies32 when PLB can resume rerouti=
ng */
>
>         u32 rcv_ooopack; /* Received out-of-order packets, for tcpinfo */
> diff --git a/include/net/netns/ipv4.h b/include/net/netns/ipv4.h
> index 3efbc7f4b4f7..b225f30580f9 100644
> --- a/include/net/netns/ipv4.h
> +++ b/include/net/netns/ipv4.h
> @@ -83,7 +83,8 @@ struct netns_ipv4 {
>         u8 sysctl_ip_early_demux;
>         u8 sysctl_tcp_early_demux;
>         u8 sysctl_tcp_l3mdev_accept;
> -       /* 3 bytes hole, try to pack */
> +       u8 sysctl_tcp_plb_loss_rehash_prob;
> +       /* 1 bytes hole, try to pack */
>         int sysctl_tcp_reordering;
>         int sysctl_tcp_rmem[3];
>         int sysctl_tcp_rcvbuf_low_rtt;
> diff --git a/include/net/tcp.h b/include/net/tcp.h
> index 7e53293ed3c8..a956ed173e70 100644
> --- a/include/net/tcp.h
> +++ b/include/net/tcp.h
> @@ -2737,6 +2737,7 @@ extern void tcp_rack_reo_timeout(struct sock *sk);
>
>  void tcp_plb_update_state(struct sock *sk, const int cong_ratio);
>  void tcp_plb_check_rehash_ecn(struct sock *sk);
> +void tcp_plb_check_rehash_loss(struct sock *sk);
>  void tcp_plb_update_state_upon_rto(struct sock *sk);
>
>  static inline void tcp_warn_once(const struct sock *sk, bool cond, const=
 char *str)
> diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
> index 217021eeab13..e12de8cf7707 100644
> --- a/net/core/net_namespace.c
> +++ b/net/core/net_namespace.c
> @@ -1252,6 +1252,8 @@ static void __init netns_ipv4_struct_check(void)
>                                       sysctl_tcp_early_demux);
>         CACHELINE_ASSERT_GROUP_MEMBER(struct netns_ipv4, netns_ipv4_read_=
rx,
>                                       sysctl_tcp_l3mdev_accept);
> +       CACHELINE_ASSERT_GROUP_MEMBER(struct netns_ipv4, netns_ipv4_read_=
rx,
> +                                     sysctl_tcp_plb_loss_rehash_prob);
>         CACHELINE_ASSERT_GROUP_MEMBER(struct netns_ipv4, netns_ipv4_read_=
rx,
>                                       sysctl_tcp_reordering);
>         CACHELINE_ASSERT_GROUP_MEMBER(struct netns_ipv4, netns_ipv4_read_=
rx,
> diff --git a/net/ipv4/sysctl_net_ipv4.c b/net/ipv4/sysctl_net_ipv4.c
> index fb0f3124836d..f99852d3fda4 100644
> --- a/net/ipv4/sysctl_net_ipv4.c
> +++ b/net/ipv4/sysctl_net_ipv4.c
> @@ -1598,6 +1598,13 @@ static const struct ctl_table ipv4_net_table[] =3D=
 {
>                 .proc_handler   =3D proc_dou8vec_minmax,
>                 .extra2         =3D &tcp_plb_max_rounds,
>         },
> +       {
> +               .procname       =3D "tcp_plb_loss_rehash_prob",
> +               .data           =3D &init_net.ipv4.sysctl_tcp_plb_loss_re=
hash_prob,
> +               .maxlen         =3D sizeof(u8),
> +               .mode           =3D 0644,
> +               .proc_handler   =3D proc_dou8vec_minmax,
> +       },
>         {
>                 .procname       =3D "tcp_plb_suspend_rto_sec",
>                 .data           =3D &init_net.ipv4.sysctl_tcp_plb_suspend=
_rto_sec,
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 002eaca58c46..aa18d018f2eb 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -3487,8 +3487,11 @@ int tcp_disconnect(struct sock *sk, int flags)
>         tp->sacked_out =3D 0;
>         tp->tlp_high_seq =3D 0;
>         tp->last_oow_ack_time =3D 0;
> +       tp->plb_max_rate =3D 0;
>         tp->plb_rehash =3D 0;
>         tp->plb_consec_cong_rounds =3D 0;
> +       tp->plb_loss_recoveries =3D 0;
> +       tp->plb_stale_hops =3D 0;
>         tp->plb_pause_until =3D 0;
>         /* There's a bubble in the pipe until at least the first ACK. */
>         tp->app_limited =3D ~0U;
> @@ -5330,6 +5333,7 @@ static void __init tcp_struct_check(void)
>         CACHELINE_ASSERT_GROUP_MEMBER(struct tcp_sock, tcp_sock_write_rx,=
 rcv_collapse_credit);
>         CACHELINE_ASSERT_GROUP_MEMBER(struct tcp_sock, tcp_sock_write_rx,=
 rcv_rtt_est);
>         CACHELINE_ASSERT_GROUP_MEMBER(struct tcp_sock, tcp_sock_write_rx,=
 rcvq_space);
> +       CACHELINE_ASSERT_GROUP_MEMBER(struct tcp_sock, tcp_sock_write_rx,=
 plb_max_rate);
>  }
>
>  void __init tcp_init(void)
> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index d2445dc25932..66e0492ca0f0 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -1831,6 +1831,20 @@ static void tcp_rate_gen(struct sock *sk, u32 deli=
vered, u32 lost,
>                 tp->rate_delivered =3D rs->delivered;
>                 tp->rate_interval_us =3D rs->interval_us;
>                 tp->rate_app_limited =3D rs->is_app_limited;
> +
> +               if (READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_plb_loss_reha=
sh_prob) &&
> +                   (u64)tp->rate_delivered << 20 >
> +                   (u64)(tp->plb_max_rate + (tp->plb_max_rate >> 3)) * t=
p->rate_interval_us) {
> +                       u64 new_rate;
> +
> +                       new_rate =3D div_u64((u64)tp->rate_delivered << 2=
0, tp->rate_interval_us);
> +                       if (!tp->plb_max_rate)
> +                               tp->plb_max_rate =3D new_rate;
> +                       else
> +                               tp->plb_max_rate +=3D (new_rate - tp->plb=
_max_rate) >> 3;
> +
> +                       tp->plb_stale_hops =3D 0;
> +               }
>         }
>  }
>
> @@ -3235,6 +3249,8 @@ void tcp_enter_recovery(struct sock *sk, bool ece_a=
ck)
>                 tcp_init_cwnd_reduction(sk);
>         }
>         tcp_set_ca_state(sk, TCP_CA_Recovery);
> +
> +       tcp_plb_check_rehash_loss(sk);

This changes the meaning of a flow label change for the peer.

tcp_rcv_spurious_retrans() assumes that duplicate data arriving with a
new flow label means the sender suffered an RTO, so our ACKs are
probably not getting through, and it rehashes the reverse path
(LINUX_MIB_TCPDUPLICATEDATAREHASH).

With this patch the sender changes its flow label when entering Fast
Recovery. Any duplicate segment after that (spurious retransmit,
reordering between old and new path, which the rehash itself makes more
likely) makes the receiver repath its ACKs, although the reverse path
is fine. You mentioned this effect when explaining the ecmp_rehash.sh
failures, but I think it needs to be addressed, not only disabled in
the selftest. So one forward-path decision can move both directions,
and the receiver side has no pause or rate limit.

>  }
>
>  static void tcp_update_rto_time(struct tcp_sock *tp)
> @@ -4201,6 +4217,7 @@ static void tcp_process_tlp_ack(struct sock *sk, u3=
2 ack, int flag)
>                 tcp_try_keep_open(sk);
>                 NET_INC_STATS(sock_net(sk),
>                                 LINUX_MIB_TCPLOSSPROBERECOVERY);
> +               tcp_plb_check_rehash_loss(sk);
>         } else if (!(flag & (FLAG_SND_UNA_ADVANCED |
>                              FLAG_NOT_DUP | FLAG_DATA_SACKED))) {
>                 /* Pure dupack: original and TLP probe arrived; no loss *=
/
> diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> index c1d2acb8b7b4..85abbf6d58b9 100644
> --- a/net/ipv4/tcp_ipv4.c
> +++ b/net/ipv4/tcp_ipv4.c
> @@ -3534,6 +3534,7 @@ static int __net_init tcp_sk_init(struct net *net)
>         net->ipv4.sysctl_tcp_plb_suspend_rto_sec =3D 5;
>         /* Default congestion threshold for PLB to mark a round is 50% */
>         net->ipv4.sysctl_tcp_plb_cong_thresh =3D (1 << TCP_PLB_SCALE) / 2=
;
> +       net->ipv4.sysctl_tcp_plb_loss_rehash_prob =3D 128;
>
>         /* Reno is always built in */
>         if (!net_eq(net, &init_net) &&
> diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
> index 59e4fe3bfaf1..27301fa1e07a 100644
> --- a/net/ipv4/tcp_plb.c
> +++ b/net/ipv4/tcp_plb.c
> @@ -41,7 +41,7 @@ void tcp_plb_update_state(struct sock *sk, const int co=
ng_ratio)
>  }
>  EXPORT_SYMBOL_GPL(tcp_plb_update_state);
>
> -static void tcp_plb_rehash(struct sock *sk)
> +static bool tcp_plb_rehash(struct sock *sk)
>  {
>         struct tcp_sock *tp =3D tcp_sk(sk);
>         struct net *net =3D sock_net(sk);
> @@ -59,14 +59,16 @@ static void tcp_plb_rehash(struct sock *sk)
>                 tp->plb_pause_until =3D 0;
>
>         if (tp->plb_pause_until)
> -               return;
> +               return false;
>
>         if (!__sk_rethink_txhash_reset_dst(sk))
> -               return;
> +               return false;
>
>         tp->plb_consec_cong_rounds =3D 0;
> +       tp->plb_loss_recoveries =3D 0;
>         WRITE_ONCE(tp->plb_rehash, tp->plb_rehash + 1);
>         NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPPLBREHASH);
> +       return true;
>  }
>
>  /* Check whether recent congestion has been persistent enough to warrant
> @@ -96,6 +98,68 @@ void tcp_plb_check_rehash_ecn(struct sock *sk)
>  }
>  EXPORT_SYMBOL_GPL(tcp_plb_check_rehash_ecn);
>
> +void tcp_plb_check_rehash_loss(struct sock *sk)
> +{
> +       u32 base_prob, rate_prob, floor, prob;
> +       struct tcp_sock *tp =3D tcp_sk(sk);
> +       struct net *net =3D sock_net(sk);
> +       u64 cur_rate, max_rate;
> +       bool degraded =3D false;
> +
> +       base_prob =3D READ_ONCE(net->ipv4.sysctl_tcp_plb_loss_rehash_prob=
);
> +       if (!base_prob)
> +               return;
> +
> +       if (++tp->plb_loss_recoveries < 5)
> +               return;
> +
> +       tp->plb_loss_recoveries =3D 0;
> +
> +       /* self-normalise MSS-per-usec rate, using the highest
> +        * observed rate.  More regression, more rehash.
> +        */
> +       rate_prob =3D 0;
> +       cur_rate =3D (u64)tp->rate_delivered << 20;
> +       max_rate =3D tp->plb_max_rate * tp->rate_interval_us;
> +       if (max_rate > cur_rate) {

cur_rate is a single rate sample, and not even the one from this ACK:
both tcp_fastretrans_alert() and tcp_process_tlp_ack() run before
tcp_rate_gen() in tcp_ack(), so this is whatever the last recorded
sample was.

It is compared against plb_max_rate, which only moves up (apart from
the stale-hop decay). Individual delivery rate samples are noisy: ACK
aggregation and compression routinely produce samples well above the
real rate, which is why BBR uses a windowed max filter plus extra_acked
rather than trusting one sample. An upward-only peak fed by these
samples, compared with one arbitrary sample, gives a deficit that is
biased positive on any path with aggregation (wifi, cellular, GRO/LRO
on the ACK path). Since the deficit is squared and multiplied by 4,
a 50% dip on one sample already yields base_prob.

Also, tcp_rate_gen() records "the last non-app-limited or the highest
app-limited" sample. For an app-limited flow tp->rate_delivered /
tp->rate_interval_us therefore never decreases, the deficit stays ~0,
and rate_prob never fires. Such flows (most RPC workloads) only ever
get the floor, even on a badly degraded path. Is that intended?

Have you looked at comparing a filtered recent rate (a few rounds)
instead of one sample, and at how often rate_prob fires on a healthy
path with ACK aggregation?

> +               u64 deficit;
> +
> +               deficit =3D mul_u64_u64_div_u64(max_rate - cur_rate,
> +                                             1 << 8, max_rate);
> +               rate_prob =3D (4 * base_prob * deficit * deficit) >> 16;
> +               rate_prob =3D min_t(u32, rate_prob, 255);
> +
> +               /* Don't decay plb_max_rate if the regression is
> +                * under 15% (38/256).
> +                */
> +               if (deficit < 38)
> +                       tp->plb_stale_hops =3D 0;
> +               else
> +                       degraded =3D true;
> +       } else {
> +               tp->plb_stale_hops =3D 0;
> +       }
> +
> +       if (tp->plb_rehash < 2)
> +               floor =3D base_prob >> 1;
> +       else
> +               floor =3D base_prob >> 3;
> +
> +       prob =3D max(rate_prob, floor);
> +       if (get_random_u32_below(255) >=3D prob)
> +               return;
> +
> +       if (!tcp_plb_rehash(sk))
> +               return;
> +
> +       if (degraded) {
> +               if (tp->plb_stale_hops < 2)
> +                       tp->plb_stale_hops++;
> +               else
> +                       tp->plb_max_rate -=3D tp->plb_max_rate >> 3;
> +       }
> +}
> +
>  /* Upon RTO, disallow load balancing for a while, to avoid having load
>   * balancing decisions switch traffic to a black-holed path that was
>   * previously avoided with a sk_rethink_txhash() call at RTO time.
> @@ -106,7 +170,8 @@ void tcp_plb_update_state_upon_rto(struct sock *sk)
>         struct net *net =3D sock_net(sk);
>         u32 pause;
>
> -       if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled))
> +       if (!READ_ONCE(net->ipv4.sysctl_tcp_plb_enabled) &&
> +           !READ_ONCE(net->ipv4.sysctl_tcp_plb_loss_rehash_prob))
>                 return;

Together with patch 7 (60 -> 5), I am worried about blackholes.

A flow rescued from a dead path by an RTO is protected for 5 to 10
seconds. After that the exploration floor keeps rehashing it with no
knowledge of which paths are dead. With one dead path out of N, each
such rehash has a 1/N chance of landing on it, which costs a full RTO
before the next rescue. ECN-PLB only rehashes on sustained CE marks, so
it did not have this unconditional component, and 60 seconds was chosen
with link repair time in mind.

None of the three benchmark scenarios has a blackholed path (a. is 3%
loss, b. and c. are capacity mismatches). Could you add one, with the
RTO count and tail latency, PLB off vs on?

Patch 7 also changes behaviour for existing tcp_plb_enabled=3D1 users, so
I would like Mubashir / Neal / Yuchung to comment on it.

Thanks.

>
>         pause =3D READ_ONCE(net->ipv4.sysctl_tcp_plb_suspend_rto_sec) * H=
Z;
> @@ -120,4 +185,5 @@ void tcp_plb_update_state_upon_rto(struct sock *sk)
>          * congestion characteristics.
>          */
>         tp->plb_consec_cong_rounds =3D 0;
> +       tp->plb_loss_recoveries =3D 0;
>  }
> --
> 2.56.1.987.g2ec0ab4260-goog
>
