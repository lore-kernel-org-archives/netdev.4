Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709704;
	b=BDAJz+947DZBI1UXU+LwUS7abUQccvKe/rBT6R3E44ZjD4jIwpeZ0WuFTCveFSZ208oW
	 4xXf/CUp1uGgs1F+TyvrxupE9td5Uwa8yNHJZtUUZMKHTE1OS+Nk5o2qzSjiiTY6HJHhA
	 mrHhGsFKwCV8V8RdGsO0rIWIEfMcL1gnnWm3iKvbWeQY19su82PO+I4AL5I4iRmSA4nOg
	 qZXRZ5KBnC9+pdDe/UPl2ZUkko2sMMjJ5cPiwXUlTK/vMadWM+Xw3TKlz+0qzTGQsYc32
	 xC6kbPpvsrDe6FHrNUMBoqeiMAzLm8c0NE1cXCIbVLpIqW+b/mCZbFBr7DEYSsxOSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h2yQTlYBZr6kJiszqKCu0l0j28OnqJYbwsPQ0jSNcW8=;
	b=TCjJ5mLD9JCsi5nIX2FNTbkv+44uFTRRaVJM5TQ2ns/URgrUvc7ohdW7tYdmULah+kw3
	 1P9+4aZ4F7PYdgvFRK8+uatQuMFsmpwN5L4K2MAsUb68n+FswhWK2n1ZoVjT3rU/3lf2O
	 /Om6lCadqLJY1pruivkihcwyXMNyzl1sMy8/SeEEJR3JTNpuxOtcGHrYonkCp7ZtWrXtz
	 iR/hksVJfVnc/nrxLzI1iVklP23e509XvX3XY6ve/4+mNqki6biRnW7pBYZsmuU6Ppjcw
	 nb3kTg8k47Duv6f4uBUu2rOQXl4AwB2c4lRaNPt/sLbffDb/oPZBudMk/GacEWNv3lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsdvs40N;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8855606A686
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8855606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsdvs40N
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5032114eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709703; x=1799314503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h2yQTlYBZr6kJiszqKCu0l0j28OnqJYbwsPQ0jSNcW8=;
        b=jsdvs40NfhqHDpm8GEiPsL9aPWUSgZezJevceW++LpoP5UFH9UWsAbm1pX0ofGVum5
         Sz/4g378v5GNT+w98jLiJWRUPx0FS48z1fvbSeyPLLw8LEpnHS5JgQoixXU/1OWO7Vji
         6im/3MqvcYjxTrb3JRBttD+WDcdNepkku9kAKS/RsOJGoTS4dxOFNRy97DpCc8NfLWVv
         Jom0++QJGiXDQsPGzakIbQQ0hJbchCKTvGrY4i5p2EUze/gVty6wYWCzgoLsfzvHdEce
         n0U/uRQxRd25GNEq3nsGfb68Xqvxr3QU8RX+x2Nd8xPSvDlsF2iGdp9nytW/UFiuNwSh
         V4QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709703; x=1799314503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h2yQTlYBZr6kJiszqKCu0l0j28OnqJYbwsPQ0jSNcW8=;
        b=rBcQzu5lhvAL9LJHPlbqrQubf4nsvEo0+zteo6Skxxv0l0vtKa/5uLmW4UINWYWXxk
         8KBQauATs5X5E9/OdpqXPhVblF8qYd6VFbVg5BIcdISQ13AW6lu/ClKnnA2dGCpneG5m
         eu1sKOAJUS7oynfCp+Z1dLVTAx/4KHcW4c8e9wkNGE+gBn1xtIU4i/jJ/iq+10HNi4V2
         D4NuFoyyIlWj4DAVJr0ybSF8JAgMMi8bNEXhvc6O0c/wz1ea9b3Mo5d47Ma0477cK21m
         lhhaa9BxxtKwmPkTOmJQa80zQK+uyOCoT5EeIdCFfiM6/CVBh2QuyDjLegaaUQZ3IgYI
         uQEQ==
