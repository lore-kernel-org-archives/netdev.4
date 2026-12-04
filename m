Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428615;
	b=4ZtzTf1BvMA9GllGfR/v6AbmplY3VDc6ubfY/wdpAkMN7q4p1+GBC8Kjpk5u+/ObUXav
	 eDZiakMse1W4RRL8ru5OxJ6VRxCfArHb0nM7Kpwch5ZYN0wlwfl/gb8WYkCxs9FXUxyS6
	 Do/ImU0lXg0cAwf7lr3O82teGMwzZ2B8KzfgAwXapwQCNPQ8ZG3LMgZLumHW1J/e3DIn4
	 c/BPYmwtqRCrn9jnlAz7c7S87tUXEd8hXBrzxDZcjSjC5qvuxboGndwiEmv2VfN7OyuV9
	 a9lYOV/cgfMyjqVUDQJu9joY65is1kK9fA5uXilxux9+73hOzCCoIOhxAaeIlDAcbrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q1jDrRBrCshEkJa86y6F/ycLDRwGBctJfU+/Oe//wB8=;
	b=s5bbySjH7rW+iAuBlJE8oHo72K5EMr9p4VuJwcKqJdVPY4pGy7Q304HHHFyixsdP6oPI
	 6HJdTJoTmep1nbeV3QiGufdK3lDYTWGsxds0IrYk+7Rz3O6E8jVAzTjBhLxmdBCPqtTjJ
	 xuMLpnagXyNRfwaBOZq4WFE6cdlaYD4iUKnw9+spHzFyJuKGU/Ov38aXsb+S/hulGu3Sl
	 CvVJCx1cMFl1zpxZLrKHd1w/2JphGWYE3lxV1ku8EWQs6DEdkhE+gLi4lq8avncEMpdCD
	 s7Bsg3Lbx6NIlWzlAinNIQ8mjSdacM0gOQKoJBenrA9W6GduKkSpkoUOFLFBA39WwlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=L4i9xPDA;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90693606A330
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90693606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=L4i9xPDA
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38190551625so1774639eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796428613; x=1797033413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1jDrRBrCshEkJa86y6F/ycLDRwGBctJfU+/Oe//wB8=;
        b=L4i9xPDATAYTE6ZdEnwBKZ9zy4HBVH+bAr7hln8n3u5KUKEsXts4MbB29CWtRvEyka
         wIVT5C1AC32J0tPFnxQsEFTPkdaUJCwECT/zAPp5xyhNbAHXqx9ybJ9oWZd5p9e2KT9H
         KMHUXb7nn9T8YA4ARgYHQj51JxDwTQWjTCvTJjNXFobhMeqlse1exuYk5NPjQvdgQRmQ
         fPyXrS/10TkiP1VjCSSruEGJAH3opZ9huZyNyQ67qt+yxxVynwdcKha7cPPuFTIi8MNb
         tP9S20jnq9AhdWwjMua4MdKimk2T4rM7+vKnpcXt/nKOzUk8FJNnZPGjDLT3lLntqek9
         9uMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428613; x=1797033413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1jDrRBrCshEkJa86y6F/ycLDRwGBctJfU+/Oe//wB8=;
        b=CkhHzWXRpvDRmoxF2DUG4azPRan7F9In4BXFAVm1KrPVb0T4I6lfGmNo6gQ5hyM4az
         9Zzv20JY/gGl3suJjABETF8EGaMDOGLDf3GqDy8SMtZo8KSoYk+M5K4q+rULTO7Ms6h4
         lvdnAiiD5cdlqhz7ppoMfToF5A4d2E8EDAmqeB0vOL6jAo0xpqkhxXcB3J7GrgQ0M5PU
         XIr2G4OJQifoavSUSfK4jhflLARvV/Jqp27MdY2eMqsP5EtcU8Q/bCQaVBb2odCE/X8t
         ydd7toZ7t1PGifnzDnLcv0U0RmTMsjahpKP3PXZkoia6dGyTYp7lsGJEoH5uVMpbAvQg
         L3KQ==
