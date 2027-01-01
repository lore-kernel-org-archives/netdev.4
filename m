Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844375;
	b=hF110+WbmxN40KZsUvhdov5U6/9sh4VYKwdk5eOrqebfgzK+DRcXAMvP4WWYbdKaapao
	 VM8rCWIfe2IZXtSeAGdLIeQd9qvBVaFx9QGtpG8yOJXUXjnN1m0GcZU/OW2TarKm9txY/
	 SkI5ftTKTUSsFkR9HvqZukf2ZhJHlw2ar88Qc6fyUnxJBOXrhJnqgdD5qudMw78Z2f6+S
	 LLGx6ZtQY7kviLKX+Ns+W4/uxTRLdos7mhVK12fxUrJiR/0sIp2TJCdXNR2HeJaxV6l45
	 IslyU+T1F+YmB/QXCaPkNsiFRo2MmlXltRaYtd9C870IAkMvls47bxfgmR3SY0LINNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X5tYDQMaxl8sBSQubeUs3LTbyzij11pxN/r9kGjAnyc=;
	b=yi9nxKoGAWCgI2y6AJd4XNKsB1LCGKbK6cw7xxGrrmgAG17DeAS+HvbCs3FxQvSztWGt
	 PX/AeoapHpazMmPj7Z9A6tFS6cwA4BvxJu47TLzvQwoNhytHzqwWO0onCs3PsKuXjaiyl
	 MA//WlKSi+or86Ch4NAX/lqvr0JNMidRGw5y5A8iPjjaq0iaGE3D7OFCrPK2tLN8D9tic
	 JLt1CFkEt5gb7vE/ENNiUIeTEri0jD2oqa+aeF+baA1M65tTypL+lFe5KWAguk4WShLo2
	 ZG/xFs90pVtBfnp98smTyjAfTj6JGEycnjg59gK1QwqOi9B2PbbnsGXP0UI/G68zcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YTGE/xy8";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B380606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 22:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B380606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTGE/xy8
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so7530293a12.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 14:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844374; x=1799449174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5tYDQMaxl8sBSQubeUs3LTbyzij11pxN/r9kGjAnyc=;
        b=YTGE/xy8T9MYHZDdI9/rCJOgFre35p3LhcPhxsT277nYVDGkFrH1WVoWG5yDnZr0EK
         ybUKZApSXGQd9vc0SSwudJIOrc89D/4odoeoiYw2pcZWGiOJ10rvtfENs5EQoOQNVGOK
         ZGbzdRqpM9+skYSoM11q8R86Z9TkpOfloqYY6t5siqsefGVu2jXmy/o/YVssf48pRpHI
         ds8nqZD1vtVCWMWQxRI4kEsAJx1XQyhtHbCr/ck7jHvv08n+HyeHP2zBcBSxxll4/xKN
         NfT4e94j3B/p5tF7J0/fC1XFdzetdi2TdIiw4U+4M8RxsjP4LBM9+5EusZmZyfoe0mzl
         wlBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844374; x=1799449174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5tYDQMaxl8sBSQubeUs3LTbyzij11pxN/r9kGjAnyc=;
        b=duFBeUISspH+qfhIgY+GOzrIs5WGrZT43nHP2fDl8XCQ9WRK6DhNKrr5p54qUe3Opf
         Ohua7q3aHJmd1HBuVlMUOZ/rT2xUZesZxilq9OqGTE1dD01G5/Pi2pO5E3k9oKeawYmC
         H2Nkml/v/H2rVYCeyMgAvFqsA/YK173SctiB0fu1lDS06fXCfaWeQMOe+d1vvmZ7gFTi
         +fOlyL6BQSJTLXv1YGElg2CszHomVvzRgwSLUiFlaMsSqMPN+hm0fp15DZWW9T0A08oD
         +q8gMIz2p9jpcHXjbwyTR/YOnmdek/ceHN8Dvb4zcTxqGeCz/nnv/eEhrO4thEv2TnFP
         IR8Q==
X-Forwarded-Encrypted: i=1; AL+hErEa9L2+VBCHJ+laFjzbaDpUEUMdE0/mS1Nvy8uEpDF1fd+VjJPBVdlZExifIE1KCmWk68MtN/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYQO1kJgWl6Hu+q6FV9rJFyVekpYMcg5O+sSPnnwBro5KlNFd1
	3UhSvGeI/mp6F77PJaoR0vIuwme3NBG64ydfkTOcE5yxQMZ4gp8GkZ7G
