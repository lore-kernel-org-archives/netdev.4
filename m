Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808986;
	b=k2n8Tmbb+KWn23z1SVB3WGufmZDCPCNk4Gwp1b0sp+BzrAbXwd18ybOXPfsv8mZ8S6XZ
	 zjcLfT5xx55cbiBNaQbk1zAxPof98FN5s1V7SRKPtx0FiZDfcLcvgGYZnS78WdgyPK4u7
	 wHBNNJB04bzgTXgZd2+NUJDkMvqn0xq/G1/B+vtDpxk3GykbSAQ4LB7dGwF4WYgzOSYkr
	 jOicI7ladAuMFOfizTCZXWnQl/sxioYRms6Eh8Ontn0QZTWLHoo1KD5TAEI5qIB2B0m9W
	 isvSKyTa0bIW9k3CatyTZhkO84Ryp13QWmzH9liKfto7kVce4iQj4b9C8Xgbq9bGsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID;
	bh=Q0eale0/wKc82rQGv5VMguoKnoXrn0zklsIv5NqHCT8=;
	b=xYlj/5ISaLYJPaq3jGTw0YL4avXfQ+HrH0tX3unEw2PiwgTeqS/YQBavxX94u0ECV/iF
	 PiaJSWdECdPh1n6fnGgctvx0mRpaeV5dkLY96B/tNC0aXa5AHcsTZzjBfVQBKowzFt8be
	 fqCxklMpsesu0DjEoeW0smuk2lKMvqhMpvGpsDE+qsuApvBpN13BX5m8E4xTFKHYkruKy
	 936zf/QrZuRSWu86VZeCo7UYfB5yFef7xf5hM6rO5Z21+38V/SAKIPzzfCBINd30V5YxD
	 FFOwOHceOPp7JVvNKOLf4eR/iKvDdXPPDU5/x/neAvgp2q4A1k9WfhADQpDoIyOUNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoB8JOnD;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE88606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 13:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE88606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoB8JOnD
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so79281885e9.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 05:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798808984; x=1799413784; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q0eale0/wKc82rQGv5VMguoKnoXrn0zklsIv5NqHCT8=;
        b=HoB8JOnDrr2m4h6OwM8cda0RruIHp+QkMPGn7QXk8mlEh7wfZf1PyziB1TBS7+45c3
         OYXwnbi1kPhOljd41ZlytMQN6dJpo8qVsq5KWjKo0cA8XuFScspAi0n1dW3OuEJ9xgTm
         hA9JlccOCZaJl+YagXVTyi7WFDmH0yLKIB9J20uOzVlinA5wUqCstdxop9pAS9yQ9uNm
         ISqYCIbRUr42kVGF4pzkVJ65hWCfADwJSZHFRC5xBC+nMn5PbmxNpFOAnNUbldobdhmV
         yfuZiPLsVsV3dHHR37eubBHbfuAv/lLT4Oz6XXB17c4UC40BAU3W6ERgRsXgEY0bU/6I
         xo4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798808984; x=1799413784;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0eale0/wKc82rQGv5VMguoKnoXrn0zklsIv5NqHCT8=;
        b=RJQDFJ7vVtWqIFjdoh62FMg7WKkLPBXDGnYFFG+3GAxSQ4U5av+/yc6lkBn4qva+V9
         HzM8nlLfLfOSWGajFOMBGTg6IXTeIa3MZQ5+AxwSBSrfok/7eX/gioFTq/mAUuW4ZdIp
         2CydZhZuhfifWOs8CYvAKL0AOWaRxGQfieBpoBOsr2+Mn0k7hsN1z6jw8iMOM6rtzXPc
         uXeGDz7LZibo4hirvnrwjVyklywc+tXZMjBz+rEypLw/fg9jHqjxD6CbKqkSWs2+Ua4b
         U6UiM3sDkmcosAlFIjxTC8avwsNR2y6L/oxjaImCGwuhwGxLVLhFuDWxCZsoUsLTcMiq
         Q0ew==
X-Forwarded-Encrypted: i=1; AL+hErFD/sVcMZqXN2hiw76hVnaHxpcR75FblirN6il/Xu3JNWVfeAObMNaNmMEq8kGL8N0LNIpJa68=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0KARj6EzDGR3dcyZntsWTRyvFup3SYvLqKGqZil0XdEMIj53k
	xgpZmtRcfIp7KkFg1GHPySkda+s0XtUJkOryqQoHlS29D4EUJUCyCwPP
