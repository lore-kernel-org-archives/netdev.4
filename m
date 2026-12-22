Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908992;
	b=tcOCnB6M+RETmhoiMbCDM4w3lXOcYqagCFoEZVT1lMYmNeOS6Uh7cu+2+hkuJqTKjYIi
	 bm/v1XA89jL+Y1Hyoei96k0T63LP7kHS8kvz80FbDvkS31DkBZcNBLgdKU5dp58zqQDqR
	 0IAZur705zY/ksix9J+/F1j03Wuw++D9krm8h+xOpe/JoTMEmKvCfgnfxlY9IEa/T07Wd
	 dsnd6QBIgK5i76dmkE8N/uVa7+eJWUD8CsEU7qJW2TQeMHpHaNa2Do/TIjUBPftSqqK6S
	 w7Is3EqaUoGJRYLdjXVZCD8LIKMxwDvzveaQTNcLbCs3BZuW0PZmiU6HGPRKnvwnpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908992;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SSb0G7fdm5pTvPMGNgx/oixg6QVrsu0RRHqJVEYXFro=;
	b=p+BoI8STcq6kyRVdVr1I4a8KJ5DLJ9bsL+KEyA2NcUGea4mOVIReDEImxm0jWrZTT/Mr
	 c4zEcpLooQ+uVDXSsUnN+0uZgyHM4VRxlgjZowIGP9somzAP0Khz39rC98FShDGRjzbih
	 yvV/pALQoHz7foG6IbAmXGKtkDi+n9CD/6RRjCfvZbBCduXLo0wReuRQHPMAQ3Lk5cerh
	 h6EoYDlA58naZtJkIsWuDcAA5m1jMiL5+z/gHYYsExGqzXrc8GwJM6Tn9v0LlwOgLIeu5
	 5wdabE2gr3D5Wo+fVHKVBQ7d0zHP3PPNBcyPFURvbaIeFzMbcX249xpgaSwCBYrVjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="N0/vx6om";
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DE3606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 03:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50DE3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=N0/vx6om
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797908988; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=SSb0G7fdm5pTvPMGNgx/oixg6QVrsu0RRHqJVEYXFro=;
	b=N0/vx6omCh5OJn8HFQmeWPEjOKJ42/T3J7g3kYjhMKaB3gFSff1aVJ0np3MfUWOeh/cwfEHL3xn301/ui3Sf7Oj7ALWS+j0DrEPt4ikqIcHhDEYltBO18vuxvwCXUF4KipKSP93u9X7lqS76wnLUt4V8m1ZlYMedt3eFeO4i/Zo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=dust.li@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XI0wUrC_1797908987;
Received: from localhost(mailfrom:dust.li@linux.alibaba.com fp:SMTPD_---0XI0wUrC_1797908987 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 11:09:47 +0800
Date: Tue, 22 Dec 2026 11:09:47 +0800
From: Dust Li <dust.li@linux.alibaba.com>
To: Wentao Luo <luowentao077@gmail.com>,
	Hangbin Liu <hangbin.liu@linux.dev>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jiri Benc <jbenc@redhat.com>,
	Fernando Fernandez Mancera <fmancera@suse.de>
Subject: Re: [PATCH net] vxlan: fix NULL vn6_sock dereference in igmp
 join/leave
Message-ID: <aynp-wOLBokgF_Nn@linux.alibaba.com>
Reply-To: dust.li@linux.alibaba.com
References: <20261218115225.320275-1-dust.li@linux.alibaba.com>
 <ca31d880-7ad0-4432-9a6f-ce6e4c1dac0e@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca31d880-7ad0-4432-9a6f-ce6e4c1dac0e@gmail.com>

On 2026-12-21 18:06:35, Wentao Luo wrote:
>On 2026/12/18 at 20:52 Dust Li wrote:
>> When the kernel is booted with ipv6.disable=1, AF_INET6 socket creation
>> fails with -EAFNOSUPPORT. Since commit d074bf960044 ("vxlan: correctly
>> handle ipv6.disable module parameter"), vxlan_sock_add() tolerates this
>> error for collect-metadata devices and falls back to an IPv4-only
>> socket, leaving vxlan->vn6_sock NULL.
>> 
>> Such a device can still be configured with an IPv6 multicast group, and
>> vni-filtering devices can have IPv6 remotes per VNI. Bringing the device
>> up then dereferences the NULL vn6_sock in vxlan_igmp_join():
>> 
>>   # ip link add veth0 type veth peer name veth1
>>   # ip link set veth0 up
>>   # ip link add vxlan0 type vxlan external local 2002:fee1::1 \
>> 	group ff07::1 dev veth0 dstport 4789
>>   # ip link set vxlan0 up
>> 
>>   BUG: kernel NULL pointer dereference, address: 0000000000000010
>>   RIP: 0010:vxlan_igmp_join+0x41/0xe0
>>   Call Trace:
>>    <TASK>
>>    vxlan_multicast_join+0x72/0x200
>>    vxlan_open+0x9d/0x100
>>    __dev_open+0x117/0x220
>>    __dev_change_flags+0x182/0x1d0
>>    netif_change_flags+0x20/0x60
>>    do_setlink.constprop.0+0x314/0x1280
>>    rtnl_newlink+0x89c/0xc90
>>    ...
>> 
>> vxlan_igmp_leave() has the same problem. The transmit path already
>> handles a NULL vn6_sock gracefully; make the multicast join/leave paths
>> do the same: fail the join with -EAFNOSUPPORT so that bringing the
>> device up (or adding a VNI with an IPv6 remote to a running device)
>> fails cleanly, and treat leave as a no-op since no group could have
>> been joined without an IPv6 socket.
>
>This overlaps with an ongoing series (v2 [1] took the same approach,
>and I just posted v3 [2] with you and Hangbin on Cc).

Sorry, I didn't notice that before.

>
>Failing only inside vxlan_igmp_join() leaves two issues:
>
>1. In vxlan_multicast_join_vnigrp(), when the first multicast VNI join
>   fails, vgood stays NULL so the rollback loop iterates over the whole
>   list and calls vxlan_igmp_leave() without vxlan_group_used(), which
>   can drop active memberships on a shared socket. vxlan_multicast_join()
>   also leaks cfg->remote_ip on vnigrp failure.
>
>2. Rejecting only in vxlan_igmp_join() lets newlink/changelink install
>   an unusable IPv6 group, and on RTM_NEWTUNNEL leaves partially
>   committed VNI/FDB/remote_ip state (while vxlan_vni_add() still emits
>   RTM_NEWTUNNEL).
>
>v3 addresses those alongside the NULL socket checks. Could you take a
>look at [2] instead?

Glad to do that, I'll drop this patch.

Best regards,
Dust

