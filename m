Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503845;
	b=xdMFx9a6h83Sh2ntrOMJOX5Gg195uswaT1nxbi0tyzz1ddQETMtEe9CNdHStZCjoDGCj
	 EGixUJSN3O6zd/3cwsOpJsd34lzNIW2f0E0iavHbZZbprvn/oesO/m+iE1jfrW6bUWJ2N
	 bAuSx72sJ3nIDOkaWMfMXubVwjuouM1HH0NNX44GSJFvB+v93/7t+40PExVB+v1Woo0kc
	 js2bgolEqI1ji27/KDHGshRfBwefMZF6HRiUux3yH89sxCw+8oVVniuOrjmOBnAKxhRIa
	 6S9c/XAOydhn8aA9Ly3BYsGJgljKqS7VhKt8EyHMDlr2k0Chd+yHyNRqp93RmqPrZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MeWFLSXn4tCP5n8Lnb88z2S+1Scqaodxe1b0NkWjd8Q=;
	b=IZsU9JuT0aUsrZeEVOdHaXKqzoWx+nta19EBaMCgunqyO0AH+IYhDAAkrsPLh4WY1Oyu
	 M4v52PQtJBaqquvg5yB46ID1D+/vE2zqfru66WYgbGy3Guo+cRXHbCNsVhCi+jrmxuswi
	 sxnv1FVoBbsaUjx0r4Htl1YaWY32LeACUa+87usRL3N4vw9vSWns+wZxl3S0pL921cSOI
	 KnBsdn8vTVJGzUukLfE+nUT9Oqz/8E1J0iwbm1v/a8MVlaE9y+VaCmSEmNpO3KNcsqNkj
	 Hw9NIaqHyrCBo0A1drjGnFgOfjs+WJn0NFFg6HjQavt0vhTVVzsXl5cPSX8o2CwmNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=TeRHuE2F;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66757606A32C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66757606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=TeRHuE2F
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91e7fc8265aso5874316d6.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797503844; x=1798108644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MeWFLSXn4tCP5n8Lnb88z2S+1Scqaodxe1b0NkWjd8Q=;
        b=TeRHuE2FlwT8ibogCYUtLTb8IKaPPdBzWjqmYkshLiLS0uBy33xzYhDa9k38Nb8B8t
         C9U2zwa7/z+RPqZwFDAHdqM0m8A0nYpw42VMx2vi/5SoEhyZ8+lNlz6zLM4RzJQ20Rrw
         xD1334g/rYW+R9bTSoQxOlrGfRfuzvdrr5SQI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503844; x=1798108644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MeWFLSXn4tCP5n8Lnb88z2S+1Scqaodxe1b0NkWjd8Q=;
        b=UAa0+Tgp9ijV8+QLt82RdXis+7zR2oLDoFTtQHSUePbeee4iEWkPkCLqyP4ezcQ2hs
         DE27jRpC2N4LDDvRn6A3xKe/4HitELytyvlxlDaEbUrHuyurdnEB+rzo8BpNnWjqgV5u
         yDrQYpJQcKg+AKn4Q68ODn5Mp7khIyuvnE+ti4iOWuDMwsD7a9V2Qjdci5wr/OL+cHhi
         kzGm6Ej70gS9OiFJlbO1JDDpyU3lcTm28BPKf0DzG7yWSouzYYHIY5YeopEEcJUx5cGH
         IqtRwY0hIYUI0t/3MzmYsdL8Ct+QT7aJkekJ5JvCCvKOPCKohRb6us2KCVDsuXQrfRD0
         Fjyg==
X-Gm-Message-State: AB4q+uEApZBOwWXg42314xwJy17h1L4gPHws9HcldbTLb9uDCOk12TB6
	5a9gFFuVzV3xJ1MuEk6nQf7WM2dXsC7ZoU9vrEd072WLxcAQlj7/y10nV2Snzsnegmpc+D2muY7
	ocDK94A==
X-Gm-Gg: AZFdTZdWQfTOwVG9babAQeHq6cdy7OFg8MXUg+I74OcOW3BgaPuJkHJ0aS6JWzmJwhB
	UafMP4bO7Pbyn5Tp+Pv6QeVKrhVgDY8gzQYZ0K42yjwaxmC8Iny0NHyofxsgNwBd1aA3dxX+nr9
	6Tr5qudRc1JFHmzu1RscJAN1W3fQ8itJGXtH5Ixt77gdSQSnfPWBNlAm95dQuNtoEr4hnHbSj6b
	/EHF1wIrJoEci9fyn119wNpYkbQBJXAqX4r6Q2lb7SnnfXvb+qbcsFQzJHxQG3/Hphl4oZIbi9C
	ztf1z2qjLOUp2FjcAmpQnTyVXMA5x6CLaDlGaaFtjgVRU1bwg46KK/NkuBQUO46hZZCRzxIuFn7
	VBr5cAzwNlTC+3JMe4jYoMnUemOUfb4g4vo84KlP405fhPzO51ZNGgXHgLj+s3Xgc/ABlWInNev
	YqN0Y1M+aMkKT7qS2geAtDtkKzBMzB8bYONjHEMVcikgr+Z8VBwrvJeQ3G4jAU3mK0mFFMbhLwn
	L1WRNULNmiipkMFATuAvRter5snRkH6Rzhds6J1N9hXJdtP+A5bXinkuHdfNaJ0Nu1ObSvU/2nB
	ZAIuYj5Rxb2fs/FCUf/kb2JEz3Vb4vXcSMiRosESlalYUR+yyv1slNBvQexSk4oBLpPJfAjiH4Y
	Z4K3hZ9is8+ikKnHxTO8exrvSYdEhZ8eHeTlk1k/sz18sFYjitoL9Eq3dzKH8u95nIo0ph9hxvv
	LCIbJDAALoAa2D+KvWoTMM0kdGXQmQP/xlw9pg5czioMlxlMCeNHaGGK9aXNSz1hYJRR6O21Fyg
	j+YzhDH2JB8
