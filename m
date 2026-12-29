Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528830;
	b=5HFkHj4yZK9DlnBmhHq+M7mjYlUOJDWkPStuP67BBdvHKaGV544Mxnx9hqCDLxDyNHsj
	 40pNy9WxqvBJgW6HUlkee6FvrBsy6vcyQyH/rPWRSUiGjHWwSE9XdowVqmEUlauXqjgO1
	 SJ/14Qu4HHU4Bi0mQZ+nevMMwtWjjwUmBwrCBgMgdzqwWlvoyYaMc43Pcc8w41hPD8yKJ
	 bOUUkh8aljcc5QS9G/aTfGyDMLOnT/cWtnpy/zdO9O79ALu28IMxwraEzbc3lFltO5k0O
	 c+p/WeUEuQxu2giTE6E0eJZ+vaQtRjvMAouuvlXtORLDmYyJQFmPMnc7US8u9ou2pTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ek4GzapnXhaq81DvqEDtszwqWP44LqVt6jc67wxtB1U=;
	b=mUKzu5s58EXlKAL7ePMH6VQYC8GELI/QfAH1J856871UCotE5OfgEi72XoFgvGZapTCL
	 LJOAAehC1RIdMNhmU9OL0R2o7BUEZhWiZkUVBJKfcHcwOFkt4zVWu3yAvvbaflcxK5i88
	 TRUKqp0LfyKC2EzH5CI51exRNwYAPLvfzdRQy0Q4AW22+A2H4/CQMZRSEoeoxVfwdJ4Q1
	 wBzQQuI6hYHhD+weYzBPk2041e9gZLK2IcXpHh2GaKRTDkPt7K3VsGj39EYSXHYhVsVQV
	 AxQZ9MjWylmxkGRbNcAZdVYcwsQXdUgbjdv1SGF46iyqbZFsXmp37zjkOOreDTGSzKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5ix607x;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFD5606A684
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFD5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5ix607x
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f7470ce351so55840005ad.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528829; x=1799133629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ek4GzapnXhaq81DvqEDtszwqWP44LqVt6jc67wxtB1U=;
        b=g5ix607xL0srlukvMeiVpC7z4uHmUUiJ3IaSpd2YdZIQvpGTkznQOks1O95DuXrcMM
         05f8QdoC2bmMIk6X2G1AyJWwUsBK7UET6lFXMtBTm5u5bkomUQbBqqdlWH9x/Nu428xD
         BeOvIVI7dhJNmgMmATPiUnS3urO1su89x0ji+ZiCFCgq/UYjyZePfIzAxHaeA08DqbDV
         iqSsTq/BeS6gSD5ydWGFtlrlrjvZveIsfIHTWd8fFVUKrDp6GNB8WyCuwzGiClqOI/Ai
         KamSQxz7Ic0R1RdrAkuks5ykYvsdEzDE0uFbGWdSOAv0Bz4yc/Tz+IVI9xydwYS4T2of
         QnqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528829; x=1799133629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ek4GzapnXhaq81DvqEDtszwqWP44LqVt6jc67wxtB1U=;
        b=MFC7hiXvBL2k0ZrxzOq73zCKrDkVuZYQ+wxqZpzypxGabdiKrkI7N601DiyvEQ/vim
         lRScxKcLSnZEYXrepGTzpW+Z7lY+wQcauzGDVESxVTgSE1s3yF+KomHGg7/YvHsMp7VX
         vdIOLX4YHp25z6Qur3na/JOZig19EKRu6/v1dTNzYprxdoKZ2Xcs0ZlPAQpVymT5Tpmw
         pyBK0OSbq9jl2JixgQvvAFqtAFS+Re3JmcjvaBn0hsnrHMjggWjNZNIj1erycmP55Qxi
         GbRIf2upnAMyL2g+f+3SmeeKikP/YSZ2WuVcP28vFeuqKUcx76/jlhXucIEB9dAqc4Nv
         JP3A==
X-Forwarded-Encrypted: i=1; AL+hErFgxkaDXQ2RLH4YA8xAgcYbsmUL+WPlpfmoC2rkuaa/G0Au1ZMRW05kyZqHooFgZmpHWqpA1SQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9/ZhLii0qi0podwxrHqErcarSQsWCtFnzRBPE02vNnuJRHxgY
	xyjzNJ03eD1kvvacn4s+bYkSArtbSXTfdHc3ahhNV9PTbJT8bFXTT1bq
