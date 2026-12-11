Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955609;
	b=IPKQgOKmL9Vr16tsD/ynhi+0vg6kXI+HkO+oH1002ss0YdCMlLxz8XtzW8m3hU066I+v
	 zpVN/eM4FT5vDMVvU6u+RDkLSDdxgoqcHpEw7GdgY+mG7URYV+T1pAZ409w7IyurFh/gH
	 qc3giMRsVwxYONRESS6UZCyH7C08tRJgipvvWTifCyTNs/pPafXv6w8HbjlElUkuk+9At
	 SZGnQwewXOgGYbNvJVOfKuF+6J1faJexhC+KH5sPq48bN5E/dEFGlVHTQ/FkP1ecwiGVh
	 p6jwaZyqPn0NBMjtIpjXL0nUZqt+uC49U9EvLlLKHSfbrb/T9b+IYYk0g9G19bWdRUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955609;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yTO4VFaGInxICNrGRdpp+PtlQrOULbxxPhL9FpC7SPc=;
	b=wL78FYctpR6Gz0LRxRiWMC2XnE+HttoCFqPHaBfuP4i7lQK/jTP4bsFdK97Vf67k1rVD
	 X96KsFcVv2zhwJaxe0HObSAYdJpvxGV7e2q3xSeVYk1FKKKSKh+2v0EehAj66H8xyzb3s
	 jgCTRaM44O3BadGFAgs7wbZkYOZ0bzJA/Wx5NJooJggeu3dfSnzhCMli597bWe3AMRi9I
	 McXmbCiGB/b2r/R1JZddYQuY4+PjGe+JcY+KOMaFCwsa33uU4MTrEdF3cXGUWhzb2JWJC
	 le6dqa2xZ756YZHY3pDOyws/Nx+zZMTAGS9dyn4/LHMKy9yZEMk6XKCelEsifMr/lAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CYCpIojN;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE0C606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE0C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CYCpIojN
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=V/dZKwyp0e/R84HL10/rHx/7Vz3iWlBvuNWcxHAcC0o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796955606; v=1; x=1797560406;
 b=CYCpIojNmjvGG5ETUNOhmg4abbJiUUFKFiCUrvaT/t95jRw1+vEJVGReylfbyEnzJZ5Vkl+k
 1gfAcUiWUal+Z858d/3w2FuP9o3t9CEGRmglSkLI+rHBSFVAwjlpcu+hYjb4K0HR4pI3zKEA8ls
 z7L82J5pCz/AXyUnGGts8wfU=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9651d6a0e633c985;
	Fri, 11 Dec 2026 02:20:05 +0000
X-Mizu-Trace-ID: 9651d6a0e633c985
X-Migadu-Flow: FLOW_OUT
Message-ID: <5b7be7a0-2975-40dd-9610-40680778e94c@linux.dev>
Date: Fri, 11 Dec 2026 11:19:53 +0900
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
Subject: Re: [PATCH net] udp: avoid creating duplicate reuseport groups
To: Altan Hacigumus <ahacigu.linux@gmail.com>
Cc: Simon Horman <horms@kernel.org>, Fred Chen <fred.cc@alibaba-inc.com>,
 Cambda Zhu <cambda@linux.alibaba.com>, Philo Lu <lulie@linux.alibaba.com>,
 Yubing Qiu <yubing.qiuyubing@alibaba-inc.com>, netdev@vger.kernel.org,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
References: <20261207220307.67956-1-ahacigu.linux@gmail.com>
 <2f95fbad-7e3e-4cf8-bd78-ceb875fd6991@linux.dev>
 <CALjTKD==c-GhweNqvHvGvOYt3d_OOMNozLp8er6G8GKTEK5ZJQ@mail.gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <CALjTKD==c-GhweNqvHvGvOYt3d_OOMNozLp8er6G8GKTEK5ZJQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/12/11 at 9:49 Altan Hacigumus wrote:
