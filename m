Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741488;
	b=blkl6H3u4G5M4AX1NssDzNKzhBr8+7/peqCke1O1rSlgE4/XXvhtn+wDcA5JphEReeDK
	 p3nE/BKrytTBf/e4Zo9w6M7DHwAAJGMNehi+kXB+UjZ9nGXmoOqFEEOjsQxvL79J/UWAE
	 GBjFsOXFABRivNUXJy/YX+dLZXND3cQDtQuk7B1cpgUSyaM6kYrgW1pXqdNfpxQqMChNg
	 xDgzNWVGL0mXEfIbR3KJx8nfmpT8uDyFXkQpKbQVKlXnPFIhIi/OC0jmvduQq0q8mnqZ6
	 RtXb9e0BClC2R0wToUUSJhRb8NoJeBRk6WKNVNyXZIqGBwol1l2nNtnfvKajf9/Mq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=co9CjWR4DJ8Nf/LL1CXgV0zsOu1U6L5OaQg1of3jDEA=;
	b=1xi5ay4AFbsKUGF8X9RbouEOXUv7vyWiVK69QR8R8315FZsI5Ui8Dydjnp6+VPPQ9afx
	 wGuclVfg4eVrlCf43x/oChvmFBWPcjJyuudSNiaXU7Y7L0nhdJ4rYghACZfnrOHw78zre
	 dCPm6U+WCKUHW0nrMJqwWreeaPamjvMPnpdFeTJwG/Og9I9fRI3pBi59GW5tR/NLkqnzL
	 JKjR1sb5LhYRsiUyIXJuS+92qHPEe1H9W4HG2Cy+6o0bD+CogNCMH4pxJVfRadD9RE6Nt
	 gO+IoBF2lc4xkgtRyb7vTfgYKT1RIrDCKtn3+N57ypc3wVONmiCltOczYXhYG7JBeiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjNmXxrI;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBDA606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACBDA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CjNmXxrI
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38747f42472so7211683eec.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796741487; x=1797346287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=co9CjWR4DJ8Nf/LL1CXgV0zsOu1U6L5OaQg1of3jDEA=;
        b=CjNmXxrICUlZtEwJFXJ1b6CweK4M/+UQc7XDwi4YHQ1c8l0pKQfybMTNTK1/klAmdY
         SOG/rYDwMuZHZOm+vjr4dqC7RSgOhumgSYMWMQjMH7UgCH3gwlANQ/F0Kkgh2x4zJigJ
         Do9CMaoKsRKNvhUvpNHjE0ZhsLdWpvelbz//adXoNx/DEoL6qgaFXUcny8XwQIekHXwG
         mKN1PaUhP+YPRDAmKGuZ+0ZQtruzYlgNIFnlQzuS4BrqCYAH9EXZ0kD2OwYWH1KYHI0d
         Gu7G3XGl3NmWkZUWI9qxwpYVWx/WNoNPdg0QzbcCA1a1iJ4AJWarcGay7H7gQUoH95RB
         4j4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741487; x=1797346287;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=co9CjWR4DJ8Nf/LL1CXgV0zsOu1U6L5OaQg1of3jDEA=;
        b=HWIVoWTw5TpBV8k36n2f/2llGRiA526dKNBDXuuPLYVJibhbWo88SKw/xdynBPaNsI
         hFHuGPPROvv4T2Bo4z35Cr0YztBW0Hx6aquMZw0uQb2n6YEzcrPlf56CGF9vL5jzV9W+
         DLZUxRigTK6K8Uk8bgn0i6M2S63fQrKyyUdXVvysE5+LQC6mz3wdXbFisplG6+ITI2yX
         09nOo0P+R3IzXOoehgxodoFDUsXCrB4hk9E/QcFppBtrpdf2tG2qkUGy1m5QsiMvKxys
         yUmY+xDz0GsOljjV3H6kPld9B7T3BQzwkXFh+cqmvaiRHys2Mr8zbiu5RsMHEJIocLr5
         JT3w==
X-Forwarded-Encrypted: i=1; AL+hErHF8v1s48vMubCIZjpRQWHcmyfca+DSAWb6ckJpILfTS/cc8KBIykK5pQiygGoGcHXPV/TuW3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnUXNKSqj6zSrNnzIFR2rsOONMptYD8UotlsoG+NWcXjBDA2/X
	r9BYUaDaWJSScrIWt79M6GjLGLxrDIYUrlImvPJ0ZYr0+jUwwJX2KPZz
