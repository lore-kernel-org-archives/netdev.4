Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475394;
	b=lvFMJ7XXsNEJCra4tE4s12OsAeGJKHR+nJWxhtE8OIKj4F7qJ1foxVs3hYyObcMTV3Ia
	 Fr8a0WQcGwyescnPDz1ph5ndA0XjiRnjkGJVSpKTknlN4TT7E+r9rRlOPDZIH9N0B14SR
	 dQYsDtpK0gbDgb/q75MQM1QK/ovJ/HHEoiACgVFdXI8d9ujz9o+5W4q4MdMEu/cPecIwv
	 n6ms8rqjY6VNYzXV56/YHf5b8h90YvIDnh4HRbq6LXUCWYAyEwnkz7GNl48+z4CLaxKeE
	 kZ6UMrixZ+a4z99Zoy5rNsnh5z35bN8WesKUCIopL+2FtKzgWSLedT1yUwIzXzURyzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475394;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=zVtR7zWI05S8i25ob2TsZN+TWZkJzdA5AwkAXQKfKWQ=;
	b=uDn1uWw2cEYSDrxtpnrqyT4k7uIu2LwsYv7E3el+CGQdeHIya4Dk68tqVOJLH8lKnJ9Y
	 SXeEC0TVN1bQMQixtmaEYpNbebRZNBUKpA4jomI7eOJSPhD3cdV86z7VBpBXDsVDsjUnG
	 /wAJUkm6ehJAuotHj02yBao+FskQVpAFd51ALge2ttA79bWF4hQltn5S6vStjyAL+XY6r
	 +lwU2as8FBzBhtLSdQglQfYWYqlVc9X36k3V4o0YRORVfHf2DvWLHCQRAABc7RiG8tOGh
	 XpIgPXOjo/vHhcZGn81M/qqhAmEsNy66dQhR7PSf/ubE98DVWGc/LOc2jMBGa209xnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSWyMa0w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6165606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 12:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSWyMa0w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0771F00936;
	Sat,  5 Dec 2026 12:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475394;
	bh=zVtR7zWI05S8i25ob2TsZN+TWZkJzdA5AwkAXQKfKWQ=;
	h=Date:From:To:Cc:Subject;
	b=YSWyMa0w9Y6MAMazPYPt8nP9BZtSR+6u+mBMZ4W9gveomymrpCX74MCe0mo5JAkII
	 8vWA2HiYgwim313auxvhb8pzbAT1zv5CRWipa+mzLvYYdGI6HSMDjF/z0Hks9Dobe4
	 G11vevUS0JR2Jx06UbbWmPMGCjYMbXivsk+i6zq2qnfhhEZKFgUBZVwBqKzSs+5P4u
	 ZF3+bAFdMoHunmjrNmNTm1kybC6SdT0gacXKOylIeXZF6xRQZvnXb+ZTxrROnPlYoG
	 qDf9yRQ5LdcIfBtR3WBVtZZwQDbj6eSu3ZN/EpsnqrPccDg/YtClnWG2EtVufnVxct
	 2TxurDqnMV7qg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 92B95780043;
	Sat,  5 Dec 2026 07:56:33 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 07:56:33 -0500
X-ME-Sender: <xms:AQoUa1Gx_rdnkZjpTyPMx2SZhiPEKDIfdzdV7qiBQlK2X4ApQEUu6g>
    <xme:AQoUa1IZ-7pJZrsQ2bZVSM56WkF0LHz64_O45caDthGixqlQiroS-nKKhkGbgjGzo
    uDNYucD0smKNqzNMIAie8NuQtq-v0MUMaGfCx5c0AP_TewpdTfqrmCqFQ>
X-ME-Proxy-Cause: dmFkZTGF6iVgd/UEHqFkm0nNU7NWuUQv+UJqOrSjBuiKFSRHWBD2n5v6+duQvmj6smX83L
    PBluk/jDPf9uA6WpqanEPElcALZP0FxcP6osBq9vmyle6igoUZLSV49l4zI9875EHqoSEa
    nYYgfFl/bx8AI8rZK7xAqZ6HMKORN7zLHJA5R1ZMn0Vpd63phiBtmAtr1AgqJsjS/pEEDO
    XP9oekGefhiYN8n3HHNl4Wx74FI77NqGyL3cEx08kRP0Ofu1oe0XS/nJfyNUrDh/QlxZrU
    C1Hp8L1XPk0bfBf0gMJFymbBywM1QPdV76pSdMWAbNxzLScyU7NTnx8PLPqOdgoyQ6hapX
    vLEBYJLAndGH0zcqkYbvbPpC0WT4oWkbv4gwdMPw+4yEi8yGqOAK9y+lrVkjGQDL/6VwXw
    vrYtk0YFubXS+U8VXpHWvqKBoCQOTIrHd7ZNffE2XJ8jkpyzzeVe3MFhUvrXe65ojAERAw
    y5DA+kqRldind57bxdrjzWK/9YX0YzFu+hiXrIC0VnJRnuVcQKn92WctvhdJdPbF6zJ8v9
    yIyEkWDhDV9mKXcKRdgFhOEAO8TuI0WPH1Y2AupOi5mqJdL+iQibzj8RvUn3xQF99C/Rbs
    2BIuLsudKSraSolZt1mLA6tAFPUROc0jcvBR6zs3wnwuOnE4g6FVsHQDUT3g
X-ME-Proxy: <xmx:AQoUa9dy6YFfligAvZLN2zvg4Eix957LXp0eYu4IuNoprZfROqxUzw>
    <xmx:AQoUa_JW8SvYoDxdtJsf_EmD7s02wGZvZ2-0ctRWZb4D9NrjPsWwtQ>
    <xmx:AQoUa_CwtNXyaf9UhTYK8IGsVCoCTA5Jxpg7KsLV-WwzJKx2H6d0VQ>
    <xmx:AQoUawgHAwRj2yoEahk1MozlKaLbBqscmib7UAUzXD56lcNVF-R7yw>
    <xmx:AQoUaxOBw6cdIwbBdJ1G4Pe_6ZZktK6AzzdHbTBF-mttdvYajDWqt7yg>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 4D50DF60088; Sat,  5 Dec 2026 07:56:33 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AXtvP6W0pl4R
Date: Sat, 05 Dec 2026 07:56:13 -0500
From: "Chris Mason" <mason@kernel.org>
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, netdev@vger.kernel.org
Cc: eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, nhudson@akamai.com,
 linux-kernel@vger.kernel.org, mason@kernel.org
Message-Id: <20261205012513.15379-1-mason@kernel.org>
Subject: [PATCH bpf 0/2] bpf: fix skb->transport_header after a decap
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

These are AI generated fixes for two bugs in my commit 33be492c2e23 ("bpf: Use
the inner transport header after a decap").  A decap with bpf_skb_adjust_room()
can move skb->transport_header to the wrong place.

- Patch 1: nobody has set the inner transport header, and its offset has
  wrapped.  The kernel drops valid GSO packets then.
- Patch 2: ESP still has to encrypt the packet.  It gets corrupted or dropped,
  and a very short one can hit a BUG().

AI generated tests reproduce both bugs on v7.4-rc5, and pass with the patches.
7.3.7 has both bugs too.

This is on top of v7.4-rc5.

Chris Mason (2):
  bpf: Don't use an unset inner transport header
  bpf: Keep skb->transport_header for ESP offload

 net/core/filter.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
