Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029179;
	b=UKXY6JEU52THNhrHGaY/fZA5s1HAsXYziPRYB1WcpPbDh49niB6W8s7VPD8NxfrGXk6d
	 b8/ENCeJ1xLlkekm9sQzE/eM1e6xQsxl1lWgMDfgGHJ/PfF+mf9fR284C8h/xOFPHLaBP
	 tkE2Pgr/hOP9dYzgQCfcPaVHirPWMZ5KzbM4rM52PqnLUg3MFWsVcRyunAMSjbhDk6+8U
	 ntyCMYQyUBT9lF5uqrBw0ai4w2jr6kboF6hBOiBRKu/wXJ7eacIEfzlonAA2PBzmYGISV
	 Amdkr/xS/86DwugMQU4SVzS88/FBWL2Sh1JjQW/BhFgz/SPszMjoriG47KaVVjH8BCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uLpJH5CWllgnvtsxOAPoBD5yMs3IehkvLUI24DTgTh4=;
	b=GMeUOH4Xx/C27L2gjbZWA7cv5RFVQY7ZhfH0P189rdozzJj3NiwmHAwoZvVbdEG1SV6T
	 haQEYpaxp78NM5Cv5nQOrTYGLmfClCKv3HuaQv/AieNGV33xGxWwzpmi7uFXpakbMaTmO
	 tpD3Gn8s7gWaQ9aY2pV+JiQ4EnDaLWo/fPr1u92ybgIqX+4iIZuW4Kdz2AyxS9SvcyjxZ
	 VSJ9gSzBFhEeEdH8ChdKmI++N4fBKZUkTB+g3HMY0yRhQKVoqjzFzgCssupcCUsH1JUmb
	 0KU1w2UHC4Qh4Udv/xOPr4ZZp3/sPDgRVKWrDGxchOp5K9D6eFRxlISiLvGdw1/C0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JbDPzBxP;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC08B606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC08B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JbDPzBxP
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso521546f8f.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797029177; x=1797633977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uLpJH5CWllgnvtsxOAPoBD5yMs3IehkvLUI24DTgTh4=;
        b=JbDPzBxPcx3cEr+8FoVf5GwWonjdc6/ZM6GX5RJGQtsqMvLuUZaarjxNGqfobHEG/8
         ANphcFsNL9kGSbgG5pddJ7yaS7E0Fd/jA1PgTzVRYIb/oEn0LXGn4bayTrhuTl8H2DP8
         9QheH1t26rO/7flDZWjJS7j8OnVJ8mVZN9Z+6CLqlHfCPNbx1ZoulURw/5jCWD3RrQKH
         2D7+tnL5EGegMud1pdJCUGP6OTdEqG6Q2KSl71lixmtxq1v3sotcpEre02lpWishWV3N
         y5IB6YTYtaVpf7ThR0ZYExA2k3yM9eL6ABwUNaurb0gT2yuvTzyPMLftXQizmQSl9Jk5
         9R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029177; x=1797633977;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uLpJH5CWllgnvtsxOAPoBD5yMs3IehkvLUI24DTgTh4=;
        b=NxKzjCSOpYDhOq63dJQtfOCB/ntPKm/QETI6HMXsZXbVEg8xfkvpyess2uaFW8QH8Z
         MWO2GYo5gOWkgxzaImaKUIPWheYgNyDYV1OJjnbOX3GoXmqNquQWWok6eUNC/fM/+Zww
         iBR0Og1ev82m8FjV+gIw/a/VXiWWP/3osiOAuTivJzBEusb/flx6dYEsOaDn1S5t4oGu
         wRd9qt9vEWbyGDxkivPxkJppK1XkTIeeEh7VZSdHJA8O9lPy5pEuWMLMCX+9IfhT3fRQ
         TuvI4tZv8qLxHqRVxtrs5dnor2b7f+XCG9iBSYcuPnY7u3TmsoKLmlAWW0ho8rs3Zd+G
         ptNw==
X-Gm-Message-State: AB4q+uFC3i6e33hXmu2Ox3BTg2OweJJ2iZh+jBkYoEB3XHdS/Q2ryBF4
	D0VM9WSCH+K7Jx4CyHxqwCOWF+0VHtqcqYsp+JEcei+ToNhcp+p3z7EPk28AyMLIQLqZoZBrmMl
	3dQu6AwasdtnvQOnAiBs5tuy0bpRBNQW+9B0otzdoT2km4m3YbSI=
