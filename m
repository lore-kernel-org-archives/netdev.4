Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577046;
	b=fg5NSLYZv919l2zWDW8SQbCpjttW54ymr7cYyutyTnpYB0VNYnpcLTUeMWC1DAwKJl25
	 FLiEcOFYBhorgFuwDjDGaLbfaUo/xOgrLm4TVhi89vnJkRlv0CA5QaCDibyZDVLQXczTe
	 oAh5D/bnOSXBKRmzshldv+YYCcwTaPJbHleNZhA95MX7AERghry9gH4zEmoxJkXsLMjiX
	 gXA8jEZdhfGDUxyKWIuwjGBouXH0zzZQMsU+HT3Cff52E9qWgzCSx3ZQBJhAX/mpBvVmA
	 HB3ocvE6DHdeUK0G+Pwp0lm5VTfTlhp03Mq/brSMx9DEjgue65p2rbTAZ4DPZcW1cIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
	b=V4l36vgprv0+LEY8ENr/itszxhOdF+49C9Wl+eFxgZuFQhb5FTGEUBXmbBsxImZvYtSh
	 NF0Klm1z78oG+AtT6nGIOvADb3CFS2qLUSPAtcTdRnkAtujPhVXw+w2bhmphUhF3W6+Fr
	 it71dx2Ka0y8c7snK95jgCxa+utxZbKBn8cKieWsOAuJBEAS3KiseLWCUkfAAx4+7lSIo
	 zVqaf9OIv/rZgmjXfSMVQWLhyjKjD3/eiiwjTY2x8VTWdoNtWJHpdJLt4wfiD+Pt4hwpM
	 zVs9uXCIvG77fzyqG6kGvVsEuGoLfjBXd2Xb3nnpt9dxv5iBIbgq+TzF6dzJmEfpi3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=sQF6kPHn;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817DD606A6B9
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 817DD606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=sQF6kPHn
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so2464574c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797577040; x=1798181840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
        b=sQF6kPHnhxUld2qBtovFdo6+S0vAEdk3LCZjhWSIqRMH7bOsT12N63kJuCWD04p1IN
         FdPIOY4iTLHZFkX8F239hqUsU2tXVRenBAN6R4yb8ywaNBJ5E2UhPNAvZgL01nt0Osh+
         f4xhZv9+yAHBoOrttR7lwbm0dJDtfduq/qi+bByzDmFHFVeU3qrTulnvKyXc2gzgqjnY
         IqXaNrNkrAVio4Nr1hvMqOTUwKy4NDUg10/aHrLbPGkmW/ci0VA46SG9/p8Fbvlop9/h
         jLOi/WdgGvcNANVKc/J1RMqvExvvx6vcxqYlgTos8nI67jH0Ir/tqUC+ipI+MBjmWmd7
         xmUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577040; x=1798181840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
        b=0QkOAIcjDEjMkhhm1mZYxEuR0B4MQaVTT70nET4cXmE0fQjfCldeR+OnVPg5/3Kxmj
         JNS2kQ1h/JlHAWizS0aQRrH0bGRTZfEq5SkCK8BeLNKGFTryoXKNBssKDfS9WXHDF5jR
         hB8TlRWiEuaUeHozz34RlluBwbAp4I7FIC5vidoQZPnzegTjPUdNa5nQD5VQbri9Cm+k
         oY/3d8NiVcVI/qiKookh2Qm0P5oObGLZVXti3HXUnbwos2pzJwwCjBy/pfx+nvpU0Uzg
         HLFUbSIW8NdkBFpu1Wp/zdLgklR1R8whNOlLeOiJjQUlkE9fyw5YySJo7QUiCjcmtOpM
         s2QA==
X-Gm-Message-State: AB4q+uHnkvhL5HuljxP/rUEulWUOizgD/pM3E++uS8rMFunlKZBRZEJm
	IoY1i3hIdzG1/2HfVWBkGefZ79AcrjS/NhFEw/6qOtXLCXOzRpyCb1ydURuQyyNG4WwXmqhX17s
	yhURsvD+c
