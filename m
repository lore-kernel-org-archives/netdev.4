Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527510;
	b=pNUjvyYFXStoiAihxHT9xWFQqiJN8D1eFPD0vZiEHmAZAhEvw7iPSv19dI0CoUC0U74u
	 gkMTgjMjDw/1T7RP4LjCdEhOjCjDgqUUFx58n1/1Xj0BPHWrfeAINO7B9MwUXA2wsZma6
	 QkPa2e5rAGnsQOSfHYOCrLpDtG/V9IIVPz21GzHg8m+kcDn8E88FIoCxQ8uz89HetETlV
	 op0WT1lpraPXBN7V70gSx77I3HGYkTfF3J3JnPEAgH+MGD5H56xgTrnEzkbmUO4iVaA/M
	 ct+4eGVa14FN/mMGX5zFSGbwLVjrcmO4SH71p3aOGIHa5UXq/DD1YLZnpun1nptv7HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527510;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2AeVwaFo3rxOzvlbmvguoHyMObNbBhhewjP4pAyzXi0=;
	b=lAheMR+xEyGVLFcQGn1n2B2bf10YELDKUCMYqR1jwD6zVewprxjCPh+0AvL3YLHxWbCS
	 sqh9WqMNWJj77CcOoB7fvhK/dqcwZzAXnb1VlGTXyigSBBlB3xrixlqUgQu6tm1hBXMv/
	 ON3/AfEjn9YbRq7OF5FX8LD28XKFZat6Cij1omJ4xqYgQO2Fr0qWGznW8LUIls+BV+KVa
	 l5ruKB9rnkw+NjcDxlnvrKzp5iSll3oXr7CATyXH9DREM7mQuxEiYmtklu9KiQABJdN2E
	 7OI9PvKAVn2vtYWZSkF07xRDXyzEjOoFyYoM8xGOotogh9x7a6JRn+1XAR3+Wt5OWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPtQinSq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AE260A6F4F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPtQinSq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5951F00AEA
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527509;
	bh=2AeVwaFo3rxOzvlbmvguoHyMObNbBhhewjP4pAyzXi0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZPtQinSqu2jYJ75LKdKePFAU3riBZfyuFGw3Hx16Zoe6Cb1j9cTW9h2BZ+HaPH1IA
	 tNmvnFHsRDwFqoqtmcV51aTX/YdRez3gGcxmSeMyh2a2i0erDlaxWRXZiTEy7tQx93
	 aS7D4vYCcK+LPwQn58wlrL9/TonOVfRDLWeGoQmdVdLkNKaqM9sZ3/a+sBsR+Edq9l
	 MIR76fa5K/NcNYut+zWPsqs3yJJbKS1hZ489z2YtxF0Ct4yO7+8UUWbyj1aPUwq3Q1
	 5xTZNrGBoylMJmSmmnCMXCyEgjbFkv5XhfETT9mYuqhnvLL0hpWe/ylEQe1FvBhloY
	 lWHz27Dp4etUQ==
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ad1db7e31so1011997eaf.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:11:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEBHraiix9F7H5ePM4eSjEmmTPsczKJRNvmEK4MPLflMKA9hzP0nZOACk4nf66XiA72gn2CClw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWn1o4ZaIJ1vzK7ZnFPax3TGR2lYdIkj+6Z0NZF2gh/MV+g4v4
	pAvFwRPs9lrGa8XHVuxewQswhiarq5XWPAXHJ5xVfesE5SY8K/hz4eihZX5uW92yybX5jOTyHui
	JX6bUUEom+uhkG+XwRRtAaYFpcEltklQ=
X-Received: by 2002:a05:6820:308a:b0:71a:f6be:4089 with SMTP id
 006d021491bc7-723badf8edamr2599259eaf.38.1797527508967; Thu, 17 Dec 2026
 09:11:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216095929.98273-1-edumazet@kernel.org> <179751253191.3147.13395703085176492669@kernel.org>