X-Forwarded-Encrypted: i=1; AL+hErEFBhmWL0M1Exe1np8sX80dDE01mlmYjiuKaUNAHixjkXQobM0ToHui+I15digDNfe8MGhTR1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3G8T+1WDslYnETOKQLhqGF+jhLFT18WuZCWIKpo4hzRyTXBzu
	0OKzFKN4GugjfsnxNNhEKPDsAAk364Mfo5hkPqlahVbmsfPx1kESpgew
X-Gm-Gg: AZFdTZfbr2IDLuFXPePrbzC+u16rjdF0oualYw1UltygbMjSVydr8hQnxq9fC1j2Gtr
	yC6hgl6GA24WfCUn59dKPApxA1u5izAH0SXijdnXZw+mmLu21HMk4S8xWQ7qXoauF0l8FpzRGpp
	ncQMDl6mYKncfaXOI55ODE2c8kWMNlFGpChIss/PuI0TxCbyf7wL/bY5J4ZVoRfV2qV0XdPbk6i
	DaFnpztagRvorRXXbiXHImdPoD/TZycqX9VSLBCCEGsda3qzDEPONziRp2x0Xm3iD4kGA1rx4P2
	bnYd75fs0whAuKiV1p1IQfpvDiS4kgVA72rbZpt+m/MQWcF+WSe7Oq4Uh4dqZv6WkXyC5OB9HCR
	hk2r4pkoqwX9NRcIQosdshJZatqJsv4DY29JezHafLoJ6GIr08di74pSN2YlGVT1y4v3s0TIz/G
	r0AZBYqaDVurZdxbddaFV3MFzUp0+L6xWQnv/3CK4+cgjBOjg1XbdbkhHk2fSlSTb3XTwyKWma6
	iMv1ShAq/tL604U2NlXY0YV9Dl5XUw/6LowkaMLjpYcvWMco1PFpPSC74AVXA5mj04elL+aso3d
	qJMhvtOtXGxo4Glj+CDWf7xc35mQG7dl6j1+5dS4g1Ogq3QZzr+EkwzsaaZ/LVDq
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr48919961eec.3.1798709702878;
        Thu, 31 Dec 2026 01:35:02 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm89810344eec.16.2026.12.31.01.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:35:02 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: james@jamessawyer.co.uk
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stephen@networkplumber.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net 1/2] net/sched: em_meta: do not read the VLAN tag from the network header
Date: Thu, 31 Dec 2026 09:34:54 +0000
Message-ID: <20261231093454.197806-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230-tc-vlan-ingress-v1-1-80bb9c34e2b4@jamessawyer.co.uk>
References: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk> <20261230-tc-vlan-ingress-v1-1-80bb9c34e2b4@jamessawyer.co.uk>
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

Hi James,

Tested on net (32e1a4804), arm64 under QEMU with KASAN and PROVE_LOCKING.
meta(vlan mask 0xfff eq 2), packets matched out of 20 sent per case:

                                                     before   after
  veth ingress, untagged, src 10.9.0.1 (control)          0       0
  veth ingress, untagged, src 129.0.0.2                  20       0
  veth ingress, real VID 2 tag (control)                 20      20
  veth egress (txvlan on), accelerated VID 2 (control)   20      20
  veth egress (txvlan on), VID 2 in payload (control)    20      20
  veth egress (txvlan on), VID 2 payload bytes under
    skb->protocol 0x88b5                                 20       0
  veth egress, 16-byte frame with TCI (no ethertype)     20       0
  veth egress, 17-byte frame with TCI (truncated)        20       0
  veth egress, 18-byte frame with TCI (full, control)    20      20
  tun ingress, untagged, src 129.0.0.2                   20       0
  tun egress, untagged, src 129.0.0.2 (txvlan on/off)    20       0

Row 2 is the bug: on ingress skb->data is the IP header, so the source
address 81 00 00 02 is read as TPID and TCI. Row 6 is the behaviour
change your changelog describes, reproduced with a packet socket
setting skb->protocol directly, as you note is needed to trigger it.
Rows 7-8 confirm the length check; row 9 (a complete, real tag) still
matches on both. tun has no Ethernet header at all, same mechanism as
row 2.

Not covered: the KMSAN report itself (this machine has no x86/s390 to
run KMSAN on).

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
