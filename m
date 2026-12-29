Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562467;
	b=qs76+gVMvXCkwyBkFUG8FfXUMynlf+vKnoLBb2MbSz0zFNRR7Ypo1DrBlt0ADrmUcnGK
	 D86n4iYSGCCP1cbxEJnxydNLQyuEcWCHGU/uNrtHrmDDuL19C4lIDVRroeVzLB52pd4sg
	 nZ9ZsPk5AREiSx/f5U7kw33x4cVa/Eh5BvnVcaLInP590WWtsl/ts3REQBps+OqvqC4bB
	 Xk1EZqWS+J0lM+RHVvGh2Zng1IUlWmxXhq3sq2rmttxF2Yg6kla+JNBbKizHYOLdzPZuR
	 Yzy/MAGgBoDxrR6gz0N6fyli0O1EjER9F55x9JJG2EGs7UW7V96bqp+ZX5mZVeLMXBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=dz2//s14tbTa8TbH0XdcCyqkY74xAiIikiyXDvOH6/g=;
	b=D2lA7uTXmN13P3TG1orSVCX2saGhJK1v94kskG1TivPl8WkczASOBT2EGPkGpRAUArhu
	 TPd72P6kV8GZ6v6DiQAVagdev8qmSWeDe7NlW8Ek5/LVlOtYVPDcIvgHvVPERWYpy6bqA
	 EKSE6DKKgv6MiKkqQu4yLDVyhe+kZYekfMevPlalMvZM+fQMm8BLA9L51kA1JBy/0y/+o
	 79Q67x1m2/D5tNgzY8UzleatYc93s/WdEefCYdGvyDU66+OJvKwXbTAQ2Ko+JCkHx67TC
	 v+e9E8ORV33PZD0XTZviZxtmENqmhNlR5OTlsgNffcFbG/shE3u5s70LBSRF4za281g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FYYXYSA5;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E682606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E682606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FYYXYSA5
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92481e59299so7693406d6.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798562466; x=1799167266; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dz2//s14tbTa8TbH0XdcCyqkY74xAiIikiyXDvOH6/g=;
        b=FYYXYSA5c4xLZaWpLbpf267vX7x9dPWvr/fJCw5YUlW+EgfMoAqOIB//FVczv6thO3
         zJ7NKtguv3RghEdV1bQH8l9fP2CAZ/EQWNVmm2XM3qsA8EMPz+pRud5g4+BvgG9WM2LL
         QRzjkx6r3aZsYyX46aw/1Jq2IS8IvSL9ZoEHfegBUHjtkiBvr8hKtADnsliqa2nZEMSu
         BjqUlaZVW+OrPFKLF6geJEEwoMqSrUkM1eeQ7HwPA4v+bmBu7UNG9aaaiSXBTOSWRmTb
         CeB6ZgLiYDz/5TFn6VgUGcZJUTWGUXyfBqq0C7rLGK1j5AMTyoPJwVU7UTQXcigCBatS
         dlkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562466; x=1799167266;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dz2//s14tbTa8TbH0XdcCyqkY74xAiIikiyXDvOH6/g=;
        b=XJUh8AKcAohA+yfd3FIivJnWFyhqHpOqnqXMQNYupexOIf7ffsPwYEW/RX6xpYposh
         pG6sg/wSKq7+Gr742/O7Ia4JKxaHq3ip3O7R9SnzYAl6d36UK7U22R/dIp3nZmwqm0A4
         QAQRSbnQBNd9MCpVt6jeAb4o08hhXJyV6GOm9FqqAurYs1unJnLeY1cW3iZiqQK8wQwD
         zmKiQXEyNhyf6lzJNSIA97o1xITEGfg9hrmQnX2jw12+BFSEsCBrLAfL0DYyhIAez2Qt
         BOyALB0Q6DH0kw1DJUKGmyGsuOWPY9o+i8Z298O7oeKmoIsl0oEJei5Kp7cEl6CbscZG
         lYmA==
X-Gm-Message-State: AB4q+uFhYpegAs5ZcfrmU2HUMG0EnMulyPa+15uJ6PnQQxbm3xt5nfqs
	4IyuKve/k1xU43eDj/sNzoYwcn0ebQfDnOnGS6XCsIqnY7y416G5B5N9k62WbfsxjthCsBPPI17
	2K0RkrKBuWQwi2RwM/m9npe4hzkMRLl3bFQ+SLy2dI3SzsilCzL/qcTZE3sYW5cGzwBCl9i4Qik
	6L2wEqb6YoFvDkwzLhPwchdGjm/CTZMqjDg1y+YdJTQA==
X-Received: from qvcrj23.prod.google.com ([2002:a05:6214:63d7:b0:926:501d:4d30])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5a10:0:b0:55e:d4fb:25f6
 with SMTP id d75a77b69052e-5608f4a2b1cmr415256721cf.66.1798562465430; Tue, 29
 Dec 2026 08:41:05 -0800 (PST)
Date: Tue, 29 Dec 2026 11:36:36 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229164035.659440-1-willemb@google.com>
Subject: [PATCH net 0/3] packet: fix device lookup, header validation, and
 VLAN TCI handling
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

Fix three af_packet bugs around device lookup, TX header length
validation, and VLAN TCI extraction:

1. Hold a device reference across blocking calls in
   packet_sendmsg_spkt() instead of re-looking up the device by name,
   avoiding skb layout mismatches if the name moves to another device.

2. Validate TX header length against the snapshotted hard_header_len
   rather than re-reading dev->hard_header_len via
   dev_validate_header(), preventing races with concurrent header length
   updates.

3. Replace the dev->min_header_len == dev->hard_header_len heuristic in
   vlan_get_tci() with an explicit ARPHRD_ETHER / ARPHRD_LOOPBACK check
   at ETH_HLEN, and return bool so callers only set TP_STATUS VLAN valid
   flags on success.

These issues were discovered in the process of removing
dev_validate_header() and min_header_len in [1], and are prerequisites
to a v3 of that series targeting net-next.

[1] https://lore.kernel.org/netdev/20261129163327.893403-1-willemb@google.com/

Willem de Bruijn (3):
  packet: hold device reference in packet_sendmsg_spkt()
  packet: validate TX header length against snapshotted hard_header_len
  packet: fix VLAN TCI extraction on SOCK_DGRAM

 net/packet/af_packet.c | 150 ++++++++++++++++++-----------------------
 1 file changed, 67 insertions(+), 83 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

