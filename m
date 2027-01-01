Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813122;
	b=VGmsrtfKKaYAmJVN+EBYKxEk/UYinOtsXqxp2vlCJ0SqJXoMH7VB1pTwcxGNXKZ8ElN9
	 3hwFKGUrXt2RkXIZ8mysoVtpAk8HI/jeF79CqFbYJ/WanY5pCuv80RMZK1uKCb/Lhes9C
	 M/EGeUvlg/T+KCX8lKyuiWJZJ2RkjX+pbYtc/xRFzOkMmDn9cNFGE86J3jSYBttfBMjLg
	 KoBbbLxOvybn6a230Yw59ues8acH2nnhIPl4qYaeKIu5yjMAfY0z8gM4CrfvFp9dr8sPk
	 cTBXVJbSK7ALQ2yAKTQcor7dLdbc7KG/5VzR91FoDOSE+wB77SzmPPPMZWCIrZeQH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+7vyw/mSvEUPULfETfaGJQOxsoJaislHRjLds4WjiNM=;
	b=ETDqzZQ60nUuJm5be1og6aqIc6UrSb/867SSeqaeCTwJTZR39aLRhuz4mqTTDbsjbye6
	 zJnnToGMxqVj2OjyBNEWfm8U0Apc0Y+6McSdnVr93rz8og/jK5iNNXwDgVAu9+8SEXxKs
	 /FCwfMpfHjZH37dxe9hPIjCBfut5X7WCC6Cs0pPlT0tvn1UHr49pZQ6n7NRcRaqP+A9rI
	 c0fqnvmZsC/fHkLgP9cUeP3L7AYDI3tBtPMblx7D2MSdYhDSZMC44q8/fjnUSU6r/7Hz3
	 E1aZmxrxaynQ3vS+apwWvMf9KZkvl3DWly3vKZSbuGuAVYWHcDdm5RIG7xgxxaZIt9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwM5T7XP;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE510606A685
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE510606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwM5T7XP
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f717c96531so51643135ad.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813121; x=1799417921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7vyw/mSvEUPULfETfaGJQOxsoJaislHRjLds4WjiNM=;
        b=NwM5T7XPVvVbg5cQUQi35WBAj3k2KRArJOltk/YLt3WTkpU/ImefHlARBwpHnMQ09T
         h/eazQYzoWE2+uG1OLeh955tHzZXL9TD+KNNKSn8wBq8hMGDDw+1qDVcZesayLGRFkdq
         de7oYNcKlwVDVKuszTPyEzSiaJqV5FctrDt9ila3oszAdL3Q9uEsjERy4CPOhC6oeL+1
         BrFpEb4DdRdAoRN3viaZm9dC+Fk73BbaEiOLhdXOTlJIP1VeZ3ZCvpDwPX9NY69APiV5
         e0Tsp1nw+5CBIXfy6nPsbS/iSnrPxdIiqI+79HYlj4WvzVDn1SNfZqzVhkUne8TVbq6X
         DoEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813121; x=1799417921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+7vyw/mSvEUPULfETfaGJQOxsoJaislHRjLds4WjiNM=;
        b=rIPTMvC3k8WJkmnDSXawvqH3sa2F2ge0CZiAdpbwakcI0PBqx0q5H1ZUOws1ZB8syT
         qd+4ymRzHRNi5T5BFbml8DY63hbD1dWjuCClol5+A+ect/bGc73DJyjtSDJ9DjzoDQAp
         ayhdWYcS7XN6XWo9psV7cauC67I+C4GGIRdymZRwYftjcjEGCCaC2rwUQtNUlhQ8L7en
         lBRnQ2P+gdDE3nik63/gdpOIlZ8JgocLbL97QBLDQJ/7uXvoK4mJNpIgg3vlY99ArQag
         zda59PniDXA3wN5P3wCz5uIryUfZbgudNWEnlH2u8JCkXa7/fnAsfIkps77yhI34am/a
         kI2g==
