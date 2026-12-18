Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584398;
	b=Yz5N1UnQNfPTLfBNIVwhzDsJsMA+NaghWHxSyIz8LJxYg21ajcalQjwOgaClNg0PDFnX
	 gboWusRqzB3oExuTQKdkRESBygEsgHCP2GjW9STtFccVBCIwHnbT8ygFx2lEVxvTP87x/
	 XNeV/BDfNce9f1RO5g+QHSPd19ZCDFrL5d1IHe114oFrJyBpNJAsT4chGTcWRFVDM//BX
	 EDsoCRollXB7Zj+TMJMx42NJTKpOxTe1ScqpP/+1OWRQnCls+jveXu5X62S/i3dGWEztE
	 cral3pQ1GX5dlEpoXvIOOWuKZvOWMxDDilEDgu6ur3aouBGFk21qsJ0asLY9sU20YtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JQ+js8U+qgcQn0W+pTh+czS9hKSzFAShyTKF676uWwc=;
	b=S6V9Bu8hsiqwbULLiUPFRPMvP2KlxqBdPNLuDjLaZP/B0wtfNpsG3+4nv3KCkZ/3KoEN
	 5wAZ0OS2yfdN2BZF9MLWTugyozZPOlraR3M22i4j1zyjS/f7DS3khUwPlEQjky1iLaVr7
	 peBP5ExTpetMMY/DkexVBOIVz8zv/Xc2IzpwBv1IK6J0KWlFBrW4YWMRUPlML2BZ2QBCS
	 zKAJ+aZ9CzmspN/7SPxvCL3StJmKTPQSNcJTm6bah6KeBZVPLTSaPdTu4ekWteMf5L6LC
	 3uw5H9l/BSjKZdk2iWCZfxqwkaundQIJDgZJtgi3BQGrn8nqvScKKN7GVfpwGIhcu3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="Nf/4Y/vF";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEC4606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEC4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Nf/4Y/vF
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2181132a12.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797584396; x=1798189196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JQ+js8U+qgcQn0W+pTh+czS9hKSzFAShyTKF676uWwc=;
        b=Nf/4Y/vFzIf5PgOJ7v806/BTlHmLfDv05l961qFEQGeFI7VMVwxkUNveN1LnmTE837
         gaTKv0RcYvxmaMbm1DZ2Fu6aqHXuP7SrKm9CMavXbIDQ0C53HyFZMVDTws4aSWRPwQdV
         ODBm3vcPxr67IX/GMDiRLkO8M5psoyHtj5clpzP1orRQJwqLxkzzr9yagBqwQnRulrmV
         XYlhCWc/t2N4pU+Nz9nIovmv8bRl4EGDwKUwBQ3Vv6YuYWSuLRISGfmgkSPrbQJVf/Il
         cMR30eDzag/xM+Q3MqZ4oHnOSjwlDqBvbvvwZ6Hc0Kk3uxSB556FAAyDEG6X2h0vRhJt
         +MjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584396; x=1798189196;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JQ+js8U+qgcQn0W+pTh+czS9hKSzFAShyTKF676uWwc=;
        b=2nYt7T3IeD9NgQ9M1/IZBiq3Ii+QB/g9N4JlOt7inMcoN2jN4FRWcDRZFcrViJBkOl
         oaMR2NowPKrgctyvpzfa4iXBd3CogSi7C3/2iV/xp6EgEoDrxWDLzU3glMEiNgHFfaag
         grsRmWI9KsrlViq1HExZA1HO6dBrPNfmW4r9yD58Unk31YMnU9sWvXN+qwQSfYGcLKJZ
         Zgi2LfFsMaTVnVi9LoZ+80lQKHPeFr7X0AjDLBUL1lVUYgf+MDm7XBB8SP1ipEDvkFYI
         aICh4qFVAgFvjScaqVSHFEcnbh4VTjfdLuY6tJqU8LyQ6/Gs+8JziDUo7ydMDGgiVPr3
         xHjA==
X-Gm-Message-State: AB4q+uFRNPilYHxQXZL425ihzXsWb3zDvgljSHxYjQWJ7/6Cyq9RbFi0
	s7w61bRT8oHYul+47ZJ7p0uGYy28+oqZir55s1s4G3w/lh1ePPeHWMTSLZeID/AvEg==