In-Reply-To: <179751253191.3147.13395703085176492669@kernel.org>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 18:11:37 +0100
X-Gmail-Original-Message-ID: <CAL4WiirqPy6KdUTPWfVY1dFC7gCRP4ckQi82mm+Tyj-WQUNxvQ@mail.gmail.com>
X-Gm-Features: Aa3M54r1PvgUHU-qfQ2GCG9NchAhX4jPlMNFiwhfQOneXb7XsFBxOkO8F3EI8XY
Message-ID: <CAL4WiirqPy6KdUTPWfVY1dFC7gCRP4ckQi82mm+Tyj-WQUNxvQ@mail.gmail.com>
Subject: Re: [PATCH net] tcp: limit tcp_min_snd_mss to 65495
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, kuniyu@google.com, ncardwell@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, manas@hacktron.ai
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 d=C3=A9c. 2026 =C3=A0 14:02, <netdev-bot+sashiko@kernel.org> a =
=C3=A9crit :
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The new cap still lets TCP build IPv4 segments that are too long
>   for tot_len when the socket has IP options.
> - [Low] The patch lowers the shared upper bound tcp_min_snd_mss_max from
>   65535 to 65495.
>
> --
>
> tcp: limit tcp_min_snd_mss to 65495
>
> This commit lowers the upper bound of tcp_min_snd_mss from 65535 to
> IP_MAX_MTU - sizeof(struct iphdr) - sizeof(struct tcphdr) =3D 65495. The
> goal is to stop the MSS floor from producing gso_size =3D=3D GSO_BY_FRAGS=
,
> which led to a NULL dereference in skb_segment(). tcp_mtu_probe_floor
> shares the same bound, and the new range is documented for
> tcp_min_snd_mss.
>
> > diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/net=
working/ip-sysctl.rst
> > index 0c48c29fbeeb7..8bd1ee7fa3e50 100644
> > --- a/Documentation/networking/ip-sysctl.rst
> > +++ b/Documentation/networking/ip-sysctl.rst
> > @@ -425,6 +425,8 @@ tcp_min_snd_mss - INTEGER
> >       If this ADVMSS option is smaller than tcp_min_snd_mss,
> >       it is silently capped to tcp_min_snd_mss.
> >
> > +     Possible values: 48 - 65495
> > +
>
> [Severity: Low]
>
> This isn't a bug, but should tcp_mtu_probe_floor get the same "Possible
> values" line?

Sure, this can be added if a v2 is needed.

>
> Its ctl_table entry in ipv4_net_table uses the same bounds:
>
>         .extra1         =3D &tcp_min_snd_mss_min,
>         .extra2         =3D &tcp_min_snd_mss_max,
>
> Writes of 65496 to 65535 to net.ipv4.tcp_mtu_probe_floor now return
> -EINVAL. The commit message says so too. Its entry in ip-sysctl.rst still
> lists only the description and "Default : 48".
>
> >       Default : 48 (at least 8 bytes of payload per segment)
> >
> >  tcp_congestion_control - STRING
> > diff --git a/net/ipv4/sysctl_net_ipv4.c b/net/ipv4/sysctl_net_ipv4.c
> > index bf193e7ec5168..d3123d93bea19 100644
> > --- a/net/ipv4/sysctl_net_ipv4.c
> > +++ b/net/ipv4/sysctl_net_ipv4.c
> > @@ -28,7 +28,9 @@ static int tcp_adv_win_scale_max =3D 31;
> >  static int tcp_app_win_max =3D 31;
> >  static int tcp_tso_rtt_log_max =3D 31;
> >  static int tcp_min_snd_mss_min =3D TCP_MIN_SND_MSS;
> > -static int tcp_min_snd_mss_max =3D 65535;
> > +/* Largest MSS fitting in an IPv4 packet, and below GSO_BY_FRAGS. */
> > +static int tcp_min_snd_mss_max =3D IP_MAX_MTU - sizeof(struct iphdr) -
> > +                              sizeof(struct tcphdr);
>
> [Severity: High]
>
> Does 65495 really keep every segment within the IPv4 tot_len field once
> the socket has IP options?

No, but this is harmless.

ip_finish_output_gso() and __ip_finish_output() compare the real
segment length to the MTU, not iph->tot_len. These packets are dropped
in ip_fragment() (IPSTATS_MIB_FRAGFAILS), or fragmented if DF is not set,
and the receiver then fails to reassemble them.

