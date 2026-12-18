Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594234;
	b=n+bAJYt8zlju2WjTXUpWloy2389PB/bBHTaO6Y+fvV4JW/D9NeUlAvZqUZo8TecnLH32
	 yoSIqf7YAoopXdZ84PxeNbABYsLdOEPu9HMXauuEV5UJTO8zHICQzxqMGGkEFZFbQfJlb
	 mPnGC+zFl/JSPuzNK5vXXaAh6y02SeiIsk4TxCfDNNwMfaXx08UL2glzZiYuXzm2tixn/
	 L3Aqcub/Cnadsq3gm8Mh85asiBMWe9Jfg3gJhl7iP5/ntnC7P03TWXlLxM38CHQZ1q+ur
	 57njeXVsDBU/dKB21JfYBnhL7NB+MuZTJ8hm6sC1HpYmPqpg7XALkGq621egIjSP5yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Q60hCplqAps/G+bcu11lRl8kRuStOWPrGVqVq0xu24w=;
	b=g7/OXS6jeZ7Yb/ETNEE1hJLeeZcv24eDlcQooWubs1RhsFxNaTdVnSWo6an8L1FdM1aa
	 GEsLUfdyADD3YZoaAaLFlx0Cj5NMeIEyAZBhYgW2IiZKLYztMvKpq8qjUcL8wY4+y3rnE
	 7RVuYHADMLZPeQvHXu/LUjElIN4F0ClszYH3tYDx3IjiUaMEI6kKMw1xHFoiGCOvBRfDN
	 oZEhF2QhJZ29aqn1azJvo1nESz8a/hAMqTxaGQwNHJWx+t1FTylA4cUJzailB8S10bkTD
	 jCgx8Xvkzg/KVv3sjnjqUnUxaSCyxI1lici57aZ9+erhWTtq7H+796wNqy8qoF0kS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wISUVoSh;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4429B606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4429B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wISUVoSh
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso607601a12.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594233; x=1798199033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q60hCplqAps/G+bcu11lRl8kRuStOWPrGVqVq0xu24w=;
        b=wISUVoShsRLfqt0Agb3+1+bChrcrB3PURxYmuWs3zDepu038dED6eUsxKuYTcxUjPa
         WVM+qAGyLtz7KyZ1ysiHrlZH7pE0S02Esq8XYdjJZqxc8QV1YTera8TOkp1Lcc0BeXTm
         zOi21/y7Xqs/9GU4SQMt7Z+n+xCJQOiUhD3WE4B6ZYTXnmXxU9fy6mimdkIVyvX62EgY
         hVCM2oXAnpx5f5rYhu1YsLQt5w2h1HxGIdjziIq6KsmLMuKru9wqc3MSd3pgCvLb5Ru3
         iJsOlRHdqwTaQrVWYj2IR77kMjpQHVtgIb9NFggt9bS70HxTA3vX4Z3r9I0KFzSf0DHm
         s4/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594233; x=1798199033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q60hCplqAps/G+bcu11lRl8kRuStOWPrGVqVq0xu24w=;
        b=eP7IuHmnegGWWoOnGfgKWaLDyFRCEIJUVNQMxLQRpVZeqgeLdOWu/aYSs6dxNG+quK
         yGje8Ejvt7JgnBxod2lCT4ou1+bfFThtrIEQ1mgIrjJN8sYoo/cs7cv2r5aUnsUcKDL8
         idCdun1+6XwhUKFplmPReSJwKKG4Q9OKoS5tSNAQZH2ZJeU2kOTRZeJMQPNjfzQpTx+g
         4RPvHmk3TZ23pH6O/qkWamHJz0PYHgULx0Fc85EjeQkAiq6gsyQ1282/Bj+/nWyhqoNj
         1FOHuEx5xiavtx9gJd3+k8gnl2pOXCXHUjm0ouGkmqBXFVlkwfpIqCPmt4TrgVQKkdmO
         AfzA==
X-Gm-Message-State: AB4q+uGR6UilU45M4lQZZWYMPf7SjHa9aPnvbwto3K99354ll6oRt1jP
	Ls3R+qqCRofdTbhr6WleXXWTseHDjzrdhyaNJPvlZNvnk5GjNUvfiYRYuWWt36vhrS2uJGbG1Zm
	cCell9eK6
