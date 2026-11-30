Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071460;
	b=xzV3qYJwRls2M6CYKReIuKONdM+7Cvfb+l4Pspa1lu6jhKZjZGt0WM7gKthVktNPMmib
	 MZxSc/zGM/ICTSej++QC+SEBsK51OdiMuMAMO+bTdIWpksugKm7CIaK4zKPvYcwrV32bD
	 Dj+Q5OEsdl6Tpbzdo3R3GEs6q946YA5EnImmTtViz7f25bGQzeyk7fgw/l/ss5vP3ULEu
	 Rqbm3NQXQiCeAbbt5kyr0VGSpdLg5bdZ0WVfn9p7xWtwZEoG69XGDT6IMm0DIkTZpbNZ+
	 G4e1+YKhtgkwl3dCcFmSbPgG/tPU2j16mxewFqXUZb4SKtJUW5vcIi/cWO8VaJvi2Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UGs/QIj4gB6+uihVtcbZRTEG7ljrA5X+4csPHQoC8Sw=;
	b=weTCMIucMaZerPpiwQP8kbRyq0u2H9O8UmYdfW2ru6Flagf5Q8VOjdlMOHu4GehS/a4L
	 LpYSntuCpgWfdyptHzWDoOlXnrSw8aHfR56gOqVlZiMFT0sBhV606pbZWTQohvivI6yTG
	 dilz4G+wINW12nQCZzscZOzNPqg5gh+D2VBhL0kpbGbVI9AmyPRplXEylz2XSAa4K9q91
	 CRV/Xy2LufcPp6wn7RdftqZ/4s4tR42vTAgyBBRwae8Ih9WO+byXSymHEfvsLAiGEoURa
	 2gAOl9nDmAz43rf3tSB/ZnaH9Pvs/OKQ4w3yLTVh6sGS8undsHgIbQPhc4+9za2cxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nM5IslV4;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA14F606A31A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 20:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA14F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nM5IslV4
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-170135e43c7so3406557c88.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 12:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796071459; x=1796676259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UGs/QIj4gB6+uihVtcbZRTEG7ljrA5X+4csPHQoC8Sw=;
        b=nM5IslV45aTdr3g6ahajoVkzBvpxg4LYnp6o31wV4Ofc/B6Oo16xvL8MqeDYiwSsov
         j4UitGu/UBY1ISuwUGfhxFwJRrL+bqPMuosTEkmR8CLQw7tH9nRUN0mK5eG1EJHi3Y3j
         kpLeLObCzobyG+va7H48QE3ryLRKpuA4LhksCg4Z+zVixN5QNMSyNCTJUCSHC2/JmL6m
         sFd+bE0weoUzM1TaRSC/D42W+w5fOAgyFXbOOwCvsWA7gBPwPwb0RbEpG/T5DULWm+0/
         5PCVwhTFwYh3e4d4dL7Ql9/dH4V7JS2l8Mb5W2GvmGTBp2wF+c6zDtVTWwD3dsV3Twx6
         G6UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071459; x=1796676259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UGs/QIj4gB6+uihVtcbZRTEG7ljrA5X+4csPHQoC8Sw=;
        b=negEnNDyFauL7stGB0BxU1AEnmYtKKTvADIE3gKvLvaSH5L07SF1I9bxssDA1AFClz
         xHHMysajd972e3k8OlOi16fdbQgPIqA8RTsU+nBgelFjwam4mTFnJggMx64lH9MB+J4I
         xBJ6zznz1J+1z+eKoeIx4wXSoPBk6jnxvqKdF51vAChpSl5Oqd36mrTwOkMVpDAKJehb
         +UDd2gVLuDBaJFMGzLl6J9LLg20pBLcQeNlfGG64AYfaHG7vKz0aF+92vJ/Q3hZdHpJF
         hgu+aEqJBb6VCmwACgmVKKzvLpUJaew/Yhjvrzq1oec/MQeJzh/AcijcN8m5g4izJk7r
         fVcA==
X-Gm-Message-State: APuU4Z9DHKabvXcB1qW/qIfE3ppbKt/+0635q3Xxcg+U3Q4Af+/BDExm
	Pbddvm7MZF7UwFCEPOujojBm99/bqQBGYb8dQtRZv6iECki1A2KHUCT90ev3fC7mnzbmrRVjVru
	qy1h9+Q==
