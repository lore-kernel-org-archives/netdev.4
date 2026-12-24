Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121161;
	b=BpNVSKdAthTl1Zmc/WPrczrfKmP5z5RIybQTCXO6iKsUh50GeRxeYIvq9H2/hvfBNToD
	 FAa98bL4VlsqGpeKdZWNdX9ovAw7eu26f1QIyS8CNkuvI6qWxpLZcy2zhIWJUMaSvmN8d
	 6309ZMPAfbP466kZGgrYEOaTS/ddWvdRiHL5DASGWyEGTOcPC7DMSCTqHD4zBPynCNUby
	 2JeN/Q8MSutznacXA7ECB4Uf1iojKQi4/Gtv3GkF/YET8wMT0jfNzXX+W/J0XJ0jFcc96
	 mfuMG19F/lgoU3qkfNTvIKauMYiQqyFFCuPrUlE0d5C5YupVafuqpRQkZlsWlvUi1IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N1vVx5RcZfFMeSyZRRVKGA/dCz8BYT9Y4PgVHuYz3s4=;
	b=43dmzYVmd0Bcm1TyPv08RpQ4WaGmBEL6yTGIy222A13/s1w6PFUEqAGWBSANBaCBdtLL
	 3MeUEscBSrgQjIcnBEM7gjAyipc28B1MbuAsjTMf9blg4QKqcxRfiL/92FqPt+U44iKL9
	 ffRJ3FaFtFyD96dmTJRYeXKcqxA9oKHhlXFYrtxwB4OAixRthap6rMhDiD8s2lXvfN83g
	 IYtk/b1ExrTD/P9SypgNbUTy2bCjjqLsrRBoqnUWUvw0EcFj/86I3H9kV/jhExDkJ7q88
	 C0itXmqg+Yg8JD5n73Bjh5uFN6+snpfof/sTrXf10HEJt3+KagPaLXo8d2Mpg0HB6mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5wnkn+L;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACF5606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACF5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5wnkn+L
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so3469019c88.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121160; x=1798725960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1vVx5RcZfFMeSyZRRVKGA/dCz8BYT9Y4PgVHuYz3s4=;
        b=u5wnkn+Lm8N24BSCBkGekraIdKLRNDKp7gOlSbx4RzD0YVwSgJ2VxiKpf6EhmFU1z7
         7lkK8Jfheo5EHjF0skLd9FD+UQjCfHDt/7HzR96ubfyLu6x3GISbOVFKS5LRPrfZrJss
         vFOUJIMz67mSN7OgrVVoA2UZVd1s3hO7CM/aGDWu4ni1I68jnB/qKjBj3VlpFDx0LxM6
         eG894EfQQLYpyZwWqO+JgnfJ40VVOkfp34d6Z1wqchf+0C74iXFaLDABj4pCudq9h69Q
         rA3Hk9k72B3jYcWrwMHirLqn4ioJJFwKGbpXWsEv1K+3YxdK47z9qg/n2HLG2z8lM+Va
         cGLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121160; x=1798725960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N1vVx5RcZfFMeSyZRRVKGA/dCz8BYT9Y4PgVHuYz3s4=;
        b=028TqVkZbBCUDKzMbw/+KPy1PSMXx3ChbWCDqwtaVdeYl21ggNe0cIIvBjbYQnRrTK
         osSOGM+0VKNy4NEbRJws1kgQivabW1LvgJycAsOXGWeTagV+Aw9eF1FPFGDHy6oMTJp8
         xmpU+rxKKuT905G0rCz7mgQH3NKVQ0h5f86OOZFV8jLn/zyWFUyJx1Xy5I+pu8dVWlX8
         lc5A+jq4IftR2xWoZlST7AVtpF38LWMOwlSSESJxWtuiSWKa5AvIr2HDhbGlO4S00Jmg
         gab0XQXx4+HjwiJXIFd1dPjwl8DvmFyW1D6rtsf6BYA0cPgaAxl/vmTVPErQIBr5XQ1U
         BjNg==
X-Forwarded-Encrypted: i=1; AL+hErFqpTK/jQ31F5hiHHO6Su1DGUGWiMWF4yrJGOCcuJJ6/4WlNamHWI47myB8mlZhQe11Rr1HcWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg4BVI4NhWB0a7fo0sXeV2HojDdJfZQwLkLLs7ZgiWZi0bsVm3
	8YtneAVru+qTVlhjecEZHOlqH1OHbFuQ8/R57Yhmfg++IvPZ9SQJDrrw
X-Gm-Gg: AZFdTZfFVRDfAak6zPZ03COLNuefCmZjVy5hWxpmeOg/CP1dKgFPgi0d+24+H+tUAxs
	RxKNHO3vQ7iggqr/5Iq48WzOhycU/fkhyuVQJOrHObQIG1/7G/ZWDNRdwwPpIPoazKw5cbo0Zh3
	+5IrbUjU91zzWwsapMdTxjNfiRd6weycyK+yZfNgJpPnk4VXHS7NkVa+Lm9MNIehyAEPnY3v8Bq
	PlUfv3VDyAZiBdqM5tXuKZx/2RTvKTyZzSJrXcI1iUdW87uhV6+Xd6tyC+kFa+u0prj2kX9QOFH
	bC0PgRp2r8l7/7KFatXNU8Rx/1es2zh8Yxkg8zL3RcnivM/UJs8iyuwLfWpce+GCLT7MFiCOG5v
	OTYSn4GNPaf/ohvmwNHT0dEm1M451ET8e23Uk1XTH9kgDaE+7nxp8ZuSfSpctfkkUz0nG47x2qt
	tmZdCWrH9mLh7WgTZEk8nDKrq0J2x184yzEhGfPDa5CQVmCSYmNb7TNfr4TgkPQrtUgvvkLH+Sw
	agGP5OdwNr8Du26l9/JCPRQVYcq3QNJ9hjfRZDewgVrYeD4acX0XBcmPHK7TWUrQUg7t/W3Vw4f
	9Sy9xyYhj7luKsrROoT/QaHIeoZhsjcyJDTMFMKhrP9+tg==
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr13562024eec.4.1798121159757;
        Thu, 24 Dec 2026 06:05:59 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm40435283c88.2.2026.12.24.06.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:05:59 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] nfc: llcp: free the SDRES TLV list if the SNL skb allocation fails
Date: Thu, 24 Dec 2026 21:05:50 +0700
Message-Id: <20261224140550.1456835-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224140550.1456835-1-congnt264@gmail.com>
References: <20261224140550.1456835-1-congnt264@gmail.com>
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
to local->pending_sdreqs, so the list stays owned by its caller.

Fixes: e0ae7bac06cc ("NFC: llcp: Service Name Lookup SDRES aggregation")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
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

