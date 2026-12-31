Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704624;
	b=ulxy+J+5UGoubducT6r09ZjkJXEBIWfdW6t6up8Dd/m+yRm0Zs6tnlVRCpvEsI8XLiEf
	 3Jx/WU9P3QVuu7qpPM2OoLrJ1jVL3Mp23UqXsqLs3OPMD/MSoMVfdxgka2qMS5igzj3mU
	 4+GgeBfbcyzOL/A42MZkh8DtbMGywQqtGyeKe+31YFVFVFvcSv41StDIy1itDsrGX2IrR
	 7xzJye+qXBkG0N3L483GB+J7qbv91svfxIbTfwXFjek9MSLibhdYdPSsAiuoQ3/UNitLk
	 KR/TEeX1gKwerVD9dXA77EY12kx8stCfZq61SDE43GoMoizvcLzsOj8dkhgpR5j1NEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TojsCz1n5QiXYBa/+bn38FRn7M6TIzr8GpgYl9Uxp94=;
	b=ucJeYojJEckJ7QzQOsN/IZr/QOWNkTCtlkyd9w+DTbBl+FgiXq5TBwvzLgy6EoQOd8QW
	 7NRMNcF9DxXnAgL2eK/UQP29ZSyIFuEXXaW74lL+5ffcUIkOfGwo5fhNcmZ9cKpTnw6j/
	 2Fb3ZPgMVX1pIfwaj5HvTZ7SBl2vP+0v+J8oTEo5zaKng2oJepKF4OmCSXmsiCGM/PEmQ
	 CotvmgThU//Upup0z+32H+R0+t1hYNiIKJIK9NGgoOC1n/JHNN7kMOa4HxkoE49cgqKe5
	 uybfNNJZ5xoyNFPkDJgHOjeFUux68v2GeVy2Y1CcHEaiactNhRamRSTACTnHme1c4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HH2FVe6o;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E250B606A68B
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E250B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HH2FVe6o
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso17393684eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798704623; x=1799309423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TojsCz1n5QiXYBa/+bn38FRn7M6TIzr8GpgYl9Uxp94=;
        b=HH2FVe6oLFp6mvBSZkxiKWI9tzfg1COHy+2l3aG2emdQi7FP3U5fRtZR10H/+AHY+7
         CiyJlsM/g7f5xeGYJpK2Fmf17UtHKYvyUesaGwOOgJTNg2Eysqu1M/B3BARqaKF0Ub2b
         BT9fuvL2QAkq02OyJ06RfQK7ZspOTrUWSwjL/VG6wrpnWhKes5rSJ6gCNgZpQslmp7Xq
         o5rpcbWA1ZbtToAj97uYovNAYbp4xzDppmgcCVxRCmOpbwpPU3v/T2hoZ7xw/vdVSK7t
         MNVUWobLlmZFe2FqGISj885qhBIzEoG7O5BU5KVYeB6nIJ48aQux7hbf8yQ0sh0Qencb
         cM8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704623; x=1799309423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TojsCz1n5QiXYBa/+bn38FRn7M6TIzr8GpgYl9Uxp94=;
        b=kxVcCM7SNKaRuxydI5xkdRUmTFp1sA8CDyrIGMk+9pG2nXD4QrlUcqLl69euzJRDFH
         0VRhVIGC3/4Eyb1E/kgZoPdO3SKnWHJwhZbFb6LjTmmFVuBTcefzOY/TWN6aFolmS/AS
         ntv7r5IrNKm3cHmf/dSvG0fUVeCYy0WNhLJnjFzelpynhJbz1L25V/PsKZhiqFs9dray
         Tavnu+CnLZGLHEaNWl7j0fzO/Q+ejE3w42r7ZNO26S3odDy9vcLfHTzx552ew6zL6xL1
         yT9JxS4nuRMY6x3SmVLxzfgU18F7a+Oaj92PuD+UnEHUE7wqETjvQbgZNZDPC7SYVCUW
         5s+Q==
X-Gm-Message-State: AB4q+uGJfNCVccQFYWHhIAQ7kug06y1GFwxpwvL/v2CHaPMtIxJ8TQuU
	9yCgNz/wKauGr/CoUKj+wNZTO6Tj7dGlJga1SwsKd5i1neG1WvPIbVAOi1CEnHGE