X-Gm-Gg: AZFdTZdZYDXbTd1cvVhx96F/8gv+J49TfePceisrjdorRF7a6F/DuOhnczFz7ltdsEW
	vbm85kFF/C3h4SHN+qbtJth2ii/Y1LPQSvApL6h9vZZnweL9wuOrziEAD0WQwY9ktGWQ/XRBo2X
	RXcDDJMQb8MPEFynrOzPqGCO/nZ31oF1XKbxKSUFW3SHvY44v7wBeX2uxAQDBPrU2cs5TzfL2Tt
	ngn4wobVzUkqtrhbnalhqgLbxFCwByf9QBR8AFhUWUXnw13QdxjyTGmkOzwOODvfPt3y4xK8wLk
	iweIaVSFgUnTQk4cvjqqIV6Wx/cQ3QdmXLAbKS+67SbIZlMoACiocIgULcoZAuKwKfYHFGuqW18
	uKjHfU0YSTwSE0GnFmhLz44e6rhvuGBfW9F8Sc8PG7Hi7yM69NOh31sgmVZ9rAXcKVERYxxUQX4
	2UF7Hwu2PDWnAM8YOibUUwikhA8iWIjzGywnPf4ICc4UMxWU4kbnuW2N0xff89qgQn3hn8bkDKG
	NcmPk7HOOLgTiNGqfTv2/C9zYIJZLocD09HpxxIFXAatc+Umzx+/lIprE3l9GFCDi7Lxkf1ODPM
	8UctWiQejuqq5SaZ5RRD2SlTJsokFy3VcGcEws6e+9DOBVA1k7lYRXMkEoIBPiVU9URafae+gXk
	LRtmtzMwzrgDvVA==
X-Received: by 2002:a05:701b:2918:b0:192:e5a8:6bae with SMTP id a92af1059eb24-1b570d52afcmr23968205c88.40.1796071458893;
        Mon, 30 Nov 2026 12:44:18 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm74814111c88.0.2026.11.30.12.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:44:18 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: David Ahern <dsahern@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+bfd69dd4e073f1e9@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH net v2] vrf: pull the full IPv4 header on xmit
Date: Mon, 30 Nov 2026 13:44:12 -0700
Message-ID: <20261130204412.632027-1-xmei5@asu.edu>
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

A frame sent on a VRF device with AF_PACKET carries an IPv4 header
written by the user.  vrf_process_v4_outbound() makes sure the first 20
bytes are there, but never checks that the packet is as long as the
header says it is (ihl * 4).

With a transport-mode ESP SA, xfrm4_transport_output() strips ihl * 4
bytes from the front of the packet.  If the packet is shorter than that,
skb->len wraps around to ~4G and ESP walks off the end of the
scatterlist.  An unprivileged user can do this inside a user + net
namespace:

  Oops: general protection fault, probably for non-canonical address ...
  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:scatterwalk_ffwd (crypto/scatterwalk.c:191)
  Call Trace:
   crypto_authenc_encrypt (crypto/authenc.c:201)
   crypto_aead_encrypt (crypto/aead.c:91)
   esp_output_tail (net/ipv4/esp4.c:600)
   esp_output (net/ipv4/esp4.c:675)
   xfrm_output_resume (net/xfrm/xfrm_output.c:562 net/xfrm/xfrm_output.c:597)
   xfrm_output (net/xfrm/xfrm_output.c:656 net/xfrm/xfrm_output.c:837)
   __xfrm4_output (net/ipv4/xfrm4_output.c:28)
   xfrm4_output (./include/linux/netfilter.h:314 net/ipv4/xfrm4_output.c:33)
   vrf_ip_local_out (./include/net/dst.h:471 drivers/net/vrf.c:485)
   vrf_xmit (drivers/net/vrf.c:537 ... drivers/net/vrf.c:568)
   dev_hard_start_xmit (net/core/dev.c:4084)
   __dev_queue_xmit (net/core/dev.c:5101)
   packet_xmit (net/packet/af_packet.c:274)
   packet_sendmsg (net/packet/af_packet.c:3209)
   __sock_sendmsg (net/socket.c:818)
   __sys_sendto (net/socket.c:2283)
   __x64_sys_sendto (net/socket.c:2286)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
  Kernel panic - not syncing: Fatal exception in interrupt

Drop the frame if ihl < 5 or not all ihl * 4 header bytes are present,
the same checks ip_rcv_core() does for received packets.

Cc: stable@vger.kernel.org
Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
Reported-by: co+bfd69dd4e073f1e9@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/net/vrf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
index 79d433f49f80..d90b7e8fb158 100644
--- a/drivers/net/vrf.c
+++ b/drivers/net/vrf.c
@@ -499,6 +499,10 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk_buff *skb,
 	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
 		goto err;
 
+	if (ip_hdr(skb)->ihl < 5 ||
+	    !pskb_may_pull(skb, ETH_HLEN + ip_hdr(skb)->ihl * 4))
+		goto err;
+
 	ip4h = ip_hdr(skb);
 
 	memset(&fl4, 0, sizeof(fl4));
-- 
2.43.0

