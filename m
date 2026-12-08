Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763327;
	b=UK1e9Hrxa1O1wpqkoB2XPp+Lghpm7UVvnAuoMXJlQ1BpvMlS9YK5TT9JMRsI80EOg4k1
	 qx8a/qg+sOmegj+9GbaDJUuwcyqVYMfPz3irzJCeEqaG/zjFX05Dx92TyvfADIjHMw4CM
	 z36lUPX57BoMppjvNrPllp33wGssEyujgTckXk8Ttav7cb0V+eN35Y7YrKBwwiRBslY4b
	 f6M/M1p2fIO4IEJD4Lk7ADBXaiuvIsFNAdgGwszovi17tn0w5bak1nyadrh0x0UsFJBhQ
	 /yuCTJa6SHmRrjTLcDZ/o3c4thsDVnO3iBz9SD6WuFBp8sVpA5sOul4dJR4T2PtfzVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dcbWyEHao8CdtVVQpx+OOIMFNh+vkauw3JUr6UzjKWk=;
	b=5B/HK0AYS/KIRtE2mr8pzU31GXSb5opvSltMK6NeK2lTiVAe3KhDi0gfJ/cyF0G1Y2qL
	 R0gGBtFH+5nEYSkShEsmEvMlEiTMmMYK6DC9FssVbSfYMpg27dfYV/BY2cx047ow/xPvr
	 53MbyVxphMN1Xp3/f2qaQ9XGZOIdhrbLdL0zqWwn1RkiS9gGeCfp24ik3b9edrR7qCn8D
	 jbn1YhZnnA7xvrUB898ZNa0MwlTsm7qKAX/fpw9Hr91ewq2aYkEaWqkPwFoT9xF+MG8T7
	 L703JuP3oqoF0Z0Lt8fxQnGpF1fsQN1uWe3Z1OXvhHnA0VN0XpbW04rJsLLGvgaNa4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqSaaWI4;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080D3606A335
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 20:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080D3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqSaaWI4
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so97989b3a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 12:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763326; x=1797368126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcbWyEHao8CdtVVQpx+OOIMFNh+vkauw3JUr6UzjKWk=;
        b=bqSaaWI4K9JEQAJLrfGgC8bE8sOCL6xNhDC1eVlFMADnQ5iq2+pzcVc5xKDovCyHj9
         rM/jIEn7revhdG0MQOqpwjd9xPybLyFkh3oBHL3SOblomhyOfP/+uzuE9X/IELLwC8Y3
         KDCN+cp8jh11TAPwmqRYoTfDmLCq/q0PE0ZKO7vwi/8pifg99xrgZBRwZc9rUF7PgXZr
         11sEfdq9F5kEHN9hCjmtj123ScesUM6l1hZivevYjnx6WeqLQLjh0/2xruTQ5eYSNQzU
         VjHcSvmgoTQrtM2gqc8sVWDWPyZkDOz0Jue7uIUAZYq8Ugu3ZCm3YsqIg/UFbt4UhjAh
         7n4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763326; x=1797368126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dcbWyEHao8CdtVVQpx+OOIMFNh+vkauw3JUr6UzjKWk=;
        b=g+305A7HJPnA+UI9oc+KNSIaGticSJ6X9yExCKPkxcZnkQvqJ7BLWjy5oQsrJ//IDw
         vL2wHdoJ1R64GsRhgrjLrTDGRKqigfz1+jCDDjCPiBVL29x87h5lRUaGmV3XRzmNAeBX
         l9iWFdGUNKxoJsf4xrRoCBHzfFbgMmWjMg02NBARvTncWFnolBlC+jj0Qi0RbkBEA85o
         XbPwvEhDGmgQlGwAQF34wRnpZH3ub80Mlx/IwdwMKFniyCv0FcGY5naK72de0ZajAORC
         bF2DVbGbPP6R1x46bvLSPtR5dmUNeM0lXNNMCgzoxm6WFnrSR+bKxm3P2ifCI/u8cae2
         mI3w==
X-Gm-Message-State: AB4q+uEVAZqqtYZ92nktlEgPS3+jEVRdxafIE/oczp4ej+lTsMfxjrZa
	unbCOQpM7imhvRi80EhlrtqD6UcAvxXyWryT6cUpcis/LUx+zMQnNAlO
