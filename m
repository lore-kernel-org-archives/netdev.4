Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018192;
	b=kDLAmVDbU2be/Nih2wOW+dzJabIkQurT+s486cksOwxR1v08fKCh7F2yIPu7Gyx5YvX8
	 gGub3KtRml9+/Rz8f1BvIU80rIJEDKvX2PoE5FM355+KczOj2GVksopU99OLdWAfv+U7e
	 mNGKCgkOxJuNJElWMm/A4hYqgvSJFGU+KEbV85wr+YvTK8Ox04nyvsXxCz3xF3fGZbUI9
	 v4boMykDAZzbShTtrljUPT1xevmt5UXg8d5UpUhfOaW+dMgFsrvqjIOGuRFzKHVj7AGPe
	 pgqR7GU20TmX004+FlF5rwXQ7LsiIafDHz8CuyM118ObLAMu8LQgXd62QU25aENNdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e/50E+fU5mfFJMsqqUDYN8WckN7EtIQ9PGI7HQUMYbE=;
	b=PSMAbXB9PQHFXOmu+YRCgDOtEorpYK+4cso+u2vaWazjMm3Z9Vr2UNVI/4kH+c6RCKRV
	 j6mvQN+urcO3xTn+g0VdG6606D0eGveqBwnUnILAk3WNQsXSYDZkVwH2pxc3iSBiTJjCG
	 4eA1WRLY+FRCbLwWAygAevtkDFUHTdF35FWYdXAfVOwOPeRe3DhpMpqsDEIf/DVKKiGjF
	 8ZRc8HqmZxcsgbmwlUafNEZTZpGufUS0EumOJrnoLUNJZp+HATSVgV7BPs+ULVdTKGk3z
	 H0Fy9ETM/lJcWQScTDSQUwXH9Vfj9A/b3iyypSE/EzSJZK8E6FC0wyeONfGc6HiwJsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtfQ6O7g;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B2A606A32C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B2A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtfQ6O7g
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso4618308a91.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018191; x=1796622991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/50E+fU5mfFJMsqqUDYN8WckN7EtIQ9PGI7HQUMYbE=;
        b=BtfQ6O7gYrLqi24HBRxb0VArD60E7knCCoMGWJNUMEtH4RZDautt57pokL56xwQ2E4
         ydDuOqP6/FXJE4bLR3rugBdeHM00ixRNgPM27/9Xwyyc9Dc8HRApnuxR8U+Gk3Yqx1YV
         xKcNsXskEgtZGQrD/ojdMihjf6D52mmNmfF7mTagMHc+FACJgb38Zy2zOAmsoKu1fiXj
         eATBNVSNmnGxsVB8GRBLMthEAgKPkcZOScveL8pY8Oqa4WPVfHa1NQTuk7aFv040Mir2
         2pcb3x6l63vpfAiefGMtIWKPUvACm+hR1QnD1+1IeCY0MAnXbULyBqqnn+gIshC1Im/f
         t+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018191; x=1796622991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e/50E+fU5mfFJMsqqUDYN8WckN7EtIQ9PGI7HQUMYbE=;
        b=PnZ+BoZFD3f4BOc6nUVX6p45m0ybxNu7zVhQzdAXXHERtOjTivcLVLHFSUA4F9as6m
         UEHaM0tzU6FPTDRAIeyAUry7lx5HYFN6I0rmbfRl0rTmITGZdUM+pAP8cqLnyg6NoSv5
         q8mCgrCP4s5SVFnzHhriC4GxI5/7gYl0dt1t9k0K2MbrFJIyvDo+LJriqrlK91GwgnU4
         RTyPD96SqStFVkFEEjqSphZqRyj2Swe96Cn5Uns3yKlnKBJ+OA6QtTVPQLakSEXiBn5P
         20tOifWW82wUS5K4a3mQ41u2QWnytdUqKm9cGRjShHNIRnKR7YMxs67fK2qMNf2MST+5
         kOkw==
X-Forwarded-Encrypted: i=1; AL+hErGQx9XLzW9SHQdj4eKASk+U4H8caiq5STbCBYsXAGd4/NB39ua494jgaFE51E8fXRbdY6RHRE0=@vger.kernel.org
X-Gm-Message-State: APuU4Z945Nxe5/VR8hQFSxxYYGKreryshBFRUdw/McfIn5je+en+Xq9B
	YELTsrFKJmeKT+93onf7+CR2oiSkh7WWt8ZNRRYKkHqCcNxLxT2BcK4U
