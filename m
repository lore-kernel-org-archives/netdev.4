Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266390;
	b=JGsbPB4uqTFQQzJokdjaEtrrOzcfBIh8fUhNOpgdNgAoSguvIFL0LxvwPkJUop2TZZxi
	 1/Nf42QJpg65Q699cAdkBX+n+85N6J4/54vn0G0RZzO/u0yvnlWxaxxs+Op3y5oXxJnRg
	 3982m1WvMy+rOY94tH1D308ZXBxm5aPRp8Mu9JEMXTN1ILcF7XJT8I7xujgSGmAZR3rG/
	 9v1HhVyBZ0/LBtSLPXqmeSaPjzolHyzdBqnXuqGZBuxLpAAz+HHAOMLNftro51x/DRRBY
	 xogdP9BJbs5iibqQTPd0WwkzEP01WR2dxHBhcz4eEK9FqTbwfVrXfIE/y4JCY4Lr0tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266390;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T2oJBqoCjq8UZFsmnXtZmErGwk+lxJ4QkYc46CVhAPY=;
	b=YOBi0n/olwCDw485l8aU7GjsPamTa+dWa7YaYR4mJkHeGnNkEHvZM4vDtlEtGMVpW6BA
	 /ZZ8Smr3i1w8GNd01olU+un2oZ4c/5iMNmGMfzyyFjlBBDmzp7e0Asmk4eUk59GlnX1i2
	 EuZ5B9bbkSqUOc9Il9Cb4+ypAOZ32czTCWkvY3KeEBlQm1zc0MPzSdPCODgRDm30JA+t0
	 o0/973LGdAWbukBpRMYfu8tb/aSOhyEIV46+9Moi/o1rsRSzO2M8pB5E37QyA/gbhAJkL
	 KxfyU4Mzkrua0ztTHsy7IcRSSLe2O8zwv0CSf19N+x3m2Em96MjLHExKptJtot4tuJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=S8KkIsJB;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4289606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4289606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=S8KkIsJB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1797266383;
  bh=T2oJBqoCjq8UZFsmnXtZmErGwk+lxJ4QkYc46CVhAPY=;
  h=From:To:Cc:Subject:Date:In-Reply-To:References;
  b=S8KkIsJBBbyJyKqWn+NXq5RGtpK5pPMtAatZsTkswTGb88BPMn77vaGWNkhZugc5J
  dxAonp0MBxbKexU7INUvJ9E29LkecLqDtszHG5s5smeXwFBp+12ARbdEgsZNHxwi7Q
  z8xcEQlOejNo3IzpDnyuicLrf8Jac5241/6JbDyGTYutLaB8vYKu5K6DKM7j79ton+
  Xn5S+VDXo8NBfugKfxd37BKVjZHA6vdzn5B0B1r1roBLcGmFw99FfeoAZPvjwFP5A4
  p9RxvUQzi0IYewlTt4ZyWlxSpxRZSC9Rxr9UCocOJPIceF8ns59AeHqpM0yuwSk/pk
  HFIq4D1PmeWfA==
From: Eric Hagberg <ehagberg@janestreet.com>
To: idosch@nvidia.com
Cc: davem@davemloft.net,
 	dsahern@kernel.org,
 	edumazet@kernel.org,
 	horms@kernel.org,
 	jhageman@janestreet.com,
 	kuba@kernel.org,
 	linux-kernel@vger.kernel.org,
 	netdev@vger.kernel.org,
 	pabeni@redhat.com,
 	stable@vger.kernel.org,
 	willemb@google.com
Subject: Re: [PATCH net 0/2] igmp, mld: do not send empty MODE_IS_INCLUDE records
Date: Mon, 14 Dec 2026 11:39:36 -0500
Message-ID: <20261214163936.360154-1-ehagberg@janestreet.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261214142139.GA1213028@shredder>
References: <20261214142139.GA1213028@shredder>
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

On Mon, Dec 14, 2026 at 04:21:39PM +0200, Ido Schimmel wrote:
> Reviewed-by: Ido Schimmel <idosch@nvidia.com>

Thanks for the review.

> Do you know if the switch is working in IGMPv2 mode? When in IGMPv2 /
> MLDv1 mode (the default), the Linux bridge treats IS_IN / TO_IN records
> with no sources as a Leave. See commit bc8c20acaea1 ("bridge: multicast:
> treat igmpv3 report with INCLUDE and no sources as a leave").

As far as I can tell it is not. The switch is also the PIM router and
the IGMP querier for that VLAN, and "show ip igmp interface" reports
"Current IGMP router version: 3". It sent the Group-and-Source-Specific
Queries, and the only hosts on the VLAN are four Linux hosts that send
IGMPv3 reports, so I do not expect any group to be in IGMPv2
compatibility mode.

What may be related: "show ip igmp snooping" reports "IGMPv2 immediate
leave: Enabled". We do not configure that, so I take it to be the EOS
default. I do not know how EOS implements it. My guess is that the
snooping code takes that path for IS_IN( {} ), like the bridge does in
the code you quote, and then removes the port without a query. That is
only a guess. We have not confirmed it with Arista, and we have not yet
repeated the test with immediate leave disabled.

> So, IS_IN( {} ) shouldn't be treated as a Leave. I will
> test the following:

That matches my reading of sections 6.4.1 and 7.3.2.

-Eric
