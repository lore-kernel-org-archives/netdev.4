Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857975;
	b=iZDlyN9+CKzN5r4nT44nchWGG/HumFh14uGjB5oap4ED96gR8EHNTtFyE83Abj4YlZDt
	 Up6W05A2dkt+xGtv8D8owrGZAzMsPMrtJK3d0T3UZ/o/vfWkcyGspIqF4YAorGbesJ/TX
	 XwUYBj4r0IBOf91r5LhhsLK4m1xvoD9SDZxHrenSFxhcY7RwuimQgBNEH0ew73vRFYRk1
	 lGRtVsxY15BM47vvrj+2cD02+ZMcKBlkK4mrzBxvfyoPVvKvUCQm0kUKlf4sxHyuFSvgy
	 piV8QsDem+AsewrhIflFFLrCqD2V0rFfuitrtlKskREWLoN2EEnEY7mcCrKmYNiokhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857975;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=xIXUwiNmBLguTj9RREtJz3Dl2AlORVysRjTuhnXXjQs=;
	b=BBy4UTMmOAiiXAudCkeuq58KvYbfkcghtEl9bLwaPLgZ+22ec+mvcmgZAkZrOT62peIf
	 UkwzZmOmzi42g7DQbvI5AnhjR+Q3KjkGWlIaxgCIdKuAM5saPnzkuV1nDKoi7fVklSUjq
	 5lvUyKTWJcF7uQoU1thM6iQECgBjOuWva3kTNXI5aTFrZHBowAwKpFlfB2a2p8XX/mequ
	 d1wzsq2nOhXdxGUmG/mX6JZbuTxMsncw3h4fnbAjQqF4NP5sqxR6R4G3De6EerHU9qeIR
	 iV4cflCeeoY1Ho6bCQVQcp/654+aLS4ejzbKuFy6xxWujuaRiY3HRO7dCK2YF7IbPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=sRK6Ifea;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=fnoEH00O;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE6E606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE6E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=sRK6Ifea;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=fnoEH00O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1797857968;
 bh=xIXUwiNmBLguTj9RREtJz3Dl2AlORVysRjTuhnXXjQs=;
 b=sRK6IfeaUGjaSDxnm/SvnhGJgilg3KvjUzdZyzJZ9lQLJsDwG6feYThpE2vnJ38ZVN+LYsINN
 p0mmsgecaOMDIvenmF+BliVsEn8HbApDWIJjgFMtRoe2Ch9pvzt8gvist8NyMVoliyeQZOchKGv
 Bk3Cu/YAEHUXtHl7QOH+JnE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1797857968; bh=xIXUwiNmBLguTj9RREtJz3Dl2AlORVysRjTuhnXXjQs=;
 b=fnoEH00OKUTCEcgUnmqUeLbv9MaECLKQ8w1PL1vrnk05ZUOc3tuB8FGmPzxeuQ0utKbJP055L
 jL6gyK8Ski1VLKmFw4h51ur9zlSCINF5IB1CV2a4s74jFcYpMAi79Rz3uUIFDloSBZiTFhQq7Ba
 nsBu4FlmTqlBchiCiC2AAi8=
CFBL-Feedback-ID: 6b2922af80c6291acfca08bd:e3d7ea8e29d8d1c330e0a41a8d856f54
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2922af80c6291acfca08bd
X-Forward-Email-Sender: rfc822; aconole@ovn.org, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Aaron Conole <aconole@ovn.org>
To: "l1za0.sec--- via dev" <ovs-dev@openvswitch.org>
Cc: aconole@redhat.com,  l1za0.sec@gmail.com,  echaudro@redhat.com,
  i.maximets@ovn.org,  davem@davemloft.net,  edumazet@kernel.org,
  kuba@kernel.org,  pabeni@redhat.com,  horms@kernel.org,
  netdev@vger.kernel.org,  dev@openvswitch.org,
  linux-kernel@vger.kernel.org,  Yihe Zhang <l1zao@zju.edu.cn>,
  stable@vger.kernel.org
Subject: Re: [ovs-dev] [PATCH v2] net: openvswitch: only export ND data for
 zero ICMPv6 code
In-Reply-To: <20261221112817.585657-1-l1za0.sec@gmail.com> (l1za0.sec's
	message of "Mon, 21 Dec 2026 19:28:17 +0800")
References: <20261221112817.585657-1-l1za0.sec@gmail.com>
Date: Mon, 21 Dec 2026 07:59:26 -0500
Message-ID: <87a4lyiyc1.fsf@bytheb.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"l1za0.sec--- via dev" <ovs-dev@openvswitch.org> writes:

> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The packet parser initializes the neighbor discovery fields only for
> solicitation and advertisement messages with code zero. The netlink
> serializer currently emits those fields based on the type alone, so an
> upcall for a nonzero code can expose uninitialized key data.
>
> Use the same neighbor discovery predicate as the parser when deciding
> whether to emit the ND attribute.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tuple for ICMPv6")

This is only partially right.  It is what was explicitly zeroing the
data fields, but the actual issue where we aren't checking ICMP6 code
value is much older, all the way to
ccb1352e76cf ("net: Add Open vSwitch kernel components.") in
`ovs_flow_to_nlattrs()`.  I think it is probably worth flagging (I don't
think you need to make any changes) since it isn't strictly-speaking
correct behavior.

> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---

Thanks.  I think we similarly have a point in the netlink parser where we
don't care about having the code == 0 as well, but I'm not as concerned
about that since it is just checking predicates, and it won't
meaningfully change anything.

In future, if no code is being changed, and there isn't a need to
rebase, it probably doesn't make sense to post a new version.  Just
posting a new version to include a reproducer that won't be used in tree
is excess load on the CI infrastructure.  You can just post a follow up
email with the reproducer.

Reviewed-by: Aaron Conole <aconole@ovn.org>
