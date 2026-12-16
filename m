Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465476;
	b=Nz/Io92OIlRAW87JPcqyLFfE4N9EwSR3aa0EwQUoTzN4SEYwwSq2BboYzUF2SF0hLMh5
	 APNgVOb+vYuze777uV5yMUfXuU6E+mRTh60BNzN5l9v21zbXCqPxbeM9MHsC6qZH8Yg8o
	 6Nsk2XZOvrhwM1wULegNFxdEGp+zbv6Cg+Ec0s+2HYOVu4tlmrduwovRA8pVjRtV1pnFe
	 F020AET0op0UFrPsl/a3oa4wYh1sAt5aTos1dFF+2WZbe1YqbB2NPltjRkZ4vNYd2qNeZ
	 MwWp71lyR/NzjXIlPc9O8EKMvUyXU1Z9/3XhNxQgp7e7Ojs7hfOyNyuwJk/HXb6RR4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=St6b07cadrCSA2rn0dB0f7OLEoGSW2gosMB6cR+SaCU=;
	b=ENzN3IdchIGHAiZH3uGA0o87/S66NHLlQlK6dwwtOJ/Pf68U4XC4QkpLy9aA/VSyqPQ8
	 GMd6C3T1oJ72PROk/t+56JSUg3y2GuHbNUM67tRVov3a6M42u7WENGosemdjfbMZc3jNq
	 RGw4HjzLbPoBFghFURZ5KCzmPFw6N7y3P1xn1CYmW77WCd4t/C9GgBdFUs44CcWyk1bXY
	 hyGsg/VH9RUjf+QZV4pzeVQ/3ZDKwdz383WcbY4sybqvzTTHJxia/cOV2oIVK/2PRIpjC
	 vne5XYOhOtCnGui1YmXeMmXd9b4At+ubOUKKi0pjHVSuuVb8UhgwVTUGsEqqFgq3muw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3+IJu+D;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C16606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C16606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3+IJu+D
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f0394b923aso61715e0c.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797465475; x=1798070275; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=St6b07cadrCSA2rn0dB0f7OLEoGSW2gosMB6cR+SaCU=;
        b=R3+IJu+DSpFk4LkfQ2W+tuBBR1DY5eR2fn/WseQekQ2tjOhwiQIfSqMF3lO2RMV5Sx
         4+YIzDO5h8u0a7R6jC3PlSoHdmCH/RflS32EZ7yMqYtvk4UUmgaYOGXo9wqoV7FIERIA
         aSZvn87EFg5FWg63iah/k4NMollt+1jYa2R7SAkkxapqih3oa78rQ9uS1ZzmC93QGe/k
         I27lVrxP5dXsDrAkVppwqwxdinJP4Yf7z/DES9fR835X0O6e9Dgz2VrrE4AjGzubYh2H
         wJ88+On+2WUspCJGF5Xji1oW0pJELieg5GPFFxriPNJUEeUj3F410513mvkOxPVilfJP
         NiEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465475; x=1798070275;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=St6b07cadrCSA2rn0dB0f7OLEoGSW2gosMB6cR+SaCU=;
        b=Gu3zynFFbe4u0FfRvtgbGfebPZAQ3Y2lnIbavKPe8dZgFf5LrYTkNcSCaKTdWHGON8
         m/NH1LhiiCiYIjzjAPH4m4F0hGxSjlf8zQ63ooNKMzodamYAun6n76q4Bl7boNK/cSs+
         2J3cWyWCN9UNIrJ/it1gTfXqAKA7ocsmGhEukgxldqfO3lHEvMjD8/9+LCk9B0ybwHDM
         Sa8hw6LemNkJblDka8Wt/srTpbHZOuVoIKbcv0rLAQa4i5FdIhdHwdndpsXrkmaxSmbV
         IYtSl5DtmAz2Wj1wnqXlmkDoqbCJZSScPRkTTN4NzMeLN+kulQ8FP8mLxebIHy4g/ijO
         2xsg==
X-Forwarded-Encrypted: i=1; AL+hErHmK5z/1fi84lq7iXSvMgg6pMasUt805JO4t9xE0UNVqo/8s5NESv6On8TzAmr/SUY6xxzY3k8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb9Mgj+Gz0meuLMjtaU8PfAMA9G8YIJrzN3tvxnjMEOwqYSTYU
	Wtb/x8KqlfnMFAcLPu/Z5XEWNVLh0ZohUK9omAxrfYdhQ2lztVSop8Dv
