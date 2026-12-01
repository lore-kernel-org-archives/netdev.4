Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111867;
	b=I9C0/dkGiVpQoMOeanrVlOAV2/yCGEEEWnLl/n1cJL0SaEDSzA/XtK5i4YEQT6jA+Erw
	 aXsmaP9VH/VruCZRd3aTxv0N6+ZhkJ1E/gfxBn1uAE3vQ0TDrUKgfOizO14JHIftlz2x1
	 fjOVaWkuwIAHs14Z+/OszyQUiK5e8PCLRGNfJgXmoGPO1+VFlNo3+ZvdK3rFR+80RM8lZ
	 jTcRYruT5CGcFbENqcYfZYgJVzyI0K96en3CIpsurcKlmQ3kQAcn/OTIfW2ofTbDSz6h/
	 YlAo2R8qYjatFjHGE3/ZOFiU/g3t7dK2AzDFkEQUDAHsMw94Ee8ZlzosCeoxpL21oKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=MONZdEku5HVj5ezhmFClOUpIzykrax+77+Z7AM41gMA=;
	b=2XDaK9/WyVoVOQeAO83+pL/K07aEQTJ8qaB8pEN+N/woWlRAQAeWLizcaVUVX5YrpXzY
	 JAzRJSkRZMQ/lD+Ucx7ejjFDVPKxUyH9nnWEvRMLHTxrfKyq3wHW3CedAS5icu6IJrjpk
	 VGP6Fj6DL6mMbC+V5kWj+7HVt9dEC2VT7wNMB4wnDNbuw1RRKpgSAjlexNWsRKq6NPbCJ
	 9lAOPXig+n7+gChYKxgwLLcS/uBpcicG3LfguMumUSQmYpHjOp3p+CvbhVwbLqOec6I4Z
	 hPMFDqK2beCDi3sWDsMqg4P03YxdIwcHWzz96FxwcU52suEaOqx6aIFHVyzmYvfcmNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K0d6/MzD";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2029C606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2029C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0d6/MzD
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso15780348eec.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796111866; x=1796716666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MONZdEku5HVj5ezhmFClOUpIzykrax+77+Z7AM41gMA=;
        b=K0d6/MzDiOXdOEcyHhsXEeJ9kOznobJeT7YAqSoEOrSw12Cx3F46XMvHhCwfsyb5fj
         TIJ4PTrj4y2+76HwaxglPrJVxIPSma08yTP0ILEOgBzLaJYIBuY4D7FvInHQkYswcnc+
         lU9ig2WxNx1Xpua/CUWZ+K+Gm7zn4FAY4CAOK0jbbBTNWU3J5tEGPGiP1llQgXicVJFW
         4a7h7ZPztg7zwjF87TUq3y86pP+dNJp9sMcAcloahbT9sY5jaz8T24PMLPVdwBsFdTJ2
         E9kb4P7dpECPApCAhHRJ0w8NNE/2Az3O5HFDMDtt0a6j2knT4YFfuscMQ+TxHMtAznYm
         CXRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111866; x=1796716666;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MONZdEku5HVj5ezhmFClOUpIzykrax+77+Z7AM41gMA=;
        b=LqXnx+N1Fj0tk9Tq71C9V/jhBpNVSpLkCyVoMQKLmWkIvmX4DKMVoYndfH1d5pPSlv
         DDU75DbSHC6YgF5DboEOKCN8FmROEGexs5N+NT5im8ZjljWypGYhMWa5Xb88QK8F2B+9
         EwV5+tf0cC8cbAlZv3hWSGNzBVtIyX0s/ZNdc8lp1eC4nq0n9k8VtqXZ9QxpI/NfA2MJ
         03wr+wbGwaAWVNjVRXd8Teh/sDZUnfRmZONn5F9XIm8bV3IVgJjFlHpIjFnpOKC9jiGs
         YrkfrDvX61ddDXoRMDz5JeMbB3K/zklDJskITFR7C6hflJBw7E4X3g0884TT+1/VGF73
         m9sA==
X-Gm-Message-State: APuU4Z//a1iu2S46sPy4p0JGmwCXoip23YVb58K+/WzympbNNgosnL1e
	jRdmFRyp7Ylvg1uSkA+NwyKlRH4hbgBD58PLWCy+q9WqFXyw/2UBX6d5
