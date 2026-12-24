Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142258;
	b=FQCR97fYy564Hvl5z2vruW6gzmPV9ZpY96wBPmkQeoJNIgYO12++aEZlMvul4nV/NSbm
	 mU+RGKrulFrT8T8zb5Cfvo0uzzbLQ6WfdASWGYuRXjN53LR+6xjVHOEv0Te8ZkLA1WEjX
	 xybqrtUl41+eIXzQI7H2wmaddYd0peBR1/2cHnT2eoKArcf8bPcRGTQf3wyoNmjFJsNCO
	 NaJKTFuoq73AG0FX1d+sPnui5A1G35sYcsZ/R5PcN1WSnsaK7lY+UnRbcaLEs63KDczTD
	 4RxgVIZWy/u2PXF+LFaZf7tRT1mWpG7ZvrwOfyKav7JVgMJmyaVo8bJ7n42WPIudlcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JhfeE4hWDkPyziazebsg6ksiYYPIcBLYK61q5LOEuMs=;
	b=h4zCyUyqho6Ep+eY52GRH+DHkftSjNFP1GiMZ0+0EFT3C9Z7ExBdrSmAoZpTokG3ZcZk
	 2KXKB3JxXaOHwsqT/YV1TWwb3/0Vt1NQAlSnoO7WP5DPJ1NqLiSKCLYZvI83ChVBO3hQV
	 ra9xTeHGbsjn4tD2eOTNhiM1xYXQntUQy14OQQp2pgRbtF37K0cwDsTAdQKzZphnnPFaC
	 KMiRI3IdndSfz865MhzsCQoJ2etElTa3w8Yj11kF8ao4YOwGkqhRd6F1AHZJ/ytZbqmxk
	 yh2T4Q14w/BpUm8Gp/L0iYe7Ohtp/pschkcTvgxU0E/4SUWO/rDRg4eueiLrI+4U2xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLF28vV3;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F408E606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F408E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLF28vV3
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so22579285e9.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798142256; x=1798747056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JhfeE4hWDkPyziazebsg6ksiYYPIcBLYK61q5LOEuMs=;
        b=sLF28vV33KcKCgMwMWJtCwTHpfEubKvdRHfHDKPCxhLR1rRn7rXjl00xo36GugfD2B
         rYEkiuAA9zFtwolWQf1p5KWfv487ADZj0c4FCSRL7mdFsh7afYlnE6xJXg7WvjhkbT3j
         66vxYmPbNBWYNNdTUdziXMJpL2rZiDct35ZU/kSpyWEHLep0iyamZYgpDu+JFmLPpgxu
         uhxYJhBSwwaREuiuqT3Zj25eE4cazQ8T37abJxLrWPZO58bPXhBuBIW6uJbLPtC6U2hO
         pWEQuvBMVZ1IbZZoKCRKHcwneRN2M4u5p4H86BS/ncab6Ku311P6+/fm1wtdVx2v23sy
         SENw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142256; x=1798747056;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JhfeE4hWDkPyziazebsg6ksiYYPIcBLYK61q5LOEuMs=;
        b=GsGAMtkDOZkPCsJQmV0sYBPHVsZZDNUMCLU3vw7PaPjxqj11s9gU7ViMRYVulf1v1m
         URIozyLRorxV7h3VWoULuW3xQpF82RwNTxa9pU5W4wrbeqd2OF1hdL3F7QmUdBnALx8p
         8p9mms6ltZUnOfC30QYbSyoMhc5VMyu1kAjNESstT8Mn5oLyOe5byaF1cLiYzU28mZvS
         FXirdBecqyDNkXKYesVpF0Xt4LqvN5uErigT2yvirkAftbeZnoPMFvqJY4KJ9ftKSCy7
         9Nvu5dOXOE4WGgwOjB6L8A+Kj2g6makhJEzFLrk9OIMpyLGkLVMD2A3E4Xn6EwqPOZn0
         A4XQ==