X-Gm-Gg: AZFdTZeHIAQmKL0M/4wWzi/qi0h5zVbnLhJnDMICt3d/4nfIzJglEiDL7gmd3q/q5I6
	sXDdv/z9YSTaTv6hUFTuckLkbNTkVYzArQ9BMUQHxTIJHNJTzcyYDY0xokhnuTrGioTBH4hKJPj
	ARSCpCbg6/3SaQyvMS0ymoZ2lOwJ24kwoaKqSaDDCsJz3OBN9jrjTdSB2Md6JZUQL2nlrAxB1eL
	76TzpgyRpbpz4wx2rQ2rrZ982olFNODULfVPiWYS5gqjXzvyLDNH9TUxfBhksoIS1EWfOpODuU2
	v0Vi92/kw0cYXZQj8dIIh7AUR8nLGPDQmt5KE+XiZ/ZNN21S7CmPm6VbgNZPEGEdjyo+BgEYVVh
	pmhes4UnCFJAIRy1dfVI/rCHN11XAWgjXPRdT5/ej2DcwxF1VpsLSZy3fEuPSa80y7RwvAwQjrZ
	FV6HdCaiOVsHwv7p/BaWbV1TD9quMtFfdbF8M/T6uJSlVqI4GHX7sZFU4IybJUJQIfzL8d7ZeLt
	sTjT9RcQC8fSgBk87DJxmVVKloJQ4lcILy9pxJTeeS4Tw9e0Eh5ocpT2SlPPth/2L8nh06HcfZz
	dVNzO+s6hnCJVhjzxTXRR4XbGgp8DLO0IBpf7TYoDAMPx1UjnSmVwZ4AkV/3cn6/Cg2XhHRmnZl
	Cs9n2VAXcfXUFkJbO01Au8zwGcZtGrWD4MSNOmhNfOzXhcXTvTLG9b5Q=
X-Received: by 2002:a05:6122:289b:b0:5f1:7d14:ae8 with SMTP id 71dfb90a1353d-5f1bfb5323dmr3213e0c.11.1797465475253;
        Wed, 16 Dec 2026 15:57:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm1864846e0c.17.2026.12.16.15.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:57:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 15:57:51 -0800
Message-Id: <DNMKBXYV7Q0N.IK5P4QDLQ5DZ@gmail.com>
Subject: Re: [PATCH bpf 0/9] xdp: fix truncation and leaks when copying XSK
 zero-copy buffs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Graeme Smecher" <gsmecher@t0.technology>, <bpf@vger.kernel.org>,
 <netdev@vger.kernel.org>
In-Reply-To: <87bdaf6b-55d6-45bf-a206-cde5b33d1d4b@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology> <DNMELOSX4XEP.33I9I7NH716BD@gmail.com> <87bdaf6b-55d6-45bf-a206-cde5b33d1d4b@t0.technology>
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

On Wed, Dec 16, 2026 at 03:43 PM Graeme Smecher <gsmecher@t0.technology> wrote:
> I don't see your replies to patches 3 or 9 - can you resend them? We 
> identified some bugs on ixgbe and ice, so in case these are the same 
> issues as yours, I will post a v2 tomorrow regardless.

Sorry, they didn't reach the list.

Patch 3: ixgbe has the same bug as i40e.
ixgbe_xmit_xdp_ring() sets xdpf only in the first Tx buffer.
ixgbe_clean_xdp_tx_irq() and ixgbe_xsk_clean_tx_ring() count the frags
as xsk_frames and don't unmap them.

Patch 9: the 3712 bytes in your commit log show a bug in ice.
ice_vsi_cfg_rxq() doesn't set rx_buf_len for a ring with xsk_pool,
so the NIC uses the old page pool value. In a 4k chunk:

     0  +--------------------+
        | headroom           |
   256  +--------------------+ <- data
        | packet             |
  3776  +--------------------+
        | skb_shared_info    |
  3968  |                    | <- data + 3712
  4096  +--------------------+

xsk_buff_add_frag() writes skb_shared_info over the packet.
The bug comes from
commit 3a4f419f7509 ("ice: drop page splitting and recycling").

