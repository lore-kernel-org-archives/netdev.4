Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898532;
	b=AGlQnr3bwgXjWD+h7mZdmbhlxDZUvIJaYrZwzin3qhXT/YHD5lA/l0mSpqHZ7TUDVLFs
	 hF/8VpA72n3Rq9d9foiEl9w8NKXRjkl63SQd8hm4WhROxn0yWTm6Za+g0epaxmMN2xw0C
	 O1+CgCUy/0GhZGcZf0as2wcVhNt3DZj+rGZ9T+9ROT75iPXjgB9U9UCi4Y7LrdfzjFssW
	 qFNcbY+WHqr89tz6zTKbRAF0VoBHSlEDDRYxWWcYbveDflm1cv2zvdC8GS/spOzTYLZeg
	 QbQAPEjtsgon3u7mBotoC4tGBY4w12Wf00frb5oWmaf0HcoRd8fIZfJyhF6/GdEGYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BGsNzXG4mGeRR4LFUbMSyr3JMuFn8Hviz1KQIugumgk=;
	b=HImRcojMy8HF+t0ZkeJNmCmTMtb2JkHKIhdWEKQfIHs/qr3LSFCP9wq/vqqlJL8JZhbU
	 VBS1kMOE03NDECkrzh2jozBN0yLFITYMFi47yMdD1Do0qtAOM/VxmSeytm+WZHmtKb8SQ
	 OIji4/yHWED/fOCMai5f3Cf6iA9HX+gyox4WWdKsPmVGTmioU0tDvbnSLy/ni39wYZlSc
	 f7Mfx8+Tk9moCIY9+fAB1rs4KtlsHQVUdidgRTjOBvP5ApyK5sBvqKYZHcVoB13JNIGMA
	 lUMgIpY1fDRHQCjgGD4ep+B0XElCRJroj7oSVb6WjpTdWxNQNXHBaE820F6bthqPWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=OeCc8tlH;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0989F606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0989F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=OeCc8tlH
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so284113c88.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 16:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797898531; x=1798503331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BGsNzXG4mGeRR4LFUbMSyr3JMuFn8Hviz1KQIugumgk=;
        b=OeCc8tlHMmmDA32t6sedvsd0qwJjJM8oOaGquHTyZLIKauF48wDsZqP98/HKNSeGgf
         j7h+TRmkyJLz2izE6943L/ZUDp+K7BynrtTbI8aGW84MXqNchv2FBGUgo++PGoeyLDzz
         tcbb+oyo/yYhrl/HUcDUs+jZfF7WuxXk0qePWi+i7Fj5VcovmGWUVw0WYZsUMe/xlu9G
         3vOWZY1JhrzWRlFl2CFSvoQ9BFLJsYaVguYEifEgCkbGFTHmKtRIjKBmI5JNUi8h2v8l
         f2g7wTy7Nv15yyuD4/ETV83ATQ6Lp5EMLQfyI5i8Lq7ucpy51u5xzyzdg3+WQBnh3bRu
         x/+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898531; x=1798503331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BGsNzXG4mGeRR4LFUbMSyr3JMuFn8Hviz1KQIugumgk=;
        b=r9zmFQ7/GPPnGDG+pY/UBBE9sTAt7XjBEmZCPcDv2gmBPFqews7HeBqE2SwDJkb7Yc
         H6KmXADuCcGz1jwKfXgZBsbUYxy8VJ9fpdg3ve+maImZXNFPBmHdII51jZZOkpGF7v6z
         OVKRDiDl3AOy8FSGnbBtbNBuH8y3FmJmbKoQrXphdU+qqd8b/81s0nNCk27f5dpgqwAB
         UiGKN2SlJwMCX5kXl8z5sd7oViG3ZuP7jSbpE1RJsHlawknWY2omZFYA8nzYzkSY3hRC
         fvE6oy+C6UzwNckMC3WrYO9W6bRcJZCoV3zVpWODX97tygLrmc/u6EgyvqudYn4O9bjo
         tyuA==
X-Gm-Message-State: AB4q+uELfGQAyCtSSBPIlXm56G0WfM3sXy9wKREQGqa2HqQHR9Y+VJst
	nfCa7N1SoI2V4AyqGz2eXWBwyeaTvUUbIKxpvYFLeWj6wEdCMB6fjM/nVH1T3KpV8A==
