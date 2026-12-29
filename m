Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798534456;
	b=Ysn7vhmK1jexmcalrfMCYmoUFVpywpi9CU2ul9FiFgRme/uPXJNePrlzJh9G1dYSVb0Z
	 Y6oKheY7EDmW74MtLjn9OYImr7Q23vvGmytRRjnGHYBKC0eMS+/p02Tm9T8/cFtLWm68o
	 kxDTGH4OXjvjwLYTAc08hTTQFI1PYSYnB4wJ0QFOjIU3cbrJAcd2n+qUur9v63q2AM5O4
	 NJiKJYXGz4gpzTEid2MWWcDioPAp1ciD5V1yYNPMxpcE22039Pobb2DznR/XalJJ1JSeS
	 rEc0qU5rt4ZndA8/+fLFdkdl4mwB5rpWmGsb/N54OLylax164w484eb6fPM2PpREuXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534456;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/kPTqhu+UgfEDK6vVOV3YdzMucsDOHPZ4BFnBILoVLY=;
	b=Sj+jN9NCjftlLe7D4ATx0ybECAjBLfV7uMwdvQ+eSjXcEEf7rnq8wbSG4wCM4G2vADVn
	 y5g91RjFS7OOiFN609mK9LJBphXvyKXvOh5k7kEaSxxZrSotHsFahziN0Ab+yl5zD6I7C
	 RcHdrSIF6ZLwhQOMF28gX+EpUgJZP3LPYsJI23mUOl0fgb3hDEc2IDTkJJkRrXPAqbMDc
	 ICXv700H/cBZqq5BCKH2goJBVxZoAOc/MqafcIYC+9XgEXdDIDyByR9iSC2hb2zyZEPHM
	 znEuNXalv/VmwRDjIxUckEZ2uJCwe4tM1FmvuE7nFZcMqGZz4SXhsIu2BKukI87ojFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiKstjMn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1695E606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiKstjMn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798534455;
	b=UpzuI9f9SIYSS0X73BQYKFzJCBZUgMaouFCWxmp+m7DB6gukPHGKXq07dz5TL7mC6e5+
	 XAvBxkVd6w9Jer/eHTs64vtONduYUmh9b2l7rrjHSJLyL65b8eLIneJhgq4GXegDUwVDc
	 7V988ZXt/FdgDGB/Pl01NDqQN3Bi8xUlHhgVoMHUXV9M3+up03cfJIwRIpLmcsDCb9uOt
	 bTHk98hx5tvWin78uU36duTL+Tl4stzvRZ8NzfckO5O/F4HsxHnRa5mdVe8HPuqK6viK5
	 7OfsnWcYtuYmQGq2vTCG5Qe1vsnVwrdqa7Ad5sSl6HM9U40IuBn56x1x5nXVWiQMetA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798534455;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/kPTqhu+UgfEDK6vVOV3YdzMucsDOHPZ4BFnBILoVLY=;
	b=L2tUzn9+f6rFmyq8XbdxKmMCibYpjw5nlPA/9Zxp70VJROE9LK044afWhcmPnJSaiPkh
	 b2AtzxG2ID0MsQQpdn9PjZPvKYkZ9NmTyqOBqEz+/p3L2ywz/6Zso7GH5dexfS6XxYzBd
	 1GBRTFMbaj1Sw7hS/ViybUMolCMkoZBaoClJDHxfgl1B6SAVb/5v0tPlatgnjb2q4mK6w
	 AtXJ4YQ+63UEE9xE0X2Lg2mW7knrktdutsjSX3OZTtJCezDMZeX/mavZcD/ZIavPB2VeR
	 c5qs88SDt/Wx1L+mWo0C/RNsRKs304cjtSpCNHP0OFLZlP/5pXQwkDOhSPO3W7P+rLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FC7D1F000D9;
	Tue, 29 Dec 2026 08:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534455;
	bh=/kPTqhu+UgfEDK6vVOV3YdzMucsDOHPZ4BFnBILoVLY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SiKstjMn0m/Kw5bTwUk8ZO4Q1rnbpFrQCHcxS6wUR4v2F1r9gct4HRU9oRUEgNXud
	 aeRtE2gekaOovtSTGFzl0TnIBcd83Y7CsNzSYCt3WanImmOIihfAWBkM71Kjb8186x
	 3vHCew5ujAbjqH7bqpUdX24uwtz/Od6WIePU0mruuszo/8UOLV3LvrO6d3lE4fXJWH
	 23Er8SnCcg8ls5ubdCmyMeGB4R/ogz3z2537SfW0Ueh7GPjEYpJJPQhzToAdLgYTey
	 hBrrifd99NhpFCa3tSWp6fH+bnjWLGbzukaoXi1qtZOZVmgmK4Rs2u4lQSs1XCzkHp
	 92rmPe60Jl7Bw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 913FD585D3;
	Tue, 29 Dec 2026 08:54:14 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Subject: [PATCH net v2 0/2] net: wwan: t7xx: Fix TX release and raw IP RX
 headers
