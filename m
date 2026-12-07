Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685008;
	b=p/JD8CycDHA9p8bOA8lcqOY2dM1nE4SUDpaNrBQT65oI+J+7DPW/yFzcHRya4/Qko7S4
	 TDN1XaFjPMdAQO0FAQe1JCwYNyHqQ8VnhthKlcM/VzPiX7JrJMpRG84YrYqcrFrzNYfcX
	 1tctO2i4MEC2UycGeJXjo8GVxAVxBVL0UYjYZuhx1DM1xn97BiM/bIlhC4xhVFptC8poT
	 YtfQDrdBblZagVvQZ/r4JQLhxhXe/UaUPF6P/vAsjrMU83UxGdaTg1orhzaGyDGkFB8Ds
	 +0u3FgbpDxsE2bsrKldQao8Eji2LjQp6+RWC6xmhUQ/+IBt7tlCVKNOAGsFeQvCeJgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=f8iLMjbqr31rVRw+D4vYPVvUxdph/qI3zDhrylbekZU=;
	b=lNyor8tWwCss6YRmdX4vUYCILK8MS8BUZjfiAO4hbODHQmoWC2n5gTUeNSUyREKHyEI4
	 xG+ki+cwp0SYKzFF+awyMiRIAeR8IMiHiGPiqzFGaXsgkOqPMCt3KVXTz9NfmT+ZEpXVR
	 v3baL/YeIYkARaqki8X8bTUsC6ULmid3JSaNaouUInC6/mCMsrsFotKuLjJSk0RdzVZoJ
	 vfMQH+v9s6QDmk1YTFftJdXhKs6DQS4HOw2dr9E8FdNV6CBey6QzcRxkbGM2obJrBPQtV
	 0kr+AqpuTB/gdSbEfSjiN3h+XUMIIViTh1nWpKk9cqeQxJynvwnXwxo9CBD0133Gm2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EE/Xjq1w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF4A606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 23:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF4A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EE/Xjq1w
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso4974347a12.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 15:10:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685007; cv=none;
        d=google.com; s=arc-20260327;
        b=ajWOMEQPLXiWjqyxK5oJMoJF/NhUtasMYoXh9rs1GdTnGKwlWGq4ZXpTnqmaTL7svR
         s6C68HUaCq48sF81N7UIiZ7SubMqOtu1SkyPqUGoqQNFJtNV1jQ8p7/BjU4OiFw5q+wx
         5bDNZXILKCe6dYyghV2XqQnUU7o3uSpVdEC4Db1CT1PGG7yzrUuOVu9rLAcpliMcFJIh
         OVBUoaCdA0eOLE7cfngiIyiNJRWUvnjwWohyiiRAbCPItIi3QN6KNJY5CGsPJlst8JLf
         3suQwgMmTAhkG6nlcvkgtGbZhzYcGnHRxALbVkcq8LeLvwZoG63kgeckW+/bIgrSMKqr
         FLnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=f8iLMjbqr31rVRw+D4vYPVvUxdph/qI3zDhrylbekZU=;
        fh=wsCjizNylWq1Ss6/SYbCKC+evkN5+a6sh0Vj2UHzfm8=;
        b=PnLKAOpOsu4Ga4D9HAc7wdPYr4cqjawaXAfW3ZwpDKyo+2CGJVQ7TeRjnRYy58hOGb
         2kvEfqSjiOuBJrg4+wUF66Qg58xsu0gRphc4/oRHAu1avxR7e2HiU23OfXd1vDaEgGfP
         99Ds5GZHY+9pYXXzsMoDDQicj+puwuLKlPiPO7+MTg+h/Tzl5abefRGBwASRRWI9RezW
         /KRhTR1rMQ4s3sxJFrYTouupLNARK5QL8Gft8cSubIi14gEg7R6PKpvpZ1vycPnbrrOq
         4YNfEkaH+oO455SLlXDyu5gwKGquVgY8g4vrYXXu3R1KB+iRdVo5kJOS/2SCkBBzv705
         HZ1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685007; x=1797289807; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f8iLMjbqr31rVRw+D4vYPVvUxdph/qI3zDhrylbekZU=;
        b=EE/Xjq1wZ44BJXzt0u/3KpObYMRkMgs92gD1dpmOinDps0ZC1P4y6WACk31vxJfeBj
         RdU+gILRcepPOPBWd7NlKm4Gegkov+UA90g+MCCr2apG15VssNFlklhyPcp9tDOBmpxt
         L7W8NJOyAyb8bCWO8By8IFMOMqu55ECtKk7FwahWRMu4asDjOjR5kkO1m59NBlXiWFG6
         BXUKZB1bqVBq4T5cap83f1/ERNWRB2wt1nZNvz+QsDawMoL5yu2ACBixm5GmhmsZZOyd
         2ECh92/ehZksN0QodwXv8fLWq2Ez7mUI/GBZFi2xLaxwUu5HhFWm3wtnCoD8IPzpfu0H
         UtjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685007; x=1797289807;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f8iLMjbqr31rVRw+D4vYPVvUxdph/qI3zDhrylbekZU=;
        b=GM4ML+2DiGk0kMKcRR8rBe8vTaueITa8mRyg1tnJuvDZJ44o1C8RH81Yk+VntymMqA
         vZgTD0760ilVVWwKRXsisme8O4l6VGL2JPnmQR1tRTEI9LbnpAwyYvSDkOss1EoI4Fxb
         WDOKCO/LnY9PaeuY8q7XykmJju0hu11ZPFZWsXRaLnckFcJFGkxNALX9ndZP4rXpclWU
         HbtTsKAaij0A9r1tOFeCZimMOvwmLToxqNuNi4qm+oE0HZ9qjzlKbz2WlV0MYhTAIz8G
         szYEheBYghrayIU3fb4d6jImoTsC2GLBNvlnUqE6yZqpBoJldNq44FoVF12AN8xmXMvE
         Vi+A==
