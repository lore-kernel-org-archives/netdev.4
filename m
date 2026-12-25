Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194361;
	b=TSpLpINT7DmPzoIE25KulO1UyZGRsJdjfIWK5IETpzSBef9E9RTQ+7+r59IyqKPcc7Hs
	 mn8bFV3nfGc/CKUkNxCbUwRIJfGGJHLTJ7Up+NzyXtMAq68zi5eSzbLtsQJIDVwhC6lmC
	 teqBp+swOUTabfYtUiF0U8dZ6vOu6V4wMZ1JLKRw5qTC2MPKb8sa1rfXgNUSg2wGl6avP
	 YgdzEwKY6t7uSvoWxt65eLmL2SzOk1lrGwBAz+9ZR11esSWX4unV+qGFNFImTh4+wd097
	 QLCHvZ/6JIA/2epnkcsLkUsbhwv2mEPMIOepissiWKKcW7ShjjJVcP8iOEOBU6j60cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194361;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date;
	bh=VPUWgigeyhVZE0hOqIsctB0mVy1uOIiRjJh8kErZNZ8=;
	b=NxsYiMubPA4mDpkz4Q0oe8n4AkQLU6n3y0WHFeONXc8HljlGmxQpC3qN+Mp+q8caVTpD
	 Ol/mfGyp7HVS94Qw2w04kb9xTesWrC2xu0RY+VEWtRA8lkk2SxRYCrLfBpuI5EWWqh9iJ
	 /oYpFmv0vZepm0f6MNVo/hiF+Ux9WG2ZULRAmy2p8MJ6OH/IJXRF6f9mM3R6WUMcUnoSs
	 +BKJBrNoupFHhKGaeFUxloBl60/eTgKj9aVXwm7o/gQNlYwRLXyvR2yTkiGoI+o/ImkDp
	 ToUEQpq7VmFptsmdb5OVBXBK2KhlnNy3ZyQ1IOTPb8UuDEd47pyrm2OUv9YRTfF4ESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=RgwDfn6s;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F70C606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F70C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=RgwDfn6s
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 850D9C9358; Fri, 25 Dec 2026 19:25:58 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798194358;
	bh=VPUWgigeyhVZE0hOqIsctB0mVy1uOIiRjJh8kErZNZ8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=RgwDfn6sNm/stqD7WG+tVSvXeHjgncyVnMrTIEZp+sFFGmqjPOoHGlGCJ7oBNxfLW
	 Stf5ea/eGZ/DSbsGXclmQCLlCDGsMdCVFrMlLPFsgEFDTiYp10EkG4n60ctIHq64+N
	 keRsKLUU0MgEWq/9qiglTSsdeIqiObFwihWM8dkpOzjMLqdDIWKJKjzUXg0a9zYsC/
	 a1HnBiDJvRzBOsKO5XMMrhqdKfDr7IfSuUUemVmplLsRgBQYIVq4RC5eDQxOTOPSL5
	 y7D4InFBjQK0TyqNzsjInES+KGt48O0fGQ7kt+TWB4kaJXqDKrm1Pjyj9VIWjAcB2u
	 raYUkb/45m3DQ==
Message-ID: <20261225102557.erwan-reply.54980@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Erwan MALIK <erwan.malik@dgfip.finances.gouv.fr>
Cc: netdev@vger.kernel.org, habte.yibelo@gmail.com,
	willemdebruijn.kernel@gmail.com, mst@redhat.com,
	jasowangio@gmail.com, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, horms@kernel.org, carges@cloudflare.com,
	zakinko@snowrabbit.org
Subject: Re: [PATCH RFC net v14 00/15] more virtio-net csum hardening
In-Reply-To: <20261223161151.1083319-1-erwan.malik@dgfip.finances.gouv.fr>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
	<20261223161151.1083319-1-erwan.malik@dgfip.finances.gouv.fr>
Date: Fri, 25 Dec 2026 19:25:58 +0900 (JST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

Hello Erwan,

Thank you for the traces, and for writing down what a deployment like
yours sees.

I tried your frames on net as of 6902a2bb708c (7.4-rc5) and on the
series as I have it for v15. The setup follows yours, with Open vSwitch
3.3.9: ct() on br-int, a patch port to br-tun, and VXLAN out through a
veth into another namespace. One difference is that I wrote the frames
through a packet socket and through a tap, not from a guest. I have not
run a 6.1 from before c0726f0caf8c, so I cannot say anything about the
crash.

On net, csum_start 14 is refused with EINVAL, as on your Debian 13. With
csum_start 22, 26, 30 and 33 the frame is accepted and reaches the OVS
port with the checksum still partial and the IP header as sent. For the
first frame, which has no flow yet, the checksum is completed in the
upcall and the inner IP header leaves rewritten: TTL and protocol for
22, the source address for 26, the destination address for 30 and 33.
The flow key is made from the header before that. A second frame, sent
while the flow is there, leaves as it was sent. So what you describe is
there on mainline as well, with csum_start inside the IP header rather
than at its first byte. With two fragments the write comes after ct()
has put them together.

With the series the checksum is completed where the frame comes in. The
OVS port receives it without a partial checksum, the flow key is made
from the bytes that leave, and the first frame and the later ones leave
the same.

One thing I should say plainly: the series does not refuse such a
request. The two bytes are still written, only before anything on the
host has looked at the frame, as if the sender had put them there
itself. A request that starts in front of the network header is refused,
and that is 49d14b54a527, which mainline has already.

On your two questions. The series is still an RFC and not merged, and
whether it goes to 6.1.y after that is for the stable maintainers to
decide, not for me. 49d14b54a527 can be asked for on the stable list
without the series. It does not go onto 6.1.y by itself, as it builds
on 9181d6f8a2bb ("net: add more sanity check in
virtio_net_hdr_to_skb()"), which 6.1.y does not have. git cherry-pick
takes the two onto 6.1.196 without conflicts. To ask for them, a mail to
stable@vger.kernel.org is enough: name the two commits in that order,
say they are wanted for 6.1.y, and say why. That is the second option
in Documentation/process/stable-kernel-rules.rst. You have the
production case, so the request would carry most weight from you.

I built 6.1.196 with and without the two and sent your frame through
Open vSwitch 3.3.9 with a conntrack action and VXLAN, from a tap and
from a packet socket on a veth: two fragments of protocol 253, with
csum_start 14 and csum_offset 0. Without the two the write is accepted
and the first two bytes of the IPv4 header are different in what leaves
the tunnel. With them the write fails with EINVAL. A csum_start of 20
and more is accepted with them as before, as it is in mainline.

I would be glad to have the script and the C program, and to run them
against the series as well.

Thanks,
Showta
