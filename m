Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575205;
	b=a+vOyuaz3HlsJ1Wp+t0S9XlsC6QN79iyHJxWzWo+8715CDzds28sxHxaZuWTosdVFvbD
	 x24efrL0B+ewdjW+CgKUCEcmsZJVJ32SDEAbNdAP2GtNewiN9A1s0oOWYu93Fs1Cj5cqT
	 ImxmvfDd9peIDZEg2E+E+632cfOelIjJxSA3kDZxyyVt0R7Si9vWSn4p/xFM0Bx+3+zB6
	 lBqWkNOxZt1E0BN92us+XSz1CDkN5b6T1tv8QNcAWLubirX+aYgo63IVSqiWrtHDkS07F
	 FgJdl+Td2bvpUWYW152aLVSedWcvehIpMPyt5OMT2prQviZBGKj0X49v9RY1KOwC6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575205;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O6Jomsg/c7m65EVQoiKftMat4t/KV0MwM4/HeV63Tp0=;
	b=t6Kvm7KbGrOAdeNzyxa5sKUGxUfYcV481sWBeLsrvHw72OB7/5u0lBMh9ItyBnjVM2y/
	 cQt46xlCMiJa2D3bpJ9XZN9+Cu4JS+U1HMNZiiTemQCJzk7YKD+ah9DD0Fk3brfpGu55s
	 pufHkYc9Z3wZGRqEez0IH/AN3DEleiJLX/9lCYE9XJSBDTTCQL78k5nkUKaZ3aUApmOwC
	 1UyOqOhHGIGmuRO/3GRvoFa8cCgagMvfBskTdNAVNLwS+KxXXkLA7k5WkH3ncUnoo7OwR
	 HfEbmt7nrlC+LXfHiQ2eCSTF0fNR9Zi/G6xsR22rH7pa9spAVnRj1uHXjDe5cIM9wBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=rL4BSFFS;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 88442606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88442606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=rL4BSFFS
Received: from kero.packetmixer.de (p200300FA272Fff8092f7DFC00A5aA0eB.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 660F2FA004;
	Sun, 06 Dec 2026 17:39:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=O6Jomsg/c7m65EVQoiKftMat4t/KV0MwM4/HeV63Tp0=;
	b=rL4BSFFSIq34K9UC+ho8zVhB+l58jtuIl+Xycm0+tzrH93M2ZRCr8T3yDaTZg7IpHEMeSt
	R03RrL72myOVtUBV2UZSk9SADb2C6McYhIh7tgxsTgTHtXizADvdYRdy1sTTZ8PsUBDsY2
	B75/++IpzaQ8EavBLF3xhwNsrGesdlF6a5f79TG7BJjD0Bs5W/yAi2M2shlxDAEUP4nLZ3
	QZFT1V0iuwC8137ABNWVaazc2ME32K5StZIkhR7mKfBUo8edIxSvmcYNIekkSA62FYLBVQ
	TUg+FO7xLvqxgip7Y/VOozTrvasrFf8co8cpbPq41uG+3BskkeZOk11Ugiggfw==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 00/15] pull request for net-next: batman-adv 2026-12-06
Date: Sun,  6 Dec 2026 17:39:39 +0100
Message-ID: <20261206163954.1957972-1-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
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

Dear net maintainers,

here is another cleanup pull request of batman-adv to go into net-next.

Please pull or let me know of any problem!

Thank you,
      Simon

The following changes since commit a859ae9d28de739ad791a5f83482808665d706f9:

  batman-adv: tt: drop ADD+DEL events of never announced clients (2026-11-20 08:33:06 +0100)

are available in the Git repository at:

  https://git.open-mesh.org/batadv.git tags/batadv-next-pullrequest-20261206

for you to fetch changes up to a450dfb628572d6f87ad95220943b2fe7af950ca:

  batman-adv: correct kernel-doc of return values (2026-12-06 17:02:23 +0100)

----------------------------------------------------------------
This cleanup patchset includes the following patches, all by
Sven Eckelmann:

- "batman-adv: tt: drop ADD+DEL events of never announced clients"
  reverted (from last pull request, issues with roaming clients)

- remove unused debug log setup declarations

- tt: don't allocate for updates of queued local changes

- tt: fix return value of batadv_tt_init

- tt: commit sync flags of local entries with their ADD

- tt: limit response for other node to single TVLV size

- tvlv: don't send unicast TVLV with truncated length

- bat_v: don't compare throughput of neighbors by subtraction

- kernel doc fixes and clarifications (7 patches)

----------------------------------------------------------------
Sven Eckelmann (15):
      Revert "batman-adv: tt: drop ADD+DEL events of never announced clients"
      batman-adv: remove unused debug log setup declarations
      batman-adv: tt: don't allocate for updates of queued local changes
      batman-adv: tt: fix return value of batadv_tt_init
      batman-adv: tt: commit sync flags of local entries with their ADD
      batman-adv: tt: limit response for other node to single TVLV size
      batman-adv: tvlv: don't send unicast TVLV with truncated length
      batman-adv: bat_v: don't compare throughput of neighbors by subtraction
      batman-adv: mcast: document rtr want lists in want_lists_lock
      batman-adv: tt: sync requirements of unhash helpers for local entries
      batman-adv: tt: clarify uncounted state of new local entries
      batman-adv: tt: mention purge of pending clients as concurrent removal
      batman-adv: unify kernel-doc about refcount of returned objects
      batman-adv: fix typos in kernel-doc
      batman-adv: correct kernel-doc of return values

 net/batman-adv/bat_iv_ogm.c            |  15 +-
 net/batman-adv/bat_v.c                 |  10 +-
 net/batman-adv/bat_v_elp.c             |   4 +-
 net/batman-adv/bridge_loop_avoidance.c |  14 +-
 net/batman-adv/distributed-arp-table.c |  13 +-
 net/batman-adv/hard-interface.c        |   2 +-
 net/batman-adv/hash.h                  |   2 +-
 net/batman-adv/log.h                   |  18 --
 net/batman-adv/main.c                  |   2 +-
 net/batman-adv/mesh-interface.c        |   4 +-
 net/batman-adv/multicast.c             |   6 +-
 net/batman-adv/multicast_forw.c        |   9 +-
 net/batman-adv/originator.c            |  29 ++--
 net/batman-adv/routing.c               |   5 +-
 net/batman-adv/send.c                  |  12 +-
 net/batman-adv/tp_meter.c              |   4 +-
 net/batman-adv/translation-table.c     | 301 +++++++++++++++------------------
 net/batman-adv/tvlv.c                  |  11 +-
 net/batman-adv/types.h                 |  17 +-
 19 files changed, 217 insertions(+), 261 deletions(-)
