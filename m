Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712680;
	b=CS4O0peNHh+Y3m/Z1eN9LQfnjkXJw3sbnqZ6Pf5L5is+QLxRrY2GrswKr9XniQA5s8Xo
	 TuwpUFU0J/fUeQvdx0eJS0dlO0f4BVUX+CqWkIy4RO6Nqz6WyngeGSUSQRO9acgOjatz/
	 1ff2L6repVZLwTKRNi1D5DK3uuulvgjE6p6ghyfInpVqdiaheRbmZvFdGsDkPnm0gWpmz
	 hm1rMnLdGj6h/C+DoxxQYKF2EGLAuNXrQdZH5htqBzSuQJEcZMQDEIaBIPNUaOSTiqMVs
	 2ZlOys/R8eg8rCojwPzpr9T30b7fiB8qili0XV7bizbp/fwxPTDb+N82UMuWI0QdsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ea+aNTRZ93JGnbiWUaTyScD9t69pcmt7WEpAqLjRufw=;
	b=3rTZDDvan3n84bfi3bfUm6UllvGvMf2oRHES5SFNEp7R8OTYboiHkq15icaNOND7dYQT
	 DRj9gvdF+8wxgHub59JNcfXDyxie5uhFqOmvVWjnaUYF1lhAa8OtIjUYXW4str2JvYWqD
	 SIfnxJ5pajOuWCUAe1213SJDIL/67qjqPSgYzlbERDOzzCwthwpTE7BxVx6iqE+33hK1t
	 F637EWe0ZANbp5C2vzP3TLkSAs01/v5zqidqpHDqBfcRF5I7E+hojPuh+ioWY/3Y3mlzY
	 6P5Rm+hjHFQfnHavLJ9FelkWwEwwi2h07IojZwW0j9ErunHFqJfFTPpxe6g3bYwyaUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Uw06EN5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0CC606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Uw06EN5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so14890317eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798712679; x=1799317479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ea+aNTRZ93JGnbiWUaTyScD9t69pcmt7WEpAqLjRufw=;
        b=0Uw06EN5GokpEwidkcYinNWFHuasODKiqIAj6i6np0YSmR9ZO2e3eJ4ovGfga2X26d
         wbEV2v5O4U4oaB+XokEf4PVbKH11OsEo5XnI6jSorGYlkqX1hklmW8ltAbZyA1kX/apA
         yua/u1G9wDViidjXWzuDbhco4TJfcJdrqppzs81Dsgr93x2hQBUi4eAbebXzwfE7gWcS
         LP6vcKt+lpnB+P4xU563fXQGIBnxSRVeUTHIFKxzFoQuZSO2V7Sj2MkBTAs1fs2c7oqo
         8SPXmv7iZN6EU0hNhNZhgAYvGROSecQ37Hw3FD5hSIAEJ1n6ZRKBN1QUck+BPdKMim/Y
         Bgwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712679; x=1799317479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ea+aNTRZ93JGnbiWUaTyScD9t69pcmt7WEpAqLjRufw=;
        b=vVKsV9VVCogbOKW1JUpTu43Ca8Yg7dEpUvPxySMNPoYiIcuQ/wxofvStUAaJGj830M
         w+FFVcr5MLL1ANb5cEu5aglr9n8pfTFfETq+XsxIvajs5THSTmGDxbUIRAIHFSAAxb0u
         kueuUvS++K1Xw1OSJgu/z+40kWPucXbKudfIGsrnhXULa/FC7snMl236pvNq5wDt5xkq
         F76kx8XDazsXvR8JFWLTBv7mOAYElh8ovHskN4/Bhd8kU6sv2Zt5I1G8opvtRzAzJUNW
         GTD9o+Z7OwzTevzEzikS0Q41KKLRd3mQe2k42ayY7wIH5IwcmjA0eYJ6xzKS2NMJ41x3
         yH/Q==
X-Forwarded-Encrypted: i=1; AL+hErGzGbG1Y2tXvppLhU7L1LElKPcAkBz1cKcJBopQDLQpa8+q+Vz0hMxTjPqQxjrG+Jk29y5nhZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoptggEa3ZXWavYAvp3NulOwo1CazxG9xmSqbmimEmSXPvmBVN
	YrM/uox502Eh2yqI0zeAfLFkS9Xs3SmngaVJnAWVkQKpfAngmYaeu3IH
X-Gm-Gg: AZFdTZdkX6HBRtj4ZG4n1Wtxt4z/Dtatudmpo6iOWks1xJoVrfZRRO8OVmRaUBlrZkT
	Xzc3THGZmGdFTmInFSrfA+sGy2zeIVxk1Z3UmEpKK/GWZpSEIiFIpEkuIq98N7t2qyPQzPmMvYH
	nXdqRn4LY6LiwUsrf1DMkU7XAAJqff1CfpC0UTrC9s8ijD05VfPsQ7WfvN2iTC/XMg4SlM/ebtj
	oEHSDyeyDpRa9gxO2STie076fD8bkgIfreJ3K2yFPtplBLoKg/J4SsqzJJrw8lS7E9turSafwiF
	NOQzxAufO4lBKspJ+ehbcma7TYJy34wgIAvaXxJ6TpbeDHgUgkEqRfvkn0GzEMUsrb1+1aoe8yu
	Q876C06rgkIF/fMNq1W7p1qJKGU8GxhfxDpbisqtNHNnj9WjE53nEII/RoE6l1smVhGVJDy6Im/
	29Nfj6HJw7MJ7xPLc7f4ucu/QxjPHozHPAG/TjcCcH9j+GBmcACEAjSDSKMxWZ7XCKBu5al6u6j
	QMcyO5uWtBGcv1UXLOcyBuUPpAKAGqDVUv0DfLgvgY9sQotVOG/cTcDh5qrDi8V0zmYhRKLcOCv
	dnUUaOrd2xVCK8gfKTaVSex5ncr5LG6ae8fwXEvP9g0DlP5OnL0RTUbYfNhgZ45y
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr31599082eec.23.1798712678662;
        Thu, 31 Dec 2026 02:24:38 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm68866215eec.20.2026.12.31.02.24.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:24:38 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: willemb@google.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net 3/3] packet: fix VLAN TCI extraction on SOCK_DGRAM
