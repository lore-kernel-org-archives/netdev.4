Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089597;
	b=vrTGGk+Q3TpIi/f6fJDKBqkHmksRLiRRuCuCg028OtN8ghVnPMqOPIEmnb9KpvmHsABz
	 irIqBPEJaANSsv2kAtOVYba37juVM4vzO9mQdB9eDIvTtaV3WvOd3K17gwE8zrFWYXMqI
	 m+uAfgLJc8IdNxUtaoAyInHHjYNayo24qxyqT+OzgHxbSTXafh6rT7h5GpsbvacBtXexF
	 c7htn/Yo64S4GdYgHGvkG8OYE0psUl8KciGKVeJz2FRfuwPU1MnTe1cpBs3VpSFZ/KeF+
	 L71oyo6bNpHjxua8vbkA/s2Fd29o1W2KD4jznCSAa74tVG3vtijk3NpyomHYi425mnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089597;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=89HFELrMYN5MjkIcgsQJsgob3jwkXL1PrAWdlSCMKfg=;
	b=b5cd/YIoreYFFTzUiO81YY8jnJFSnnNCbU3CaiBHSEtKLsSyJLXTGkPK7RAYVmVoOFT5
	 PQj47z8YdGZOyR5n4ddSxSXU5c3AiC8ih1o38BIVcLR1jk62HvKFlCDzhZ4goIOyaXXQp
	 xU7526uvwsyiZdg7PLJPGEj2m1mpd6TcLujCszDC8twS2CEvPOvSj77/Y1JDhgo18bpeS
	 4654GmEl9BL67fbuLxZlVqlpqXoV1DZo0Q8KjyCQG5XJutnPAm6MZztOyOrahTYR3ySRg
	 5rbxwFDtNaIK8lAd0uf34HeyfYN1sAwohyH+129b0vNyrHEOhqyAvthEEO5yrRZXHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkXEZOLG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9155F606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 05:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkXEZOLG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F661F000D9;
	Thu, 24 Dec 2026 05:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089597;
	bh=89HFELrMYN5MjkIcgsQJsgob3jwkXL1PrAWdlSCMKfg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kkXEZOLG7jLBE/Phk5VQyyGiZZtPvujc2KtupNeCi81pGKwyUvHdZcH3Azo6AZKA9
	 s5MQOdy/aHO8pvGofstSMYCqbJ46WpYeJ9wvasxRoe5/YGI7D0Av8PZuE6hiPNvAeP
	 t7BxeUREE9EV9coMPaUOIvgr5T3baEH5VCqzyh03FDZjpDoBvQrgq/v7rhECLmANPd
	 MIQQWvUWmTU1ZLPytFQd3b+4ESMj5n9oI4LutR7gclyMlD4sXFg99BPl7q3usV2FLw
	 5dCFrqQr8gN2GNNlDldYllppEI1ed03/64W+fIQ28XA6SYQvA7TtCHHtDxYMOLolyO
	 mcU05f3f77r5A==
Subject: Re: [PATCH net] tcp: enable the TCP_TX_DELAY static key before
 locking the socket
From: netdev-bot+sashiko@kernel.org
To: wahidzk0091@gmail.com
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org,
 syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
Date: Thu, 24 Dec 2026 05:19:56 +0000
Message-ID: <179808959629.179043.2801553897560261465@kernel.org>
In-Reply-To: <20261221171904.1152046-1-wahidzk0091@gmail.com>
References: <20261221171904.1152046-1-wahidzk0091@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch fixes only the TCP_TX_DELAY instance of the sk_lock
  -> cpu_hotplug_lock edge, but its commit log closes the whole syzbot…

--

tcp: enable the TCP_TX_DELAY static key before locking the socket

This patch moves the static_branch_enable() of tcp_tx_delay_enabled out of
the socket-locked section of do_tcp_setsockopt(). TCP_TX_DELAY therefore
no longer records an sk_lock -> cpu_hotplug_lock dependency. The
per-socket srtt/rto/pacing adjustment stays under the lock in a new
tcp_set_tx_delay() helper, and the patch closes a syzbot lockdep cycle
involving nbd sockets and cgroup_attach_lock().

> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index f4a0afa862ba9..56ed3dfe9c386 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -3617,19 +3617,30 @@ static int tcp_repair_options_est(struct sock *sk, sockptr_t optbuf,
>  
>  DEFINE_STATIC_KEY_FALSE(tcp_tx_delay_enabled);
>  
> -static void tcp_enable_tx_delay(struct sock *sk, int val)
> +/* static_branch_enable() takes cpus_read_lock(), so this must not be
> + * called with the socket lock held. Otherwise sk_lock -> cpu_hotplug_lock
> + * gets recorded, and for sockets that sit in a block device's I/O path
> + * (nbd, iSCSI, NVMe/TCP, ...) this closes a lock cycle through
> + * cgroup_attach_lock().
> + */
> +static void tcp_enable_tx_delay_key(void)

[Severity: Medium]
This comment describes the cycle for nbd, iSCSI and NVMe/TCP sockets in
general, and the Closes: tag closes the whole syzbot report. Do other
setsockopt paths still record sk_lock -> cpu_hotplug_lock?

TCP_MD5SIG and TCP_MD5SIG_EXT go through md5_parse inside the
sockopt_lock_sock() section of do_tcp_setsockopt() and reach:

net/ipv4/tcp_ipv4.c:tcp_md5_do_add() {
    ...
		if (!static_branch_inc(&tcp_md5_needed.key)) {
    ...
}

TCP_AO_ADD_KEY and TCP_AO_INFO do the same through ao_parse:

net/ipv4/tcp_ao.c:tcp_ao_add_cmd() {
    ...
	if (first) {
		if (!static_branch_inc(&tcp_ao_needed.key)) {
    ...
}

net/ipv4/tcp_ao.c:tcp_ao_info_cmd() {
    ...
	if (first) {
		if (!static_branch_inc(&tcp_ao_needed.key)) {
    ...
}

static_branch_inc() calls static_key_slow_inc(), which always takes
cpus_read_lock().

After NBD_SET_SOCK, nbd_reclassify_socket() moves the socket to
sk_lock-AF_INET6-NBD, and userspace still holds the fd. Setting an MD5 or
AO key on that fd would record sk_lock-AF_INET6-NBD -> cpu_hotplug_lock
again:

do_tcp_setsockopt()
  sockopt_lock_sock()
  md5_parse -> tcp_md5_do_add()
    static_branch_inc() -> static_key_slow_inc()
      cpus_read_lock()

Would that close the same cycle through cgroup_attach_lock()? Only the #8
frame would change, from tcp_enable_tx_delay to tcp_md5_do_add or
tcp_ao_add_cmd.

TCP_TX_DELAY took cpus_read_lock() only on the first global enable. These
paths take it on the first key of every socket.

The notes below the --- line mention TCP_MD5SIG and TCP-AO, but those
notes are dropped when the patch is applied. Should the commit log
mention the remaining sites? Alternatively, should the MD5/AO key
increments also move out of the locked section?

>  {
> -	struct tcp_sock *tp = tcp_sk(sk);
> -	s32 delta = (val - tp->tcp_tx_delay) << 3;
> +	static int __tcp_tx_delay_enabled;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221171904.1152046-1-wahidzk0091%40gmail.com