> On Tue, Dec 8, 2026 at 12:46 AM Xuanqiang Luo <xuanqiang.luo@linux.dev> wrote:
>>
>> On 2026/12/8 at 7:03 Altan Hacigumus wrote:
>>> When a UDP socket bound to a specific address connects,
>>> udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
>>> reuseport group. The socket remains in the port hash chain, though.
>>>
>>> When another socket binds to the same address and port,
>>> udp_reuseport_add_sock() may find the detached socket first and create
>>> a new group instead of joining the existing one. Depending on the hash
>>> chain order, this can leave the new socket as the only receiver, while
>>> the existing group receives no traffic.
>>>
>>> Prefer a matching socket that already belongs to a reuseport group. If
>>> there is none, fall back to the first matching socket, as before. IPv6
>>> sockets share this code and are fixed as well.
>>>
>>> The lookup during bind() may now continue past connected sockets to
>>> find an existing group. The receive path is unchanged.
>>>
>>> Found in a KVM test bed without error injection. After four SO_REUSEPORT
>>> sockets joined a group, a fifth socket was bound and connected, then a
>>> sixth socket was bound. The sixth one received all 4000 datagrams, while
>>> the original four received none. With the fix, traffic across the
>>> original four sockets and the last (sixth) are balanced.
>>>
>>> Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")
>>> Signed-off-by: Altan Hacigumus <ahacigu.linux@gmail.com>
>>> ---
>>>    net/ipv4/udp.c | 17 ++++++++++++++---
>>>    1 file changed, 14 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
>>> index d784faf939c3..e93a71a87799 100644
>>> --- a/net/ipv4/udp.c
>>> +++ b/net/ipv4/udp.c
>>> @@ -216,9 +216,9 @@ static int udp_lib_lport_inuse2(struct net *net, __u16 num,
>>>
>>>    static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslot *hslot)
>>>    {
>>> +     struct sock *sk2, *match = NULL;
>>>        struct net *net = sock_net(sk);
>>>        kuid_t uid = sk_uid(sk);
>>> -     struct sock *sk2;
>>>
>>>        sk_for_each(sk2, &hslot->head) {
>>>                if (net_eq(sock_net(sk2), net) &&
>>> @@ -229,11 +229,22 @@ static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslot *hslot)
>>>                    (sk2->sk_bound_dev_if == sk->sk_bound_dev_if) &&
>>>                    sk2->sk_reuseport && uid_eq(uid, sk_uid(sk2)) &&
>>>                    inet_rcv_saddr_equal(sk, sk2, false)) {
>>> -                     return reuseport_add_sock(sk, sk2,
>>> -                                               inet_rcv_saddr_any(sk));
>>> +                     /* Connected sockets have left their reuseport group.
>>> +                      * Prefer an existing group over creating a second one.
>>> +                      */
>>> +                     if (rcu_access_pointer(sk2->sk_reuseport_cb)) {
>>> +                             match = sk2;
>>> +                             break;
>>> +                     }
>>> +
>>> +                     if (!match)
>>> +                             match = sk2;
>>
>> I wonder what happens if the only matching socket on hslot->head is a
>> connected one that udp_lib_hash4() already detached (udp_hashed4(sk2)
>> is true and sk2->sk_reuseport_cb is NULL).
>>
>> With this fallback, reuseport_add_sock() calls reuseport_alloc(match, ...)
>> and puts that connected socket back into a new reuseport group (with
>> has_conns == 0).
>>
>> Maybe I'm missing something, but shouldn't we skip udp_hashed4(sk2)
>> here instead? Unconnected sockets that enabled SO_REUSEPORT after
>> bind() would still hit the fallback.
>>
> 
> udp_hashed4() instead of the sk_reuseport_cb check would break the
> socket that connected and then disconnected. It has no group and is not
> in the 4-tuple hash, so a new socket starts a second group around it and
> the existing group starves.

Right, I meant keeping the sk_reuseport_cb check and only gating the
fallback on !udp_hashed4(sk2):

     if (rcu_access_pointer(sk2->sk_reuseport_cb)) {
         match = sk2;
         break;
     }

     if (!match && !udp_hashed4(sk2))
         match = sk2;

That still prefers an existing group over a disconnected socket, while
keeping the fallback for unconnected sockets without sk_reuseport_cb.

> A lone connected socket (edge case) still gets a group - same as before
> this patch, and every unconnected socket gets traffic, also after it
> disconnects.

Putting a connected socket back into a new reuseport group (with
has_conns == 0) has a couple of issues:

- With SO_ATTACH_REUSEPORT_{C,E}BPF, run_bpf_filter() does not skip
   TCP_ESTABLISHED sockets, and udp[46]_lib_lookup2() skips rescoring
   when !reuseport_has_conns(sk), so datagrams from unrelated peers can
   be delivered to the connected socket.

- Even without BPF, receiving a packet on that connected socket updates
   sk_incoming_cpu via sk_incoming_cpu_update() (from -1 to >= 0) without
   updating reuse->incoming_cpu. When the socket closes,
   reuseport_put_incoming_cpu() underflows reuse->incoming_cpu to 65535,
   forcing the group onto the linear scan path permanently.

Also, a disconnected socket is not re-attached to an existing group in
the multi-socket case anyway. Skipping udp_hashed4(sk2) in the fallback
keeps connected sockets detached, matching udp_lib_hash4().
