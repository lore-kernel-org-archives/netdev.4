Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527510;
	b=YgoiAzJTHF56B7y19EZO/3UNq2Rpo1ryyI9NujUVrX32Ix0kuJUIbPMQpO4JPNRiY1yD
	 k+iRSPrpIO0jjcFPSTaixN9OSYqMLgPKMLP9oBDBgy9ayAErN/qpDgMBMQTZcLRTel3S7
	 hJgY24skKzVHFlOlktdhmyQ3L3Q332yv4mce1Ez5yfaMd4oPQ3jJw4vLIjAVZt8mbm/0s
	 cgJtcELyeh9G66/pRBQwRjRpB43cGF4aaxQEs99w7Rf7LOzd1xINyPdaNoDx/7cu/9jKM
	 qy40i4RukP71ELefNkcVIIyJfbyLlo5U3hOxqh8byxOFtGfrmeVRqP3W8EKt90m098Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9oqqwXFasI3lGFxKcEut/fkWqecL1KGfX5lKvJ+Rky8=;
	b=p44zAWf7qeRDxif1td4zZzkryUSXYmrBU+Vly50xJhxOMrcohwox1IZrD31QyDPzbvUk
	 p2LJzk1gjhxAVtRA6hK4mDjmlsz/K+7MXM+5q3xP2cxG2detIQSWruATALQsfraBHQIbz
	 wX8uWwKjRpaf1syBkZbWPEQZAyUWVZ/1XWBDt7y9oq49+g40gTcXoT/O2i3crVNTlAgQg
	 GuxwuwFYq/f6O3gwWRGUzeB191bbPF5qMndKKugEUbxNumVfumB6KRgySakerr3C1th6i
	 XEiUQbAqq/z5ovxIB+nrpEbL48hNorN1raBYEQ1RZAJ+mcI9LO1SD4W2VDtTY/NhDSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoJj+xDg;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D5860A6F47
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D5860A6F47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoJj+xDg
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so9781495e9.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527508; x=1798132308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oqqwXFasI3lGFxKcEut/fkWqecL1KGfX5lKvJ+Rky8=;
        b=uoJj+xDg1SXhLJfp2HJ7X9JI1X7XR6pj9WimjS5mFVczP4pwodvIawgoEO/bUkpW3q
         IpLEQh8yLqPkCfKdj5WUkVpSTXs6lDhglVnz1WwvX+P16WhIX4aLLpeBYQ1o8SffKTPG
         Dk3A72PnLsFp15d7Pl7p/P2y7zAKNNq/4Me1oATyDdDMATRtjMQbEfaIypaaBztG1O69
         0dWhy8KcqiKtsdGREH4RoeQfAvqleU+Cp5zYF6jn7FkV4ABLGov759jxCTbi/Vp9jdJH
         rt3xMUqOJkyP0j7PQXo8CvGH/Q425b8ieI5SsQKllKPdhhCBuoHd1IasTzJ45EkIzb/1
         mxSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527508; x=1798132308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9oqqwXFasI3lGFxKcEut/fkWqecL1KGfX5lKvJ+Rky8=;
        b=2fs1qXVgfAl/Ji1yEvd88ICDnneDU6JM9AJ9C/OGB+K6GgJBtYzRAY2IUxomBjArFI
         zg640TPPkJd9ThBp7RjkF+Ax/Sl+oAXYP7hPAIgzXy5eHC/zzVfebBcYgJa7zraWSfyq
         enyqZdcNk9vDFQUekRbiRjoYZzozlyn3psmfLxN03N7lS8Ph50xbvp+oF8awfgtIsIoS
         UNngdfn7h1SAqX3+r/N7Ts7jGB9XBawkHzeSmY8nfCgeXwBzzhmDYr9Qs+CbgthfmiOo
         ujzi9trwP7fgQiYncqDnmh8yJ+yy3/bHDuWJM3fr8sRz3ws+bYlZeubgdxVo0WYn1H1q
         panw==
X-Gm-Message-State: AB4q+uE1OxB6YFgv7FUM1a8j8mn0AouATiLxOmSs+mMiujcDmbTtdvBJ
	fnVpyQslL7IBlM5vZsGYWUgep9kl7p3iC7v0LdY7xqR0VEJMFhitv+Uw1bAtWcdW
