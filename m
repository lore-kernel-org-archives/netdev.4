Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674674;
	b=NoSobJ1Oos04gnsOU/S1/g9xxNBzcVCSSkNgG9/WUko/zO1xKts5yYaFf6EBIRvP6i9s
	 u9NJpFgcuxRaztw5b1kP78AcTSIovQbVZqolPZKtazaINEX/Z2TmBM6bqS23JyUlys1ug
	 QeC3AfDJl1LScBIsx8QwQxwpUD6+z2O8WKTuM0gX/M05tml/GVV/ZpVx42ym5hNbMNCBh
	 u9V3wgjhh35gCDVJeyAu6YdXQdlyhmQNJuXSCSZz2Ess/svXapEZBer6IcDzWSfcJVoIc
	 Md0SaLZhNBQnGRsChCMZfp0SBfd+bLaNd9wLNzHBc+HCUMG/VkzBqRzizevL0CLP8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
	b=0Amf2uvSV/M0B9ZEn0ePfhnm24dsan4RRUysPWAWw54/d0BAkeSxtyHZ3SssNwpHkiaA
	 sov62XjRZ78A87uIICDRGN6x2k+cAXPTitHoYa3PHnavHncTTl/Oa6e8PLHNYuGhLXVCf
	 M0PVdtQTePgTVtD1IqtETwsgs4GwKsJgFzHzaMN49UXyjQt9J4iIdOQUkGcQMbF7D9t5n
	 bS+pgj5Bv7yGw4SmWIEwiYvY7CWd2vFh9qZjpXS+BL2p6GCSDCCOM5HvfH0kie8WZy8VP
	 l4dgHIHLF3c3Z5kMmk7sZKzbyd+GS9pdEfSKvzre9tFVt2qzJEHISmCnnN76tXdNMtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=GRD5EH2K;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18994606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18994606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=GRD5EH2K
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71bb0f27587so2301319eaf.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796674673; x=1797279473; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
        b=GRD5EH2K3iwuk7pwF6tnihkY8lwLvEM1VFhjkP62LUZfBqdRV24byg5oB+hSavVzG8
         tB0ZJOETnBne70HyVp6R0yneRgYEPl7CPOkY+01RoL+ofev13hyP2mfK/5znr9D3mAZ+
         RPrSENibWg36b8GZ2ZzR7bnYFNuNB7K9LGMUM8bKgn6gxpLpRwbcvi5l4KdhLx/9ZZAb
         yW8g6qTdSGvY5XevfC4oxa0FTgln+ueoxjXkwD1NPwv6RjyOexhco2wt0OaXuYE5TdGO
         8muHotQpj6kRsFbbcnig/RN8UPyf7JlvzhOsJqBCTuJct3Mb6eam2mK7Qf/81r+96o8f
         nFGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674673; x=1797279473;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
        b=ReOCqxbOC09NLKfBME3CpSfq9GLtkQzsTwmurUAxPqCEvvO8HTJWwdxJipGwYaNTMA
         grnuQUsj4LBAcZtmg5T+dNICyUAmWQRPedS13qnyEa0bGPQCGQ9kr8/54C4QFVnvX+EJ
         uy+kZ4UUaDEMDIv+e+MkRUhwnlFSShCqlhhH/7WaNRKTmm8Yg2LpiL5HpoSUBqWlPxRA
         2m0E1cbt32KVCV/IDP0pFEVoCAfwui5uu+u+ryeR1ucmGfuylOX1/dR5x7VLwEH82aJX
         MzPIwz4jtnApK+l54qsiM3UpORJp1+ESmjh4jQrGxCQS/oZM4SI9AWHhrICxL4+MV2i3
         7zlQ==
X-Forwarded-Encrypted: i=1; AL+hErF0ou5wYmtyC5gdXtsAuw1qAVc513NiYOVH+6T+IKqtb+/fR47lRm5sa9l1waGEGT7jBKYu7T0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RDwy7YQG1ybtjAEzUWmPru4id21bNdLI051/IMwoW0qAND5Om
	4o5aL1ZarXk0hc8/C65nqAUyAWIyT9E3kqyfHco7Q0VyX+yI0O4ZyIrSyHNIQVoos5E=
X-Gm-Gg: AZFdTZd7dV7RZZUPhvfh3h1XAmQws62MNWmCJWSCIEX/Xa52wCasQfDMqZPsq26qxtR
	1sM4XYVTZKu0YxDsMMUbnwNLd1WVEf9jLAwx4qxMQH5LKuTA1o66lpfcHFmLGVes4pulIpzkLhX
	U/HC/WPVD4E+80qrgmb9w7lBVsxemleR7CuVq9MDK/mtGAILrvY1wTVkKQtUIcly4lUVZv8N79q
	rqf1w8WyVTmTAn5iiBlJ/pkF9FbNXOJwCmSnufETPZjDi2CCk/77Ne5HKbR/sbXUf2zaMq1yrPQ
	mLr0N4d7TtT+hCiTSxWBoQ1XvgXLP6HvVp65aHkceqbbO+iCo7kx2CTB2ZpOYJ6TOumXZQLWLJ1
	Zr83y5kDnS3FiUErXDbnifKOB6csySy0rMcq/5Td0Nd0SYq0rhG/8HsbWYNXtTB3t8bpwBvByIs
	qOaSpY/t+f0p+pVjYQYkmHW9W44/wMp+Ug+uKALCxbPc5t9TReh/AzwvqzEsWrWyywwCqetEQg5
	ZJR53vxYPMuM7v5okpPhidwiHkCm1IJXaJp6lIp4TyI98QjCP6hLemKfNFngwnLiM/WXRAy53fN
	gAjzQvPMEcjWf7D9ADTDPwP4/6JkrxD6