X-Gm-Gg: AZFdTZcGcNBDPvQGqg17GNIko4NkknSo7yB700ceB9kiIvvx94rEbujakBmV4gFXOHm
	N+g/B0khQ9JiXjFMuCz8kI5a/FrRYiwNSubrRtqQ+GVnMUKtfHQrpPFVE8nXIvbo1S1It0d1/Fa
	feSnA19sE29Xwqrb7eQDIHh3yuTgBeFr1Iy472TROYOqyVQxqzh64VNyR8twXF0VurTKzioV7Tu
	aZwuayjc7ul4I67SjJ9XX+5y+jIaN1faHY0J/6QQp7UimHso6weaMhS3fM0J6qKPvRpTk7BO53L
	taTuQQyWMbjEnwDiFlRptGVjVT5g1VKRT6g64EFza0vNfq7yB+X/synmypIhWUJC3NDJoGamFH5
	gQU0WOgY/IXGRKkKUnZgKdrMzMJmZbPK/aM6Ca8DzzAtYuGopI7Th9CioSRMZqC/dASM2Zgs6HA
	8kGM3sTI5931C9FmrgMrUhCmU85P37UaZ1TvEnAY3ncZBR7TqnrYkdpf94XlpBlPIcK8GHZNspg
	fVKX7qD3TrzyCV4WmJi+/gboI0wCyitjx7wD+qSEwGQ4Q0EKkHL9Eezma6yy78OBsf57oh0wGta
	gIDok4xT4OONB79hoDOlZVJXPM04IJ3dCb+rObaahF2tpDbpH/UIFecDpFVTcC/pudl5F6+tNuY
	FEHG0GfkavJEag0WJhexDTfz7MViRNIwDL8h1HrI4izOpIAdilyzJSj5vgDsX/rUI2XtNHN8wt6
	fxLi+NlxWivTcQtWq7nD+jzOoX8QApOAI4nM0BgDJkbVH+cGlHaUQGxWSpjTbDcLXoxDKYq/XsY
	lJ8DdOhwQY=
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr514206875e9.20.1798808983806;
        Fri, 01 Jan 2027 05:09:43 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm76856924f8f.1.2027.01.01.05.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:09:43 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	bridge@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org
Subject: Re: [PATCH nf v4 1/2] netfilter: flowtable: leave the untagged pvid of a bridge port out of
 the flow
In-Reply-To: <20261228173811.3078484-2-julius@bairaktaris.de>
References:
 <20261228173811.3078484-1-julius@bairaktaris.de> <20261228173811.3078484-2-julius@bairaktaris.de>
Date: Fri, 01 Jan 2027 13:09:37 -0000
Message-ID: <179880897702.244594.8280532088377062508@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

On Mon, Dec 28, 2026, Julius Bairaktaris wrote:
> On a router with its LAN address on a VLAN device of a VLAN-filtering
> bridge, over switch ports that send this VLAN untagged, TCP connections
> stall once the software flowtable takes them: the replies leave the port
> with a VLAN tag.

I ran into the same problem with the in-tree mt7530 driver and tested
this patch on a Z8102AX router (MT7981 with an MT7531 switch) on
net/main 32e1a480465c. Both patches applied with git am.

Setup: bridge with vlan_filtering 1, lan1 with pvid 20 untagged, the
router address on br0.20, a flowtable on lan1 and the WAN port.

Without the patch, TCP stalls right after the handshake in all 16 cases
I tried: software and hardware flowtable, IPv4 and IPv6, with and
without NAT, both directions. 12 to 14 of 13 to 15 frames towards the
LAN carry tag 20. Without a flowtable the router forwards 109 to 125
Mbit/s.

With the patch:
- software flowtable: 155 to 162 Mbit/s in all eight cases;
- hardware offload: 926 to 939 Mbit/s for IPv4, IPv6 and IPv4 NAT, with
  one bound entry in each of ppe0 and ppe1;
- 0 of 2000 captured frames per case carry a tag, towards LAN or WAN.

IPv6 NAT is not bound in hardware with or without the patch and runs
through the software flowtable.

Three other bridge setups behave the same with and without the patch:
address on br0 with VLAN 1 untagged, VLAN 20 tagged on the port with
the address on br0.20, and VLAN 10 on the WAN port. No kernel warnings
with PROVE_LOCKING and PROVE_RCU.

Not tested: a switch that hands PVID-tagged frames to the CPU (MT7531
removes the tag before the flowtable sees it, so as far as I can tell
the new check in the lookup does not trigger here), an untagged VLAN
that is not the PVID, a VLAN on top of the PVID, 802.1ad, changing the
PVID under a running flow, and the selftest from patch 2.

The same case also works with patch 1 on a WE826 (MT7620), but that
runs out-of-tree MT7620 switch and PPE drivers.

The tests were scripted and run with the help of an AI assistant
(Claude); I reviewed the results.

Tested-by: Gleb Pesin <dormancygrace@gmail.com> # MT7981 + MT7531, untagged PVID on a DSA port