X-Gm-Gg: AZFdTZcUXLw4oVxpq7ty9/bFYill2fqM4WCgY1NMUxejpUQMRBOlowEWwOZke2fktgc
	XaAgHMi9APyZAk+/K+NZ+UK2bxbP1Q3oJEnTEABYvYyQHIuSUGvj7E+lZOOCHiDEwSQKYsncIKU
	/RQfc5V/qrbSAuyjAIoUqk1h9DQItJWZ+nzNRuj/pMeIoDi4OKJabXvHT9Kv1xPB/DeQu9dtfz9
	+g5HLYnojJQ6Hpp9Q+r3xqxr8oPqliBQPe0YjJbsIot6mE6slazqXLRzJ0w/OQy85+tUYom+FVV
	MrUX1F3pGY19h02vHojovdjeIwfCntOtedkTLrPutgkuISs2xka3wAqamWoJrhFHWlnCLcTxW5H
	MYMRE82CWsJob/sFF3dco3YsJVwmLzvgxnW2bnom90w3aZHM2w4dkPDP3uLiL55LD32k0XigvHr
	Rfmfhsj1WSJZShGFhcLKmeTidh4xPK/Z3KuCJmqFwIIB6l6ZEljr0YvtUeNqWr48RwO2hBp0OSO
	U8breJEzYdSKc2x+Oh3rsTrokTmREaD0HmsL9W23vIHt3Ce0IgCWqfjPsERTGHIoc9X8ox+drj+
	jZkitEl891zlD0WrST9PEzpqwFzBiEH0Gn8jsHN+FZvbJ2+0t69ecv6ze5vnLHdCrEd2CdEvpvf
	didvQgupxMtNTomk9LgVEuc88P69DNEOanw1pF86M7bE856jccrMapLllSlhwgOkRl/s1SGDx
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-386a0d136aemr41166110eec.34.1796111866048;
        Mon, 30 Nov 2026 23:57:46 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm112046693eec.6.2026.11.30.23.57.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:57:45 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>,
	stable@vger.kernel.org,
	Petr Oros <poros@redhat.com>
Subject: [PATCH net v4 1/2] net: reset the mac header in __dev_direct_xmit()
Date: Tue,  1 Dec 2026 15:57:30 +0800
Message-ID: <20261201075731.36746-2-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201075731.36746-1-kerneljasonxing@gmail.com>
References: <20261201075731.36746-1-kerneljasonxing@gmail.com>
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

Compared to __dev_queue_xmit(), __dev_direct_xmit() is the only open
gate for skbs whose mac_header might not be initialized. A few months
ago commit c2707480cfbf ("net/packet: reset the MAC header on the
packet-socket transmit path") solves the case where AF_PACKET skb can
miss resetting mac header if a few conditions in packet_parse_headers()
are not satisified and it will cause out-of-bounds access.

Similarly, Petr reported an issue about AF_XDP path where copy mode
can also trigger the uninitialized mac header problem.

In reply to Petr's patch, Eric suggested to add the reset logic in a
general layer to stop future issues like this happening instead of
dealing with scattered cases one by one[1]. So anchor the mac header in
__dev_direct_xmit() exactly as __dev_queue_xmit() does, before
validate_xmit_skb_list() so that ndo_features_check() and the vlan helpers
see it too.

For callers that already reset the header the operation is idempotent.

[1]: https://lore.kernel.org/all/CANn89i+aacS2PfaMXnimzGgbCLz-JSnqo6QyoS122Gf+kxya3w@mail.gmail.com/

Fixes: 35fcde7f8deb ("xsk: support for Tx")
Cc: stable@vger.kernel.org
Reported-by: Petr Oros <poros@redhat.com>
Closes: https://lore.kernel.org/all/20260817153957.3177627-1-poros@redhat.com/
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
1. this patch will be backported to stable branches to fix the xsk problem
   and will also be merged in net-next. In the -next branch, I'm going to
   follow Eric's thoughts to handle the mac_header 'issues' from the driver
   side, and then finally remove the guarantee (reseting mac header in the
   core stack layer) like this patch and that af_packet case.
2. this patch is also a prep for the second patch in the series.
---
 net/core/dev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index 3c58db732761..6ea2fd3506f7 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5149,6 +5149,8 @@ int __dev_direct_xmit(struct sk_buff *skb, u16 queue_id)
 		     !netif_carrier_ok(dev)))
 		goto drop;
 
+	skb_reset_mac_header(skb);
+
 	skb = validate_xmit_skb_list(skb, dev, &again);
 	if (skb != orig_skb)
 		goto drop;
-- 
2.43.7