X-Forwarded-Encrypted: i=1; AL+hErG3QTUPz2FLplSrypAQFgIXxMlOiBBD9ls8B1ppkaAYJZZzyIwBEvE3CYXLaTJc248h2fIVDKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU6em+Yq4dq/Asg62QilmcXQgdeYDVRWpRlJK62cTcj8Lu+Isl
	F14sJOV+rKVk80rz9+oOYkr3jtkVenfJHZM6vc4i+whTeglHxQSYnYK8
X-Gm-Gg: AZFdTZd0qKiDjvyGgh9jecBpyJ+RxRh59e2oP8+lazefXcwSsrt5LHKYG42KecHoCdN
	gVsa8xannX4TwnGKUyFaOVzS05HPJEFMeawbPmHXzcDAQuVclJm84FvvuK8AphlJH9RMz5wkvTV
	mflmMelTztPnKQdNiKedZ7Gh3Ajk16DiYGmyHrVuQbFfZROAAPWLUdBe22odvmXK2vcx4K4MwTL
	Rcm6KTgjf6SFS80c2OU08y7VAKSa4quKMUGVTb96fzb3s3H3jO0vcSqQm2x5aziAT2KVeXJLCMf
	U6LEAr6E3nSZiKLXgVlDRIZvkQVemIYFOLFZAGWBtF235LalOBDTskrRIBiG/cirqUKNvUrZ9xw
	O0wxzQmwRw2BkLc1wuQcO+coJTz3AlU644erIZOGpsamy7weZDGDoku2LDEixrrW0TNiUA8ozO/
	p6vr103PhqHHK4oBkV36mXP2g4x/ihHRVWQFkxZhDFAWkS9Xxrv5Y+FxXe1VVfXF6/CDnvmVPaO
	FPuvMSRx0buUZNQFiDNOUeaZhkiIttJubFGcqgg+fpaS1OhU4yQmH63YTOqZPDaW3wA/UNsQp4S
	aWn19430Rgfhh04p7rXjAjIknaCOVCJGi6YgX/zBVz4GAA==
X-Received: by 2002:a17:903:41c5:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f7722705e8mr250597665ad.68.1798813121075;
        Fri, 01 Jan 2027 06:18:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm270260345ad.67.2027.01.01.06.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:18:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] nfc: llcp: free the SDRES TLV list if the SNL skb allocation fails
Date: Fri,  1 Jan 2027 21:18:26 +0700
Message-Id: <20270101141826.1960754-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101141826.1960754-1-congnt264@gmail.com>
References: <20270101141826.1960754-1-congnt264@gmail.com>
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

nfc_llcp_send_snl_sdres() consumes the TLV list it is given: it copies
each entry into the SNL PDU, unlinks it and frees it. The exception is
the nfc_llcp_allocate_snl() failure path, which returns the error with
the list untouched.

Its only caller, nfc_llcp_recv_snl(), ignores the return value and
passes an on-stack list, so every entry built while parsing the received
SNL PDU is leaked, together with its ->tlv buffer.

Free the list on that path as well, matching nfc_genl_llc_send_sdres().
nfc_llcp_send_snl_sdreq() is left alone: on success it moves its entries
to local->pending_sdreqs, so the list stays owned by its caller. Found
by code inspection and compile-tested.

Fixes: e0ae7bac06cc ("NFC: llcp: Service Name Lookup SDRES aggregation")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
v1 -> v2:
  - No code changes (resent as part of the v2 series).

 net/nfc/llcp_commands.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/nfc/llcp_commands.c b/net/nfc/llcp_commands.c
index 80a00938c869..972deef4515b 100644
--- a/net/nfc/llcp_commands.c
+++ b/net/nfc/llcp_commands.c
@@ -574,8 +574,10 @@ int nfc_llcp_send_snl_sdres(struct nfc_llcp_local *local,
 	struct sk_buff *skb;
 
 	skb = nfc_llcp_allocate_snl(local, tlvs_len);
-	if (IS_ERR(skb))
+	if (IS_ERR(skb)) {
+		nfc_llcp_free_sdp_tlv_list(tlv_list);
 		return PTR_ERR(skb);
+	}
 
 	hlist_for_each_entry_safe(sdp, n, tlv_list, node) {
 		skb_put_data(skb, sdp->tlv, sdp->tlv_len);
-- 
2.25.1

