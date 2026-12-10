Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905802;
	b=Nv0Eoz9QLGf/XP2Jdtwr9o+XDov1zJeeIr52v3Mh3PQxt2GijbutniJNIPyMZoB9lGOI
	 Grx8A74+4jSAom0navlnBFWez10akeLauFld/s99whm60st3p+3u0fT4PPP5rOu2IsEk0
	 hELfj7rsJi2DkbMU1jvY8Ik7N+O2e6AvaH+eqsN6lg4xjnMDYMYFmsN43FQdLfa88Z1wH
	 H671NoQMKTFzacIcAqsJxqvIdq62AhM0bJ835sBeHLJN425YEW4TKqiTedkgq9ZhDSNOT
	 VqrAxnsDjL77BsVXs7X8Jn+49I2RcH3W6IVAvkbWqRUaxcJnrsJlvyRA907TV4mYR5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iLJagKo/kWtn221vWvettKNwX3Y/cdlPbcGT2E5jUcE=;
	b=ShHgxpXjJZAAvuYEr8l/OFVhsWed68OM5Q7ZOvp8L/OiXbK33uBOGnVJmVv1zClfiQAf
	 t/mV92U9t2MasBspubA69KWWDflqJa/jbnRlENCzeVg+DPX56t/JE92rzM9cuL6e6QxIf
	 +psWRgWW5MHh225ygvpkGLD8jwXCwZ3BZ7HQUxFFhjaJWMmpguCiRg2/ixeqAr9BBHYwI
	 CDzcbV4vub3WaOwgqzVj0U6UwbIltms7w48DWm4+wWPbPXJoHDuXBKu5xu0bakRvC8yyy
	 Pd3ledYTm8IcF9c4SWHtSRMXaWSGYhMcTQVn8l1SmQZTR30JHfcxM6zcj0u0J4QTDTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKxTDRxW;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD657606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD657606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKxTDRxW
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so3460241eec.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905801; x=1797510601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLJagKo/kWtn221vWvettKNwX3Y/cdlPbcGT2E5jUcE=;
        b=hKxTDRxW/25PCz1OMu/hX0VnJysPw//GPE2C3hPanTXmbjtmlIP/UloGTZT6mTfqoa
         9uCx7vamZzRoI70QUJnW5ASAwj3X42yLFw0rUnXps4kreVSVZMVki+4o6ffLt4cXVUNT
         K16ix4zaQ1Lt43JMFpH+jviWJCKTBClzsVd6ueb8D/QkKNnH1aFka3oLkPln4p2lubYz
         mUErLyUbtCdl/JL/bb7faKIyd8jLz3O32A+Q22mzWEHaPMmjz6+oDwZORj6HEcZ5VqAF
         P9mBREReuc7CDJlrBnAIrqp04reuNMQ6jXW8/9X2GRCrm2k3wOxUEGeXNDGKSkAb6IAp
         xaYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905801; x=1797510601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iLJagKo/kWtn221vWvettKNwX3Y/cdlPbcGT2E5jUcE=;
        b=NcX7/4mjuyhGN0cJ8b0Nu7L/cY7qSVdqOhXW/PFntE6q0a1yZsm8bg0JRRNDvFXZqO
         YE2jAkeePnbpgqM6rJ0sy5T4LyzO1Ljrb/bqqRSOZ+qaG64pKb6CCI+dTldzX6TEfp+Z
         iht7x9pWlRk7U3QLobpXQSeA1giNfgZuxKVpFQ5mXQjycDTms95sgUNdYmqK3hv2OZUl
         wI+ICwlwKhmPqhNSpkMpXpzHlBBCUSCTT2tZ0/VLNg7BC9okyNjvms/uagso93PvrLrh
         OtdhU4saee+2T5GpqKZBxKnvJjrOUwToxpxXZVyCLaFZrXlz8lnDwyinXfOhBbjdMr5F
         nmQw==
X-Gm-Message-State: AB4q+uF7HRawFuPr6R9jOmPUkxZQrTcYPDz26FZXELxf56TfACTxZS2+
	WZeT8Ga/wK/DByX9zZ2nEW0FSI+0CszWbujYTkdSbSVvoM1YtMeewb36tYYR2/Ni39c=