X-Gm-Message-State: AB4q+uGgH8EomiPwhz3U67FErXo/OSuNxqsb55lkgkq2ig12nzvQWFRS
	f5dX+v3b0Fn21wwRKvZocTQbjBYaMLvg6jgmTiYjxKDWMrAgG+ehO1FGPna1HyppX0dXGlAzV/h
	mexTKgTxcBopbd1AUKVYD8sc4YDmMhktIkDcY
X-Gm-Gg: AZFdTZdMVvNuijaYYOMjrK1sJ+9mfjogPxSkUmfVA2fzsLrOKw9Al7+CrWRAuLaCMPV
	hw3FICHhjjtbOUfqnoI8ewMexgK9SkZYnnL7KAcXBmoa8z8hdusRF9/ekyZJUtg9u3d8CO7sXkf
	xeleCUw6BeT48ku2UrYpr0Br4QGIWp8jb3Kr/vzVTFsDYoQQmSp3o6awujb/l4AN8zIUvbefGoF
	a4AtWh910YJzdSJ3yK15HuDdKRxI3V6bTD171biWD2evk7Hrbbh0u5Ltd4MHZ4LEyPs79AC57oD
	dJPKiXa+rLYFuArgp54eSZakEFnmk5JjwY5tJ5N7liJCq6hFxqPgdMyeBvXXE742J7EZ9Z5iY6h
	JfJb/cFr206Znf55rUV65k/Q0sQTqDMLct8c=
X-Received: by 2002:a05:7300:f281:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38751fe26f1mr2930146eec.1.1796428612491;
        Fri, 04 Dec 2026 15:56:52 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875219ed2csm567047eec.11.2026.12.04.15.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:56:52 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 246CB4017E;
	Fri,  4 Dec 2026 16:56:51 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 223D8DCE140; Fri,  4 Dec 2026 16:56:51 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Rishikesh Jethwani <rjethwani@purestorage.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net v3 4/9] tls: device: remove the dead start marker bypass in TX fallback
Date: Fri,  4 Dec 2026 16:53:51 -0700
Message-ID: <20261204235642.36653-5-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204235642.36653-1-rjethwani@purestorage.com>
References: <20261204235642.36653-1-rjethwani@purestorage.com>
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

Pre-offload skbs now bypass tls_sw_fallback() before record lookup,
and TCP does not merge them with marked data across the start marker.
Remove the unreachable bypass and its special case in fill_sg_in().

Keep the marker itself: record lookup and ACK cleanup still count it.
No functional change.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index 42afbe7e60b5..da875fdf5b54 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -237,8 +237,6 @@ static int fill_sg_in(struct scatterlist *sg_in,
 
 	*sync_size = tcp_seq - tls_record_start_seq(record);
 	if (*sync_size < 0) {
-		int is_start_marker = tls_record_is_start_marker(record);
-
 		spin_unlock_irqrestore(&ctx->lock, flags);
 		/* This should only occur if the relevant record was
 		 * already acked. In that case it should be ok
@@ -250,8 +248,6 @@ static int fill_sg_in(struct scatterlist *sg_in,
 		 * on TCP to retransmit a packet that doesn't contain
 		 * already acked payload.
 		 */
-		if (!is_start_marker)
-			*sync_size = 0;
 		return -EINVAL;
 	}
 
@@ -394,12 +390,9 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	sg_init_table(sg_in, sg_in_max_elements);
 	sg_init_table(sg_out, ARRAY_SIZE(sg_out));
 
-	if (fill_sg_in(sg_in, skb, ctx, &rcd_sn, &sync_size, &resync_sgs)) {
-		/* bypass packets before kernel TLS socket option was set */
-		if (sync_size < 0 && payload_len <= -sync_size)
-			nskb = skb_get(skb);
+	/* Its record was acked and freed: drop it */
+	if (fill_sg_in(sg_in, skb, ctx, &rcd_sn, &sync_size, &resync_sgs))
 		goto put_sg;
-	}
 
 	nskb = tls_enc_skb(tls_ctx, sg_out, sg_in, skb, sync_size, rcd_sn);
 
-- 
2.50.1

