Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564816;
	b=3iiAt60nSXREC4nCQwYM1k0GJveWpRl4I/nGNE6hNYNl0+CtcqLY+vSasr3NDUHaepix
	 DZ4WSkc4nhqs7PkDR1hkEIaCStDtflYnS866SciOPNC9HfdKLRXM7sfN2hls7uNe+mwBQ
	 zr6dgr2rdLMYMQVaZEMmtt11lihK8n/rnlj9JQ/2Hu+EUI9wOzvhzKPAcLnrUkP93IoGv
	 HLbwGzC7oogN2UFb1u6FlAFMVUIPrUuvjcYIZ83L9x2mob/KIehybZ1IQrIIu67mnztSB
	 Q70IFxN1Rl9rYXUMcDW97WER0DVTgX885og7pA8UZkXzzCtx1VqbESDOfO+NUik1NLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:In-Reply-To:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
	b=URjfZ0C/vQGd6xZNFOlYZr5RrsK98oFeuqD1crQtLa9nfB4IzXjJg0qV3YQxSkEvwMgg
	 cE8f63RSQiuQdzcscoIOK5ffEPsIEo5nyuC/07DRzAQ4w+M3QJTI3Mf+xZFQcPw33drzg
	 T2yJGDaefjJ+dAtS/G9B28YJbvbvHCqQcRB5eqEdlz66YhH5wDYy/ht6TOm3mmln7hu5l
	 BBkWztYtvUSuQAWy+YiI03xKUA9hx/JAKBKefToGXANRjXVJm/+203WgWmmA7xBNT+iiq
	 kLXOsoKPX/HI0FWjoTzoG1l/uyMBv7CT1sIrxxA3YbxoeP0TAjD6EVBFRRvfE0hsrDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7Z2J0mj;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AC8606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AC8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7Z2J0mj
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso93739a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564816; x=1798169616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
        b=M7Z2J0mjO/iYYYklj3AnI7gu7m8K9KH8IgUESKXAdIQ7cDosCk/jSEMu89ih2kjj2z
         pHCXlkqdQQExpZHoxCjtOGIpbM9ky34fXQXwuz09DaS9cQFeaE+S1i0EAnaRnFI9YWMK
         dU/wS8PWSpc8+rMCdGYZUFJcVtYyEvCaja0sd3VWNuukHz4jzQX2YYQdrChlbif35fEI
         qQoQDc7LKtN9AduYYvRMZq3JYzbqUUgM+RbH621YPxxUd0P/Vq0fNr4GlrNrbRnbyVhb
         lTYAk4eplDRR50X/m0PGspL9nkuQl7sKdKl2n0bsPiBBSg3eqGMQeCvES3MPlHjXAifd
         hnyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564816; x=1798169616;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
        b=KNMmXm+Dy5rZbvQzIDwTLX0SfYbZqHvAIrZ2dR6CY/CibRjTQKHwNUYQLqS/U+nNmR
         nw+AosB1LfmuUnM5doUrOrJ0ylpy2fjMdpOZY2A4uwwl1Nuveom0ZtEOT7uPtxLvZrnL
         b5PQItD6CBRRFCm4/jDd7ryITa2hIxeC848wqIRzRAEzEVmCGkrdYY9VCY4eouS7JFDo
         EF0yHsjpqs6wUwAHRKm/k0h8OuqVTzOpBK/yiviOkcqqi4VrxlyKZoyl9olcDkPgltRe
         vzgthkmyH6gjJGvs8uddjcYX1D2hupDku57odopO07prVAseq7gWPHx1FsMlCOW4xqOG
         L9Dw==
X-Forwarded-Encrypted: i=1; AL+hErFTMLH+o8Va+dZKAw8VDh4QSzAaeigVXEKD9KaIlL7P6IofdGejwimhMoVGk0hAX2NNYoSEOEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ40fbHFVMsdtwn0p+8iksY/omX2OqMY7mMxjb55iu5bId5+vN
	H5vItjJE94fUD7oUv5wMVhiMfNWr4VmxW5XhdJtv7BtggHbWUlmzRVQG