X-Gm-Gg: AZFdTZf04IDANOSGFrTBA1gtKnjDnF+sTmmpNInrnjLblYZHSkMV0mZgX1IxR4VzDf+
	dWD/HhGGBcbSG0zafP0cvg2xgwqcMMq+ReSkDhpyh2Eu1VScj1ai/QTsUJ5DXHx3HQov+8F1EV5
	xI/yrdDBVE/USM2MLQyFNSKQQJ8ZdoyUqjI2IX2rLKjZo8VWmnCiaveO4yNclzapiFV0ni5H/r6
	V6CunO6MNa+0zc3p6DGwvfKmmQ1GcY4SRO7sk+e0/2paIs/W1z/NyGEXvi7Hk35fQsxh0ngDFdO
	haLyNnAG5senoqYyAF+/DxnkNL3qX99eqJvqM76I5DiCVL7AjsbK5swCIDrCgvvxFbyqNDwK7yT
	63ewD06Jd/NWNtbg9kfzjZkx/fnu9K20tPm53u10/+llV86ATYJRPuNKw5LsQeWuqvLj9cOXwDM
	vNRJElH1Ldn0tfNmk81fZQD3ToZWvNrqW9HHGrfxguJ7XJ17j+WJaXLip8gjcSpXwfeJWKzuTxP
	sOqkBuWn4sI6QTGdI0TDDQotKYBYc/ORHuLZS7OzMXA8itXaQyqy/LwrA7sXFvVp0PwAf9kUpOD
	om6m4ujwTZZ/4fXlwH23QP3ffl9dOfmQ+mJ3jtaiYVi1Kuj5p97d+j6vdoVr0ACE8V1lqwQghqG
	0mP37CXQQ4YEv8zf1xiBKplPEGbnH7ctVhwR93w7gVT4VBMRV
X-Received: by 2002:a05:7301:5091:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-389bc354ed7mr5591598eec.19.1796905800719;
        Thu, 10 Dec 2026 04:30:00 -0800 (PST)
Received: from knomputer.. ([2401:4900:8f55:f867:353b:ca08:9f30:58ac])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm19460458eec.21.2026.12.10.04.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:30:00 -0800 (PST)
From: Anant Garg <anantxgarg@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	jiayuan.chen@linux.dev
Subject: [PATCH net v3 1/3] net/tls: update the TX fallback under tls_device_lock
Date: Thu, 10 Dec 2026 17:59:36 +0530
Message-ID: <20261210122938.75109-2-anantxgarg@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122938.75109-1-anantxgarg@gmail.com>
References: <20261210122938.75109-1-anantxgarg@gmail.com>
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

The reference taken by tls_device_down() keeps the context alive
after tls_device_lock is dropped. The socket can be freed before the
store to sk_validate_xmit_skb.

Move the store before list_move(), while tls_device_lock is held.
tls_device_queue_ctx_destruction() takes the same lock before
dropping the socket's context reference.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Suggested-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://lore.kernel.org/netdev/e4f95848-0d39-4a0c-94e3-f1a418b807c2@linux.dev/
Cc: stable@vger.kernel.org # backport after f08d8c1bb97c
Signed-off-by: Anant Garg <anantxgarg@gmail.com>
---
 net/tls/tls_device.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index fa7170cd4fd..3ea764bdc94 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1345,6 +1345,11 @@ static int tls_device_down(struct net_device *netdev)
 		    !refcount_inc_not_zero(&ctx->refcount))
 			continue;
 
+		/* Stop offloaded TX and switch to the fallback.
+		 * tls_is_skb_tx_device_offloaded will return false.
+		 */
+		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
+
 		list_move(&ctx->list, &list);
 	}
 	spin_unlock_irqrestore(&tls_device_lock, flags);
@@ -1352,11 +1357,6 @@ static int tls_device_down(struct net_device *netdev)
 	list_for_each_entry_safe(ctx, tmp, &list, list)	{
 		bool free_ctx;
 
-		/* Stop offloaded TX and switch to the fallback.
-		 * tls_is_skb_tx_device_offloaded will return false.
-		 */
-		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
-
 		/* Stop the RX and TX resync.
 		 * tls_dev_resync must not be called after tls_dev_del.
 		 */
-- 
2.43.0