X-Forwarded-Encrypted: i=1; AL+hErGg7kc6ZGnNXl8UpB2g3h3xx3uVN1NrruE008S/nHlzpox//MLhOB5k2544rURgIF9hDNSmz8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt3sUPpxNgqK6J4oQJxwtV+TFFdsNybHpzl8vj3vEbcVlBMlnn
	Prpzsn6weape0hNLtRdY6C4YLYTG3zQk5a1LnJ5rHUnf+0vbZmj8eyOY
X-Gm-Gg: AZFdTZdMdKsknGYEml5YG3bhKFSqsTIhSgtwG2iHnoueRUoI5vRZ90A8N2LB9PVAUJI
	fsee1OKW/ON9LY9aLJ+6b5YFQdzJSiBZzb0VrUhiJFf4h5+OAQdfJBa1Dq+utAFlava8vab//Qz
	XSi3phEbfrcHNUI7OSzJ/RB+sWIVpOhiRiqQoTa/YlnCXNd7bYnUxa0qGniCn80wdsivYsrALrb
	W/5MJruzUdMhF3FOU4gA4El30fZfgrPSp7wHcWn9TL7ZGsEKtpRSWtB5uqmX+gBuTRxbl+vXY6z
	7X3A9uRn6WWNLykFkviw5fQl1+Ot972tUh7vT8aqqahT9PHZSCX1oAAtMnlHNYEIuq0RG0+7ovw
	w0xSdDNYg1XRUlE0wAuslElDhN3JSkqiM8CPfCQODVn4MPG4M2ubWh7tLSSYPbtaogdrlgGSWsQ
	k2rFXQo0szz8KrU8APnYwK6Ox8zKOKr/nt5gG6J7qkcKIN/fyy2YkYZpRqTrRyGxgpyPvwlpj4g
	EtkIo/FFrRkedfZuxM1UADKPP1NlJVc+Q0EadfErOyo8T0diJEzp8K1zPR+ukfATMzqjnmipUuB
	T2YSG2QQl9UeKBOOKkY8spuR+BQfmELjFgO7IUI0ETRfxxbp6rjOAljTAhnBdKhB+OclF6E=
X-Received: by 2002:a05:600c:3b01:b0:4bd:b82a:3f3f with SMTP id 5b1f17b1804b1-4bdcf85be4bmr169337195e9.3.1798142256369;
        Thu, 24 Dec 2026 11:57:36 -0800 (PST)
Received: from metepc ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm30863278f8f.37.2026.12.24.11.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:57:35 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net] rxrpc: Don't treat service connections as client ones on cleanup
Date: Thu, 24 Dec 2026 22:57:09 +0300
Message-ID: <20261224195720.1860576-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

rxrpc_clean_up_connection() calls rxrpc_kill_client_conn() for service
connections too. This decrements nr_client_conns and removes the
peer-chosen connection ID from local->conn_ids, which can unhash a live
client connection that has the same ID.

Only call it for client connections.

Fixes: 3cec055c5695 ("rxrpc: Don't hold a ref for connection workqueue")
Fixes: 9d35d880e0e4 ("rxrpc: Move client call connection to the I/O thread")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 net/rxrpc/conn_object.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/rxrpc/conn_object.c b/net/rxrpc/conn_object.c
index 0ece717db0f8..bae95cadd72b 100644
--- a/net/rxrpc/conn_object.c
+++ b/net/rxrpc/conn_object.c
@@ -332,7 +332,8 @@ static void rxrpc_clean_up_connection(struct work_struct *work)
 	rxrpc_purge_queue(&conn->rx_queue);
 	rxrpc_free_skb(conn->tx_response, rxrpc_skb_put_response);
 
-	rxrpc_kill_client_conn(conn);
+	if (rxrpc_conn_is_client(conn))
+		rxrpc_kill_client_conn(conn);
 
 	conn->security->clear(conn);
 	key_put(conn->key);
-- 
2.56.1