X-Gm-Gg: AZFdTZeuSG8QMdBqTzOJP0rh99QYMMqBpuH54DK0vOKdtrMEzcQGrNWTcL3NlvHv3+D
	dfZFqD4RH0qZipHdhcBL3K/yyygrESPN0ErjSMB3YhZAMM1JiJ8Zej894bjY8JZbaPufRU26JJT
	5LD+TKXeZ/jCCuarbV6cOTonKFE3Kv1Xo+9qA6IrDMIp7xlrbW5dN8E6WvqDQD4X/rBO61WNKCF
	438Oj61m8JIS4k+iqVuw40uX9yWreCkuenF1t0ndWULNSPWCV0Q3urnBIF91oB4XN73BsOxP6P2
	1fXWfBL2yF822i1PO4VPCT41BP2pWlvfBMQanXRPtbhYERi4aoT0QiZb9e1oSINRojIqh9lSB9E
	GGW2RTYyvOtbsyCEP2+1hPSDGqje17Vg3xR2mpoEkNKPAr632KpBaeYnEruROtf40QIojx3NePV
	5Xgs68jvwA3WCeh2WXyASelQR+eyxEZQKFWzLqB+3udIwHgCE2dwuZXOVD30J95EWt5xbVmCxe1
	G9LaqjAqSXyd8SCiqwmEfMbc3Kvinc2Q/frOEsBHDCRRYSGBdmrAO/sW0U0gWWqi9Ibu2qcluBe
	2+NSnMUVaqDQCGHgbamWWQAYwGnM0rSTPwAII5dn0IRj8jp0zWF+56ddYCUYDohvr+93NLPhear
	KoEh093G5fiya5I5/CjQ0RoS/
X-Received: by 2002:a17:90b:3b49:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b96fac3cd3mr2218621a91.6.1797564815798;
        Thu, 17 Dec 2026 19:33:35 -0800 (PST)
Received: from reply.eml ([139.226.0.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm19589732a91.15.2026.12.17.19.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:33:35 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
    netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org,
    Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Fri, 18 Dec 2026 11:33:13 +0800
Message-ID: <20261218113313.266992-rreply-miquel-xuyuqiabc@gmail.com>
In-Reply-To: <87h5gbdg78.fsf@bootlin.com>
References: <cover.1797519720.git.xuyuqiabc@gmail.com> <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com> <87sdzvdi3t.fsf@bootlin.com> <87h5gbdg78.fsf@bootlin.com>
Subject: Re: [PATCH net 1/1] 6lowpan: validate the headers used by IPHC
 compression
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Miquel,

Thanks for the review.

> That is too long. Write it yourself.

You're right, it is too long.  I will rewrite it concisely for v2.

> That cannot be a real list. Trim it down please.

You're right.  I will keep only the two commits that introduced the
unchecked accesses:

Fixes: 44331fe2aa0d ("IEEE802.15.4: 6LoWPAN basic support")
Fixes: 3bd5b958c2a2 ("6LoWPAN: UDP header compression")

I will also drop the Bluetooth IPv6 header validation hunk, because
bluetooth-next already has c779b53b14e4c ("Bluetooth: 6lowpan: Validate
IPv6 header length in setup_header()") with the same check.  v2 will keep
only the lowpan_header_compress() error propagation there.

> We need individuals identities because there are rights attached to the
> contributions.

The report came from an AI-assisted static analysis at Nebusec, not from
an individual, so I will drop Reported-by: Vega in v2 rather than put a
non-existent person there.  Nebusec is at https://nebusec.ai/ and the
finding is tracked at https://bugtracker.nebusec.ai/f/10805.  The AI
assistance is recorded by the Assisted-by tag, and my Signed-off-by
covers my contribution after verifying and testing the patch.

> This cannot happen, can it? ...

You're right, the negative case cannot occur on these TX paths.  v2 will
drop those negative checks.

> How has this worked since the beginning? ...

On the regular IPv6 TX path the offset is always 0, so the accounting
change is a no-op there.  It only differs for AF_PACKET SOCK_RAW:
packet_snd() resets the network header, then moves data back by
hard_header_len (40 bytes for a lowpan device) with skb_reserve();
because the frame is at least hard_header_len + sizeof(struct ipv6hdr),
the network header is not reset again.  Thus lowpan_xmit() reaches
lowpan_header_compress() with data 40 bytes before the network header.
The QEMU test as root (CAP_NET_ADMIN/CAP_NET_RAW) logs:

  DBGENTRY len=80 data_len=0 headlen=80 th=136 nh=96
  UDP header: can't compress
  header len 41 skb 73

So it is not reachable through the regular IPv6 TX path, but it is
reachable through AF_PACKET SOCK_RAW.

Thanks,
Yuqi
