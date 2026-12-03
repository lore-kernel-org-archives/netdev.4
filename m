Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321985;
	b=CxPrb9/smtzrn1Lgg8yGIKlUZJuiAlx3ts9lIKS3FtduUrPmEoy6bXUbQkqKiPsvCBAz
	 4YO2IPfR5w/0CdyHg90fEQH/DYMXYLqYLX1GXT3EAfI4PLTfn4+hLMXpFKZwOEvpYBqO7
	 MR8Zdh+cShhiw9nrWUhcJoZqq36rSai5ogflgDVO/Cqnz3Rtmbqr9jYomqEUxxbPh0Jx9
	 zNaadH21E92csGyX/GMNudWLEP85ZJGFoY5CcQtPHWGIw6OhgSdkvqHs6AnIoNsb3FsDo
	 XU0PxjYFfvYF4krjyWFlkPTk8J3EwV9EH+0yUFRQMaLjQ+fjJdOL02RcjFD7ZDmtFBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321985;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=YREpLCG2P2rVfnBKHw2AuqpjgNbaIVXxmJdTDCzOD0Y=;
	b=C/D9sB24bwbiDK9AAxioLpWfim3kdln6ojBwFDg6pDYX+0DhxXMgrQmlPcwtUlDBarqp
	 NcbFoFwAhxG3AteQ2E8qQ4/6g0iRao3hZlVozxxiLhvCFtCf+rKbxofcCEEfBEBkcL548
	 bAUl8LSoFRp5qgkLU1S0fAWRQboLJV5n7jgIqShGpKh9UngETz85J9nBWyCV3s28GfPX1
	 yMX5AntY2belYf5IJDAlGVpnnUs48oQo0/xxhHGufsMa6Pnt3rZGPMDoffYuia65dQZbp
	 v8jsoXxC4VIrE55S/7weVDvUKb4X8Us5qeJNhL/vhfzUJltUjtXOFaEQi8/D57d8IDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngVhaua8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3A4606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 18:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngVhaua8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70091F00893;
	Thu,  3 Dec 2026 18:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321984;
	bh=YREpLCG2P2rVfnBKHw2AuqpjgNbaIVXxmJdTDCzOD0Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ngVhaua83pm072N9inM0EG4o2Y2sCghr1kuef+Xf5wX4yED8HKkXgoCDA9qfe8OC3
	 XhE4ASMr/hvW6KGJU7gqIZ6Fuhy86XsZCNG8x/k4jCGB8urVmLuGr8RqJvVEgAoxUX
	 JJeb6YzNZHQGHco5cta6dFV6TMFWo++sBr7GAQvKpm5hQvLRW3bX8Ufwjt9S45cXYW
	 p/pQO6mDJKXP/OjaBeIvEGWyFPBdp+W2ISwGKW0wvciWMg24B+t1B07GiXlSjo8I8T
	 /kgUefeqxw7q5IpZG4c6hSBJZfkgH3gSJ2cXErjr/JZfjwNSv+20Eqxzis8f2ROjQ9
	 nTuv2SrB5zfog==
Message-ID: <ccc5ef8c-dae0-4f64-8767-5f720f00d1b6@kernel.org>
Date: Thu, 3 Dec 2026 19:19:39 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH v6 net-next 00/15] selftests: net: adjust xskxceiver to
 drv-net
Content-Language: fr
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 netdev@vger.kernel.org, magnus.karlsson@intel.com, stfomichev@gmail.com,
 kuba@kernel.org, pabeni@redhat.com, tushar.vyavahare@intel.com,
 kerneljasonxing@gmail.com, willemb@google.com
References: <20261127150527.1122049-1-maciej.fijalkowski@intel.com>
 <87v75a1q9k.fsf@all.your.base.are.belong.to.us> <axFtSWtrDbAY4ras@boxer>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <axFtSWtrDbAY4ras@boxer>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Maciej,