X-Gm-Gg: AZFdTZfhqHvI8REGpnqqilkKHPWBk23YjEOE9HiyJQV3LxBWJ+84nNX/A7n4BBZw8kb
	h15rXPod7kt3q7iisoVQrCyDgo+Jig6J9Mg7Mn9K7ToHalHGTUleiSXA0s/VeQkYcBmGZurNkfi
	Gbb7PmhnDV1R3IGKOy3XUPhajoumRi8zKnPTVzoam0JxYBLANf/SM8GPp7mUwjn4adzxZr/L9rW
	Kn955vvT7XjzX48i9koIU6T7UduXFGqpX4OFv1fi8fyWOCxrV2zKuSTYejFNmKy3jJ9B75fU8ZL
	5FZzZe3sgbczBpBmO8WYjc3sZXPcUcaAMhB8I1qm/0v76uYVLXoWXmJ2iwToVYki10k4cL7wnaZ
	hIg8CzdkRL5HNf9zCsO6JvLxD4qbYlYjgRxh0pHz05eYb+e8hAqqaNInJpAfiOCiBkFkrpvP19n
	e7ClJeEg2ddkkawsxMWa8v4pWBGyoKfNLSQyd+zeholbQL9v9jXVuyv3oTBkTmNuEjPi63aNXpj
	Zwb8PhZJchn79OQOEYQUmaONt+ke09+k0FL6nkd5Pks8nVaz8Cf/2jN2wsmn9Fc4BVsU0RAUpmH
	iLR7zj7zRLp29S+KdUmz+2iw7jQ5NaDzypegzGJux1/SR37rHp+WPf6ZaCHSGCWTDdSEZ9XPl6k
	DyUY9kaAo4JcK0E1IEoUKfxuW9uABwMg=
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr46967948eec.20.1798704622904;
        Thu, 31 Dec 2026 00:10:22 -0800 (PST)
Received: from sohail.tailed9083.ts.net ([2406:7400:125:ed4:e521:96be:848:1c81])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm59332968eec.9.2026.12.31.00.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:10:22 -0800 (PST)
From: Mohammed Sohail <mohd.sohail.biz@gmail.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 1/2] icmpv6: Keep echo replies in the ingress VRF
Date: Thu, 31 Dec 2026 13:39:50 +0530
Message-ID: <20261231080951.172391-2-mohd.sohail.biz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
References: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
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

An IPv6 echo request can arrive through a VRF and reach an address
assigned to lo outside that VRF. As reported in kernel Bugzilla
222148, the reply can then leave through the main routing table.

For an L3 master, icmp6_iif() uses the device from the destination
route. That device can be lo, so the reply loses the ingress VRF.
Use the master ifindex for replies that do not need a scope ID.
Keep the existing interface selection for link-local destinations
and the special handling for ::1.

Reproduce this with a veth pair between two network namespaces.
Put the receiving end in a VRF and the target address on lo. Keep
the local rule ahead of the VRF rule. Route the sender prefix via
a dummy device in the main table and via the veth in the VRF.

On unmodified User-Mode Linux, one ping incremented the dummy
device's Icmp6OutEchoReplies counter and timed out. With the fix,
the counter stayed at zero and the sender received the reply.
The new selftest case passed in isolation. The full networking
selftest suite was not run.

Fixes: 24b711edfc34 ("net/ipv6: Fix linklocal to global address with VRF")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222148
Cc: stable@vger.kernel.org
Signed-off-by: Mohammed Sohail <mohd.sohail.biz@gmail.com>
---
 net/ipv6/icmp.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/ipv6/icmp.c b/net/ipv6/icmp.c
index 7bba9d393295..cc2b816075ec 100644
--- a/net/ipv6/icmp.c
+++ b/net/ipv6/icmp.c
@@ -999,9 +999,15 @@ static enum skb_drop_reason icmpv6_echo_reply(struct sk_buff *skb)
 	fl6.daddr = ipv6_hdr(skb)->saddr;
 	if (saddr)
 		fl6.saddr = *saddr;
-	fl6.flowi6_oif = ipv6_addr_loopback(&fl6.daddr) ?
-			 skb->dev->ifindex :
-			 icmp6_iif(skb);
+
+	/* Keep the ingress VRF unless the reply needs a scope ID. */
+	if (ipv6_addr_loopback(&fl6.daddr) ||
+	    (netif_is_l3_master(skb->dev) &&
+	     !__ipv6_addr_needs_scope_id(ipv6_addr_type(&fl6.daddr))))
+		fl6.flowi6_oif = skb->dev->ifindex;
+	else
+		fl6.flowi6_oif = icmp6_iif(skb);
+
 	fl6.fl6_icmp_type = type;
 	fl6.flowi6_mark = mark;
 	fl6.flowi6_uid = sock_net_uid(net, NULL);