X-Received: by 2002:a05:6214:570b:b0:923:e813:6d35 with SMTP id 6a1803df08f44-924534d80d7mr26374796d6.48.1797503844373;
        Thu, 17 Dec 2026 02:37:24 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92443d00f62sm24374816d6.28.2026.12.17.02.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:37:23 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kselftest@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [RFC PATCH net-next v2 0/2] netdevsim: model a transmit ring and its completions
Date: Thu, 17 Dec 2026 05:36:57 -0500
Message-ID: <netdevsim_tx_ring_model.v2.r0.20261217053601@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

This is an RFC for a modelled transmit ring for netdevsim. The ring is
sized from the value ethtool -G already accepts; this feature adds an
explicit tx completion and a busy-return knob. We need this feature to
validate qdisc requeue accounting path where no in-tree device can stop
a transmit queue mid-list and hold it (example, see:
https://lore.kernel.org/netdev/QDISC-BA27.v18.r0.20261213053114@mojatatu.com/).
More importantly the code paths of interest involved offload which
couldn't be satisfied with veth/tuntap/lo/virtio.

I am posting this to gauge if there is interest for it,
then i can polish it based on feedback. I should note i have other
netdevsim hacks - but i wasnt sure if there would be wider interest.
This is a test balloon.
I am reposting v2 since sashiko found issues (although none of those affected
our use of this feature)

Note: netdevsim stores a transmit ring size and ignores it, so the
transmit path has no ring: the stop/wake and NETDEV_TX_BUSY paths cannot be
exercised by a test.  The only backpressure today is the peer's RX ring,
which stops this device's TX queue and is drained by an internal timer, so a
test can neither hold the stop, choose where it lands, nor drive a
completion.

What it adds.

  1/2  the ring: a slot per transmitted frame and a stop when the slots run
       out; NETDEV_TX_BUSY for the race where the ring filled after the
       queue check, with the skb untouched; a completion that frees slots
       and wakes the queue; and a resize that quiesces the queues first.
       Two per-port debugfs files sit beside the existing fault knobs,
       tx_complete and tx_busy. The ring stays off unless -G sets a size,
       so the default behaviour is unchanged.

  2/2  a selftest to illustrate how to use this new feature:
       fill a small ring, check the qdisc holds the excess, drive
       completions, force the busy return, and check the requeue drains.

Why it may be useful: netdevsim already models the offload control plane
(TC_SETUP_QDISC_TAPRIO and TC_SETUP_QDISC_ETS with stats), and a real
transmit ring puts a data path under it, so an offloaded qdisc's counters
and its software fallback can be exercised on one device.
It also gives ethtool's ring resize and the per-queue stop/wake a test.

---
v1 -> v2:
 - The model: free the ring after unregister_netdevice() and after a grace
   period on the resize path (the peer receive poll reads the peer's ring
   under RCU); hold slots only while the new tx_hold knob is set, and closing
   it returns the parked slots and restarts the queues the reset emptied;
   wake queues that can make progress when tx_busy is cleared, and do not wake
   one the busy knob stopped; make a resize with an unchanged tx_pending a
   no-op; bound qid by num_tx_queues; reset the counters under the tx lock on
   open and start the queues there; stop the peer receive poll from waking a
   queue the peer's own ring stopped.
 - The selftest: run in its own network namespace, report through log_test so
   a failure fails the run, drain to an empty ring before the busy step and
   assert delivery and a requeue, add the no-ring tx_busy and hold-release
   cases, skip cleanly on missing prerequisites, and enable
   CONFIG_NET_SCH_FQ_CODEL in the netdevsim config fragment.
 - Headers: fix the malformed linux-kselftest@vger.kernel.org Cc entry.
 - Reviews: v1 Sashiko gemini
   (https://sashiko.dev/#/patchset/netdevsim_tx_ring_model.v1.r0.20261213064947%40mojatatu.com)
   and Victor Nogueira's pass; both sets of findings are folded in above.

 drivers/net/netdevsim/ethtool.c                          |  48 +++-
 drivers/net/netdevsim/netdev.c                           | 233 +++++++++++++++++-
 drivers/net/netdevsim/netdevsim.h                        |  17 +
 tools/testing/selftests/drivers/net/netdevsim/Makefile   |   1 +
 tools/testing/selftests/drivers/net/netdevsim/config     |   1 +
 tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh | 278 ++++++++++++++++++++
 6 files changed, 576 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh
-- 
2.43.0