X-Forwarded-Encrypted: i=1; AL+hErEE/3rXLvdaAzav6/n7+SXFUE27psXh0HiZm0wDvM7EYkPP5ZxTedrATd4cth7OGZCb7gK6b5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsMDlCmaz+XEAUiI9krzG7XgnXjfjqT5gD0oCHrOe1qgXSRqR0
	ur2QXsqaEeQ4u5qSJGlEp21ryEEmOCY2IVmRVsUA7C0r81tt7gcMbftbIC2TFyA0vsuOjSIX9q7
	5C3a/mKLh1rjTYTddO4U1uw2L2tNy7eM=
X-Gm-Gg: AZFdTZcfdItcWCymarw+2ZVBBAJq/L7W5L0/uVAC7Qg3yUv9tOGqSmSXxcs/IfsHiEM
	9wb4awd89An/8GzRpDhzuWrhj36alR+UIDW01NnLYNKiSJuY64yhFbtAHy4JIOM/4Wmcplh8AXm
	umsjmp5ttD0exPgCTx4Oh6yYhyFECzpVYIPW1PlnKtjHdFKtObfOolLuGQDDvNaNyD+k8v4OYi/
	5FBBhZt8KKKY3rqx+mmUlWQMdJytPkIUX4CcMwVlj9PNN/6q5dwNn7EoiL+PpzphZ+ivCAvbS9p
	8NgPHjbWmn9tecpFJiaKhzaI60NsX89abQsfZK5uOq6MgS7tFvS2dv2Cq6Z1zr1cNtj2OEzmxY/
	0ll7NWPC4USXykrJXT35Trf0Y2PHYeFDfjlM85WuvOuoETsG0vx/gg6hC7IjYJ5GVYJPy4/m1LK
	ScS+QnFiMdRdQ5L35rUh7RD9yjy3hqv86KE1yM8Ip6ZC8W3Iiy
X-Received: by 2002:a05:6402:c9e3:b0:6bd:2fdd:4d0b with SMTP id
 4fb4d7f45d1cf-6bd2fdd4ed3mr2571414a12.42.1796685006812; Mon, 07 Dec 2026
 15:10:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 02:10:30 +0300
X-Gm-Features: Aa3M54rS5_Nnzogjf7wg0-rbDVgFbWtQJx3xl03qiPXHPMiU0S7i0suZG0RPPXs
Message-ID: <CAMnMt5bpp4MrjVDkCiVE=hsKqkJAfynRFNweWCNDuCrrcz3z8A@mail.gmail.com>
Subject: [PATCH v2 3/6] netxen_nic: order RX/TX descriptor reads with
 READ_ONCE() and dma_rmb()
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 68671e8b71f62e6d82009d098bf1764b7fd3d8d3 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Mon, 7 Dec 2026 17:20:16 +0300
Subject: [PATCH v2 3/6] netxen_nic: order RX/TX descriptor reads with
 READ_ONCE() and dma_rmb()

Use READ_ONCE() when polling device-written RX status descriptors and
TX hw_consumer indices, and issue dma_rmb() before reading the rest of
the descriptor or freeing completed TX buffers.

Only execute dma_rmb() in netxen_process_cmd_ring() when there are
actually TX completions to process (sw_consumer != hw_consumer),
avoiding the barrier on the common RX-only interrupt path.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index ab5e6f2a33fa..f8414c2e2db0 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -1703,11 +1703,12 @@ netxen_process_rcv_ring(struct
nx_host_sds_ring *sds_ring, int max)

  while (count < max) {
  desc = &sds_ring->desc_head[consumer];
- sts_data0 = le64_to_cpu(desc->status_desc_data[0]);
+ sts_data0 = le64_to_cpu(READ_ONCE(desc->status_desc_data[0]));

  if (!(sts_data0 & STATUS_OWNER_HOST))
  break;

+ dma_rmb();
  prefetch(&sds_ring->desc_head[get_next_index(consumer,
      sds_ring->num_desc)]);

@@ -1799,7 +1800,10 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter, int budget)
  return 1;

  sw_consumer = tx_ring->sw_consumer;
- hw_consumer = le32_to_cpu(*(tx_ring->hw_consumer));
+ hw_consumer = le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
+
+ if (sw_consumer != hw_consumer)
+ dma_rmb();

  while (sw_consumer != hw_consumer) {
  buffer = &tx_ring->cmd_buf_arr[sw_consumer];
@@ -1853,7 +1857,7 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter, int budget)
  * There is still a possible race condition and the host could miss an
  * interrupt. The card has to take care of this.
  */
- hw_consumer = le32_to_cpu(*(tx_ring->hw_consumer));
+ hw_consumer = le32_to_cpu(READ_ONCE(*tx_ring->hw_consumer));
  done = (sw_consumer == hw_consumer);
  spin_unlock_bh(&adapter->tx_clean_lock);

-- 
2.55.0
