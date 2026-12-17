Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512533;
	b=T01AcNGah5LK8SJns76INhCLkSz4k+YiAYHUQwQXz2tjejrD5WrpAKp1MRFaLOwB0zKU
	 gQM30MgKlyCkfsfJF8SpXeJtkzWlXAqnbLi80VKLtfvP0fBzkT43Lcwiguh7Tz8cJEW5T
	 dVjz3B0apbx0ZExUDhYbJ9u4lShtiaFFZd1R5/uJwelCfOumL0abhKjoF9iNMAnFBR3Sc
	 /5u9Y91GHxo4Y+cA2E/6iLfChXRp/3zB7yBik0kftkadBoCFcjoQAdtXOu5hBk73IkToM
	 N0vX7EEZEkhzQP896dx2d5NI2Tn/0DcaQGzBmt/25hMqSGqGY7o3fDqVOr9jLCUcrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512533;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KRSwn1Q1PV72bx+dLMGl7YAEEb19ECUrGLwu6Xj18iE=;
	b=o0NM7NaoUrd9+1WM60v6DbXD/Ud1evd4F0PWTOuBl/45f8jY1Xt0CSFeXyWVmR1PKHr9
	 fLFMt/NahhpPLKhqh/ikUXbV80FiQ+Nh9MF0MD65U1vqQI1g9kJH70/kNP/DpK+C8talE
	 tlWKPwxBg+pEf19eApkkAFp575ow19byQG9j1kBOrH0SfCF55QZdvsDOBR4sncwag/1AF
	 0DQid8RL36GZXr54V+twmI7eDqAuuKlpqDayDDPtXCt/X2ObxwqCECBuMljxQfy9X0WHh
	 zIMJCt8YkoDXpCjC1A6koc34Smp79KXcdMKAYX3XVJA/xF+OfjmZ/E8+KPZRHSDS7kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JW/d4AsY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A79606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JW/d4AsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647961F00936;
	Thu, 17 Dec 2026 13:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512532;
	bh=KRSwn1Q1PV72bx+dLMGl7YAEEb19ECUrGLwu6Xj18iE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JW/d4AsYfe/8ip6aHz4QVRwAmLgc0fJTsXQ9umV49YFBiWW1n/fOxQJMsQADbujEZ
	 IE6XFmXAHrkp0UsN6G9CT/ncApwfeVVFjQjG/dFF+usqXzw7Hv4z8bvv0inpynpTSV
	 /bYe8hOTYNXYuI0Fnbthpt03hdvAOolhSSSqzYCKtxMTBHM+4KEUpJvjDnI/LVruQ9
	 sgJmVpaKxtf/MEDbgHLd7dU02hpxjUMjSWHUf+3nEaqzVQoKKp0ODHmBaFm6yBwB9d
	 uJvxPPpI/gt4fWYuNMbqKdiZbVajClBev6UP8m8e+ukkmzxGpTPziNE+FPjzh0q51E
	 Nh3r08fkuFJDA==
Subject: Re: [PATCH net] tcp: limit tcp_min_snd_mss to 65495
From: netdev-bot+sashiko@kernel.org
To: edumazet@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com, horms@kernel.org,
 netdev@vger.kernel.org, manas@hacktron.ai
Date: Thu, 17 Dec 2026 13:02:11 +0000
Message-ID: <179751253191.3147.13395703085176492669@kernel.org>
In-Reply-To: <20261216095929.98273-1-edumazet@kernel.org>
References: <20261216095929.98273-1-edumazet@kernel.org>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new cap still lets TCP build IPv4 segments that are too long
  for tot_len when the socket has IP options.
- [Low] The patch lowers the shared upper bound tcp_min_snd_mss_max from
  65535 to 65495.

--

tcp: limit tcp_min_snd_mss to 65495

This commit lowers the upper bound of tcp_min_snd_mss from 65535 to
IP_MAX_MTU - sizeof(struct iphdr) - sizeof(struct tcphdr) = 65495. The
goal is to stop the MSS floor from producing gso_size == GSO_BY_FRAGS,
which led to a NULL dereference in skb_segment(). tcp_mtu_probe_floor
shares the same bound, and the new range is documented for
tcp_min_snd_mss.

> diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
> index 0c48c29fbeeb7..8bd1ee7fa3e50 100644
> --- a/Documentation/networking/ip-sysctl.rst
> +++ b/Documentation/networking/ip-sysctl.rst
> @@ -425,6 +425,8 @@ tcp_min_snd_mss - INTEGER
>  	If this ADVMSS option is smaller than tcp_min_snd_mss,
>  	it is silently capped to tcp_min_snd_mss.
>
> +	Possible values: 48 - 65495
> +

[Severity: Low]