X-Gm-Gg: AZFdTZdACpkYXuKK2PF378bgl1lDt5dHYx7et3hMtUJ9uAcOyfq3GCSF6wYQPLhKIjf
	jyKen1CEIwRdVCiEBP2YMdR7NAupKK9mYNIKDg30fOBjnaPYXUi0CM4qwbstXDhZ/Jbe2Bbf1IT
	LB3pd5kVzlM1yehXsiycLIm5fIwa9T7EVYn5aDJXA5LGZ7GemEPgHaEhceQh8KyN7Q1nhohpd7v
	/GXdxRMbfZyby1dXNHiFF0YjPlQyaag1DazJuHvpZRPHiEiE4bJL5W0XBFlunvj36oJfXM4Q97u
	0bFg3TF3qEorXjgI9APe/OLJjvKoxUYUs9KlRWgW/NoJqG/IIvkYS7OvdYKhbJGdfHHyzwv/q5/
	Jdoj7OnO40liZlCl6cYV4te8huTadwyH0UxOceVKosBEnBSOkZ+/uXLg2zn5HZsB7y6EC8dcfky
	8k77L8Qxt1Wz41GgBAOxnRccPuYncVdqlWAlkG7J6F/u7+KlWyr7EhuC2FenMBmXoMZNAFpduqE
	Pcxq8pRgPIlMo8SOGxHV+i8x2IFi0S+srGEtLHCkZiCFN1RdhMOlyz6kixxr3f/Hpln22z/3l+8
	W+gdajmXop6BhjJu7zsQ5pAnETQX0wbFUQtixEhpoUzX
X-Received: by 2002:a05:7300:3119:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-3875213a1f7mr15177959eec.13.1796741486364;
        Tue, 08 Dec 2026 06:51:26 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:51:4c16:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm54271321eec.26.2026.12.08.06.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:51:25 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: Amaan Cheval <amaan.cheval@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Yongjian Wang <echoowall@gmail.com>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] ipv6: ignore IPv4 routes cached in IPv6 sockets
Date: Tue,  8 Dec 2026 20:21:09 +0530
Message-ID: <20261208145111.882831-1-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261206170540.85663-1-juanagusnicco@gmail.com>
References: <20261206170540.85663-1-juanagusnicco@gmail.com>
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

Hi Juan,

On Sun, 6 Dec 2026 12:05:40 -0500, Juan Agustin Niccolini wrote:
> [...]
> The IPv4 ICMP handlers can cache an IPv4 route in an IPv6 socket. An
> ICMPv4 Fragmentation Needed makes the kernel look up the socket that
> sent the quoted packet by its IPv4 address fields, without checking its
> family, and tcp_v4_mtu_reduced() caches an rtable in it. [...]

For the UDP case the IPv4 route gets into the socket in
ipv4_sk_update_pmtu(), which replaces the cached IPv6 route because
it fails ->check() with cookie 0. With this patch the IPv4 route is
dropped again on the next transmit, but until then IPV6_MTU on the
socket reads the IPv4 value (65536 -> 1000 in my test). I have a
small patch that makes ipv4_sk_update_pmtu() leave a non-IPv4 cached
route alone, and can send it as a follow-up if that is useful.

> [...]
> The third way is an L2TP tunnel socket over UDP/IPv6 that is not bound
> to a specific address, which is found by port alone.
> [...] The third one was confirmed too, no brute
> force required.

I had found the L2TP case independently (code review with an AI
assistant, then a reproducer) and was preparing a report when I saw
this patch.

I ran my reproducers on net 06fe740f7becf with this patch, in QEMU:
an L2TP tunnel over a wildcard-bound UDPv6 socket, with the ICMPv4
"fragmentation needed" sent locally and from a separate network
namespace that shares only an IPv4 link with the victim, also with
the socket passed via L2TP_ATTR_FD. Without the patch each gives the
KASAN slab-out-of-bounds read in ip6_xmit(). With it there is no
report and the transmit after the ICMP succeeds; in the namespace
cases the peer receives all 40 frames, also in 5 of 5 runs each
without sanitizers.

> [...]
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>

Tested-by: Amaan Cheval <amaan.cheval@gmail.com> # L2TP over UDPv6