X-Gm-Gg: AZFdTZeTg+uiwzphfg6EcnL57U1R1SSC5qU9yJ88kW1IglmgqQkZ/HfY9gmFhZxNmcW
	jWeDsmQYzuoqXK3Hv/RWK3ZL+NnByYFmCH6iY6qf6B2GCrZLFO4EQSGY+0g/dEqSQoK0tVR76qY
	bBMopkRN6A2/9CBQ+czLEVfGGFcta0T/09LC+x6tUnIhmxILdJgdMpPoLYikSQ3E/McAHQEkEpM
	bhMI+lWqMcWgxVwQ7M4ohw1w5RR5S91aF1wbal1nYPkrkx3HWC0YKUr97P2yoo1L+KHKyMjET0o
	0IXCPTotzikp7DiZ38sKuBUYXJ/u/eu9aKFP7Kmu9YBIGORtXP4B0RW91djkpjsg0vVnK/48kUl
	72f84hUjHQau4iZBiLWHxVQrnG+FvSqdwcOfnrsWGwZrU5ZK96Sdcs3iuoqTPENmIt1Y21eljHN
	Bx1dXuU4JSfYaZWniIFQu6oEoWTG1jTk0IWpoR6zx6k4VHs49tkrT+9pKiSYpAmAY5GQxSuss1F
	fGDHRZT4eY3wVA6z/Dn0MJC4ZKupwmW4BzyoGxkRl0ewVg9/XRO+9fJ9vnL5sSZxbsYN5FlRtKO
	EFX1CKSzdvxo4rPxfMmnPyCtiVKiai+3mmj4BTwhDrtJaMkGOHeIWIX2WgnyLhI6kl7bPMfl0ih
	x55/TFzoz4tD3LPEKRDNGn8alVVVHAruLq7vivO7s3VCbKEgYuiF3rbB6RarUQDv6m0HB2CTxge
	YrMGnpKaoh59NBPnqPqZJHMEbRbrGvfDNaGrLr17C4cKGgZdhFeNIS98jmBowBQm4pgkfRCocBk
	ZxquGHvJRKQOF9jNVepWNXhu1I5Y+BogQHLBqgGJVhodZVqtNFX+UvO+wgsL08AyNf1jN0FquZY
	+83XpyrbIMPhDSFe957pMwXPorZRUf3P5i/w0fDBPAy2vRbjqnkoj3uLSjxQzSlo
X-Received: by 2002:a05:6402:ce48:20b0:6bc:9f1e:9f29 with SMTP id 4fb4d7f45d1cf-6cb34ba2b5bmr1844685a12.30.1797584395852;
        Fri, 18 Dec 2026 00:59:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3836972a12.29.2026.12.18.00.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:59:54 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v2 0/2] net/sched: sch_cake: two shaper accounting fixes
Date: Fri, 18 Dec 2026 09:59:50 +0100
Message-ID: <20261218-cake-ackfilter-window-v2-0-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Two fixes to how CAKE counts the length of a packet.

1/2: with autorate-ingress and the ACK filter, dropping a queued ACK
that is longer than the new one wraps the window's byte count, and the
shaper is set to tens of Gbit/s.

2/2: an SCTP GSO packet (gso_size GSO_BY_FRAGS) is charged as about
65 kB per segment when CAKE does not split it at enqueue, so the other
flows lose link time to a local SCTP sender. A GSO packet with
gso_segs 0 is charged nothing.

Sashiko's review of my net-next CAKE series pointed at the first; the
second came up while testing that series with SCTP.

Tested in QEMU (KVM, x86_64) on net-next d3b2e59b37b1, one module per
run:
- 1/2: a scapy sender on a veth, CAKE besteffort 20kbit autorate-ingress
  ack-filter-aggressive. Without the fix the shaper rate ends at 68697
  and 69052 Mbit/s in 2 of 3 runs; with it at 230 to 261 kbit in 3 of 3.
- 2/2: CAKE besteffort 1gbit no-split-gso on a veth, a local SCTP sender
  beside iperf3 TCP, one run per SCTP message size (2000, 60000 bytes).
  Without the fix TCP gets 334/217 Mbit/s and SCTP 17.4/17.7 Mbit/s;
  with it TCP 446/426 and SCTP 243/288 Mbit/s.
- 2/2, new in v2: CAKE besteffort 100mbit no-split-gso, an SCTP sender
  alone, and a tc egress BPF program that makes each SCTP GSO skb
  writable over its whole length, which pulls its frag list into the
  head. SCTP gets 797 to 868 Mbit/s with v1 and 90 to 96 Mbit/s with
  v2, 3 runs each. With the program pulling only the headers and 100
  payload bytes, on a mirrored copy of the traffic, a kretprobe on
  cake_overhead() shows each pulled skb charged its length with v2 and
  146 bytes more per extra segment with v1 (17000 to 51000 skbs per
  run, 3 runs each). A test module that queues header-only TCP GSO
  skbs with gso_segs 0 on CAKE, as xen-netback passes on a guest's
  header-only GSO frame, sees each charged 0 with v1 and 54 bytes, its
  length, with v2 (gso_size 1448 and 65535, 20 skbs each, 3 runs).

Changes in v2:
- 2/2: an SCTP GSO skb that a tc program or action has made writable,
  fully or in part, is charged as one packet of its length; v1 charged
  it 0 when the whole frag list had been pulled into the head (Sashiko).
- 2/2: an skb with gso_segs 0 is charged as one packet of its length
  (Willem de Bruijn, Sashiko).
- Sent to net-next instead of net (Willem de Bruijn); rebased onto
  net-next d3b2e59b37b1.
- v1: https://lore.kernel.org/all/20261205151201.2705110-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  net/sched: sch_cake: count the arriving packet in the autorate window
  net/sched: sch_cake: charge an SCTP GSO packet by its own segments

 net/sched/sch_cake.c | 34 +++++++++++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 3 deletions(-)


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