X-Gm-Gg: AZFdTZfMEehYAQwdyG5bGii0XToXRckQiWwjhugfjZAAj3jVA/vfARr5r/WZvV8M6hS
	3b3g4AKGBqivyvkKr/xr9ZfnArN05sJTou1n2Ikspy5xervSUe2F5PRLfpjDZ/TRMwybJBBqwjn
	/Psim9quao+6aQ/t8jtSRbY9KLPvDOx8OayOAtTlrfOw/iZvUILl32oraVszqkLi5Cj3K2xnFLR
	HQIiB4Lys7cOCbL80mC9ZfhABd3v3863sqbBtQZXCvHNyXtc1o9TrW3cmpxVwA2jaWugppwyG9z
	fkH+5VwlTyrGORjJGjGBTU2MbqhVHGx85BEqP87wW80hnE4YlAT3EjnqX/ltgTcsuN5mcqKZm5T
	tLK+K9LK0K8ygR/ZsFHwd3EV0FEv1UGQTG86e4ZIPFOy2Tayz2xiV6e/Lx4W9CydYwbmsXBHS5H
	i/WII1/reqvbvJQulzNdfnyxHzHLxyeN/Ruyq7l9pYbCHSvt73Bki5ocHlszn+Zc9JivODovqDr
	a/ghttSpRv+Dttutcg1FyQIjgIC0QLSm1/7hebcQ+C7QkecFoggdVU6PuRm/cjNpIZ3X+5NL2ZJ
	JgsCZlZtq9exp0g85TNiR5A+UChZP11jzf8tWFn/W3Fn4n4eJ9Gg2I3RVu1BFojaqNZjhKlA2VM
	6fJmM6qWvvhXQIwVgKtj9ee+26zh5SzJ1
X-Received: by 2002:a05:701a:cc0f:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1be985ba153mr1063264c88.6.1797577040457;
        Thu, 17 Dec 2026 22:57:20 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm24220548c88.4.2026.12.17.22.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:57:20 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+ea8c0b8f07b41260@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: interface: cap the headroom inherited from the lower device
Date: Thu, 17 Dec 2026 23:57:11 -0700
Message-ID: <20261218065711.483203-1-xmei5@asu.edu>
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

An xfrm interface copies the lower device's needed_headroom verbatim in
xfrmi_dev_init().  The field is an unsigned short and xfrmi_dev_setup()
leaves hard_header_len at 0, so LL_RESERVED_SPACE() can reach 65536 - more
than the u16 skb->network_header can hold.  skb_reset_network_header() then
truncates it to 0, skb_network_offset() goes negative, and the unsigned int
__skb_pull() in neigh_connected_output() turns that into a ~4 GiB forward
pull.  __skb_flow_dissect() dereferences the result.

The lower device is attacker-supplied: netkit takes IFLA_NETKIT_HEADROOM as
a bare nla_get_u16(), so CAP_NET_ADMIN in an owned user namespace is enough
to create it and the xfrm interface on top of it.  A VLAN on the netkit
device launders the same value through a device that does not set
IFF_PHONY_HEADROOM, so honouring that flag would not be sufficient.

Cap only needed_headroom, with ip_tunnel_limit_headroom(), which already
guards the same computation in ip_tunnel_bind_dev(),
ipip6_tunnel_bind_dev() and ip6_tnl_link_config().  The adjacent
needed_tailroom copy needs no cap: it only sizes the allocation, and
skb->tail and skb->end are unsigned int, so a large value wastes memory
rather than truncating an offset.  Transmit still expands the skb when a
packet needs more headroom.

  BUG: unable to handle page fault for address: ffffed1024448000
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 0 UID: 1000 PID: 201 Comm: exploit Not tainted 7.4.0-rc6+
  RIP: 0010:__skb_flow_dissect (net/core/flow_dissector.c:1215)
  Call Trace:
   <TASK>
   __xfrm_decode_session (net/xfrm/xfrm_policy.c:3525)
   xfrmi_xmit (net/xfrm/xfrm_interface_core.c:570)
   dev_hard_start_xmit (net/core/dev.c:4088)
   __dev_queue_xmit (net/core/dev.c:5104)
   neigh_connected_output (net/core/neighbour.c:1665)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   __ip_finish_output (net/ipv4/ip_output.c:296)
   ip_output (net/ipv4/ip_output.c:437)
   udp_send_skb (net/ipv4/udp.c:1200)
   udp_sendmsg (net/ipv4/udp.c:1481)
   __sock_sendmsg (net/socket.c:798)
   __sys_sendto (net/socket.c:2281)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
  Kernel panic - not syncing: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: f203b76d7809 ("xfrm: Add virtual xfrm interfaces")
Reported-by: co+ea8c0b8f07b41260@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/xfrm/xfrm_interface_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..9c06d420e336 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -791,7 +791,8 @@ static int xfrmi_dev_init(struct net_device *dev)
 	dev->hw_features |= XFRMI_FEATURES;
 
 	if (phydev) {
-		dev->needed_headroom = phydev->needed_headroom;
+		dev->needed_headroom =
+			ip_tunnel_limit_headroom(phydev->needed_headroom);
 		dev->needed_tailroom = phydev->needed_tailroom;
 
 		if (is_zero_ether_addr(dev->dev_addr))
-- 
2.43.0

