Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798534456;
	b=rUOARiYY6QlrAbOai+G82l86NmvLRXpch+gmU3eKSKhQJccoiCIFtWV3lB75IK6FlgFz
	 sP8z9i/eTM4gnumGKV2hs7J76gN0W8is4PpJQNmEpxFSnQQJ0P9gxL1IMzQcVHjKt82ez
	 nJ8MEpdg3QdGZ2UyPqNcN3ZTsBdMcsnLbvzfNqeKj2OK+08t3AOYBxptlTjVUSdQWHGhd
	 6eM5DYKVVrhkzm6ADbmMTmspzMAAY4/aSaBBSOxhsVYzRc/JzYKi5fzqrVQMk+dZSwro+
	 7nlLCO5tHvflEYoO75uqLadBSctiq8WHExqM8oNwW5zKc6uk/mV/OOSmkYU6xxlBVEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534456;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p3A7iBTA5bYS6e2/ohjDjz6XQen6CbfdFrGapWvUK5A=;
	b=Fc0qGkChQgMJasyTxh4NUCcTMtYNPP7s/JY3iy8Cg6lW496N+vzN58dAkIGDu4tgITEf
	 NUDcOUlRChGsu/zzwrgdBlMJ/48EPf+jEzwGnKuJdy1Ews4T41cV4GKEiGkkpH1Vhk8Mb
	 6UgB/fjX5T6L5UZBFAjT+ii4uVaoD7n4GcXaw6DKKqzkIxDUlETI8f8oLFS0ellRFgY/5
	 pFongaNLX5wuzxEXYpLGWi7qsRiIkAjogFkViAJKd0iCwvrwoEBbT8dcb+R7FKyPAaZmz
	 mR3Jx2RcB/GN5MiGJ++wWwBpIFjPViGPIWzcMlKZW2DShJXThKCAqW4xMBiBenr+gaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKyKiuoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EFF606A699
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKyKiuoo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798534456;
	b=WnRproLeHy4i9cpP6Adq5ryT77qmX+xitbMN7sFi8Jsw4IQs30YdIivcbsIu0ZrMgdD5
	 F4N626uj/WVYVbfYhiGj8Js29fr+j4yacGpGSbMxAoMWlKCwuaBmWRlP5zb70wPNv/hW5
	 u1hbGeeqhqVCZZBXuS8t6WX3QNZ0+1Pm3JCgifaVsvcY4wGOgarbA7s3+l0zvhBIuiVv4
	 ejnP9CiqCetZ6DLid4PG2WYmfe0gn/lJft32FyLUd4m4SJ6VHSQXjrxeX/FR69y89BQnQ
	 CLeps4xC31fTQlbFbao137H2h6WK/lxdV4Uu54LDQrQgH5CtUIGgIQwsshQV3aR5/1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798534456;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p3A7iBTA5bYS6e2/ohjDjz6XQen6CbfdFrGapWvUK5A=;
	b=q4chXQDrf+qa1Kz2OHdfTlV0C34mbDxE+DfxhzbP6CXXhIEutzfGJFEDl8gAJOH+pu06
	 KLwWdTIf7e/3jjgo8ZnA/Yj5khJTOrCxtkMwmFsRZsrvjRKHNYRtw1thNYv4xGInZmW4P
	 GabxsqyWXscAs34yPSIE0Twijp8e9ANBmK7lw2K+8Vc/F9h2uOf4x7GKuSeXameVJTc1d
	 UkM1mdyvZ4/RTlxlW8BJMwFkqcPZ3+KFOHSsrUsEeUmI2QiFSBtf8+PAVVN0KebadhnGE
	 FaAkCFivr/nmWiolCFoNv6uq0Ew8H/j3uvPTN7WZ03ngRemjz2Sb1GGvBi+UXc+gggw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF9661F000DB;
	Tue, 29 Dec 2026 08:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534456;
	bh=p3A7iBTA5bYS6e2/ohjDjz6XQen6CbfdFrGapWvUK5A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KKyKiuoocRs3WtDPF5a65to4zv/MnYZKwzfF/C0pLuwHSWBp1pzW59FR2LyDA8wfY
	 dNYHFuhRjKH9QZkN07xE2nm1dsYt+wehwowxQNg8SeAxEm68AQllesx43ILJY5lyM6
	 9VDmdtA0iTtEXluGtj0x0CwSsJ4CMy3Q2iZbwAJWZXOs1aMJIOyGGNePPkNe/Nn3b6
	 15ceTwcDr8Ft6sGeOYyz0xIFsj/SzXxoOjLHC5CNLStl8s26lQT0lNU1qQlT6WYe4m
	 nxMF4Tqdeg036Nrk3fiu24VFL4gjHqePPChQOGK5AxPvrADRMlrLVUk+0QSLa1Acym
	 8+09RbQmau2Bw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58121585D7;
	Tue, 29 Dec 2026 08:54:15 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Tue, 29 Dec 2026 12:54:15 +0400
