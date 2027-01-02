Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856439;
	b=qlN2zYc/bkUXl1eXKL7qZ5VP0LNZE2LKW7mvlk6jFFInvPKnkvdAVUB6pfLpa8H1Xrnw
	 0vCN2TiFQBhc6hDj5YZuJZcuUkVAwv4i/LkoYzuevv/sBTqQOkAAX6SQD26MWxn6hV9/Z
	 9n4ratZRSnG1K9IhYeQfwQT/vki8dwQ/Ld5LylhrTCPh7+pOdiOBpEG1ZZ+5kAzvgvNS0
	 6ERxjEESj1CpqZDGVEX0CY1mArIEZCf4myhAY7pcdYSk3APuo1CB0LJtsPxSlGfeeYaGZ
	 WRWjsssOWbx5gXC49gbAbfFWunfI+dKmJ2g6oIfzWxs9lAG/+tPAwJcAkRLVlXeH6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856439;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dcAo0ghDAdg0WZcqXDK4i+Et9AnyKsa9WFizNlZtDg4=;
	b=kqOw83kom3V3aBcP6Ww3bYoV2GNtB3K0+q3YRBS1buAwhlY0K//rPP9AQJQE16UA53uY
	 XmXDQSBBmeeO/MxXxLwdrK6XKiC2cXJHfa0q4Rs27iUheP47i7u7wZWAkHv8cC6VNxzvl
	 hKXDzQIwHCbvYOMEtszfA/bwT9j1e7P1UkeOsOucPFkZYChnphRJIvH0XTFhGXoYcBAhs
	 URTKv5bcrW8K3m2bHAug8kVFcfPqJofZgGdZL+wKElF7OjBLxtmUsMtc8EgJ1DWDH10Nh
	 2QuPnobmdvWTzlmHYmjrIcSnkpjRol2SVGvgVyPUG1y6ciauuuSz5NBCkVzF0VadlWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=o6ewMLav;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF0AE606A684
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 02:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0AE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=o6ewMLav
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=o6ewMLavU0KvXeIZt7pTxiH23k1nq1eCm8Gl6p/hM0oXHEzsyjtHbrT+lk46KeOV2k9auTCo/IaBQ
	 KK2pJFPu7khB+3McPJj995/Hozmd+Oyva2WdkvhVfYxVSKyHv8am0Dbd4p7EPBv8ynFqKPdnd9Bo52
	 8DSG6dDrv2gjzOUE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b385ef3524-7a9ee;
	Sat, 02 Jan 2027 10:20:36 +0800 (CST)
X-RM-TRANSID:2ee16b385ef3524-7a9ee
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b385ee4487-004d1;
	Sat, 02 Jan 2027 10:20:36 +0800 (CST)
X-RM-TRANSID:2ee16b385ee4487-004d1
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Haoxiang Lin <1328216639@qq.com>
Cc: netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Tom Herbert <tom@herbertland.com>
Subject: Re: [PATCH net v2] ip6_tunnel: validate inner protocol before copying DSCP
Date: Fri,  1 Jan 2027 18:20:18 -0800
Message-ID: <20270102022020.101789-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_EEBE943AC4BB26A32C5278386132FF71D80A@qq.com>
References: <tencent_EEBE943AC4BB26A32C5278386132FF71D80A@qq.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on net (a3aa9c4fb370) in an arm64 VM with crafted packets
to ip6gretap and ip6gre devices that have "dscp inherit". With the patch,
IPv4, IPv6, ARP and VLAN-tagged frames come out right, apart from the ECN
case below.

> For a non-IP inner protocol, skb_vlan_inet_prepare() does not ensure
> that an inner IP header is present. Copying DSCP through an IP header
> pointer can therefore write outside the inner packet data.

The bigger problem is normal traffic. Without the patch, ip6gretap with
"dscp inherit" breaks the header of IPv4 packets, and with an outer
traffic class of 0xb8 also ARP (hardware type 0x0001 becomes 0x0b81) and
VLAN-tagged frames. I would start the commit message with that.

> eth_type_trans() pulls the inner Ethernet header, but skb->mac_len
> still describes the outer frame, so the VLAN walk done by
> skb_protocol(skb, true) and skb_vlan_inet_prepare() starts at the wrong
> offset. Neither the protocol they return nor the network header
> position can be relied on for such frames.

Right, and IP6_ECN_decapsulate() still depends on that walk. skb->data is
at the VLAN tag, but the walk starts 10 bytes later (mac_len - VLAN_HLEN)
and takes the EtherType from the inner IPv6 source address. If the address
starts with 0x86dd, CE can be written into it: 86dd:6020::1 arrives as
86dd:6030::1. That is an old problem and doesn't have to be fixed here.

> +	if (!(t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY) ||
> +	    eth_type_vlan(skb->protocol))
> +		return;
> +
> +	switch (skb->protocol) {

The eth_type_vlan() check isn't needed. The switch only handles ETH_P_IP
and ETH_P_IPV6, so VLAN frames are skipped anyway.

> +		ipv6_copy_dscp(ipv6_get_dsfield(ipv6h), ipv6_hdr(skb));

Also old: this doesn't update skb->csum, unlike IP6_ECN_set_ce(). With
CHECKSUM_COMPLETE, which I emulated on the underlay device, a changed DSCP
gives "hw csum failure" for an IPv6 packet over ip6gre. It can be fixed
separately.

> +	ip6_tnl_dscp_copy(t, ipv6h, skb);
>  
>  	return IP6_ECN_decapsulate(ipv6h, skb);

ip4ip6_dscp_ecn_decapsulate() and ip6ip6_dscp_ecn_decapsulate() are now
the same. One function is enough, and ip6_tnl_rcv() doesn't have to
choose.


