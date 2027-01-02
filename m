Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880680;
	b=JG6zERXtR4Jlyp9tGHWQgE8ZwipVdR5rv3ied7MNQhTue8Hdl1LTiQqnOK96Fbo5vkKh
	 1vdkp3cEaWT7ppyH/DvcwbEqsJUZUV4AS//ZJVh4y2debzzM8MpaNK8PaVmePvidCh23m
	 aF8yQOwV6IhK+dVOdSRwShIFlOwuk5ITmntIxTAqm33RoqfnL/R+Q/7sHbQ6N5oz1CFnf
	 6mZLLgyrVnkkOfLayaSEj2jbQQdTD85tPCx07ifxK6XCroAUE0JT92pPTsaIxjy5HbqUn
	 MmGpYKWAHs1GWWPsagPQsXY8Ej0iEBDMz1Yszov+XduhGhatzEt52wGQBY3QXUC/l1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880680;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 Date:X-OQ-MSGID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5EFRYgww3wF66RBJ+mioVgxLInIUhCj6Khwo0a3myEA=;
	b=YzYXF84DcnukGYVzZtHsPc+MFxOSyN2hF5ka8fImOYjj2t+4V/ehdfkM2yWOBS5urvKq
	 ngO25+DBiS4UKamyN9TPbJvtWeKm/sPqou+7Q81ogJR27GxhiO5/96Hl3AmgRSJ9RZfdp
	 hRScGbIoqmwsXtQW9z112UGXDh61k8Xi4hf/dwYWxNS6I8oBg4g9X6OHhEsKtCf2tx1uO
	 nkVkloQKxYe8qARnvig4m4bCvRoOY2ghle7IzDu6iwVo/aDMCyflJtQltH1cY8QZLZnAd
	 C61kFGZb+tGWkSNj4sQKIguwYmqfx8hr/76P6RSI1pqP3Hu/g+N39nX9OF3o2f4+d2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=QamX1peY;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86332606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 09:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86332606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=QamX1peY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798880672; bh=5EFRYgww3wF66RBJ+mioVgxLInIUhCj6Khwo0a3myEA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=QamX1peY97/4MHQQ71T2JYBdoifyEgM3dMF/AgNxUr/yDcMtkSLB+/RLv5VPQPWoc
	 07ui17LPtjmr2lcYPyBehLqNPkJ+DaceyTwy9UFJOaN5ESjXTqgZzpgyMi7c9D4vLF
	 BrLTV1Jp4CGdRMsC7kklq+y4YZJc0Jh5ZaiWKItE=
Received: from martis.localdomain ([2409:8a0c:227:5940:8be7:938d:3733:102d])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 11A34684; Sat, 02 Jan 2027 17:04:26 +0800
X-QQ-mid: xmsmtpt1798880666tno8jinlc
Message-ID: <tencent_0F74201E30F97FB1CD8303F3F32FC1D6A605@qq.com>
X-QQ-XMAILINFO: OATpkVjS499ujgVPpIcRVvuNlb2UrTo11d46oaDGc3KVJMqywXibSsavCvkhKj
	 HBiCD+vygegD8SXRPLnEutzPvlz7DguRHkrYfwHNK3QgKNkLLqm3nnnr05dxPVJiUXpm9s2MrOQF
	 Oi4kZdSPgCNRNFjlsDLKZlumOkNCz+QXe9E/0F3LHjTYKzLbtEHZ8Zv9Ur0DONCvhnJF393gcMdG
	 xaXgw5UO92MnsjzSWIQ+a24igPIb8Y3Eo+55mZi8Mji0Rp0IbHaAlWObXcPf9PM0zte7UwoPhYXn
	 CBfOpWP1xRd4u3XFz0FWNsNK4lvsR14musbPCBZcgKwOPctzw1ewugc7jeyimKRIvZaN1qEtqjiZ
	 eB5zmNjM4U0xQ64U+jNjSTqy740HNpiuFHowOyREmADLt95BSURHQz0+Y33qJx928MqU/VjCUeR3
	 sLmeUMHz5rCS7ydUfwLdIbrtSR/00Mj82qQuaFjCc920k79r5Uwc2Z9+H8/SmWjYarHyVNJafhtO
	 5IvvZIFNm8IILnaavdonTuUUnJ90ioWNd3xjX6mKE2Hqf5oJS1DuowR3WFNS56hOow1gl+iLqg7t
	 MwceGH3kJKbDnSz9IEuKT3j84lfS6KlxM77SWj/KrpYt5vjCw9aMIzgpaTVQ7PXOph3BVnJSclL/
	 MciRNrYrJpBQ0+0dhcEBgZ0dbeF7WTjji8pmePi7lqp7g1gqaSZX/72I7w0cLuf307auNOl+1ogU
	 endg5/u9y9fCyA+bv7QB29d8vd3zVHzwLl6PModFzUx1ed/GTc85jZjDlhd1ONCyW3/idiTlOvVu
	 7XzsiRjjCTbyhaI00GOwuleyHOFaa7Y80Yepg7Za6r7wggAtlkzCe5euS5KmjMjMR0hJGOg4KmEC
	 9DdrqHGpsYaOr3jAMOrqdgq22x66h9m9hXQWqLgnAY306MfMLHPjzlGonzytuo7+UkE1i2cRzyYj
	 kktRc0be4Csx9Jp1yNSJ7vA3PD4qVLuC/2dGP0TU4ZkC8Blk/vurZMuRjikC5JnkRcTmENJMSpZj
	 qMx8VCEm/e9bXwVqTZ4bdYiKqATAfH+3Psiwf7Lnnu/x5fFJUqJHn10ZvdyAkC2pNCINZZJH3z5Q
	 c0OhHseJNxLJNFcyO1TTS5o+CFD5b+Wqi8dBKg
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Haoxiang Lin <1328216639@qq.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, David S. Miller <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Tom Herbert <tom@herbertland.com>
Subject: Re: [PATCH net v2] ip6_tunnel: validate inner protocol before copying DSCP
In-Reply-To: <20270102022020.101789-1-yanhaishuang@cmss.chinamobile.com>
References: <tencent_EEBE943AC4BB26A32C5278386132FF71D80A@qq.com> <20270102022020.101789-1-yanhaishuang@cmss.chinamobile.com>
Date: Sat, 02 Jan 2027 04:04:25 -0500
X-OQ-MSGID: <179888066594.8289.650245659377424516@qq.com>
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

Hello Haishuang,

Thank you for testing v2 and for the detailed review.

All three points are addressed in v3:
 - The commit message now starts with the corruption of normal traffic
   on ip6gretap/ip6erspan with "dscp inherit" (inner IPv4, and with an
   outer traffic class of 0xb8 also ARP and VLAN-tagged frames), and
   then describes the out-of-bounds write for non-IP inner protocols.
 - The redundant eth_type_vlan(skb->protocol) check is dropped.
 - ip4ip6_dscp_ecn_decapsulate() and ip6ip6_dscp_ecn_decapsulate() are
   merged into a single ip6_tnl_dscp_ecn_decapsulate(), and the helper
   selection in ip6_tnl_rcv() is removed. I added a Suggested-by tag
   for you.

The two older issues, the VLAN walk offset used by
IP6_ECN_decapsulate() and ipv6_copy_dscp() not updating skb->csum under
CHECKSUM_COMPLETE, will be handled in separate patches.

Thanks,
Haoxiang Lin