X-Gm-Gg: AZFdTZfpehqzLh+x22tJpcxpuMK7AwHzRqq0tDQ65ViW/+P2M86azbcNLusQ0rVuD5X
	+N2uQHsSA1XlLAuD1OsVQdoexpTbghG+wYWywcoCCHbSvNOizbS05kAG9AX7fE+dJucjh3ODTmt
	ST4z8Lc3BxVQMeEEZEhptxSSEFoW97j5tLfhJnrrWdhk6ju38TjdaiL7seKYePLqA9RS1nO85/z
	pfsuT0jqb5Fzwzf3CZUBbCWMKemZuxlRmsroqXTOoJ8a33a5Gp8ng7s0BjAAjIqTvEUNJ8iWKDD
	b6SuaPYs4pnLHFompydtWkDYZD1oK8jdeMPVPaIbUK7EBfigWZR5xbFNa8QEoJDnwLuXc1lb83W
	fezp/NjYqnVHVC3Q0RtvpCoS2QpYNPWbz1hctyikntyDgUl3himQ9Bp/lX8rVZEyQEDox20hKcZ
	iYFpHkY7ReYJYIwRxUrRj2eBpfgHNWv20xuZrxQRX9LHsqMeiwk61VerhwKDqmhiG0OhHdMDvyJ
	8L8c9UnDwyPvU2E5/uTM/e91WfHrfuRPXXSpABV5V7VQ2fb5F7mGay72eSq1ilnEuGuiGTRkkwi
	chT7e8ct9y8Ql9onRP09tdDeWVrQcSsXkMyApMfC7GotygqgoQiyTzc3BMkxX9lVOwSMekkWJAj
	KCS8juCnocWO+ulfBNs1V7C3TTsCAtAleHk4eP6RJ3MVxH0NSaNfQRF2oFZTOEki2BPwUrs1gVr
	mOR3rwbNugEb8KE5XOga3xa1dPKo7xluE+Qx7ZsszicFj3tEK2d2lX8F/t/82LhhDbFboo9tUYs
	x3bagV9CcyP2w66bm9fdsV6O06y9TLfOnVBvMuvtNa+HzWHxlb09RRq8yGH7//ESNgsQ8rqgQYj
	a1bIPBsuNjQ0sntl7CjiSMLKz9w0oxqX/dw=
X-Received: by 2002:a05:6402:150e:b0:6bb:1f5f:fe2b with SMTP id 4fb4d7f45d1cf-6ca8fcfb12cmr3256034a12.2.1797594232483;
        Fri, 18 Dec 2026 03:43:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm3878598a12.4.2026.12.18.03.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:43:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: razor@blackwall.org,
	idosch@nvidia.com
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	olteanv@gmail.com,
	andrew@lunn.ch,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: net: bridge: offload state of fdb entries, a proposal
Date: Fri, 18 Dec 2026 12:43:51 +0100
Message-ID: <20261218114351.1183960-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Hi Nikolay, Ido,

You asked for the offload state of fdb entries to be redesigned before
any more spot fixes [1]. Here is a proposal, before code.

What goes wrong today, all on net-next d3b2e59b37b1:

- br_fdb_offloaded_set() finds the entry by address and VID only and
  flips BR_FDB_OFFLOADED for any port's report, so a late report from a
  driver whose port the entry has left sets or clears the flag of an
  entry another port now holds.
- Nothing clears the flag when the entry stops being notified to
  switchdev: a roam in __fdb_update() to a port whose driver does not
  offload it, "bridge fdb replace ... master dynamic" or NTF_USE, and
  "bridge fdb replace" onto another port (fdb_update_dst()). The entry
  keeps showing "offload" and matches "bridge fdb flush ... offloaded".
- In the last two cases no SWITCHDEV_FDB_DEL_TO_DEVICE goes to the old
  port either, and br_fdb_external_learn_del() deletes an entry without
  notifying switchdev, so the other drivers in the bridge (DSA keeps host
  addresses for entries on foreign ports) keep the address.

Proposal:

1. The entry records which bridge port reported it offloaded. A report
   is applied, under hash_lock as now, only when the entry's dst is the
   reporting port; it sets or clears the flag and the recorded port.

2. The flag is shown (NTF_OFFLOADED, the flush filter) only while the
   entry is still on the recorded port and is still one that
   br_switchdev_fdb_notify() notifies. A roam or a change to a
   user-dynamic entry then stops showing the flag with no write in the
   learning path; the flag goes stale but is never read stale.

3. The netlink paths that change dst or the notified state of an entry
   (fdb_add_entry() for replace and NTF_USE, br_fdb_external_learn_del())
   send the switchdev deletion for the old state, under hash_lock as
   they run today. The learning path is unchanged.

Open point: an entry that DSA offloads as a host address on behalf of a
foreign port is reported with that foreign port, so with 1. and 2. its
flag would stay shown after the last DSA port left the bridge. Should
the bridge clear the flags reported through a port's notifier when
switchdev_bridge_port_unoffload() runs, or should drivers report
offloaded=false for what they drop on leave?

Would this direction be acceptable? I would then post it as patches
with a selftest for each of the cases above.

Thanks,
Julius

[1] https://lore.kernel.org/netdev/9a0568ae-2f9d-4a25-9d34-65d1e74dc4fd@blackwall.org/