X-Received: by 2002:a05:6820:8917:b0:71a:e4a8:bed3 with SMTP id 006d021491bc7-71bf22c12a8mr7259674eaf.77.1796674672937;
        Mon, 07 Dec 2026 12:17:52 -0800 (PST)
Received: from 20HS2G4 ([2a09:bac6:bf21:3064::4d2:5e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beee02c30sm10980890eaf.0.2026.12.07.12.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:17:52 -0800 (PST)
Date: Mon, 7 Dec 2026 14:17:49 -0600
From: Chris Arges <carges@cloudflare.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Paulos Yibelo <habte.yibelo@gmail.com>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	virtualization@lists.linux.dev, linux-um@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v12 0/7] more virtio-net csum hardening
Message-ID: <axcTz7ExI5fDrrwi@20HS2G4>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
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
In-Reply-To: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>

On 2026-12-08 01:34:20, Showta Ishizaki wrote:
> Michael's series again, now v12. Patches 1-4 and 6 are his; patches 5
> and 7 are mine. v11 did not link with CONFIG_PACKET=m, sorry about
> that. The other changes come from Sashiko's review of v11.
> 
> Changes since v11:
> - Rebased on net 6902a2bb708c. 7ea2308ccebc changed the conditions
>   around the two pskb_trim() calls that patch 2 moves.
> - Patch 4: has_eth compares header_ops->parse_protocol with
>   eth_header_parse_protocol(). eth_header_ops is not exported.
> - Patch 4: skb->protocol is put back when validation fails. On an
>   IFF_TUN device, a frame with proto 0 in the packet info header that
>   failed validation went on as ETH_P_IP.
> - Patch 4: af_packet reads dev->header_ops and dev->type once.
> - Patch 4: on a device whose link layer header is not Ethernet,
>   AF_PACKET no longer validates; the checksum is completed and GSO is
>   dropped. On an NBMA ipgre device the sender writes the template the
>   outer IP header is built from, and a frame that validated as IPv4/UDP
>   left as another IP protocol, still CHECKSUM_PARTIAL.
> - Patch 5: with an odd number of bytes between the outer UDP header and
>   the inner transport header, or with padding behind the datagram,
>   lco_csum() gave a wrong outer checksum. The inner checksum is
>   completed then, and the outer one summed in full. A UDP length that
>   does not fit the frame is refused on both paths.
> - Patch 5: with a Routing header in the outer IPv6 header, the
>   pseudo-header takes the final destination from it (RFC 8200, 8.1).
>   Type 2 and segment routing headers are read; a packet with another
>   type is dropped, where it used to leave with a wrong checksum.
> - Patch 6: the netns is read under RCU.
> - Patch 7 is new. The validation dropped GSO packets with NSH in front
>   of the IP header, and tools/testing/selftests/net/nsh_gso.sh sent
>   nothing. It is a separate patch so that it is easy to drop, or to
>   fold into patch 4.
> 
> I replied to Sashiko with what I measured for each finding, and why
> some are left as they are.
> 
> The two issues Michael listed as open in v7 are still open, hence the
> RFC: the inner packet of a tunnel can have a valid header at
> inner_nh_offset that overlaps the real transport header, and completing
> the checksum at input breaks nf/BPF programs that edit the payload and
> rely on CHECKSUM_PARTIAL.
> 
> For the bot that asked on v10 and v11: the issue is not theoretical.
> It was reported by Paulos Yibelo, with more variants from the people
> credited in patch 4. Injecting, through a tap with a virtio_net_hdr, a
> frame whose csum_start and csum_offset point away from the transport
> checksum, a kprobe on __dev_queue_xmit() showed the skb still
> CHECKSUM_PARTIAL with csum_start inside the payload.
> 
> I ran the checks from v9 to v11 and the new ones on the base, on v11
> rebased and on v12, in a VM. Apart from the changes above, the only
> difference between v11 and v12 is that a tagged frame that fails
> validation on a vlan device now leaves with the skb->protocol it has
> without the series. nsh_gso.sh passes with patch 7. The um vector
> driver builds at each patch with W=1; I did not run it.
>

Tested patches on an x86-64 system. This mitigates test-cases I have.
I did not test the UM or little-endian patches, for the others:
Tested-By: Chris Arges <carges@cloudflare.com>