Date: Tue, 29 Dec 2026 12:54:13 +0400
Message-Id: <20261229-b4-t7xx-fm350-s1-v2-0-ec45ade0692a@proton.me>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2TV0wRY4+R+Gg8Wt1ISWtJVgC
 P8u4NnjTN68WSBysByhyRYIPNlovdsCnTLo+rt7MtrHloFykoIEoS4xqXlGMxSXHKNAU1EtK60
 q1RFsszGwsfOhvIHjBO2vjG/94i7tsh3rbUw+fI7jSRzw/49JYI6qKIwpJclayesYfPLuPDC06
 7p+ASGpFYfHAAAA
X-Change-ID: 20261212-b4-t7xx-fm350-s1-f82968b787c2
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Liu Haijun <haijun.liu@mediatek.com>, 
 Ricardo Martinez <ricardo.martinez@linux.intel.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Willem de Bruijn <willemb@google.com>, 
 Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
 Maksim Kukuruza <cyeteam@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798534453; l=2259;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=XEgAjoRw0B3DP7+VsGQiMvt5+DzJxQmRE6TvOAiIP7o=;
 b=x2wr78QhE/wXCRtlPEcv+Zb/gtoBb86GtdOU0m85VGe4agqCiDY5TE2E2YhJieFxIukm6yDuF
 rakBz96l3WoCDsYmz6Pv9kXQC1Y11k7HhhBroFljpLYHq0viLN8bEI+
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me

This v2 replaces the nine-patch v1 series with two small, independent fixes
for the MediaTek T700 data path: skip TX buffer release when hardware hasn't
completed any descriptor, and set the MAC header before handing a raw IP
packet to GRO.

Both bugs showed up on my Fibocom FM350-GL, which had TX stalls and an RX
panic on an out-of-tree driver carrying a larger set of fixes. I haven't
booted this exact two-patch series on hardware. Instead, I tested the pair,
each patch on its own, and the unpatched baseline in x86-64 QEMU with
instrumented KUnit builds on 38541e187605. The TX test used fixed ring
indices without DMA, and the RX test checked IPv4 and IPv6 skbs at the GRO
call. The net_core KUnit suite passed in all four builds. After rebasing
onto net/main (a786e9f71866), I also built t7xx with GCC and Clang at W=1.

Claude helped track down both bugs and wrote the original patches. Codex
reviewed the series, changed the TX expression to preserve zero-budget
callers, ran the local checks, and drafted the v2 commit messages.

Changes in v2:
- Rebase onto current net/main (a786e9f71866) as Willem de Bruijn requested.
- Trim the series to v1 1/9 and 8/9 as 1/2 and 2/2, replacing all of v1.
- Use a conditional minimum in TX release so a zero budget still means no
  limit. Leave the RX diff unchanged and update the test notes in both
  patches.
- Drop Cc: stable@vger.kernel.org.
- Hold v1 3/9 and 4/9 for a separate polling series.
- Drop v1 2/9, 5/9, 6/9, 7/9, and 9/9 while reworking credit accounting,
  suspend handling, queue wakeups, and empty fragments after Sashiko's
  review.
- Link to v1: https://lore.kernel.org/netdev/20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me/

Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
Maksim Kukuruza (2):
      net: wwan: t7xx: Skip TX release when no DRB is done
      net: wwan: t7xx: Set the MAC header of RX packets

 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c | 2 +-
 drivers/net/wwan/t7xx/t7xx_netdev.c        | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)
---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
change-id: 20261212-b4-t7xx-fm350-s1-f82968b787c2

Best regards,
--  
Maksim Kukuruza <cyeteam@proton.me>