Date: Thu, 31 Dec 2026 10:24:17 +0000
Message-ID: <20261231102417.299810-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229164035.659440-4-willemb@google.com>
References: <20261229164035.659440-1-willemb@google.com> <20261229164035.659440-4-willemb@google.com>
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

Hi Willem,

Sashiko posted a review on this patch before my Reviewed-by/Tested-by,
and I hadn't read it when I sent that tag. I've now gone through all of
it, testing what I could reproduce. Status on each point:

[High] dev->type == ARPHRD_ETHER is not proof of a real 14-byte header
-- confirmed, reproducible.

Set up a tun device, call TUNSETLINK(ARPHRD_ETHER) while it's down (so
hard_header_len stays 0 and header_ops stays ip_tunnel_header_ops),
bring it up, then send an untagged frame on it claiming
sll_protocol = ETH_P_8021Q. A SOCK_DGRAM tap on the same device, arm64
under QEMU with KASAN:

                 VLAN_VALID  TPID_VALID   TCI     TPID
  before (base)      1           1       0x4500  0x8100
  after (patched)    1           1       0x0000  0x8100

Both report a "valid" tag; neither is real. 0x4500 and 0x0000 are
payload bytes read at offset 0 and offset 14 respectively -- the patch
only moved where the garbage comes from on this specific
misconfiguration, it didn't close it. This is the same bug class the
changelog describes, just reached through a tun whose type was changed
without ever getting a real header.

[Medium] the new check covers vlan_get_tci() but not
vlan_get_protocol_dgram() -- confirmed, by reading current net:

  vlan_get_tci() (line 550):   gates on dev->type, ARPHRD_ETHER/LOOPBACK only
  vlan_get_protocol_dgram() (line 571): no such gate, runs off
      eth_type_vlan(skb->protocol) alone

Both are called together to fill in a received SOCK_DGRAM frame's VLAN
info (tpacket_rcv() and packet_recvmsg()), so on a headerless device
they can now disagree: vlan_get_tci() correctly says "no tag" while
vlan_get_protocol_dgram() still parses an in-band header. I haven't
built a scenario where this produces a user-visible wrong answer, but
the structural gap is real.

[Medium] vlan_get_tci() accepts any 4 readable bytes, no EtherType
check -- partially tested, mixed result.

Tried the SOCK_RAW-spoofed-protocol sub-case: untagged real Ethernet
frame over veth, sender claims sll_protocol = ETH_P_8021Q. All three
capture methods (recvmsg, TPACKET_V2, TPACKET_V3) reported
VLAN_VALID=0 on the patched kernel -- did not reproduce this specific
way. I haven't traced why (my guess is packet_parse_headers() re-derives
the real EtherType from the wire bytes before this check runs and
overrides the lie, but I haven't confirmed that in the source).
I did not test the second sub-case (an 802.1ad device with
REORDER_HDR disabled).

[Medium] sll_hatype is never populated for TP_STATUS_COPY skbs (the
copy_skb path memsets sa.ll and never refills it) -- not independently
tested. You noted yourself that this matches the old code's net
result for this case (a failed ifindex-0 lookup gave the same "no
tag" outcome before), so I didn't chase it further.

[Low] whether the changelog's "zeroed TP_STATUS_COPY skbs" wording is
accurate -- not independently verified. Lowest priority of the list,
didn't get to it.

Pre-existing (not introduced by this patch, not pursued): whether the
"skb data starts after VLAN headers" comment holds on ARPHRD_LOOPBACK,
and the tp_len/aux.sa.origlen MSG_PEEK race in packet_recvmsg(). Both
flagged as non-blocking by the bot itself, left alone.

One more thing, following up on my own non-blocking note about tun rx
vs tx: I traced why, since it's the same theme as the bot's High
point. Same bytes, same tun device, before and after this series:

                 VLAN_VALID  TPID_VALID   TCI     TPID
  tx capture (before)  1          1       0xa1b2  0x8100
  tx capture (after)   0          0       0x0000  0x0000
  rx capture (before)  1          1       0xa1b2  0x8100
  rx capture (after)   1          1       0xa1b2  0x8100

tx changed as intended; rx is completely untouched by this series,
on both kernels. The reason is that rx goes through
net/core/dev.c:__netif_receive_skb_core(), which does

  if (eth_type_vlan(skb->protocol))
          skb = skb_vlan_untag(skb);

unconditionally, with no dev->type check at all, before any packet tap
ever sees the frame. That's a core rx-path function used by every
protocol handler, not something specific to packet sockets, so I don't
think it belongs in this series -- just confirming the mechanism now
that I have it, rather than leaving it as a guess.

So: the scenarios I actually tested and tagged are still correct, but
the High-severity one is a real residual case of the bug this patch
targets. Let me know if it'd help to have a reproducer script for it.

Thanks,
Vineet