X-Gm-Gg: AZFdTZdfWkNn+SSH375uKtzw4DE94q6FDYOjKyKYxV0aO7DtWGe5iLbRqYxm8JmxaOI
	LNSKj5bOM+H4PbRYSKoPkUNA4/SPY71qhHj9gXRYjgu0CcSz86VZ0nwMQNg1mi+LARiMJcF4w2X
	sD/OPLMCtxVxwQKWOXLgCi2xx5GTNNuCMqKrpXfvv0Nv5vLCwkKkxWdoDD6ovJ7CWYJc+HBcqRy
	bsEFEAMSARjv+Pdjt/CnlBpQkwIN7jUPbZMwEADj7kMdJ62b5QzA8tptm9pjajN5zMoHRu08A4a
	bEG6k9VWCpiVLUb14Frc2FYGy8Rv0NEA74TlNJ5AdX64NzaOrIzLOBINwcK6fSW4zx03ifzZW0R
	dH+Yk4sFTs+N4rvyAD0Ho7XCeDS6GHB/c+OuZYSPHgzjIsm1Q+TeOOlfasN2H04ECVCXUZLj/iP
	/l0lshYOdVXa2oHeAlfmMLkGPzK8DeN0jx98TOqp6G6Ik9hT91Z10DVzt6F1J9DF6bCwcfEVtKb
	wJG7FN6l+s0mkVAFAEVN8eSKa/4uUy9SBRny94VTSRU4c1/fIoLVEAdUqjdVHJwdvmz+/uElHXd
	DBkWCedZIaSlQEyAFNnrggYFf3tlDbLLNN6D55Uia3ufEW1wKPB71vdVGA9pMQRY1xYb5AaiF9Q
	ZRIaLzzW7Oya5
X-Received: by 2002:a05:7022:b151:20b0:1b6:2c3a:ad25 with SMTP id a92af1059eb24-1c9b5de405fmr273876c88.8.1797898530951;
        Mon, 21 Dec 2026 16:15:30 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm27741781c88.14.2026.12.21.16.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:15:30 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+f777b57e052ecd7e@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] vxlan: cap the headroom inherited from the lower device
Date: Mon, 21 Dec 2026 17:15:22 -0700
Message-ID: <20261222001522.2075833-1-xmei5@asu.edu>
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

vxlan_config_apply() inherits the lower device's headroom without a bound.
Stacking vxlan on vxlan is limited by MAX_NEST_DEV, but a bridge moves the
value sideways: it pushes the largest port headroom onto every port, and
veth mirrors it onto both ends of the pair.  A vxlan created on an enslaved
veth and then enslaved to the same bridge therefore feeds its own lower
device, so needed_headroom grows a fixed step per round with no nesting.

Once it approaches 65535 the 16-bit skb header offsets can no longer hold
the reserve it asks for.  skb_reset_mac_header() and
skb_reset_network_header() then truncate silently: packet_rcv() pushes
64 KiB of unwritten skb headroom to an AF_PACKET reader, and
neigh_resolve_output() passes a negative skb_network_offset() to
__skb_pull(), whose unsigned int length advances skb->data ~4 GiB before
eth_header() dereferences it.

Cap the inherited value with ip_tunnel_limit_headroom(), which already
guards the same computation in ip_tunnel_bind_dev(),
ipip6_tunnel_bind_dev() and ip6_tnl_link_config(), and widen the
accumulator so the sum cannot wrap before the cap applies.  The hint need
not be exact: vxlan_build_skb() already calls skb_cow_head() with the
headroom each packet requires.

  BUG: unable to handle page fault for address: ffffed102543c001
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Not tainted 7.4.0-rc6+ #32
  RIP: 0010:eth_header (net/ethernet/eth.c:86)
  Call Trace:
   <IRQ>
   neigh_resolve_output (net/core/neighbour.c:1632)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   __ip_finish_output (net/ipv4/ip_output.c:296)
   ip_finish_output (net/ipv4/ip_output.c:324)
   ip_output (net/ipv4/ip_output.c:437)
   ip_local_out (net/ipv4/ip_output.c:131)
   igmp_ifc_timer_expire (net/ipv4/igmp.c:870)
   call_timer_fn (kernel/time/timer.c:1749)
   __run_timers (kernel/time/timer.c:2375)
   run_timer_softirq (kernel/time/timer.c:2406)
   handle_softirqs (kernel/softirq.c:669)
   __irq_exit_rcu (kernel/softirq.c:786)
   sysvec_apic_timer_interrupt (arch/x86/kernel/apic/apic.c:1062)
   </IRQ>
  Kernel panic - not syncing: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: 0a35dc41fea6 ("vxlan: Add needed_headroom for lower device")
Reported-by: co+f777b57e052ecd7e@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/net/vxlan/vxlan_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index d11028b37472..d3e219d8104e 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -4020,7 +4020,7 @@ static void vxlan_config_apply(struct net_device *dev,
 			       bool changelink, bool lowerdev_changed)
 {
 	struct vxlan_dev *vxlan = netdev_priv(dev);
-	unsigned short needed_headroom = ETH_HLEN;
+	unsigned int needed_headroom = ETH_HLEN;
 	struct vxlan_config *old_cfg;
 	int max_mtu = ETH_MAX_MTU;
 	u32 flags = new_cfg->flags;
@@ -4061,7 +4061,7 @@ static void vxlan_config_apply(struct net_device *dev,
 	if (flags & VXLAN_F_COLLECT_METADATA)
 		flags |= VXLAN_F_IPV6;
 	needed_headroom += vxlan_headroom(flags);
-	dev->needed_headroom = needed_headroom;
+	dev->needed_headroom = ip_tunnel_limit_headroom(needed_headroom);
 
 	old_cfg = rtnl_dereference(vxlan->cfg);
 	rcu_assign_pointer(vxlan->cfg, new_cfg);
-- 
2.43.0