I tested this with 40 bytes of Record Route and tcp_min_snd_mss=3D65495,
with and without BIG TCP: the flow stalls, there is no crash, and no
packet with a truncated tot_len reaches the device.

This is what happens whenever tcp_min_snd_mss is bigger than what the
path MTU allows, e.g. 1461 with a 1500 MTU and no IP options.
Capping the MSS in __tcp_mtu_to_mss() would not change that.

The patch is about GSO_BY_FRAGS, which can no longer be reached.


>
> The bound assumes a bare 20 byte IPv4 header. However,
> __tcp_mtu_to_mss() applies the sysctl floor after it subtracts
> icsk_ext_hdr_len:
>
> net/ipv4/tcp_output.c:__tcp_mtu_to_mss() {
>     ...
>         /* Now subtract optional transport overhead */
>         mss_now -=3D icsk->icsk_ext_hdr_len;
>
>         /* Then reserve room for full set of TCP options and 8 bytes of d=
ata */
>         mss_now =3D max(mss_now,
>                       READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_min_snd_mss=
));
>         return mss_now;
> }
>
> So the floor becomes the final MSS, and the IP option bytes are added on
> top of it.
>
> A TCP socket can raise icsk_ext_hdr_len by up to 40 bytes through
> setsockopt(IP_OPTIONS):
>
> net/ipv4/ip_sockglue.c:do_ip_setsockopt() {
>     ...
>                 if (optlen > 40)
>                         goto e_inval;
>     ...
>                                 if (opt)
>                                         icsk->icsk_ext_hdr_len +=3D opt->=
opt.optlen;
>                                 icsk->icsk_sync_mss(sk, icsk->icsk_pmtu_c=
ookie);
>     ...
> }
>
> The same happens with inherited options in tcp_v4_connect() and
> tcp_v4_syn_recv_sock(). Record Route and Timestamp options need no
> CAP_NET_RAW, and the sysctl is per netns. An unprivileged user in a user
> namespace can therefore set tcp_min_snd_mss=3D65495, which this patch
> accepts, and add 40 bytes of IP options.
>
> Each datagram is then 20 + 40 + 20 + 65495 =3D 65575 bytes. Turning TCP
> timestamps on does not help, because tcp_current_mss() only moves the
> option bytes out of the payload.
>
> On the software GSO path, inet_gso_segment() does:
>
>                 tot_len =3D skb->len - nhoff;
>         ...
>                 iph->tot_len =3D htons(tot_len);
>
> This truncates 65575 to 39, which is smaller than ihl * 4 =3D 60. On the
> non-GSO path, iph_set_totlen() writes 0 instead.
>
> Would these packets then be dropped locally by ip_fragment() with DF set,
> or go out on the wire as malformed IPv4 packets, so that the connection
> stalls?
>
> IPv6 behaves the same way. There icsk_ext_hdr_len is opt_flen +
> opt_nflen, so more than 20 bytes of extension headers pushes payload_len
> past 65535.
>
> Given that, the commit message claims look inaccurate once IP options or
> extension headers are present:
>
>   Values between 65496 and 65534 do not hit GSO_BY_FRAGS, but make TCP
>   build IPv4 segments that do not fit in the 16bit tot_len field.
>
> and:
>
>   the largest MSS an IPv4 packet can carry.
>
> The new comment has the same problem:
>
>   /* Largest MSS fitting in an IPv4 packet, and below GSO_BY_FRAGS. */
>
> The GSO_BY_FRAGS NULL dereference itself does look fixed, since the floor
> can no longer reach 0xFFFF. A constant sysctl bound cannot account for
> per-socket header overhead, though. Would it be better to also cap the
> floored MSS in __tcp_mtu_to_mss() using net_header_len and
> icsk_ext_hdr_len?
>
> >  static int tcp_rto_max_max =3D TCP_RTO_MAX_SEC * MSEC_PER_SEC;
> >  static int ip_privileged_port_min;
> >  static int ip_privileged_port_max =3D 65535;
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261216095929.98273-1-edumazet%40kernel.org
