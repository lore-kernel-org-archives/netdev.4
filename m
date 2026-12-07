Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633927;
	b=DKVnouM2ZYGtO9m1KawmuLpmb8idJugYzHfhUDivQc09LRds/HXaLI2LDuHlWMjqjkEy
	 pvnXmU9s3hD3rUu0Nfl7s8CnB0TUmt8rmVVQ8rkyMm8Mtq1yC1QIW/yVhjd9zVQuViC8d
	 K+afcZT767ia+bzNCcOoW379dHGDn4ACVP04u2dubNPNfBybfLvwnTeAmdDm8MOqrSMe6
	 vdP5Ggc0n4p3qO6kG0a/DbdWODcSLamT/fYTU5pJ5734enoJuewzCKHDCFQYgnlGI1OB7
	 JyD7kgyhEKrxrOkfPm95sCfOh+nxy7QIPKJCQJCiMHCcHpdVFZIcPjma85t2NpBkbqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633927;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=j4jm700OagEeU1guUnPM4tt5J9tB2OMd7oVGXeKUDlA=;
	b=OjBcM1kDfJTCOAm9Csh6+hNnnINQqUaL++b+lcKm3ph6HbkFjJuXrOk7WRN6VyjiosDf
	 /KdgfH17gvdpSA0mLxtWS8L+OW9PncWJAYjbjnrzA1Q6IGnp4qIHuq6lKo25LBgXwv+CY
	 whvReRkP4At2JadszKrgoT8HrcDjwaL54Lz4Du4gyGlwEwvUqK6wSvbRe1AwKAVih09zo
	 Tk7cIb30bgQv/dn0v62JU8VHN0u28KkGLVsKl2fkrG/OGizq1sI0WdUgzw89Jghmn0Mfc
	 BTRaZlOM7/8TkjMZacWFxnT4KCNDUp7jpYqhPrxyb5IEp8KWRHZGTwGoBrMpsfyhbwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LDhvsM5R;
	arc=none smtp.remote-ip=95.215.58.121
Received: from mta1.migadu.com (out-121.mta1.migadu.com [95.215.58.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1EC606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LDhvsM5R
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XazLEVKEjYvilvhhYutTfwiWJBjX18k+oD/6sbSMLwk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633925; v=1; x=1797238725;
 b=LDhvsM5RIZ6OlykKh/AidQ1zuKbmSDg68XrUrcKDKvzdC7S6tCCYBt9hvIpvhUE1AI45UIlv
 jhzjgO6FbXpemo5sqaIvLwXQpzC0cRQ5a+cEFrPbsdmQL865rIb8S/BTDsAwrvbnRprPmTp9f1K
 u2fRdl6vgIyTAbLcRvcT+T+I=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a752269232aa1a37;
	Mon, 07 Dec 2026 08:58:44 +0000
X-Mizu-Trace-ID: a752269232aa1a37
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH net-next 0/2] wireguard: cut the RCU waits of device
 destruction
Date: Mon, 07 Dec 2026 03:58:37 -0500
Message-Id: <20261207-feat-wg-destruct-gp-v1-0-5b6eaf1332e9@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAD11FmsC/x3MQQ7CIBBG4as0s3YSYKHYqzQusPzgbLCB0ZI0v
 bvE5bd476CGKmg0TwdVfKXJuwzYy0TrK5QMljhMzrirdebGCUF5zxzRtH5W5byxT0/vbLib6AO
 NcqtI0v/XhQqUC7rS4zx/tEXqom8AAAA=
To: "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Deleting a wireguard device waits for RCU three times in wg_destruct():
synchronize_net() for the sockets, synchronize_net() for the peers, and
rcu_barrier() for the freed peers, on top of the rcu_barrier() in
netdev_run_todo(). On an idle 32 vCPU VM that is most of the time it
takes to delete a device, which adds up for tools that create and delete
tunnels often.

Patch 1 drops the rcu_barrier() from wg_destruct(), which only module
unload needs and wg_device_uninit() already does. Patch 2 lets the
sockets and the peers share one grace period.

Deleting 20 wireguard devices one by one with "ip link del" on a 32 vCPU
VM while another wireguard device stays up, 5 runs per boot, base and
patched kernels alternating over 3 boots, time per device (median,
range in parentheses):

  devices        before (ms)        after (ms)   change
  bare      41.5 (39.5-43.5)  23.4 (22.4-25.5)     -43%
  2 peers   58.0 (55.0-60.0)  40.5 (39.5-42.0)     -30%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
Qiliang Yuan (2):
      wireguard: device: drop the rcu_barrier() from wg_destruct()
      wireguard: device: wait for one grace period when destroying a device

 drivers/net/wireguard/device.c |  6 ++++--
 drivers/net/wireguard/peer.c   | 24 +++++++++++++++++++-----
 drivers/net/wireguard/peer.h   |  2 ++
 3 files changed, 25 insertions(+), 7 deletions(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
change-id: 20261207-feat-wg-destruct-gp-8fb821a90d8a

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