X-Gm-Gg: AZFdTZcR1g+na09Sdpg6bs+PZGo4L6DhpyJrf8HLWhdt9jlHYQNdkJokYIo9GNwLLnd
	8lezUXFrUtIOXzDVgxA914mZCxJV58uTvE0yPE2WBGiAc67bhLbrgAdIv1CpyXXodt8EG3Js9uK
	p7ulcmYg8DQPmpbCe4YI8pc5gJVG4Q+fhto7KXqNcllRfdEiBJCix9089Miztjd8iQK8cosZwJ/
	iI74nedSY0z7pQRZI95pkm+CogezGlZqPMu4K2wn0CQq4S6xEOz7Ki6Ln3wI0jT+wpgDjEv0DPm
	uDRkuxaW0tj/Tjqw+U+E5i/p26BxyW8DEXz2p8VWWSvG9rzl0INjxd4qK7FOR1dY40Kj/BdZEwO
	NpHl14tOBSHnqdxcoMtfj5V5T8EdZ13XP26Bp8UQY9i7Zr+Y2dGq6WTyJ6cnqq/RNWm38mrkrvq
	kKCwmGnfq/0coeVQyuj6R63+lbS1kWRtjU31hDeGbfN9Ojw/Id4O5kGXFAH6pORHvCYTK1L3+0t
	Y4UMwjJHXIKYPhi7jarHFUqCJnDz1zPah7AVqG32YmIg/Cv4RXi2lbyJZIj1IIpdvVtB06fGUln
	424A8ImLlsE9fgDILcH6/SS5CWfafea8DY64DDI7vD7Vr3oag3yE0YVpApylxjkpUwf2LAoU0Px
	ybTHC4zt6nZZ+j08O
X-Received: by 2002:a05:600c:4ecb:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bd9e0bf36amr47913965e9.13.1797527508173;
        Thu, 17 Dec 2026 09:11:48 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:47 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next 3/3] NFC: nci: Use skb_peek_data() for notification headers
Date: Thu, 17 Dec 2026 17:11:14 +0000
Message-ID: <20261217171114.1457818-4-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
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

After stripping the NCI control header, four notification handlers
check skb->len and cast skb->data to the same type named in the size
check. Use skb_peek_data() to derive the size from the destination
and require the entire structure to be in the linear head.

Keep the existing -EINVAL path for short payloads. Leave the credit
notification alone because its size depends on the number of entries.

All eight NCI selftests passed with the virtual NCI driver under
User-Mode Linux, covering NCI 1.0 and 2.0.

OpenAI Codex identified these callers and drafted the changes and
commit message. No device failure was observed.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/nfc/nci/ntf.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index f5c9a8ab7..70b1d00a9 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -33,11 +33,10 @@ static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
 	/* Handle NCI 2.x core reset notification */
 	const struct nci_core_reset_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_reset_ntf))
+	ntf = skb_peek_data(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_reset_ntf *)skb->data;
-
 	ndev->nci_ver = ntf->nci_ver;
 	pr_debug("nci_ver 0x%x, config_status 0x%x\n",
 		 ntf->nci_ver, ntf->config_status);
@@ -123,11 +122,10 @@ static int nci_core_conn_intf_error_ntf_packet(struct nci_dev *ndev,
 {
 	struct nci_core_intf_error_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_intf_error_ntf))
+	ntf = skb_peek_data(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_intf_error_ntf *)skb->data;
-
 	ntf->conn_id = nci_conn_id(&ntf->conn_id);
 
 	pr_debug("status 0x%x, conn_id %d\n", ntf->status, ntf->conn_id);
@@ -918,11 +916,10 @@ static int nci_rf_deactivate_ntf_packet(struct nci_dev *ndev,
 	const struct nci_conn_info *conn_info;
 	const struct nci_rf_deactivate_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_rf_deactivate_ntf))
+	ntf = skb_peek_data(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_rf_deactivate_ntf *)skb->data;
-
 	pr_debug("entry, type 0x%x, reason 0x%x\n", ntf->type, ntf->reason);
 
 	conn_info = ndev->rf_conn_info;
@@ -969,11 +966,10 @@ static int nci_nfcee_discover_ntf_packet(struct nci_dev *ndev,
 	u8 status = NCI_STATUS_OK;
 	const struct nci_nfcee_discover_ntf *nfcee_ntf;
 
-	if (skb->len < sizeof(struct nci_nfcee_discover_ntf))
+	nfcee_ntf = skb_peek_data(skb, *nfcee_ntf);
+	if (!nfcee_ntf)
 		return -EINVAL;
 
-	nfcee_ntf = (struct nci_nfcee_discover_ntf *)skb->data;
-
 	/* NFCForum NCI 9.2.1 HCI Network Specific Handling
 	 * If the NFCC supports the HCI Network, it SHALL return one,
 	 * and only one, NFCEE_DISCOVER_NTF with a Protocol type of