On 03/12/2026 14:23, Maciej Fijalkowski wrote:
> On Thu, Dec 03, 2026 at 01:51:19PM +0100, Björn Töpel wrote:
>> Maciej Fijalkowski <maciej.fijalkowski@intel.com> writes:
>>
>>> [0] moved the AF_XDP test suite from selftests/bpf to selftests/net.
>>> This series hooks it up to drv-net, so that it runs over veth in SW CI
>>> and on a NIC in HW CI; so far our HW runs have been manual. We keep the
>>> existing xskxceiver cases rather than start from scratch.
>>>
>>> xskxceiver ran the RX and TX sides of a case as two threads of one
>>> process. drv-net needs a process per side, so each endpoint becomes a
>>> process of its own, and the two talk over xsk_peer, a small TCP control
>>> channel: READY separates the steps, PROGRESS paces TX by what RX has
>>> consumed, ABORT stops the peer after a failure, and SKIP makes the peer
>>> skip a case that its endpoint skips.
>>>
>>> drivers/net/xsk.py runs each case between a local and a remote
>>> endpoint. The remote one is always an SKB-mode xskxceiver, so the remote
>>> needs no zero-copy support, and both ends share the packet generation
>>> and validation of the cases.
>>> - Without NETIF, they run over a veth pair, the remote end in a
>>>   namespace, with the local endpoint receiving in SKB and DRV mode
>>>   (skb_<case> and drv_<case> variants).
>>> - With NETIF, the local endpoint runs in zero-copy mode once per role
>>>   that xskxceiver -l lists for the case (rx_<case> and tx_<case>), e.g.
>>>   rx_SEND_RECEIVE tests ice_clean_rx_irq_zc() and tx_SEND_RECEIVE
>>>   ice_xmit_zc(). ntuple rules steer the test flow to the AF_XDP queue.
>>> Every case also runs with the local endpoint busy polling. The single
>>> interface (loopback) mode is removed.
>>>
>>> Over veth, the cases that cannot pass are expected failures without
>>> being run: XDP_ADJUST_TAIL_SHRINK_MULTI_BUFF and the XDP_ADJUST_TAIL_GROW
>>> cases, which hit veth and generic XDP limits, and
>>> HW_SW_{MIN,MAX}_RING_SIZE, as veth has no rings. We can keep them, drop
>>> them or run them on HW only. The UNALIGNED cases are expected failures
>>> without huge pages.
>>>
>>> Patch 1 fixes a stack overrun, 2-4 prepare the split, 5-8 make the
>>> endpoints separate processes and remove test_xsk.sh, 9-12 adapt the
>>> endpoints to two hosts and list the roles of each case, 13-14 prepare
>>> NetDrvEpEnv for veth, and 15 adds xsk.py.
>>>
>>> Known issues:
>>> - On ice, the RSS reset over netlink fails without [1], which NIPA
>>>   already carries.
>>> - BIDIRECTIONAL, STAT_RX_DROPPED and TX_QUEUE_CONSUMER do not run on
>>>   HW. I think BIDIRECTIONAL can go, as the rx_ and tx_ variants cover
>>>   both directions.
>>
>> This passed the NIPA run, right? It would be nice to get it run AF_XDP,
> 
> Yes and no ;) SW pass because it runs, HW runs were skipped.
> 
> HW runners are skipping this because of lacking bpftool. Matthieu, are you
> in power of installing it on hwksft build node, the way liburing is there
> for iou-zcrx? Only the build node needs it, to generate the xskxceiver
> skeleton. clang is already there, nk_forward.bpf.o builds.

Thank you, I didn't check why these tests were failing. Do you need a
specific version, or the one from Fedora 44 repo is OK? (bpftool from
F44 is now on the build server)

> None of this shows on the contest page, since new tests on HW are
> autoignored until they pass;

Indeed, it might be a bit confusing... Once the tests are stable, I will
look at improving this.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