X-Gm-Gg: AZFdTZeAV4A716s7kvDmVl5fCqmE3HFNSdwbZGTeuhWR4bddDg+pfsRNa+lHa1RnwQK
	8o6YzZ8ejZf3PYrXabs9WfVxZD1LDLYJiXU6MJ3ITEQqsK9LjWe9ojTvfqbMyByM4bmFsiYBo7w
	xskkuM7mv/RrFoJqZNe4RQa1z+xRDZ6pYcY5iyzwrDBkO8H0joXrKFfi415p1ZBqE5iDYuQQLv/
	MfQEeX3n/tfntwWS4pJbnGIfoElnuLFALmDMsgnujofQxEe+bUofcR4/0LuxH91vW3LBf+srjeG
	RuYIrTDwygCP2pgvn3NIZ5Jf7x75b5weN/XR9mRbKnPotppGacEewp+3u8ttHcVLSCJWnXQoWUv
	GCo+UU7yxBR1BdNKZJYXU20vJK+QX0J4aW2f53THGjjGu/8FyhxrhX54KBAEXtUK/XQMbp/x8X1
	26evCk1ZQbjldC8hWu6jWjQ1nsLWFQj1TpB0KDvZ5IRKCaYVm+MbWEWJ+0qB2KpDi+Y96vf6U0A
	uH0Cl1+prFOl0soSHHzmy73Fawt7KSbdsroTHGO2UMUvQVYNxx341nxIkD2VgdnzRdraBvbmY3W
	1YMbxOBbWrIX835s5t27UO1bwzMS9tOivcEqF+J4hMm5RHazI9gzidjEimrLYVij0f8=
X-Received: by 2002:a17:90b:442c:b0:3bb:96e5:4cc5 with SMTP id 98e67ed59e1d1-3bbbb7d8c67mr25975281a91.45.1798844373912;
        Fri, 01 Jan 2027 14:59:33 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm65150905a91.1.2027.01.01.14.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:59:33 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	toke@toke.dk,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 1/4] vxlan: drop the conntrack entry when the encapsulation is bypassed
Date: Sat,  2 Jan 2027 07:59:19 +0900
Message-ID: <20270101225922.1546-2-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20270101225922.1546-1-sbfmt06@gmail.com>
References: <20270101225922.1546-1-sbfmt06@gmail.com>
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

If the remote of a VXLAN device is a local address, the packet skips the
tunnel and vxlan_encap_bypass() hands it straight to the receiving VXLAN
device. With route short circuit, it goes back to the same device that way.
Unlike a packet that goes through the tunnel, it keeps its conntrack entry.
This has two effects:

If a packet has several such remotes, each of them gets a clone with the
same entry, which is unconfirmed if tc act_ct attached it on egress.
netfilter treats an unconfirmed entry as owned by a single packet:
nf_ct_ext_add() moves ct->ext with krealloc() and takes no lock. If RPS
moves the clones to different CPUs, the old area can be freed twice, or one
CPU overwrites what the other has set up. Here the helper pointer is bad:

  BUG: unable to handle page fault for address: ffe21c04828f0bd3
  RIP: 0010:nf_ct_helper (net/netfilter/nf_conntrack_ovs.c:34)
  Call Trace:
   tcf_ct_act (net/sched/act_ct.c:1118)
   tcf_action_exec (include/net/tc_wrapper.h:254 net/sched/act_api.c:1164)
   mall_classify (include/net/pkt_cls.h:360 net/sched/cls_matchall.c:42)
   tc_run (net/core/dev.c:4647)
   __dev_queue_xmit (net/core/dev.c:4781 net/core/dev.c:5046)

An unprivileged user can do this in a user and network namespace.

If the two devices are in different network namespaces, the conntrack state
of the sending side is used on the receiving side. A "ct state established
accept" rule there accepts a packet that is only part of a connection on
the sending side.

Drop the entry, so that the receiving side looks it up again.

Fixes: 9dcc71e1fdbb ("vxlan: Bypass encapsulation if the destination is local")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Drop the entry in vxlan_encap_bypass(), which covers all its callers. v1
   missed the route short circuit (Sashiko)
 - Only drop the conntrack entry. v1 scrubbed the whole packet, which also
   cleared the group policy mark if the devices are in different network
   namespaces (Sashiko)
 - Decode the stack trace, which is a new one from the short circuit, and
   move the note about the AI assistant below the ---
v1: https://lore.kernel.org/netdev/20261229072014.143-2-sbfmt06@gmail.com/

The mark still crosses the network namespace, as it does without this
patch. The group policy extension needs a part of it on the receiving side,
so it is not as simple to clear, and it does not corrupt memory.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN, on
net main and 6.18.71.

 drivers/net/vxlan/vxlan_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index cb8c8e1fcc0..c998d424300 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -2302,6 +2302,7 @@ static void vxlan_encap_bypass(struct sk_buff *skb, struct vxlan_dev *src_vxlan,
 	unsigned int len = skb->len;
 	struct net_device *dev = dst_vxlan->dev;
 
+	nf_reset_ct(skb);
 	skb->pkt_type = PACKET_HOST;
 	skb->encapsulation = 0;
 	skb->dev = dev;
-- 
2.43.0