This isn't a bug, but should tcp_mtu_probe_floor get the same "Possible
values" line?

Its ctl_table entry in ipv4_net_table uses the same bounds:

	.extra1		= &tcp_min_snd_mss_min,
	.extra2		= &tcp_min_snd_mss_max,

Writes of 65496 to 65535 to net.ipv4.tcp_mtu_probe_floor now return
-EINVAL. The commit message says so too. Its entry in ip-sysctl.rst still
lists only the description and "Default : 48".

>  	Default : 48 (at least 8 bytes of payload per segment)
>
>  tcp_congestion_control - STRING
> diff --git a/net/ipv4/sysctl_net_ipv4.c b/net/ipv4/sysctl_net_ipv4.c
> index bf193e7ec5168..d3123d93bea19 100644
> --- a/net/ipv4/sysctl_net_ipv4.c
> +++ b/net/ipv4/sysctl_net_ipv4.c
> @@ -28,7 +28,9 @@ static int tcp_adv_win_scale_max = 31;
>  static int tcp_app_win_max = 31;
>  static int tcp_tso_rtt_log_max = 31;
>  static int tcp_min_snd_mss_min = TCP_MIN_SND_MSS;
> -static int tcp_min_snd_mss_max = 65535;
> +/* Largest MSS fitting in an IPv4 packet, and below GSO_BY_FRAGS. */
> +static int tcp_min_snd_mss_max = IP_MAX_MTU - sizeof(struct iphdr) -
> +				 sizeof(struct tcphdr);

[Severity: High]

Does 65495 really keep every segment within the IPv4 tot_len field once
the socket has IP options?

The bound assumes a bare 20 byte IPv4 header. However,
__tcp_mtu_to_mss() applies the sysctl floor after it subtracts
icsk_ext_hdr_len:

net/ipv4/tcp_output.c:__tcp_mtu_to_mss() {
    ...
	/* Now subtract optional transport overhead */
	mss_now -= icsk->icsk_ext_hdr_len;

	/* Then reserve room for full set of TCP options and 8 bytes of data */
	mss_now = max(mss_now,
		      READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_min_snd_mss));
	return mss_now;
}

So the floor becomes the final MSS, and the IP option bytes are added on
top of it.

A TCP socket can raise icsk_ext_hdr_len by up to 40 bytes through
setsockopt(IP_OPTIONS):

net/ipv4/ip_sockglue.c:do_ip_setsockopt() {
    ...
		if (optlen > 40)
			goto e_inval;
    ...
				if (opt)
					icsk->icsk_ext_hdr_len += opt->opt.optlen;
				icsk->icsk_sync_mss(sk, icsk->icsk_pmtu_cookie);
    ...
}

The same happens with inherited options in tcp_v4_connect() and
tcp_v4_syn_recv_sock(). Record Route and Timestamp options need no
CAP_NET_RAW, and the sysctl is per netns. An unprivileged user in a user
namespace can therefore set tcp_min_snd_mss=65495, which this patch
accepts, and add 40 bytes of IP options.

Each datagram is then 20 + 40 + 20 + 65495 = 65575 bytes. Turning TCP
timestamps on does not help, because tcp_current_mss() only moves the
option bytes out of the payload.

On the software GSO path, inet_gso_segment() does:

		tot_len = skb->len - nhoff;
	...
		iph->tot_len = htons(tot_len);

This truncates 65575 to 39, which is smaller than ihl * 4 = 60. On the
non-GSO path, iph_set_totlen() writes 0 instead.

Would these packets then be dropped locally by ip_fragment() with DF set,
or go out on the wire as malformed IPv4 packets, so that the connection
stalls?

IPv6 behaves the same way. There icsk_ext_hdr_len is opt_flen +
opt_nflen, so more than 20 bytes of extension headers pushes payload_len
past 65535.

Given that, the commit message claims look inaccurate once IP options or
extension headers are present:

  Values between 65496 and 65534 do not hit GSO_BY_FRAGS, but make TCP
  build IPv4 segments that do not fit in the 16bit tot_len field.

and:

  the largest MSS an IPv4 packet can carry.

The new comment has the same problem:

  /* Largest MSS fitting in an IPv4 packet, and below GSO_BY_FRAGS. */

The GSO_BY_FRAGS NULL dereference itself does look fixed, since the floor
can no longer reach 0xFFFF. A constant sysctl bound cannot account for
per-socket header overhead, though. Would it be better to also cap the
floored MSS in __tcp_mtu_to_mss() using net_header_len and
icsk_ext_hdr_len?

>  static int tcp_rto_max_max = TCP_RTO_MAX_SEC * MSEC_PER_SEC;
>  static int ip_privileged_port_min;
>  static int ip_privileged_port_max = 65535;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216095929.98273-1-edumazet%40kernel.org
