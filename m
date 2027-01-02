Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884641;
	b=JUHlIKKKlnzNUvMWudMuOHEQFYJWvBLAvqq3ow7P15UKpcDT7AToms9ixwcmv+k7Xwk2
	 0AuIIrBYwTnwtF+3NU42P8ZMQd6PEu04tqXXlwIY3gtwnSLTJmcVejLh9D+xfs5wz74y7
	 Kvov+0ir1EG2WyLo7eJLtP607teEUvdNnknLfEvibRLfRZDjS302vorVFsgI+I39EXYXr
	 j4KEntnUND2fAfyVNzf2CbO3earJvx80ikMq7kqy/68hyZ/Vg8ixHbQm320NEMpNZCB0g
	 zC8EOT69bkQGI5dIydw6hEF4YNjPqaqXq58P6CA3UZqjlHP7Y5TVN/nm6rmwBKgWLLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iwpp/aU8eV4qctTrUr8y2re+zkz5X17pMLqUO50ZgWA=;
	b=Cd5ptoFhDeTjXqAKNPl+7UzcBHX8FnGXi0nl4y3eIOm1vJQYygeWVEpt38W4H9LNOuUN
	 GGhGUDrkzbRRHCdwbAbspkZn6i+0gvqDHHgcrOJCvcs4e3zkArPPk7Tl9jHm2BgvVT0+o
	 9mp5Dr7ZsuHeh8hhufBm8lXoxF/r95wdzwM/rKr/rdYV5vdNG82r+HT4uO68E+lPWmdQo
	 /WYCHaeyw0olhrfY1S29b0qEiLhwHUNmSdw49cRW/E+j3IGnMmRYEM1iGUd3a9R3GfXll
	 vtBSZrm7Xfsj1V5M0Vtig0GK2kZzojrKsT/BX6vdsArWyxtvDblKBij9wjLsqUHqf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=ZIPEcZDl;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E75A606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 10:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E75A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=ZIPEcZDl
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 02845240101
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 11:10:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798884639;
	bh=iwpp/aU8eV4qctTrUr8y2re+zkz5X17pMLqUO50ZgWA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=ZIPEcZDlwj5PeLVAFWq+BNHiPUNw/p77EGpH7RdctGSIminZgX6Mpvb+e1UNvewj3
	 tqWq+P3b9zwnB82LDAQ8JT4KpN354ApXgDNAHyH7H4/EgCvJrQR1qjUn266dwYsNXQ
	 htZRkAcR9F5TFTy1qP2+m7AD3dbJYtxSd45KJ0X5QEvReSPv29oKY966yzTxwe1MnI
	 dyzLf8xbi10acEN/kUcfetqyLCaAN3DuOcB0dy0Yr8IrlBkQRcmulvZ3BQL+X9O5/e
	 tPH6oiCqHTDgkMqyQlPDEPHUU1dCROPSxquX5+kIJaUZRi1/oDxTsRV967K2z13oDs
	 a+BRffTpTABNg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1bzG0Ndyz9rxB;
	Sat,  2 Jan 2027 11:10:34 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Xin Yi Hsu <xy@heapracer.io>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net/sched: taprio: start newly created qdisc deactivated
Date: Sat, 02 Jan 2027 10:10:35 +0000
Message-ID: <20270102101020.3118865-1-nick.hainke@posteo.de>
In-Reply-To: <20261229153343.6ebf6f51@kernel.org>
References: <20261219191618.163132-1-xy@heapracer.io> <20261229153343.6ebf6f51@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 15:33:43 -0800 Jakub Kicinski wrote:
> The fix looks odd, the code seems like it wants to stop and start
> the timer when necessary. Looks like change unintentionally starts
> it which is what we should be addressing rather than adding
> unidiomatic workarounds.

The restart side is missing as well. taprio_reset() cancels
advance_timer since 44d4775ca518 ("net/sched: sch_taprio: reset child
qdiscs before freeing them") and only taprio_change() arms it. After
a link flap a software schedule stays on the entry it had, and once
the gate_close_time of that entry has passed, every class whose gate
closes in the cycle is held until the schedule is installed again.
On net-next 5bfc6aa65567, in a VM:

  ip netns add tp
  ip link add v0 numtxqueues 2 type veth peer name v1 netns tp
  ip addr add 192.0.2.1/24 dev v0
  ip -n tp addr add 192.0.2.2/24 dev v1
  ip link set v0 up
  ip -n tp link set v1 up
  tc qdisc replace dev v0 root taprio num_tc 2 \
    map 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 queues 1@0 1@1 base-time 0 \
    sched-entry S 01 20000000 sched-entry S 02 20000000 clockid CLOCK_TAI
  sleep 1
  ping -q -c 5 -i 0.2 -W 1 192.0.2.2    # 0% packet loss
  ip link set v0 down; ip link set v0 up
  sleep 1
  ping -q -c 5 -i 0.2 -W 1 192.0.2.2    # 100% packet loss

A carrier loss does the same, and so does a change to fewer TX queues
(netdevsim, ethtool -L), where the qdisc of an active device is reset
and no event follows.

I tried two fixes, both pass these three cases:

- cancel in taprio_reset() only for a deactivated qdisc and start the
  timer again from the netdev notifier that taprio already has,
- drop the hrtimer_cancel() from taprio_reset(); the timer then runs
  without a link.

Neither keeps taprio_change() from arming the timer on an inactive
device, so Xin Yi's case stays. Which way would you take the timer?
I can send an RFC for the restart and fit it to what Xin Yi does.

Found with AI help (Claude).

Nick
