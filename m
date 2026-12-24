Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139429;
	b=1/gNwonu8WgCyIFiuSfiaaDHAdF4GUhQM3BTGmT2r0LR97BCO+Ts/AsIf3k17/OZtqxL
	 1JSZWfeoaWr8Hk2m/24PXSqEPWNSheoouiDmGABcBGCT8Lxcwa2oVhFnLOG5T/Amscime
	 rBgeizgmqjb2WwvFRcI3ZmR2NITE98xP2XDvVqltfmloLJM+2GPqIzO5RkGxG54QoCXn6
	 rL0nt4g94aIG2c7TfqG3yLgefH9BioSuHL4i7pvoUp9vd7MyC9ig0vmAih+2geLNTiXnk
	 Q9aOAwCPLIJWiN3OeOwRRRQxR2oSfr+lmHVNIy4IG1wEJWXgE4VXBpJ8PNRUNknCRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139429;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Vqn17D1hmIM21yqUR+LtR7ClgqcQUJHQSyBY6f4rJEQ=;
	b=kaFohKy+6pebm1eQ7ciBGkPfKZg6vCTvc0m25q2OxfuG164FdiAFvPOKeLR2qAzb3TCU
	 SBA5wmZdQx81/IF34frcgtlHBclZbfDIAHx727APAJiTOtc5yItySDk6J9Mi2usoQIb7L
	 6nx6W+C5p9JGzXOecV5De6f50zqDd9sdfhBUAjTOlm/1cBKgqfWN40Qt+P1k75Fr2g8e4
	 W6CciGvjY6u8Do6XttJoaP5ambUvk4WRt8jWaShkj0EIcoN+/fO5T06g9iOw2VqtDPMP1
	 WN7bqdXcQHnTieiPIHMlL3mEjqnkIx230T/Ip0A/tDTnlzlC0z+BsTS6LI4IzIopbZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTma1L8M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D88606A333
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTma1L8M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88FCF1F000D9;
	Thu, 24 Dec 2026 19:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139429;
	bh=Vqn17D1hmIM21yqUR+LtR7ClgqcQUJHQSyBY6f4rJEQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZTma1L8M1HgTfgg+tBn0UdE+lCpQykEeNf+8OVSioGyIWoS2F0+7Q+VbWIJDDE38X
	 /TTLtAadO1iqIe2AtEIdjoizxcLWbWWTzo++j3XW2XmDukjUDLwb7MZpNtgOX/w64n
	 /pAJhD+FUrXaqXBcDtQ35vrA7khXs/shD9QStTkTLjX9yAr3KIcvwOGQsT0af0x6NB
	 5XtMA21MPyPR9jcr2bejsOGXqsrQZkacVIX703xJkD1rkOlL7HfXIPEvcJtZPA9aza
	 xY5hDF1sB5yTQloPpIcdpUUqNi/7D+bYIvcOgVj9dmwAkBAB5DeTwldMC1+tiPyuIh
	 p7y/gp59Q+RwA==
Subject: Re: [PATCH net v3 2/2] ipv6: rpl: fix the MAC header overlap during
 the SRH rebase
From: netdev-bot+sashiko@kernel.org
To: a0yami@mailbox.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, alex.aring@gmail.com, benquike@gmail.com,
 netdev@vger.kernel.org
Date: Thu, 24 Dec 2026 19:10:28 +0000
Message-ID: <179813942813.179043.9323455250346002067@kernel.org>
In-Reply-To: <20261223075054.406709-3-a0yami@mailbox.org>
References: <20261223075054.406709-3-a0yami@mailbox.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says that "With IPv6 + RPL SRH and no
  preceding extension headers, the old code corrupts 14 bytes of the…

--

ipv6: rpl: fix the MAC header overlap during the SRH rebase

This commit orders the MAC header rebuild and the IPv6 header chain copy in
ipv6_rpl_srh_rcv() according to the direction in which the network header
moves. This keeps the source of each copy intact whether recompression
shortens or lengthens the RPL header.

Link: https://lore.kernel.org/20260919210618.3028986-1-benquike@gmail.com

> With IPv6 + RPL SRH and no preceding extension headers, the old code
> corrupts 14 bytes of the source address and increments
> Udp6InCsumErrors.  The patched kernel delivers the UDP payload in this
> case and when the recompressed RPL header grows.

[Severity: Low]
This isn't a bug in the code, but is this description accurate for every
case where the RPL header shrinks?

With a 14 byte Ethernet header, the old order in ipv6_rpl_srh_rcv() in
net/ipv6/exthdrs.c seems to corrupt 14 bytes of the source address only when
recompression shortens the RPL header by exactly 24 bytes.

The old code called skb_mac_header_rebuild() before this copy:

	memmove(ipv6_hdr(skb), oldhdr, nhlen);

so the MAC header landed in the mac_len bytes just before the new network
header, and the bytes lost from oldhdr depend on the size of the shrink:

  8 bytes:  version, traffic class, flow label, payload_len, nexthdr and
            hop_limit are overwritten, the source address is intact
  16 bytes: part of the flow label, payload_len, nexthdr, hop_limit and the
            first 8 bytes of the source address are overwritten
  24 bytes: 14 bytes of the source address are overwritten

The size of the shrink depends on the shared prefix lengths used by
ipv6_rpl_srh_compress() in net/ipv6/rpl.c:

	seglen = (n * IPV6_PFXTAIL_LEN(cmpri)) + IPV6_PFXTAIL_LEN(cmpre);

For example, a single uncompressed segment that shares at least 64 prefix
bits with the current destination address gives an 8 byte shrink. In that
case the source address corruption described above would not occur.

The new ordering handles all of these sizes.

Could the commit message say that the affected bytes depend on how much the
header shrinks, and that the source address corruption is the tested example?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223075054.406709-1-a0yami%40mailbox.org