X-Gm-Gg: AZFdTZfvodk3X8jiZ8bUE5qe6LDfrCXyVP4P4m0DRA07isDlCC2qN5BpGyQ4l535ZrH
	AqoNn9D3hBAcQzubyEeBJ6puo+qt1rsGpB/ivEJUdHWK64y2Otq9Vq/G3Z5u6wJkWd1u3NY6QGz
	pzLXEF87gvQuSxIHp25M8tkZyXOJf+5pqSvJGQgawfaxLNSwUhI03kWeoDwoquB739SpdQyaqlH
	yhFKVf3veiNzXXs2eiCk9uF6SN0mLL8ELTE97aoi4D2NrH6zKxoB3YNZ0bKcYvp6blyqbHjFtrk
	jxMDA1jAgRSTI/N/spPVK7Az9A1mcpvyKFA+YNagNt/POW6osPFHCZGDSLUJ8AEJojcrtdQZdjS
	LuKrORLtoYkrZK4Lt22Rf1zSoI2gcjQDiE3TtIssVVnhA6pq0mo8VYYD3ECFfNL7GW+a/2qJzCv
	zeV6nsuS/7K1UaHN8N1O0OkWIRad1nKFqt8e/sJsCc+vJuyJzXYD++sbwTM9LFGiPeC1wlm+CA1
	ZhtVtAA6mgBgKxNRZ/LnJgndy1STy6Ec8GImTTutZQygIxqFW+SlHg6rS6lwPmnVfGQ0TAKAQtp
	az/D5Bz3OKo2m3VuIonZtKekB49U9QDRFE9PAOLG2gxSfIK8M1VjjKNKBIHX/X05HYxGtpAEcox
	wS1ijIpCxZnQt
X-Received: by 2002:a5d:4fd0:0:b0:4a6:c3f:9d22 with SMTP id ffacd0b85a97d-4e4e809eb5emr53379f8f.39.1797029176929;
        Fri, 11 Dec 2026 14:46:16 -0800 (PST)
Received: from ?IPV6:2001:67c:2fbc:1:ecf7:1875:98d8:f513? ([2001:67c:2fbc:1:ecf7:1875:98d8:f513])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7ceasm8286258f8f.58.2026.12.11.14.46.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 14:46:15 -0800 (PST)
Message-ID: <23500e18-1358-4cfa-8112-60d81061b587@openvpn.net>
Date: Fri, 11 Dec 2026 23:46:12 +0100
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
Subject: Re: [PATCH net 1/4] ovpn: drop TCP packets instead of deadlocking on
 nested socket locks
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, sd@queasysnail.net, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, edumazet@google.com,
 andrew+netdev@lunn.ch, ralf@mandelbit.com, stable@vger.kernel.org
References: <20261210141027.1691668-2-antonio@mandelbit.com>
 <179699937236.3148.4497164345661815183@kernel.org>
Content-Language: en-US
From: Antonio Quartulli <antonio@openvpn.net>
Autocrypt: addr=antonio@openvpn.net; keydata=
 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
 ifS0+hzvnPVD9wXa9kdjO+0H
Organization: OpenVPN Inc.
In-Reply-To: <179699937236.3148.4497164345661815183@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/12/2026 15:29, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The deadlock this patch is meant to fix can still happen when a
>    qdisc is attached to the ovpn device.

I tried to keep this fix small (and send a reworked larger fix to 
net-next), but unfortunately sashiko has found a couple of rough edges..

Therefore I'll have to respin the PR and send the full fix as originally 
engineered.

pw-bot: cr

Regards,