X-Gm-Gg: AZFdTZdokKUcslo1D/7fM9mMl9Mn9LDUqvnkcU774+e0zCXlCuhowAQyMIux1Ro2IjO
	0qwuttK22Douhr5QUCmsOFpOFkkzrZ/DDzuNqyj13efX6eqQ4PKY/Rc788pdy0rCXzjXhKkKVDQ
	Lmmq+h9ae4p9Aq31R08OHqsISEmqcjnAaseJa+fmsvR2mKw35F7mCUFLNdWIkbbUPfIEoTmOzKt
	wRMlIBz3FTk7L6KdRNimGKpZJcAfxIX+OpUq6zUp/Duezgv8hmBqxs24XbyUa8p92hxOjaJ+5F3
	vw5MqkEoiNSgKd/VIe5wR8TeGh8P6bUkrLQHilOy1dxxFC8f//LXC3i4ZlyDlXRmRdgMyuZtdkD
	BhLMxLWxduAP0c6oF0/HveUmLxAmqxcOOocipjwj0ogWD1h+C12nJpvDDDZ+z2orChOvrIkXOmk
	BXtTMppeZ3ertydoKLs95+fVOk0OTA9XhWGxQydkl8P03Aqy8dfJqfa6lOi5mbJy9NHeHV7sGh3
	9CRFKX9BinhvVcYiIPCMuOoGt2vvdBvfhvoS8qVRVmaIq2xUvO+w7YbQYddXtMWv9k/8YPwEaUM
	Vaa0X4M8h8nyM4oaAsQuJxs8G9ptuVJU5r4=
X-Received: by 2002:a05:6a00:10d3:b0:8e2:a5ee:b3bc with SMTP id d2e1a72fcca58-8e4fb2cc65emr946235b3a.19.1796763326314;
        Tue, 08 Dec 2026 12:55:26 -0800 (PST)
Received: from localhost ([2a03:2880:7ff:54::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d37dfsm386885b3a.19.2026.12.08.12.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:55:26 -0800 (PST)
From: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
To: "David S. Miller" <davem@davemloft.net>
Cc: netdev@vger.kernel.org,
	Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>,
	kernel-team@meta.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Mina Almasry <almasrymina@google.com>,
	Dimitri Daskalakis <daskald@meta.com>,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Subject: [PATCH net RESEND 3/4] eth: fbnic: wait for in-flight xmit in fbnic_queue_stop()
Date: Tue,  8 Dec 2026 12:55:19 -0800
Message-ID: <20261208205520.309882-4-dimitri.daskalakis1@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
References: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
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

From: Dimitri Daskalakis <daskald@meta.com>

fbnic_queue_stop() stops the vector's Tx queues with netif_stop_subqueue(),
which only sets the stop bit. This races with senders who are already in
fbnic_xmit_frame().

Use the new netif_disable_subqueue() helper prevent freeing rings
while senders are still in xmit.

This bug was found by AI and verified on HW.

Forced by adding a 20ms delay in fbnic_tx_map() on Tx queue 5,
binding devmem to rxq 5 under traffic:
  before: BUG: kernel NULL pointer dereference, address: 000000000000002e
          RIP: 0010:fbnic_clean_twq0+0xa8/0x290
  after:  fbnic_queue_stop() waits for the in-flight xmit, no crash (10/10)

Fixes: da43127a8edc ("eth: fbnic: support queue ops / zero-copy Rx")
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
index c0fe89425430..62b67940c13e 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
@@ -3191,7 +3191,7 @@ static int fbnic_queue_stop(struct net_device *dev, void *qmem, int idx)
 	for (i = 0; i < nv->txt_count; i++) {
 		if (nv->qt[i].sub0.flags & FBNIC_RING_F_DISABLED)
 			continue;
-		netif_stop_subqueue(dev, nv->qt[i].sub0.q_idx);
+		netif_disable_subqueue(dev, nv->qt[i].sub0.q_idx);
 	}
 	fbnic_nv_disable(fbn, nv);
 
-- 
2.52.1