X-Gm-Gg: AZFdTZdDGfCXpZ5wEA3i6a+n6p1nSsHDTxgxUSgFgiW17h9NGAY+lGQ5z3vpWf3rYT+
	dOv8UlVK70Krr7aevmM9JacGVnl75d1bWBjvM+tnpDElUT5EfRDEAT7eL2Y9j0v2+ZX4sOxNYQc
	vduR+cBeEs2Rg59R+vm7du6xBlwb5v7gNtewL0vAqaLYVfdLalbYzcUP/YqUlG7cZLzGfgFTI2n
	hRao/wTqiMTxK+qymXq41TbFWDXIec9RhqIxOSpz0VvmjL2dqkpoe5EEsYNiz+Cf+13CcTndE4M
	DFZvdjoNidqaWneATWzjzZSpxed88J7WHoEaxSMz0pfm3uwymuPDxDx00Pe2+07i2Me4OA04tw5
	BZPLTVPFIHx9Wi44gziqD0kOQBDYdxQRCZrql1SC7WD3dNaB+4BCPVsZDYAZr8Y7zAGtCIUL6mR
	IvaD/yecLKw1CTgCVjraZy2GaNW7P5Y1tsFFkKom5IL48GHj+wXkzNs0Cdm4yEbJ8JfXiVrXE2V
	PsrbZcnELkKbjDDnopW4Esjrg3l3ovz9kKAd5l2AnJE8SaOl9Q7XtO4XQuiRzDcQvYqbwp5jhdD
	P++Y0eFclOGnfM40jkRFT0AMGvFyMpCDRIAzvtIyXqgtpMGdBawQG3aEwE/teCKOhg==
X-Received: by 2002:a17:902:db0a:b0:2f7:6018:ee85 with SMTP id d9443c01a7336-2f771b06aa4mr189978745ad.0.1798528828976;
        Mon, 28 Dec 2026 23:20:28 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm82071825ad.15.2026.12.28.23.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:28 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 2/3] tunnels: drop the conntrack entry of the packet from PMTU replies
Date: Tue, 29 Dec 2026 16:20:12 +0900
Message-ID: <20261229072014.143-3-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.143-1-sbfmt06@gmail.com>
References: <20261229072014.143-1-sbfmt06@gmail.com>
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

If a packet from a bridge is too big for the tunnel, the ICMP error is
built in the packet itself, and the conntrack entry of the packet stays
attached to it. This has two effects:

If the bridge floods the packet to several tunnels, their errors share one
entry, which is unconfirmed if tc act_ct attached it. netfilter treats an
unconfirmed entry as owned by a single packet: nf_ct_ext_add() moves
ct->ext with krealloc() and takes no lock. If RPS moves the errors to
different CPUs, the old area is freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x12e/0x350
  Free of addr ff1100000a495000 by task swapper/0/0
   krealloc_node_align_noprof+0x12e/0x350
   nf_ct_ext_add+0x170/0x320
   nf_ct_helper_ext_add+0xe/0x60
   nft_ct_expect_obj_eval+0x1c5/0x5c0
   nft_do_chain+0x28c/0x1700
   nft_do_chain_inet+0x183/0x3d0

An unprivileged user can do this in a user and network namespace.

Also, conntrack does not look at the error, so it has the state of the
packet, for example "new", instead of "related". A stateful firewall on
the host then drops it.

Drop the entry, as commit b58d74963320 ("tunnels: Drop stale dst when
building an ICMP error for PMTUD") does for the route.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 4cb47a8644cc ("tunnels: PMTU discovery support for directly bridged IP packets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/ipv4/ip_tunnel_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
index 6c2855adff2..244e415fccf 100644
--- a/net/ipv4/ip_tunnel_core.c
+++ b/net/ipv4/ip_tunnel_core.c
@@ -278,6 +278,7 @@ static int iptunnel_pmtud_build_icmp(struct sk_buff *skb, int mtu)
 
 	if (skb_valid_dst(skb))
 		skb_dst_drop(skb);
+	nf_reset_ct(skb);
 
 	return skb->len;
 }
@@ -384,6 +385,7 @@ static int iptunnel_pmtud_build_icmpv6(struct sk_buff *skb, int mtu)
 
 	if (skb_valid_dst(skb))
 		skb_dst_drop(skb);
+	nf_reset_ct(skb);
 
 	return skb->len;
 }
-- 
2.43.0