X-Gm-Gg: AZFdTZfK+slEIdXb3N21L4z+xTd4oDXk2pWG6+ZX/kE1YBFCerrdX5znZN7OppNg2Ux
	TEtYV113sa9rMSBatDeCSV5TAu87AgepGiGQ29vHHOy5WaCgUOYWUfXTE7nSdvP3Bv+wFRE1cIS
	L3I5Y01ZGk1IXSuM6p1PQGok8feANdULWgd2Zpw00JUZE2GDqWuaC99P7siRMaCLiay1kSgg8tM
	qgjlUjv/W7ijvX4QNrtUYsNgn5ptK8+XMcOu2zjRhWS26dAT2av2d8eFGOBWcE/dxiTeuFR51OF
	vaLuSQOImVZYRXgcXkbU7H3NVimqEkgsXRuwtHv1BmRHquQfUYnYxE4SqDSgoqWxuIWhFDbq8ad
	NGe/Ac87Nbban/mO1y0zt1us6LZ0ry4gTeXFZSBiSZcsx6sIoJu/i+bEUAWLMnnpKvKvOFGTgRX
	yZFhJZODAGuajT12UEOaJ5iNx7p7Y5O0wwOoj4lDUdXjcx+DnZrtAWpnmkiMmssss4+Bz6C8G4P
	4Am3kdiZ+buU0u23BZEtl9FkgJc11knAaqldNEqHZk031PiysXnRdJZoi8eMwlbet6zTlCgtG+j
	sQapAL572olHLgMBIyW7dx+43d6ubXDIRMNKqx8X/o8Qzd6W4TjsfH4RiL5yZocusAgIXPaXgRz
	ciSFQP+lALmZ+
X-Received: by 2002:a17:90a:e70f:b0:3ac:1629:4091 with SMTP id 98e67ed59e1d1-3b40a6295b5mr24479704a91.45.1796018191282;
        Sun, 29 Nov 2026 21:56:31 -0800 (PST)
Received: from d20be28ee783.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea770asm17578233a12.3.2026.11.29.21.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:56:30 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David Ahern <dsahern@kernel.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Dmitry Kozlov <xeb@mail.ru>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 3/3] ip6_gre: return the full header length from ip6gre_header()
Date: Mon, 30 Nov 2026 14:56:17 +0900
Message-ID: <d44228785f9c0173d8671caa36b9c551075e2c8c.1795755931.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1795755931.git.kyuwoncho18@gmail.com>
References: <cover.1795755931.git.kyuwoncho18@gmail.com>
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

Since commit 76cc0d3282d4 ("ip6_gre: skb_push ipv6hdr before packing
the header in ip6gre_header"), ip6gre_header() pushes the outer IPv6
header and the GRE header, t->hlen + sizeof(struct ipv6hdr) bytes, but
it still returns t->hlen. packet_snd() copies the user's payload at the
offset dev_hard_header() returns, so an AF_PACKET SOCK_DGRAM send on an
ip6gre device with header_ops (remote any) writes the payload over the
outer IPv6 header and leaves the last 40 bytes of the packet
uninitialized. A packet tap on the device then copies those bytes to
user space:

  BUG: KMSAN: kernel-infoleak in _copy_to_iter (lib/iov_iter.c:197)
   _copy_to_iter (lib/iov_iter.c:197)
   __skb_datagram_iter (net/core/datagram.c:402)
   packet_recvmsg (net/packet/af_packet.c:3573)
   sock_recvmsg (net/socket.c:1176)
   __sys_recvfrom (net/socket.c:2333)
  Uninit was created at:
   __alloc_skb (net/core/skbuff.c:716)
   alloc_skb_with_frags (net/core/skbuff.c:6940)
   sock_alloc_send_pskb (net/core/sock.c:3096)
   packet_sendmsg (net/packet/af_packet.c:3023 af_packet.c:3209)
  Bytes 68-107 of 108 are uninitialized

Return the length that was pushed, as ipgre_header() does. With the
payload in place, the tap also shows that ip6gre_header() never sets
payload_len, so set it as well.

Fixes: 76cc0d3282d4 ("ip6_gre: skb_push ipv6hdr before packing the header in ip6gre_header")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/ipv6/ip6_gre.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 9816c62c0c50..d824238eb598 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1398,6 +1398,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
+	ipv6h->payload_len = htons(t->hlen + len);
 	ipv6h->hop_limit = t->parms.hop_limit;
 	ipv6h->nexthdr = NEXTHDR_GRE;
 	ipv6h->saddr = t->parms.laddr;
@@ -1416,9 +1417,9 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 	if (daddr)
 		memcpy(&ipv6h->daddr, daddr, sizeof(struct in6_addr));
 	if (!ipv6_addr_any(&ipv6h->daddr))
-		return t->hlen;
+		return needed;
 
-	return -t->hlen;
+	return -needed;
 }
 
 static const struct header_ops ip6gre_header_ops = {
-- 
2.43.0