> - [Medium] ovpn_tcp_send_skb() (drivers/net/ovpn/tcp.c:369-374) uses
>    spin_trylock() to avoid a lock-recursion/ordering problem and drops…
> - [Medium] ovpn: TLS ULP bypasses ovpn_tcp_skb_from_transport() and
>    deadlocks
> - [Low] ovpn_tcp_skb_from_transport() (drivers/net/ovpn/tcp.c:354) adds a
>    lockless reader, READ_ONCE(skb->sk->sk_prot), on the socket that sent…
> 
> --
> 
> ovpn: drop TCP packets instead of deadlocking on nested socket locks
> 
> When the skb was generated by an ovpn TCP transport socket, this patch
> makes ovpn_tcp_send_skb() use spin_trylock() on the target transport
> socket's slock and drop the packet if the lock is busy. All other packets
> still use spin_lock_nested(). The goal is to avoid self-deadlock or AB-BA
> deadlock when an outer transport packet is routed back into an ovpn
> interface.
> 
> Closes: https://lore.kernel.org/openvpn-devel/auJj5Ld6uMjPb2eS@fliwatuet.svr02.mucip.net/
> 
>> diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
>> index 8fe8a8e750a40..c2931e370486b 100644
>> --- a/drivers/net/ovpn/tcp.c
>> +++ b/drivers/net/ovpn/tcp.c
>> @@ -343,6 +343,18 @@ static void ovpn_tcp_send_sock_skb(struct ovpn_peer *peer, struct sock *sk,
>>   	ovpn_tcp_send_sock(peer, sk);
>>   }
>>   
>> +/* true if skb was generated by an ovpn TCP transport socket */
>> +static bool ovpn_tcp_skb_from_transport(const struct sk_buff *skb)
>> +{
>> +	const struct proto *prot;
>> +
>> +	if (!skb->sk)
>> +		return false;
>> +
>> +	prot = READ_ONCE(skb->sk->sk_prot);
> 
> [Severity: Low]
> This adds a lockless read of sk_prot on a socket the caller does not lock.
> In the nested case that is another peer's transport socket. The stores
> that swap sk_prot are still plain stores:
> 
> drivers/net/ovpn/tcp.c:ovpn_tcp_socket_attach() {
>      ...
> 		ovpn_sock->sk->sk_prot = &ovpn_tcp_prot;
>      ...
> 		ovpn_sock->sk->sk_prot = &ovpn_tcp6_prot;
>      ...
> }
> 
> drivers/net/ovpn/tcp.c:ovpn_tcp_socket_detach() {
>      ...
> 	sk->sk_prot = peer->tcp.sk_cb.prot;
>      ...
> }
> 
> Suppose the inner peer is detached while its segments are still passing
> through ovpn_tcp_send_skb() of the outer device. That would be a data race
> between the marked read and the unmarked write.
> 
> Should these stores use WRITE_ONCE() to pair with the new READ_ONCE()?
> Sockmap and ULPs use WRITE_ONCE() when they change sk_prot at runtime.
> 
>> +	return prot == &ovpn_tcp_prot || prot == &ovpn_tcp6_prot;
>> +}
>> +
> 
> [Severity: Medium]
> Does this still recognise the transport socket once a ULP has been
> attached to it?
> 
> ovpn_tcp_build_protos() copies tcp_prot wholesale, so ovpn_tcp_prot
> keeps tcp_setsockopt(). Nothing rejects TCP_ULP on an attached
> transport socket. The process that passed the fd to OVPN_CMD_PEER_NEW
> still owns it and can call setsockopt(fd, SOL_TCP, TCP_ULP, "tls")
> afterwards. That needs no capability when tls is built in or already
> loaded.
> 
> icsk_ulp_ops is NULL and the socket is established, so tls_init()
> succeeds. update_sk_prot() then overwrites sk->sk_prot with
> &tls_prots[ip_ver][TLS_BASE][TLS_BASE]. sendmsg_locked is left alone,
> so the ovpn transmit path keeps working.
> 
>>From that point on, an outer segment of this transport that is routed
> back into ovpn still carries skb->sk == sk. However, sk_prot is now
> neither &ovpn_tcp_prot nor &ovpn_tcp6_prot.
> ovpn_tcp_skb_from_transport() returns false, and ovpn_tcp_send_skb()
> takes the spin_lock_nested() branch on the slock this CPU already
> holds. That is the same self-deadlock this patch is meant to fix.
> 
> Should ovpn refuse TCP_ULP, and other runtime sk_prot overrides, on
> attached transport sockets? Or should the transport be identified in a
> way that survives an sk_prot swap, for example through the ovpn_socket
> reachable from sk_user_data instead of the proto pointer?
> 
> [ ... ]
> 
>> @@ -350,7 +362,19 @@ void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct sock *sk,
>>   
>>   	*(__be16 *)__skb_push(skb, sizeof(u16)) = htons(len);
>>   
>> -	spin_lock_nested(&sk->sk_lock.slock, OVPN_TCP_DEPTH_NESTING);
>> +	/* the outer packet of a transport socket may be routed back into
>> +	 * ovpn while that socket's lock is held: never spin in this case,
>> +	 * as it may be this same lock or one in a lock cycle
>> +	 */
>> +	if (ovpn_tcp_skb_from_transport(skb)) {
>> +		if (!spin_trylock(&sk->sk_lock.slock)) {
>> +			ovpn_dev_dstats_tx_dropped(peer->ovpn->dev);
>> +			kfree_skb(skb);
>> +			return;
>> +		}
> 
> [Severity: Medium]
> Are packets also dropped here under ordinary lock contention?
> 
> spin_trylock() fails when the current context already holds the lock. It
> also fails when another CPU holds it briefly for an unrelated reason. Some
> examples:
> 
>    bh_lock_sock() in tcp_v4_rcv() for each incoming segment or ACK on the
>    outer socket
>    lock_sock()/release_sock() in ovpn_tcp_tx_work() and ovpn_tcp_sendmsg()
>    TCP timers
>    the TSQ tasklet
> 
> In a legitimate nested ovpn-over-ovpn TCP setup, any inner transport
> packet that arrives during one of these windows is dropped, even though
> spinning would have been safe. Before this patch, these packets went
> through spin_lock_nested() with OVPN_TCP_DEPTH_NESTING. On PREEMPT_RT the
> lock holder can be preempted, so the window gets longer.
> 
> The networking driver guidelines say that trylock with a fallback that
> skips the work entirely is almost always a sign of a locking design
> problem. The commit message also acknowledges the loss: "Legitimate nested
> TCP tunnels may lose packets, and throughput, when the outer socket lock
> is busy".
> 
> Could the skb be deferred instead of dropped? For example, it could go on
> a separately locked or lockless per-peer list that tcp_tx_work flushes.
> tcp_tx_work already runs under lock_sock():
> 
> drivers/net/ovpn/tcp.c:ovpn_tcp_tx_work() {
>      ...
> 	lock_sock(sock->sk);
> 	if (sock->peer)
> 		ovpn_tcp_send_sock(sock->peer, sock->sk);
> 	release_sock(sock->sk);
> }
> 
>> +	} else {
>> +		spin_lock_nested(&sk->sk_lock.slock, OVPN_TCP_DEPTH_NESTING);
>> +	}
> 
> [Severity: High]
> Can this still deadlock when a qdisc is attached to the ovpn device?
> 
> ovpn_tcp_skb_from_transport() looks at the skb being sent. The real hazard
> is whether the current CPU already holds sk->sk_lock.slock. With a qdisc
> between the transport and ovpn, those two things can differ.
> 
> Suppose CPU B holds sk1->sk_lock.slock. It could have taken it in any of
> these ways:
> 
>    tcp_v4_rcv()->bh_lock_sock_nested() while sending an ACK
>    a TCP timer
>    release_sock()->ovpn_tcp_release()
>    ovpn_tcp_send_skb()->ovpn_tcp_send_sock_skb()->skb_send_sock_locked()
> 
> An outer segment of sk1 is routed into ovpn0, which is the loop the commit
> message describes. ovpn0 has a root qdisc such as fq_codel or cake. The
> IFF_NO_QUEUE flag set in ovpn_setup() only selects the default qdisc; it
> does not prevent attaching one.
> 
> In __dev_xmit_skb(), the CPU that queued the first skb on q->defer_list
> processes the whole list:
> 
> net/core/dev.c:__dev_xmit_skb() {
>      ...
> 	/* If defer_list was not empty, we know the cpu which queued
> 	 * the first skb will process the whole list for us.
> 	 */
> 	if (first_n)
> 		return NET_XMIT_SUCCESS;
>      ...
> }
> 
> So CPU B can end up transmitting an application packet P that another CPU
> submitted, where P->sk is an ordinary TCP or UDP socket:
> 
> __dev_xmit_skb()
>    qdisc_run()
>      __qdisc_run()
>        sch_direct_xmit()
>          ovpn_net_xmit(P)
>            ovpn_send()
>              ovpn_encrypt_post()
>                ovpn_tcp_send_skb(peer, sk1, P)
>                  spin_lock_nested(&sk1->sk_lock.slock, ...)
> 
> In P2P mode the single peer's transport is sk1.
> ovpn_tcp_skb_from_transport(P) returns false, so this takes the else
> branch. Wouldn't CPU B then spin with BH disabled on a lock it already
> holds? Two transports routed through each other's qdisc'd ovpn devices
> would form the same AB-BA cycle.
> 
> P never carried the transport socket. The caveat in the commit message
> about packets that "no longer carry the originating transport socket"
> does not seem to cover this case.
> 
> Also, skb_share_check() in ovpn_net_xmit() clones a shared skb. The clone
> has sk == NULL, which hides the transport socket from this check as well.
> 
> Would it be more robust to never spin on the transport slock from a nested
> transmit context? Two options would be to always defer to tcp_tx_work, or
> to detect re-entry from the calling context rather than from the packet.
> 
>>   	if (sock_owned_by_user(sk)) {
>>   		if (skb_queue_len(&peer->tcp.out_queue) >=
>>   		    READ_ONCE(net_hotdata.max_backlog)) {
> 

-- 
Antonio Quartulli
OpenVPN Inc.