Subject: [PATCH net v2 2/2] net: wwan: t7xx: Set the MAC header of RX
 packets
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
Message-Id: <20261229-b4-t7xx-fm350-s1-v2-2-ec45ade0692a@proton.me>
References: <20261229-b4-t7xx-fm350-s1-v2-0-ec45ade0692a@proton.me>
In-Reply-To: <20261229-b4-t7xx-fm350-s1-v2-0-ec45ade0692a@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798534453; l=1994;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=HWosOQu0WQVFohIM3/13Z0dcn702wQYybQdvNYu3xLM=;
 b=W3O2/aAjqHiPOaiyCDsO9gxFWMYxk15y9CA3MkBCYyGnt9GvlLSNdf3tgPr4pSKdetE0yu7vl
 bsz6sT9jxfvB4CAMMQCMscXgORJiY2TKqpm2zXwAB7cBGIbLZ76aac1
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

t7xx_ccmni_recv_skb() hands raw IP packets to napi_gro_receive() with the
MAC header unset. On Debian 6.12.118, redirecting ingress traffic from
wwan0 to an IFB produced a bogus MAC length of 129 and panicked on the
first packet:

  skbuff: skb_under_panic: ... len:213 put:129 ... dev:wwan0
  skb_push.cold
  tcf_mirred_to_dev
  tcf_mirred_act
  __netif_receive_skb_core
  t7xx_dpmaif_napi_rx_poll

Since commit 1e4033b53db4 ("net: skb_reset_mac_len() must check if
mac_header was set"), the core sets mac_len to zero here and warns when
CONFIG_DEBUG_NET is on. Reset the MAC header to the start of the IP packet
so it lines up with the network header.

I hit this crash on an ASUS VivoBook S14 M433IA with a Fibocom FM350-GL.
Claude traced it from the saved crash log and wrote the fix, and the same
change then ran with ingress redirection inside a larger out-of-tree driver
on Debian 6.12.118 and 6.12.121 without panicking again.

Codex revised this message and tested the receive callback in QEMU with a
local KUnit hook at the GRO call (on 38541e187605). The MAC offset was
unset before the fix and matched the start of data afterward for both IPv4
and IPv6, and the net_core KUnit tests passed. I also build-tested this
rebased patch with GCC and Clang at W=1.

Fixes: 05d19bf500f8 ("net: wwan: t7xx: Add WWAN network interface")
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_netdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wwan/t7xx/t7xx_netdev.c b/drivers/net/wwan/t7xx/t7xx_netdev.c
index ddafc1111..37504c71c 100644
--- a/drivers/net/wwan/t7xx/t7xx_netdev.c
+++ b/drivers/net/wwan/t7xx/t7xx_netdev.c
@@ -438,6 +438,7 @@ static void t7xx_ccmni_recv_skb(struct t7xx_ccmni_ctrl *ccmni_ctlb, struct sk_bu
 	else
 		skb->protocol = htons(ETH_P_IP);
 
+	skb_reset_mac_header(skb);
 	skb_len = skb->len;
 	napi_gro_receive(napi, skb);
 	net_dev->stats.rx_packets++;

-- 
2.98.0


