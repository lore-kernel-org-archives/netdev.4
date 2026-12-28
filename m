Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489434;
	b=qaJkglQ8lTEHZKBjdnzRb4OR6Tatm+L5CDl0WBtHbqrw2s4s0F4T9jf0ML8uOcpMCf0n
	 y7CGLjhLBhkl/i1tD9Qky6Z+oY7j39U/ncedICwALgDJOjB8fOJor+ZfOWdSZo989FH7Y
	 af0lfqJSd83GlFgoST554xaE4Y2981THKaModcX8jpAKjTCs7chfV0PiM4dbPZOm9Abe1
	 xgcGY9D9CUUVyZtJE96h7FMIc3n+tIo6Ah/X93Knle8t8fMlNLVoXmIgv/WTzYKLqM3fW
	 fOnqII/CUvVXndDn7IYiHN/BCQk18el5X/TM7+9zMtvK4k+rVsC+6leTxLyIxXNgA1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e/ACrYADgGWDrygUxbUokOOE5FQzpPwTmMYp63a+L74=;
	b=bJeyOuU1MYPZAfnmHmWemfwbgnhVSKhHXN9yDoVEVcISsA0zeAz53C2Mq72ZeBRSsJf2
	 OcvjFUkDhuUkiowub+YRPWU/ZfUe+4wH516Z6M+LcTcjeWHvH01KEcrZUmQaexsk/lp9p
	 cD7xsPWtX6IofCS4NYBS2TY7QI/3bXYotcLS25hE6ET565r21xBArVKEUfR6552F6jPes
	 s3731BL0xoWQseVDIYZ/WUEUwJUWnob+7gnNqFhS6vh+ZxyrkBQM8A6RD3V/ACcXlQ5BF
	 bwZ60QbkWzVJRvOWtlrQZYMCXWMq9xXB4Ck3T2RzJgqAaOq6bPKbob8RK7kD5pF757A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM5LjA+L;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FB3606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 20:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40FB3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM5LjA+L
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so8029075e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798489433; x=1799094233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/ACrYADgGWDrygUxbUokOOE5FQzpPwTmMYp63a+L74=;
        b=RM5LjA+LGksPOJeCrcb7RziQQPybAUiHeMgwUsAtxdqVD2Bad96q1CPV2/e73VH3Fs
         yDnmOncTtaNadHzkImBbu9ehVSU+w7Dmea0O5mtLNGprLX3BAe9ujbm/z6yvTnNqAVM5
         dg3lC3/osjt6G+CsAfn/pWNkO9jvDd3jYcP4FgIKsx6TKoWzn8o5VQYdWVx/SrRAJI02
         tgwgZXn9bEpVatIsXeS1XoKcnrF94w4vplCLxubK9ZVEvhGdHcp8j7n97suIT4QqPkp4
         /bfKISaHX5cmaOGUcsFhxJwCkDnpsJc3AXjgtMI6631QRfwwnuiIiFoV8u1moEmkfXfg
         0dLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489433; x=1799094233;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e/ACrYADgGWDrygUxbUokOOE5FQzpPwTmMYp63a+L74=;
        b=EBpncsjAQLdMhciItcgO2gWM9dZcR5Go73OCXWHrTy5j1wqUSlGjrQmXmH23DgPHew
         5VQoUlVzjmOU60qy+nU4BmBiHwEjhHiSR8bdKqEIWmkYhuSue40Ak5ow3K5hSPPniuc2
         BWg+5zCHGJQnn5tnDmDnEjo5Ey61P8iY3ikftDJbuT9e0DfrDmd5UygafEaGnB2YwoXy
         t+PgqYXLbNjXOFRSTJSpDorbDwXe+E88xthPt05qEvBFFh8yjlaWVjT/nB5/eZw5TAlq
         dZzwmVKSWGFUvYucEC7VBWGgRSr/QxxcXeozrXDSbN5It1O8GdcUQSHR618WNhz5jEo+
         81Sw==
X-Forwarded-Encrypted: i=1; AL+hErF0gCKhYQj46S0b/rva/HdR1iekdyT6s+MjPkViWCqZ7CUFjomKC4BaM4+mgQO0NpaVNGFc+Bw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHaA0NDT8WiVI4rG+YQ/NFB1pW8SXk6x7B4YoQGwCVuAcl+tBP
	8wOqltnWpfCLayQ5sY1rCpMSE7nnvBs6cxmSURvMUIQokyM0K3EULBIt
X-Gm-Gg: AZFdTZdD8/1sthIC/+xdtQ++BmsVnJbpUTOdy1RVaqd7XjLNEVm1T1VZlJu8snEWoOb
	6ciba96ZPUm+wccr1VpliuCDY35ohqwE4Aohxvm9gEBpilN/B8Y6x+B8RpoRQao18r9KPlL/RPq
	FCmFe5UMH/EEEZQSz4aaMg27+rcrLf/6oCiy83MEt1s7YkJkR+UqirT3T9GYJ+9AiL8uTPPIkWp
	ADHiPHZztQEEDnPlMOCNvZN9nPpP8ED7PqkKpQHlxUJI3WTp3hXKxayBCmCTiyl7NP3/T0UBjh1
	+p1woNDHqcjA8Hr/BmQ1yCRBRobyscCf5F0XlEroDttfiFyQp8XptmjAYTtV5X0/WaX8p+PWRUA
	MtZDsP+wok39t4SVndGhFvCRCbgZARR7jV95I4a2toK7uqaPtyz4m5WkCukyavVDqhyx5KPgxeS
	bKwzBHcRX683sld0e4Ug1qqbZt2kqiYbPesgPKJjOady9J0+HcK/NEs23iOv85w7z7GR9bwywrm
	NFe2lb7kuXAukMJ5tOWd/zSqiplD734S+Ib+EJe+i7um/+kG347mLU/g4iyWz7n3gtlwL45gcd+
	USrXEsChP0XCpFtaCDYAuc61IHJMa7aDsv1oL6m7TQbLmiGm
X-Received: by 2002:a05:600c:34cd:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdcf8e348amr360289135e9.27.1798489432646;
        Mon, 28 Dec 2026 12:23:52 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm749425825e9.7.2026.12.28.12.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:23:52 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] tun: purge the write queue when a detached queue is closed
Date: Mon, 28 Dec 2026 23:22:35 +0300
Message-ID: <20261228202335.412249-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

A queue detached with IFF_DETACH_QUEUE still accepts packets from
tun_get_user(), and with rx-frames set they can stay in sk_write_queue.
When the file is then closed, __tun_detach() skips tun_queue_purge() for a
detached queue. The queued skbs hold sk_wmem_alloc, so the socket, the
skbs and the netns are leaked.

Purge the queue in that case too.

Found with Sashiko. Tested in QEMU with vhost-net
leaving one batched packet on a detached queue: the netns was never
released before and is released after the change.

Fixes: 5503fcecd49f ("tun: rx batching")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/tun.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index a177a35ee..2780a8512 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -643,6 +643,7 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
 		tun_set_real_num_queues(tun);
 	} else if (tfile->detached && clean) {
 		tun = tun_enable_queue(tfile);
+		tun_queue_purge(tfile);
 		sock_put(&tfile->sk);
 	}
 
-- 
2.43.0

