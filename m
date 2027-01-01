Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.249.96.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816973;
	b=Em7PR9gv+YOgSdaMxPUZHuIG+lDahHJPKPWABclUeRoLiMHxn/4UUGmrmUvY55PuQK6V
	 iezQ9zOPNNITqeheoNfEvRYoWUm82yd7ah0IM1SrwiB/gCcZRZ4XeEGTYXDwzPKKEF+3x
	 gwHxBbZQEMI34VxNMiCWLer/XbW5irj5lJK/A7OtP+UxNgquzTqTAKs26VakgW9t9haJP
	 G67oMptpDUDEcdq4x1T0QjVBf+jbsyEfh9v6GukDQcPxxLdHFEv0dATZ1Rd46a/Lgsj2A
	 j39fh20NAnW0NbOiK+3n2mwoz7yZcDO1z2jZT3pac9gmvj9eYe1WoBEIaP60Cacy/eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816973;
	h=DMARC-Filter:DKIM-Signature:Received:X-Original-SENDERIP:
	 X-Original-SENDERCOUNTRY:X-Original-MAILFROM:X-Original-RCPTTO:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mVXEg3pv26MyuZ4nOsz55ZbJhsFaHPsOXjOveZMfOvU=;
	b=2O2mbbv8jJvq6avwECo+PoqmWGU+sOYel3nwH3DqaYlo3rO2o0SfCEIjfx10gX6BKOyg
	 8iPdNftldabjj6N/xt3vVPTEn8JEHAJ/RbL822BYoITvNyLX9SQPi/NkVARcnGxUbn7nr
	 2W2i/qxJE6WHq0iFPYQUF22f1M9TVXkn9POaB1095+pd+VxIQZP/fJ0O2PxT+QiSrHK/b
	 R76+Xq2rJNh3Qunet6/DriOb1k3cFdaBgc1asrPRsi9cFRcFunDntdd/hYi2v9fdjagO3
	 uqc/giH6Jh5/KeWBqbji9OkqFkgkfWdDX7sWpyRPPn1WKvRgogthOsv594FwB7Xl8Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uos.ac.kr;
	spf=pass smtp.mailfrom=uos.ac.kr;
	dkim=pass header.d=uos.ac.kr header.i=@uos.ac.kr header.a=rsa-sha256 header.s=spamsniper-2026 header.b=WCD2QXI+;
	arc=none smtp.remote-ip=203.249.96.38
Received: from sniper.uos.ac.kr (sniper.uos.ac.kr [203.249.96.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2872606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 15:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2872606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uos.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uos.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uos.ac.kr header.i=@uos.ac.kr header.a=rsa-sha256 header.s=spamsniper-2026 header.b=WCD2QXI+
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=uos.ac.kr;
	s=spamsniper-2026; t=1798816963;
	bh=mVXEg3pv26MyuZ4nOsz55ZbJhsFaHPsOXjOveZMfOvU=; l=2583;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=WCD2QXI+ied9cW4hMWK0ilXk2OFw0wNnEKR2VuKH3J7GAPOEtFWcM+vtW+DIvVcE5
	 PfIvpxwnhNRWTX0ppUlPazy5NG48HqWf6rLjD4IvkobABAtPDigZOLfHHktMbFmleg
	 NgBaKV0rLFeOrtr7hyid20QQ3UV7UO+zG1QTptKs=
Received: from unknown (HELO localhost.taild276f1.ts.net) (love09010224@uos.ac.kr@1.242.174.244)
	by 203.249.96.38 with ESMTP; 2 Jan 2027 00:22:43 +0900
X-Original-SENDERIP: 1.242.174.244
X-Original-SENDERCOUNTRY: KR, South Korea 
X-Original-MAILFROM: love09010224@uos.ac.kr
X-Original-RCPTTO: netdev-bot+sashiko@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	zhaoyz24@mails.tsinghua.edu.cn,
	sd@queasysnail.net,
	xiaolinkui@126.com,
	netdev@vger.kernel.org
From: Seojin An <love09010224@uos.ac.kr>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	zhaoyz24@mails.tsinghua.edu.cn,
	sd@queasysnail.net,
	xiaolinkui@126.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: 802: fix out-of-bounds write in GARP/MRP PDUs
Date: Sat,  2 Jan 2027 00:22:35 +0900
Message-ID: <20270101152235.38101-1-love09010224@uos.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179878795863.2435140.932871542908007925@kernel.org>
References: <179878795863.2435140.932871542908007925@kernel.org>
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

On Fri, 01 Jan 2027 07:19:18 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> This isn't a bug in the code, but could the commit message spell out two more
> preconditions for the unprivileged trigger?

Both are right. I left the topology out of the message on purpose, and the
maintainers have the reproducer. I can add a sentence if they prefer.

> [Severity: High]
> Should the wrapped MTU also be prevented where it is created? The clamp closes
> the out-of-bounds write in garp_pdu_init() and mrp_pdu_init(), but the
> subtraction named in the commit message is unchanged in
> net/8021q/vlan_netlink.c:vlan_newlink():

Yes. Linkui Xiao's series does that in vlan_newlink() and in
vlan_dev_change_mtu():
https://lore.kernel.org/netdev/20261231092220.3157792-2-xiaolinkui@126.com/

With v3 of that patch and this one applied, the VLAN gets an MTU of 0 in my
tests. On 30 Dec I sent the maintainers a private note about other users of
the wrapped MTU.

This patch does not depend on that series. The lower bound is still needed
for an MTU of 0, and the upper bound keeps GARP and MRP safe on kernels that
only get this fix.

> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but can
> garp_pdu_init() in net/802/garp.c lead to PDUs that are too long for an 802.3
> length field?

Yes. On an unpatched kernel, 420 GVRP VLAN IDs at an MTU of 1500 give a
frame with 1688 in the length field.

> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but can
> GARP and MRP PDUs grow past dev->mtu?

Yes, it is the same test. See also my reply to the review of v1:
https://lore.kernel.org/netdev/20261230031825.1395242-1-love09010224@uos.ac.kr/

> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but is a
> leave notification lost when this allocation fails?

Yes, from reading the code. I did not test it.

> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but can
> hlen in mrp_pdu_init() in net/802/mrp.c exceed what the 16-bit header offsets
> can hold?

From reading the code, yes: netkit_new_link() takes any u16 value for the
headroom. I did not test it. A limit where the headroom is set sounds right
to me, but it is outside this patch.

None of this changes the code of this patch, so I do not plan a v3 unless a
maintainer asks for one. The four older issues are separate from the
out-of-bounds write, and I will look at them in separate patches.
